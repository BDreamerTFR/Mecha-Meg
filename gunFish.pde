class gunnerFish {
  ArrayList<Ebullet> gunnerFishBullets = new ArrayList();
  boolean died = false, handled = false, hit = false;
  boolean stopanim = false;
  private float xPos, yPos, hp = 3, w=75, h=55, xLim, speed = 5, BS=15, fireSpeed = 45,animationtimer,animation=1,Danimationtimer, Danimation=1;
  
  Shark p;
  private PVector gunnerFishPos = new PVector(),
                  gunnerFSpd = new PVector(),
                  gunnerBSpd = new PVector();
  
  int animCount, DisplayedDanimation;
  boolean deathsound = false;

  gunnerFish(float x, float y, float  lim, Shark P) {
    yPos = y;
    xLim = lim;
    p=P;
    xPos = x;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  void attack() {
    
    if (hp == 0 && deathsound == false) {
      deathsound = true;
      Enemyhit2.play(0, 0.3);
    }
    if (hp==0 && stopanim == false)
    {
      if (DisplayedDanimation==0)
      {
        DisplayedDanimation = int(random(1, 4));
      }
      Danimationtimer++;
      if (Danimationtimer == 2)
      {

        Danimation++;
        Danimationtimer=0;
      }

      if (Danimation == deathanimation1.length)
      {
        Danimation=1;
        stopanim = true;

        DisplayedDanimation=0;
      }
      if (DisplayedDanimation ==1)
      {
        image(deathanimation1[int(Danimation)], xPos + 25, yPos + 40);
      }
      if (DisplayedDanimation ==2)
      {
        image(deathanimation2[int(Danimation)], xPos + 25, yPos + 40);
      }
      if (DisplayedDanimation ==3)
      {
        image(deathanimation3[int(Danimation)], xPos + 25, yPos + 40);
      }
    }
    
    
    
    push();
    if(xPos>width){
    xPos-=speed;
    }
    else{
      if(hp>0){
        display();
        checkIfHit();
          if(xPos>xLim){
          xPos-=speed;
          gunnerFSpd.x -= speed;
          }
          else{
          gunnerFSpd.x=0;
          shootAndCheck();
          }
        }
       else 
       died = true;
       drawBullets();
    }
    gunnerFishPos.x = xPos+55;
    gunnerFishPos.y = yPos+80;
    //hitbox rect(xPos +60,yPos+80,75,55);
      pop();
  }      
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
    void display(){
      
           if (p.x-85+ p.W >= xPos+70 &&    
              p.x-85       <= xPos+50 + w &&
              p.y+40 + p.H >= yPos+160 &&    
              p.y+40       <= yPos+130 + h)
        if (!Sharkhit.isPlaying()) {
          p.hp--;
          Sharkhit.play(0);
        } 
        
    if (hit) {
          animCount++;
          if (animCount<=5) {
            image(gunnerPicHit, xPos, yPos);
          } else 
          hit = false;
        } else {
          animationtimer++;
    if (animationtimer == 6)
    {
      animation++;
      animationtimer=0;
    }

    if (animation==gunnerPic.length)
    {
      animation=1;
    }
    image (gunnerPic[int(animation)], xPos, yPos);
          
          animCount=0;
        }
    }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////   
    void checkIfHit(){
    
    if (bullets.size()>0) {
          for (int i =1; i <= bullets.size(); i++ ) {

            if (bullets.get(i-1).pos.x >= xPos + 60 &&    
              bullets.get(i-1).pos.x <= xPos+60 + w &&    
              bullets.get(i-1).pos.y >= yPos+110 &&    
              bullets.get(i-1).pos.y <= yPos+110 + h) {
              hp--;
              bullets.remove(i-1);
              Enemyhit1.play(0, 0.2);
              hit = true;
            }
            
          }
        }
    
    }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////      
    void shootAndCheck(){
      
       if (frameCount%fireSpeed==0 ) {
          EaddBullet(mouseX, mouseY , gunnerFishPos, gunnerBSpd, gunnerFishBullets, BS);
        }
        
      
        
        
    if (gunnerFishBullets.size()>0) {
        for (int i =1; i <= gunnerFishBullets.size(); i++ ) {
          if (gunnerFishBullets.get(i-1).pos.x+ 25 >= p.x-85 &&    
            gunnerFishBullets.get(i-1).pos.x <= p.x-85 + p.W &&    
            gunnerFishBullets.get(i-1).pos.y + 25 >= p.y-40 &&    
            gunnerFishBullets.get(i-1).pos.y <= p.y-40 + p.H) {
            p.hp--;
            gunnerFishBullets.remove(i-1);
            Sharkhit.play(0);
          }
        }
      }
    }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
    void drawBullets(){
    for (int i = gunnerFishBullets.size(); i>=1; i--) {
        fill(Ebullet.COLOUR);
        gunnerFishBullets.get(i-1).run();}
    
    }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
 boolean isDead() {
  return died;
    }
  }
