class Background 
{
  int x, x2=width, x3, x4=width, x5, x6=width, x7, x8=width, x9, x10=width;
  float mountainsX, mountainsX2, mountainsX3, mountainsX4, mountainsX5, sandX, sandX2, boatX, boatY, chestX, chestY, 
    direction = 1, direction2 = 1, direction3 = 1, direction4=1, direction5=1, direction6=1, 
    coralX, coralY, coral2X, coral2Y, airplaneX, airplaneY, ruinsX, animation = 1, animationtimer=0;

  float SeawX = random( width);

  Background ()
  {
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  void display ()
  {

    image (Ocean[5], x, 0);
    image (Ocean[5], x2, 0);
    image (Ocean[4], x3, 0);
    image (Ocean[4], x4, 0);
    image (Ocean[3], x5, 0);
    image (Ocean[3], x6, 0);
    image (Ocean[2], x7, 0);
    image (Ocean[2], x8, 0);


    image (mountains[1], mountainsX, 0);
    image (mountains[2], mountainsX2, -30);
    image (mountains[3], mountainsX3, -35);
    image (mountains[4], mountainsX4,-35);
    image (mountains[5], mountainsX5,-35);
    
    image (sand, sandX, 0);
    image (sand, sandX2, 0);

    push();
    translate(ruinsX, 700);
    scale(direction4, 1);
    image (ruins, 0, 0);
    pop();

    push ();
    translate(chestX, chestY);
    animationtimer++;
    if (animationtimer == 5)
    {
      animation++;
      animationtimer=0;
    }
    
    if (animation == chest.length)
    {
      animation=1;
    }
    scale(direction5, 1);
    image (chest[int(animation)], 0, 0);
    pop();
    
    push();
    translate(airplaneX, airplaneY);
    scale(direction3, 1);
    image (airplane, 0, 0);
    pop();

    push();
    translate(coral2X, coral2Y);
    scale(direction6, 1);
    image (coral2, 0, 0);
    pop();

    push();
    translate(coralX, coralY);
    scale(direction2, 1);
    image (coral, 0, 0);
    pop();


    push();
    translate(boatX, boatY);
    scale(direction, 1);
    image (boat, 0, 0);
    pop();




    move ();
  }

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  void move ()
  {
    this.x  -= 5;
    this.x2 -= 5;
    this.x3  -= 4;
    this.x4 -= 4;
    this.x5  -= 3;
    this.x6 -= 3;
    this.x7  -= 2;
    this.x8 -= 2;
    this.x9  -= 5;
    this.x10 -= 5;

    this.SeawX -= 7;
    
    this.mountainsX -= 1.5;
    this.mountainsX2 -=1.5;
    this.mountainsX3 -=1.5;
    this.mountainsX4 -=1.5;
    this.mountainsX5 -=1.5;
    
    this.sandX -= 4;
    this.sandX2 -=4;
    this.boatX -=4;
    this.coralX -=4;
    this.coral2X -=4;
    this.airplaneX -=4;
    this.ruinsX -=4;
    this.chestX -=4;
    boundaries ();
  }


//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  void boundaries()
  {

    if (this.x <= -width)
    {
      this.x = width;
    }
    if (this.x2 <= -width)
    {
      this.x2 = width;
    }
    if (this.x3 <= -width)
    {
      this.x3 = width;
    }
    if (this.x4 <= -width)
    {
      this.x4 = width;
    }
    if (this.x5 <= -width)
    {
      this.x5 = width;
    }
    if (this.x6 <= -width)
    {
      this.x6 = width;
    }
    if (this.x7 <= -width)
    {
      this.x7 = width;
    }
    if (this.x8 <= -width)
    {
      this.x8 = width;
    }
    if (this.x9 <= -width)
    {
      this.x9 = width;
    }
    if (this.x10 <= -width)
    {
      this.x10 = width;
    }

    if (this.SeawX <= 0-seaweed.width)
    {
      this.SeawX = random (width, width*2);
    }


    if (this.boatX <= 0 - boat.width)
    {
      this.direction = random(100);
      if (direction < 50)
      {
        direction = 1;
      }
      if (direction > 50)
      {
        direction = -1;
      }
      this.boatX = random(width + boat.width, width + boat.width * 1.5);
      this.boatY = random(height-255, height-boat.height);
    }


    if (this.ruinsX <= 0 - ruins.width)
    {
      this.direction4 = random(100);
      if (direction4 < 50)
      {
        direction4 = 1;
      }
      if (direction4 > 50)
      {
        direction4 = -1;
      }
      this.ruinsX = random(width+ruins.width, width*2);
    }


    if (this.coralX <= 0 - coral.width)
    {
      this.direction2 = random(100);
      if (direction2 < 50)
      {
        direction2 = 1;
      }
      if (direction2 > 50)
      {
        direction2 = -1;
      }
      this.coralX = random(width + coral.width*0.5, width + coral.width);
      this.coralY = random(height-300, height-coral.height);
    }

    if (this.coral2X <= 0 - coral.width)
    {
      this.direction6 = random(100);
      if (direction6 < 50)
      {
        direction6 = 1;
      }
      if (direction6 > 50)
      {
        direction6 = -1;
      }
      this.coral2X = random(width+coral.width*1.5, width+coral.width*2);
      this.coral2Y = random(height-300, height-coral2.height);
    }


    if (this.airplaneX <= 0 - airplane.width)
    {
      this.direction3 = random(100);
      if (direction3 < 50)
      {
        direction3 = 1;
      }
      if (direction3 > 50)
      {
        direction3 = -1;
      }
      this.airplaneX = random(width+airplane.width*4, width+airplane.width*4.5);
      this.airplaneY = random(height-330, height-airplane.height);
    }



    if (this.SeawX <= 0-seaweed.width)
    {
      this.SeawX = width;
    }


    if (this.mountainsX <= -width*4)
    {
      this.mountainsX = width;
    }
    if (this.mountainsX2 == -width*3)
    {
      this.mountainsX2 = width*3;
    }
     if (this.mountainsX3 == -width*2)
    {
      this.mountainsX3 = width*2;
    }
     if (this.mountainsX4 == -width)
    {
      this.mountainsX4 = width;
    }
     if (this.mountainsX5 == -width)
    {
      this.mountainsX5 = width*4;
    }
    

    if (this.sandX <= -width)
    {
      this.sandX = width;
    }
    if (this.sandX2 == -width)
    {
      this.sandX2 = width;
    }


    if (this.chestX <= 0 - chest[1].width*2)
    {
      this.direction5 = random(100);
      if (direction5 < 50)
      {
        direction5 = 1;
      }
      if (direction5 > 50)
      {
        direction5= -1;
      }
      this.chestX = random(width+chest[1].width, width*2);
      this.chestY=  random(200, 275);
    }
    
    
  }
}
