class swordFish {
  private float xPos, yPos, hp = 5, w = 190, h = 65, animationtimer, animation=1, Danimationtimer, Danimation=1;

  int DisplayedDanimation=0, moveSFC, moveSFCO = 0;

  boolean moveSFCtrue = false, died = false, tooFar = false, handled = false, deathsound = false, hit = false;
  boolean stopanim = false;

  int speed = 5, animCount;
  Shark p;

  swordFish(int x, int y, Shark P) {

    yPos = y;
    p=P;

    xPos = x;
  }
  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  void movement() {

    moveSFCO = moveSFCO + 1;

    if (moveSFCO < 41) {   
      yPos = yPos - 1;
    } else { 
      moveSFCtrue = true; 
      moveSFC = moveSFC + 1;
    }

    if ( moveSFC > 160 ) {
      moveSFC = 0;
    }

    if ( moveSFC > 0 && moveSFC < 80 ) {
      yPos = yPos + 1;
    }

    if ( moveSFC > 80 && moveSFC < 160 ) {
      yPos = yPos - 1;
    }
  }
  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  void attack() {
    movement();

    // death sound //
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
        DisplayedDanimation=0;
        stopanim = true;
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



    if (hp>0) {
      pushMatrix();
      translate(xPos-= speed, yPos); 

      if (hit) {
        animCount++;
        if (animCount<=5) {
          image(sFishHurt, 0, 0);
        } else 
        hit = false;
      } else {

        animationtimer++;
        if (animationtimer == 6)
        {
          animation++;
          animationtimer=0;
        }

        if (animation==sFish.length)
        {
          animation=1;
        }

        image (sFish[int(animation)], 0, 0);

        animCount=0;
      }


      // HITBOX rect(0 , 90 , 190 , 65);
      popMatrix();

      if (p.x-85+ p.W >= xPos &&    
        p.x-85        <= xPos - 20 + w &&    
        p.y-40 + p.H  >= yPos+80 &&    
        p.y-40        <= yPos+40 + h)
        if (!Sharkhit.isPlaying()) {
          p.hp--;
          Sharkhit.play(0);
        }
      if (bullets.size()>0) {
        for (int i =1; i <= bullets.size(); i++ ) {
          if (bullets.get(i-1).pos.x >= xPos &&    
            bullets.get(i-1).pos.x <= xPos + w &&    
            bullets.get(i-1).pos.y >= yPos+90 &&    
            bullets.get(i-1).pos.y <= yPos+90 + h) {
            hp--;
            bullets.remove(i-1);
            Enemyhit1.play(0, 0.2);
            hit = true;
          }
        }
      }
    } else  
      died=true; 
      if (xPos < -235)
        tooFar=true;
    
  }
  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  boolean isDead() {
    return died || tooFar;
  }
}
