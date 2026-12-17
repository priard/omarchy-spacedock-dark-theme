#include <QtGui>
#include <cmath>
#include <random>
#include <algorithm>
using namespace std;
using P=QPointF; using R=QRectF; using C=QColor;
const double Pi=M_PI, tau=2*Pi;
double sq(double x){return x*x;}
double unit(double x){return clamp(x,0.,1.);}
double mix(double x,double y,double v){return x+(y-x)*v;}
double sm(double x){x=unit(x);return x*x*(3-2*x);}
double smooth(double a,double b,double v){return sm((v-a)/(b-a));}
struct Color{
 double r,g,b;
 Color operator*(double k) const{return {r*k,g*k,b*k};}
 Color operator+(Color k) const{return {r+k.r,g+k.g,b+k.b};}
 QRgb to(double a=1)const{return qRgba(clamp(int(r+.5),0,255),clamp(int(g+.5),0,255),clamp(int(b+.5),0,255),clamp(int(a*255+.5),0,255));}
};
Color mix(Color a,Color b,double t){return a*(1-t)+b*t;}
double hash2(int x,int y){
 unsigned h=unsigned(x)*0x66daf92bu+unsigned(y)*0xbe485af7u;h=(h^(h>>16))*0x7feb352dU;h=(h^(h>>15))*0x846ca68bU;h^=h>>16;
 return (double(h)/2147483648.-1.);
}
double noise(double x,double y){
 int u=floor(x),v=floor(y);double a=sm(x-u),b=sm(y-v);
 return mix(mix(hash2(u,v),hash2(u+1,v),a),mix(hash2(u,v+1),hash2(u+1,v+1),a),b);
}
double fbm(double x,double y,int n=5){
 double a=1,h=0;for(int i=0;i<n;++i){h+=a*noise(x,y);double z=1.7*x-1.1*y;y=x*1.1+y*1.7+9.4;x=z+7.13;a*=.5;}return h;
}
QImage gasplanet(){
 int w=2400,h=1410;QImage image(w,h,QImage::Format_ARGB32);image.fill(0);auto data=image.bits();
 #pragma omp parallel for schedule(dynamic)
 for(int i=0;i<h;i++){
  QRgb* line=(QRgb*)(data+i*w*4);
  for(int j=0;j<w;j++) {
   double x=(j-w*.5)/480.,y=(i-h*.5)/480.,X=x*.9367-y*.3502,Y=x*.3502+y*.9367,L=sqrt(x*x+y*y),e=1-L;
   double light=unit((-.72*x-.69*y+.22)*.86);
   double grain=hash2(j,i);Color c={0,0,0};double a=0;
   if(e>=0){
    double z=sqrt(max(0.,1.-L*L));double lat=Y*.977+z*.213,lon=atan2(X,z);
    double s=lat+fbm(lon*2.7,lat*8)*.014+fbm(8*lon,lat*24,3)*.008;
    double density=sin(26*s+.4)+.43*sin(70*s)+.29*sin(168*s+.65)+.2*fbm(3*lon,s*130)+.06*fbm(9*lon,420*s);
    double lum=-.775*x-.632*y-.32*z,day=smooth(-.21,.36,lum);
    Color shade=mix({7,24,44},{19,57,79},unit(0.42+density*.22));
    Color sun=mix({206,69,44},{255,199,119},unit(.53+.33*density));
    sun=mix(sun,{255,228,162},unit(.4*density+.25));
    c=mix(shade,sun*(.68+.46*lum),day);
    c=c+Color{116,86,33}*(light*exp(-e*13))+Color{255,175,88}*(exp(-e*155)*(.08+.76*light));
    c=c+Color{3,5,7}*((1+grain)*(.65+.9*day));
    a=1;
   } else{
    a=(.32*exp(e*17)+.47*exp(e*100)+.08*exp(e*4))*(.04+light);
    c={255,150,78};
   }
   double d=sqrt(sq(X)+sq(Y/.185));
   if(d>1.23 && d<2.23 && (L>1||Y>0)) {
    double b=(.57+.22*sin(169*d)+.1*sin(743*d)+.11*sin(28*d)+.18*noise(440*d,0));
    double r=(smooth(1.23,1.43,d)*smooth(1.82,1.78,d)+.64*smooth(1.846,1.86,d)*smooth(2.04,2.035,d)+.7*smooth(2.1,2.11,d)*smooth(2.14,2.12,d)+.55*smooth(2.19,2.2,d)*smooth(2.21,2.20,d));
    double f=unit((b+.16*grain)*r);
    double shadow=1-.92*smooth(-.42,.25,X)*smooth(1.3,1.08,sqrt(sq(Y*5.4-X*.52)+sq(Y*2.1)));
    Color ring=mix({58,89,113},{255,177,104},shadow);
    ring=ring*(1.17+.18*grain+.16*sin(88*d));
    c=mix(c,ring,f/(f+a*(1-f)+1e-10));a=f+a*(1-f);
   }
   line[j]=c.to(a);
  }
 }
 return image.convertToFormat(QImage::Format_ARGB32_Premultiplied);
}
QImage nebula(){
 int w=2400,h=1350;QImage bg(w,h,QImage::Format_RGB32);auto data=bg.bits();
 #pragma omp parallel for schedule(dynamic)
 for(int i=0;i<h;i++){
  auto l=(QRgb*)(data+i*w*4);
  for(int j=0;j<w;j++){
   double x=double(j)/w,y=double(i)/h,n=fbm(6*x,5*y,7),dust=fbm(12*x+1.9*n,8*y+.5*n);
   double diag=y-.85+x*.64+n*.08,band=exp(-6*abs(diag));
   double val=unit((1.1+.44*n+.4*dust)*band*.72);
   Color c=mix({3,14,31},{12,54,81},unit(.75*y+.12*n+.17*(1-x)));
   c=c+Color{6,51,58}*(val*.76)+Color{79,35,23}*(sq(val)*smooth(.38,.95,x));
   c=c*(1-.39*sq(1.1*x-.64)-.58*sq(y-.49))+Color{1,1,1}*(2.5*hash2(j,i));
   l[j]=c.to();
  }
 }
 return bg;
}
void starfield(QPainter &p,double t,double amp=1){
 p.save();p.setPen(Qt::NoPen);
 for(int i=0;i<690;i++){
  double z=(hash2(7,i)+1)*.5,w=.52+1.25*pow(z,6);
  double x=fmod((hash2(3,i)+1)*1100+z*2*t+2400,2200.)-140,y=fmod((hash2(4,i)+1)*645+z*.67*t+1350,1290.)-112;
  double a=(.35+.3*hash2(8,i)+.21*pow(z,3))*(.82+.18*sin(2*t+i));
  C col=i%6==0?C(255,215,158):C(186,226,255);col.setAlphaF(unit(a*amp));p.setBrush(col);p.drawEllipse(P(x,y),w,w);
  if(w>1.49 && a>.46){col.setAlphaF(unit(a*amp*.4));p.setBrush(col);p.drawEllipse(P(x,y),w*3,.68);p.drawEllipse(P(x,y),.7,w*3.5);}
 }
 p.restore();
}
void loadspace(QImage &sky,QImage &globe){
 sky.load("nebula.png");globe.load("gas.png");
 if(sky.isNull()){sky=nebula();sky.save("nebula.png");}
 if(globe.isNull()){globe=gasplanet();globe.save("gas.png");}
 globe=globe.convertToFormat(QImage::Format_ARGB32_Premultiplied);
}
