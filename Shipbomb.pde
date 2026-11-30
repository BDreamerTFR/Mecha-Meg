public class ShipBomb
{

  float Danimationtimer=0, Danimation=1;
  boolean destroyed=false;
  float x, y, size =25 ;
  ArrayList <ShipBomb> bombs;
  Ship s;
  ShipBomb (Ship s, ArrayList<ShipBomb> Asize)
  {
    this.x = s.x +80;
    this.y = s.y +150;
    this.s=s;
    this.bombs = Asize;
  }
  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  void display ()
  {
    if (s.shot)
    { 
      image (BOMB, x+100, y );
      this.y += 10;

      if (this.y > height)
      {
        s.shot=false;
        bombs.clear();
      }
    }
    collision();
  }
  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  void collision ()
  {

    float trackx = this.x+125;
    float tracky = this.y+10;

    //fill(255,0,0);

    //HITBOX ellipse (this.x+125,this.y+10,35,35);



    if (this.x+125 < sharks.x - shark[1].width/2+15)
    {   
      trackx =     sharks.x - shark[1].width/2+15;
    } else if (this.x+125 > sharks.x - shark[1].width/2+15 +  shark[1].width - 35) 
      trackx =     sharks.x - shark[1].width/2+15 +  shark[1].width - 35;



    if (this.y+10 < sharks.y - shark[1].height/2 + 60)
    {   
      tracky =    sharks.y - shark[1].height/2 + 60;
    } else if (this.y+10 > sharks.y-shark[1].height/2+35 + shark[1].height-120) 
      tracky =    sharks.y-shark[1].height/2+35 + shark[1].height-120;


    float distance = dist(trackx, tracky, this.x+125, this.y+10);


    if (distance < this.size/2)
    {
      s.shot=false;
      bombs.clear();
      sharks.hp--;
      Explosion.play(0, 0.1);
    }
  }
}
