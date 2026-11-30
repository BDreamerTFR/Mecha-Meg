boolean minesact = true;

class Mine
{
  float x, y, size=80, DisplayedDanimation=0, Danimationtimer=0, Danimation=1, trackX, trackY, animationtimer, animation=1;


  boolean destroyed=false;
  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  void display ()
  {
    animationtimer++;

    if (animationtimer == 6)
    {
      animation++;
      animationtimer=0;
    }

    if (animation==helicopter.length)
    {
      animation=1;
    }

    image ( mine[int(animation)], this.x, height - this.y );

    if (destroyed)
    {
      Danimationtimer++;
      if (Danimationtimer == 6)
      {
        Danimation++;
        Danimationtimer=0;
      }
      if (Danimation == deathanimation1.length)
      {
        Danimation=1;
        destroyed=false;
      }
    }
    if (destroyed)
    {
      image(explosion[int(Danimation)], trackX-60, height-trackY );
    }

    move ();
  }

  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  void move ()
  {
    this.x -= 5;
    collision();
  }
  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  void collision()
  {

    //push();
    //translate(this.x+55 , height - this.y+40);
    //fill(255, 0, 0);
    //ellipse (0, 0, size, size);
    //pop();

    float trackx = this.x + 60;
    float tracky = height - this.y+50;

    if ( this.x+55 < sharks.x - shark[1].width/2+15  )
    {    
      trackx =    sharks.x - shark[1].width/2+15;
    } else if ( this.x+55 > sharks.x - shark[1].width/2+15 +  shark[1].width - 35  ) 
    { 
      trackx =    sharks.x - shark[1].width/2+15 +  shark[1].width - 35;
    }



    if (height - this.y+40 < sharks.y - shark[1].height/2 + 80 )
    {   
      tracky =             sharks.y - shark[1].height/2 + 80;
    } else if ( height - this.y+40 > sharks.y-shark[1].height/2+35 + shark[1].height-140  ) 
    { 
      tracky =             sharks.y-shark[1].height/2+35 + shark[1].height-140;
    }


    float distance = dist(trackx, tracky, this.x+55, height - this.y+40);

    if (distance < this.size/2)
    {
      Explosion.play(0, 0.1); 
      sharks.hp--; 
      trackX= x; 
      trackY= y; 
      mines.x = random (width, width*2); 
      mines.y = random(150, 500); 
      destroyed = true;
    }
    boundaries();
  }
  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  void boundaries()
  {
    if (this.x < 0 - mine[1].width)
    {
      this.x = random (width, width*2);
      this.y = random(150, 500);
    }
  }
}
