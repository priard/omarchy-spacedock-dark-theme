#include "orbit.h"
int main(){
 QImage sky,globe;loadspace(sky,globe);
 QImage f(1920,1080,QImage::Format_RGB32);QPainter p(&f);p.setRenderHints(QPainter::Antialiasing|QPainter::SmoothPixmapTransform);
 p.drawImage(R(-100,-100,2240,1260),sky);starfield(p,1,1.3);
 p.drawImage(R(960-1000,540-587.5,2000,1175),globe);
 p.end();f.save("home/Orion/Horizon.png");f.scaledToWidth(720,Qt::SmoothTransformation).save("orb.png");
}
