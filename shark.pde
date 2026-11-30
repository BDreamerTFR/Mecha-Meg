class Shark 
{
  int bulletCounter;
  boolean deathsound = false;
  float x=200, y, speed = 10, size, boost = 10, direction = 1, degree, animation = 1, animationtimer=0, W=165, H =85, hp = 3;
  float yupDiff;
  float ydownDiff;
  float xrightDiff;
  float xleftDiff;
  int i=1;
  boolean checkupgrade = false;
  Shark ()
  {
  }

  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  void display ()
  {

    // death sound //
    if (hp == 0 && deathsound == false) {
      deathsound = true;
      Sharkdeath.play(0, 0.5);
    }

    if ( hp <= 0) {
      gameOver = true;
    }

    updatePlayer();

    if (hp>0) {
      
      if (hp==6) { 

        image(heart, 0, 0);
        image(heart, 50, 0);
        image(heart, 100, 0);
        image(heart, 150, 0);
        image(heart, 200, 0);
        image(heart, 250, 0);
      }
      
      if (hp==5) { 

        image(heart, 0, 0);
        image(heart, 50, 0);
        image(heart, 100, 0);
        image(heart, 150, 0);
        image(heart, 200, 0);
      }
      
      if (hp==4) { 

        image(heart, 0, 0);
        image(heart, 50, 0);
        image(heart, 100, 0);
        image(heart, 150, 0);
        
      } 

      if (hp==3) { 

        image(heart, 0, 0);
        image(heart, 50, 0);
        image(heart, 100, 0);
      }
      
      if (hp==2) {

        image(heart, 0, 0);
        image(heart, 50, 0);
      } 
      
      if (hp==1) {
        image(heart, 0, 0);
      }
    }
    fill(255, 0, 0);
    //rect (sharks.x - shark[1].width/2+15 ,   sharks.y - shark[1].height/2 + 60 , shark[1].width - 35  ,   shark[1].height-120);

    // ANIMATION
    push();
    imageMode ( CENTER );
    translate ( this.x, this.y );
    rotate ( radians (degree) );
    scale ( direction, 1 );



    animationtimer++;
    if (animationtimer == 6)
    {
      animation++;
      animationtimer=0;
    }

    if (animation==shark.length)
    {
      animation=1;
    }   

    image (shark[int(animation)], 0, 0);

    pop();
    image (Ocean[1], background.x9, 0);
    image (Ocean[1], background.x10, 0);
    image (seaweed, background.SeawX, height-seaweed.height);
    move ();
  }
  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  void move () {


    // Upward movement //
    if ( this.y > mouseY) {
      if ( mouseY < 300) { 
        mouseY = 300;
      }
      ydownDiff = 1;
      yupDiff = (this.y - mouseY) / 150;

      this.y = this.y - speed * yupDiff;
    } 

    // Downward movement //
    if ( this.y < mouseY) {

      yupDiff = 1;
      ydownDiff = (mouseY - this.y) / 150;

      this.y = this.y + speed * ydownDiff;
    }

    // Leftward movement //
    if ( this.x > mouseX) {
      if ( mouseX < 0) { 
        mouseX = 0;
      }
      xrightDiff = 1;
      xleftDiff = (this.x - mouseX) / 150;

      this.x = this.x - speed * xleftDiff;
    } 

    // Rightward movement //
    if ( this.x < mouseX) {
      xleftDiff = 1;
      xrightDiff = (mouseX - this.x) / 150;

      this.x = this.x + speed * xrightDiff;
    }

    boundaries ();
    playerPos.x = this.x;
    playerPos.y = this.y;


    if (mouseRel == true) {
      bulletCounter++;
    } else bulletCounter = 0;

    if (mouseRel && bulletCounter == 1) {
      addBullet(this, 0);
      Sharkshot.play(0, 0.1);


      if (  checkupgrade == true) {   

        addBullet(this, 150);
        addBullet(this, -150);
      }
    }
    if (bulletCounter > 10) {
      bulletCounter = 0;
    }

    fill(Bullet.COLOUR);
    int b = bullets.size();

    while (b-- != 0) {
      bullets.get(b).update();
    }

    b = bullets.size();

    while (b-- != 0) {
      bullets.get(b).display();
    }
  }
  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  void boundaries() {
    checkupgrade();
    for (int i =1; i<5; i++)
    {
      if ( this.x < shark[i].width/2 )
      {
        this.x = shark[i].width/2;
      }
      if ( this.x > width - shark[i].width/2 )
      {
        this.x = width - shark[i].width/2;
      }

      if ( this.y < 435-shark[i].height/2 )
      {
        this.y = 435-shark[i].height/2;
      }

      if ( this.y > height - shark[i].height/2 )
      {
        this.y = height - shark[i].height/2 ;
      }
    }
  }
  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  void checkupgrade() {
    for ( i = powerups.size(); i > 0; i--) {
      if (powerups.get(i - 1).aUpgrade() == true) {
        checkupgrade = true;
        powerups.remove(i - 1);
      }
    }
  }
}
