class pufferFish {

  ArrayList<Ebullet> pufferBullets = new ArrayList();
  boolean popped, tooFar= false, handled = false, hit = false;
  boolean stopanim = false;
  boolean deathsound = false;

  private float xPos, yPos, hp = 3, topBound, bottomBound, ymovement = 3, w = 74, h = 74, speed = 5, animationtimer, animation=1, Danimationtimer, Danimation=1,ADtimer;
  private PVector pufferPos = new PVector(), 
    puffSpd   = new PVector(), 
    puffBSpd  = new PVector();
  int animCount, DisplayedDanimation=0;
  Shark p;

  pufferFish(float x, float y, float  topB, float bottomB, Shark P) {

    p=P;
    yPos = y;
    topBound = topB;
    bottomBound = bottomB;
    xPos = x;
  }
  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  void attack() {
    updatePuffer();
     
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
        if(ADtimer>=12)
        {
        stopanim = true;
        
        }
        DisplayedDanimation=0;
      }
      ADtimer++;
      if (DisplayedDanimation ==1)
      {
        image(deathanimation1[int(Danimation)],  xPos + 25, yPos + 40);
      }
      if (DisplayedDanimation ==2)
      {
        image(deathanimation2[int(Danimation)],  xPos + 25, yPos + 40);
      }
      if (DisplayedDanimation ==3)
      {
        image(deathanimation3[int(Danimation)], xPos + 25, yPos + 40);
      }
    }

    if (hp >0) {
      push();
      //imageMode(CENTER);
      translate(xPos-= speed, yPos += ymovement);
      puffSpd.x= -speed;

      if (hit) {
        animCount++;
        if (animCount<=5) {
          image(pufferhit, 0, 0);
        } else 
        hit = false;
      } else {
        animationtimer++;
        if (animationtimer == 6)
        {
          animation++;
          animationtimer=0;
        }

        if (animation==puffer.length)
        {
          animation=1;
        }
        image (puffer[int(animation)], 0, 0);

        animCount=0;
      }


      //rect(60,60,74,74);
      pop();
      if (yPos >= bottomBound) {
        ymovement *= -1;
        puffSpd.y = -ymovement;
      }
      if (yPos<= topBound) {
        ymovement*=-1;
        puffSpd.y = ymovement;
      }
      pufferPos.x = xPos+60;
      pufferPos.y = yPos+60;

      if (p.x-85+ p.W >= xPos+70 &&    
        p.x-85        <= xPos+50 + w &&
        p.y+40 + p.H  >= yPos+160 &&    
        p.y+40        <= yPos+120 + h)
        if (!Sharkhit.isPlaying()) {
          p.hp--;
          Sharkhit.play(0);
        } 
      if (bullets.size()>0) {
        for (int i =1; i <= bullets.size(); i++ ) {

          if (bullets.get(i-1).pos.x >= pufferPos.x &&    
              bullets.get(i-1).pos.x <= pufferPos.x + w &&    
              bullets.get(i-1).pos.y >= pufferPos.y + 30 &&    
              bullets.get(i-1).pos.y <= pufferPos.y + 30 + h) {
            hp--;
            bullets.remove(i-1);
            hit = true;
            Enemyhit1.play(0, 0.15);
          }
        }
      }
    } else if (!popped) {
      pufferPos.x += 10; 
      pufferPos.y += 20; 
      EaddBullet(pufferPos.x, pufferPos.y-10, pufferPos, puffBSpd, pufferBullets, 10);
      EaddBullet(pufferPos.x, pufferPos.y+10, pufferPos, puffBSpd, pufferBullets, 10);
      EaddBullet(pufferPos.x+10, pufferPos.y, pufferPos, puffBSpd, pufferBullets, 10);
      EaddBullet(pufferPos.x-10, pufferPos.y, pufferPos, puffBSpd, pufferBullets, 10);
      EaddBullet(pufferPos.x-10, pufferPos.y-10, pufferPos, puffBSpd, pufferBullets, 10);
      EaddBullet(pufferPos.x+10, pufferPos.y+10, pufferPos, puffBSpd, pufferBullets, 10);
      EaddBullet(pufferPos.x+10, pufferPos.y-10, pufferPos, puffBSpd, pufferBullets, 10);
      EaddBullet(pufferPos.x-10, pufferPos.y+10, pufferPos, puffBSpd, pufferBullets, 10);
      popped = true;
    } else if (popped) {
      fill(Ebullet.COLOUR);
      for (int i = pufferBullets.size(); i>=1; i--)
        pufferBullets.get(i-1).run();
    }
    if (xPos < -75)
      tooFar=true;

    if (pufferBullets.size()>0) {
      for (int i =1; i <= pufferBullets.size(); i++ ) {
        if (pufferBullets.get(i-1).pos.x + 25 >= p.x-85 &&  
          pufferBullets.get(i-1).pos.x <= p.x-85 + p.W &&    
          pufferBullets.get(i-1).pos.y + 25 >= p.y-40 &&    
          pufferBullets.get(i-1).pos.y <= p.y-40 + p.H) {
          p.hp--;
          pufferBullets.remove(i-1);
          Sharkhit.play(0);
        }
      }
    }
  }
  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  void updatePuffer() {
    this.pufferPos.add(this.puffSpd);
  }
  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  boolean isDead() {
    return popped || tooFar;
  }
}
