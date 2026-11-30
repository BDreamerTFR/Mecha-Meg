class Helicopter 
{
  ArrayList<Ebullet> heliBullets = new ArrayList();
  float x, y=25, size, speed=2, Gundirection = 1, movement = 0.1, ygun, bulletSpd, fireSpeed = 10, BS = 15, bullLoop = 0;
  float volume, animationtimer, animation = 1, Sanimationtimer,Sanimation=1;

  PVector gunPos = new PVector(), heliBSpd = new PVector(), dir = new PVector();
  boolean animS = false;

  float xrandom;
  float yrandom;
  Shark p;

  Helicopter (float x, float y, Shark P)
  {
    this.x=x;
    this.y=y;
    this.p=P;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  void sound()
  {

    if (this.x + helicopter[1].width > width/2)
    {
      volume = map (this.x + helicopter[1].width, width/2, width + helicopter[1].width, 0.3, 0   );
    } else
      volume = map (this.x + helicopter[1].width, -helicopter[1].width-200, width/2, 0, 0.3 );


    Heli.amp(volume);


    if (this.x + helicopter[1].width > 0   &  this.x < width + helicopter[1].width * 2)
    {
      if (!Heli.isPlaying())
      {
        Heli.play(0);
      }
    }


    display();
  }
  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  void display () {

    ygun=y+70;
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
    
    image (helicopter[int(animation)], this.x, this.y);
    
    float angle = atan2( (sharks.y) - this.y, ( sharks.x - 200) -this.x );

    push();
    translate(this.x + 75, ygun);
    imageMode(CENTER);
    rotate(angle);
    scale (Gundirection, 1);
    image (gun, 0, 0);
    pop();

    push();
    translate(this.x + 75, ygun);
    imageMode(CENTER);  
    rotate(angle);
    scale (Gundirection, 1);
    image (gun, 0, 0);
    gunFlare();
    pop();

    move ();
    if (this.x> 0 && this.x < width) {
      shoot();
    }
    displayBullets();
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  void move () {

    this.x -= speed;
    this.y += movement;

    if (this.y > 28 | this.y < 22 ) {
      movement *=-1;
    }

    if (this.x + helicopter[1].width - 1 < -500 ) {
      Heli.stop();
    }

    gunPos.y = ygun+10;
    gunPos.x = this.x+75;
  }

  void shoot () {

    xrandom = random(-200, 200);
    yrandom = random(-200, 200);

    if (bullLoop <= 400 && bullLoop >=250) {
      if (this.x < width-50) {
        if (frameCount%fireSpeed==0 ) { 
          EaddBullet(mouseX + xrandom, mouseY + yrandom, gunPos, heliBSpd, heliBullets, 5);
          Sanimationtimer=0;
          animS = true;
        }
        bullLoop++;
      }
    } else if (bullLoop > 400) {
      bullLoop =0;
    } else if (bullLoop<250)
      bullLoop++;

    if (heliBullets.size()>0) {
      for (int i =1; i <= heliBullets.size(); i++ ) {
        if (heliBullets.get(i-1).pos.x >= p.x-85 &&    
          heliBullets.get(i-1).pos.x <= p.x-85 + p.W &&    
          heliBullets.get(i-1).pos.y >= p.y-40 &&    
          heliBullets.get(i-1).pos.y <= p.y-40 + p.H) {
          p.hp--;
          heliBullets.remove(i-1);
          Sharkhit.play(0);
        }
      }
    }
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  void displayBullets() {
    for (int i = heliBullets.size(); i>=1; i--) {
      fill(Ebullet.COLOUR);
      heliBullets.get(i-1).run();
    }
  }


  void gunFlare() {
    if (animS) {
     Sanimationtimer++;
      if (Sanimationtimer == 5)
      {
        Sanimation++;
      }
      if (Sanimationtimer <  10) {
        push();
        imageMode(CENTER);
        translate(38, -7);
        pop();
      } else if (Sanimationtimer > 10) {

        Sanimation = 0;
      }
    }
  }
}
