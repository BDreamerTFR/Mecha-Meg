class Ship 
{ 
  float  x, y = 190, speed=2, size, movement = 0.1, volume,Counter=120;
  ArrayList <ShipBomb> shipbombs = new ArrayList ();
  boolean shot=false;
  Shark p;
  Ship (float x, Shark P)
  {
    this.x = x;
    this.p = P;
  }
  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  void spawnpoint ()
  {
    if (this.x + ship.width > width/2)
    {
      volume = map(this.x + ship.width, width/2, width + ship.width * 2, 0.3, 0);
    } else
      volume = map (this.x + ship.width, 0 - ship.width, width/2, 0, 0.3 );


    Shipsound.amp(volume);

    if (this.x+ship.width > 0   && this.x < width+ship.width * 2)
    {
      if (!Shipsound.isPlaying())
      {
        Shipsound.play(0);
      }
    }
    display();
  }
  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  void display ()
  {
    Counter++;

      for (int i = shipbombs.size()-1; i >= 0; i--)
      {
        shipbombs.get(i).display();
      }
      
      if (Counter >=60) Counter=120;
      if (!shot && Counter==120)
      {
        if ( sharks.x <= this.x + ship.width & sharks.x >= this.x )
        {
          shipbombs.add(new ShipBomb(this, shipbombs));
          Shipbomb.play();
          shot =true;
          Counter =0;
        }
        
    }
    image (ship, this.x, y);

    image (Ocean[1], background.x9, 0);
    image (Ocean[1], background.x10, 0);

    move ();
  }
  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////  
  void move  ()
  {
    this.y += movement;
    this.x -= speed;

    boundaries();
  }
  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  void boundaries()
  {

    if (this.x + ship.width < 0)
    {
      Shipsound.stop();
    }

    //Animation
    if (this.y >= 193 | this.y <= 187)
    {
      movement *=-1;
    }
  }
}
