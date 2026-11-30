boolean bossintense = false;

class Kraken {
  int xPos, yPos =  100;
  Shark p;
  int choiceS = 0;
  int lastChoiceS = 0;
  boolean firstSAttack = true;
  ArrayList<Ebullet> krakenBullets = new ArrayList();
  PVector shottyPos = new PVector(), shottyPosTop = new PVector(), shottyPosBot = new PVector(), miniPos = new PVector(), launcherPos = new PVector(), shottyBspd = new PVector(), miniBspd = new PVector(), launcherBspd = new PVector();
  boolean topReloaded = true, firstAttack = true, animatePull, animatePut;
  int choice = 0, lastChoice, fsShotty = 25, fsLauncher = 30, fsMini = 5, attackLoop = 0, shottyround=2, miniLoop = 0, targetx, targety, xrandom, yrandom, launcherLoop, rocketX=width - 110, rocketY = 455, 
    bulletAm, animationtimer, animationPull, animationPut, hp = 1000, rotator = 0, rotatorMod = 2, hpbox = xPos + width * 2 + 300 + 1030;

  Kraken (int x, Shark P ) {
    xPos = x;
    p = P;
    krakenNoGun.resize(1000, 1000);
    rocket.resize(200, 200);
  }

  void display() {
    fuBradley();
    fubence();

    if (hp <= 500) {
      bossintense = true;
    }

    if (hp>0) {

      fill(150, 150, 150);
      rect(hpbox, 110, 520, 90);
      fill(0, 0, 0);
      rect(hpbox +5, 115, 510, 80);
      fill(255, 0, 0);
      rect(hpbox +10, 120, hp/2, 70);


      if (attackLoop <=478 && attackLoop >=78) {
        if (choice==0)
          image(sgPull[12], xPos, yPos);
        else if (choice==1)
          image(mgPull[6], xPos, yPos);
        else if (choice == 2)
          image(launcherPull[3], xPos, yPos);
      } else if (attackLoop == 0 || attackLoop>= 556) {
        image(krakenNoGun, xPos, yPos);
      }


      if (xPos > 1000 ) {
        xPos-=5;
        hpbox-=5;
        image(krakenNoGun, xPos, yPos);
      } else {
        attack();
        checkIfHit();
      }

      updatePos();
    } else {
      die();
    }
  }

  void attack() {

    if (attackLoop==0) {
      chooseAttack();
      animatePull = true;
      animatePut = true;
      animationPut = 0;
      attackLoop++;
    } else if (attackLoop <=478 && attackLoop >=78 ) {
      if (choice == 0) {
        if (frameCount%fsShotty==0 ) { 
          shottyAttack();
        }
        attackLoop++;
      } else if (choice == 1) {
        miniAttack();
        attackLoop++;
      }
      if (choice == 2) {
        launcherAttack();
        attackLoop++;
      }
    } else if ( attackLoop < 78) {
      attackLoop++;
      //pull out choice of wpn
      if (choice == 0) {
        sgPull();
      } else if (choice == 1) {
        miniPull();
      } else if (choice == 2) {
        launcherPull();
      }
    } else if (attackLoop <= 556) {
      attackLoop++;
      //put away choice of wpn
      if (choice == 0) {
        sgPut();
      } else if (choice == 1) {
        miniPut();
      } else if (choice == 2) {
        launcherPut();
      }
    } else {
      attackLoop =0;
      miniLoop = 0;
      shottyround = 0;
      launcherLoop=0;
      rocketX=width - 110;
      rocketY=455;
    } 


    drawBullets();
  }

  void shottyAttack() {
    if (shottyround%2 == 0 ) {  
      chooseShottyAttack();
    }

    firstSAttack = false;

    if (choiceS == 0) {
      EaddBullet(shottyPosTop.x-500, shottyPosTop.y+15, shottyPosTop, shottyBspd, krakenBullets, 15);
      EaddBullet(shottyPosTop.x-500, shottyPosTop.y+45, shottyPosTop, shottyBspd, krakenBullets, 15);
      EaddBullet(shottyPosTop.x-500, shottyPosTop.y-15, shottyPosTop, shottyBspd, krakenBullets, 15);
      EaddBullet(shottyPosTop.x-500, shottyPosTop.y-45, shottyPosTop, shottyBspd, krakenBullets, 15);
      EaddBullet(shottyPosTop.x-500, shottyPosTop.y-75, shottyPosTop, shottyBspd, krakenBullets, 15);
      EaddBullet(shottyPosTop.x-500, shottyPosTop.y+75, shottyPosTop, shottyBspd, krakenBullets, 15); 
      shottyround++;
    } else if (choiceS == 1 ) {
      EaddBullet(shottyPosTop.x-500, shottyPos.y+15, shottyPos, shottyBspd, krakenBullets, 15);
      EaddBullet(shottyPosTop.x-500, shottyPos.y+45, shottyPos, shottyBspd, krakenBullets, 15);
      EaddBullet(shottyPosTop.x-500, shottyPos.y-15, shottyPos, shottyBspd, krakenBullets, 15);
      EaddBullet(shottyPosTop.x-500, shottyPos.y-45, shottyPos, shottyBspd, krakenBullets, 15);
      EaddBullet(shottyPosTop.x-500, shottyPos.y-75, shottyPos, shottyBspd, krakenBullets, 15);
      EaddBullet(shottyPosTop.x-500, shottyPos.y+75, shottyPos, shottyBspd, krakenBullets, 15);
      shottyround++;
    } else if (choiceS == 2 ) {
      EaddBullet(shottyPosTop.x-500, shottyPosBot.y+15, shottyPosBot, shottyBspd, krakenBullets, 15);
      EaddBullet(shottyPosTop.x-500, shottyPosBot.y+45, shottyPosBot, shottyBspd, krakenBullets, 15);
      EaddBullet(shottyPosTop.x-500, shottyPosBot.y-15, shottyPosBot, shottyBspd, krakenBullets, 15);
      EaddBullet(shottyPosTop.x-500, shottyPosBot.y-45, shottyPosBot, shottyBspd, krakenBullets, 15);
      EaddBullet(shottyPosTop.x-500, shottyPosBot.y-75, shottyPosBot, shottyBspd, krakenBullets, 15);
      EaddBullet(shottyPosTop.x-500, shottyPosBot.y+75, shottyPosBot, shottyBspd, krakenBullets, 15);
      shottyround++;
    }
  }

  void chooseShottyAttack() {

    if (firstSAttack) {
      choiceS = int( random(3));
      if (choiceS == 0) {
        lastChoiceS = 0;
      } else if (choiceS == 1) {
        lastChoiceS = 1;
      } else if (choiceS == 2) {
        lastChoiceS = 2;
      }
      firstSAttack = false;
    } else {//if last choice was 2 then next will be 0 or 1 
      choiceS = int( random(2));
      if (lastChoiceS == 0) {
        choiceS = choiceS+1;
      } else if (lastChoiceS == 1) {
        if (choiceS ==1)
          choiceS=choiceS+1;
      }
      lastChoiceS = choiceS;
    }
  }


  void miniAttack() {

    xrandom =(int) random(-300, 300);
    yrandom =(int) random(-300, 300);


    if (miniLoop == 0) {
      targetx = mouseX;
      targety = mouseY;
      miniLoop++;
    } else if (miniLoop <= 133 && miniLoop >=33) {
      if (frameCount%fsMini==0 ) { 
        EaddBullet(targetx + xrandom, targety + yrandom, miniPos, miniBspd, krakenBullets, 15);
      }
      miniLoop++;
    } else if (miniLoop > 133) {
      miniLoop =0;
    } else if (miniLoop<250)
      miniLoop++;
  }



  void launcherAttack() {
    if (launcherLoop < 100) {
      rocketX-=10;
      rocketY-=10;
      launcherLoop++;
      displayRocket();
    } else if (launcherLoop >= 100 && launcherLoop <= 400) {
      if (frameCount%fsLauncher==0 ) { 
        bulletAm = int( random(3, 6));
        for (int i = bulletAm; i>0; i--) {
          xrandom =(int) random(0, width/2);
          launcherPos.x = xrandom;
          launcherPos.y = 0;
          EaddBullet(xrandom, height, launcherPos, launcherBspd, krakenBullets, 15);
        }
      }
      launcherLoop++;
    } else {
      launcherLoop =0;
    }
  }


  void chooseAttack() {

    if (firstAttack) {
      choice = int( random(3));
      if (choice == 0) {
        lastChoice = 0;
      } else if (choice == 1) {
        lastChoice = 1;
      } else if (choice == 2) {
        lastChoice = 2;
      }
      firstAttack = false;
    } else {//if last choice was 2 then next will be 0 or 1 
      choice = int( random(2));
      if (lastChoice == 0) {
        choice = choice+1;
      } else if (lastChoice == 1) {
        if (choice ==1)
          choice=choice+1;
      }
      lastChoice = choice;
    }
  }

  void sgPull() {
    if (animatePull) {
      animationtimer++;
      if (animationtimer == 6)
      {
        animationPull++;
        animationtimer=0;
      }
      if (animationPull==sgPull.length-1)
      {
        animatePull = false;
        animationtimer=0;
      }
    }
    image (sgPull[animationPull], xPos, yPos);
  }
  void sgPut() {
    animationPull=0;
    if (animatePut) {
      animationtimer++;
      if (animationtimer == 6)
      {
        animationPut++;
        animationtimer=0;
      }
      if (animationPut==sgPut.length-1)
      {
        animatePut = false;
        animationtimer=0;
      }
    }
    image (sgPut[animationPut], xPos, yPos);
  }
  void miniPull() {
    if (animatePull) {
      animationtimer++;
      if (animationtimer == 6)
      {
        animationPull++;
        animationtimer=0;
      }
      if (animationPull==mgPull.length-1)
      {
        animatePull = false;
        animationtimer=0;
      }
    }
    image (mgPull[animationPull], xPos, yPos);
  }
  void miniPut() {
    animationPull=0;
    if (animatePut) {
      animationtimer++;
      if (animationtimer == 6)
      {
        animationPut++;
        animationtimer=0;
      }
      if (animationPut==mgPut.length-1)
      {
        animatePut = false;
        animationtimer=0;
      }
    }
    image (mgPut[animationPut], xPos, yPos);
  }
  void launcherPull() {
    if (animatePull) {
      animationtimer++;
      if (animationtimer == 6)
      {
        animationPull++;
        animationtimer=0;
      }
      if (animationPull==launcherPull.length-1)
      {
        animatePull = false;
        animationtimer=0;
      }
    } else 
    displayRocket();
    image (launcherPull[animationPull], xPos, yPos);
  }
  void launcherPut() {
    animationPull=0;
    if (animatePut) {
      animationtimer++;
      if (animationtimer == 6)
      {
        animationPut++;
        animationtimer=0;
      }
      if (animationPut==launcherPut.length-1)
      {
        animatePut = false;
        animationtimer=0;
      }
    }
    image (launcherPut[animationPut], xPos, yPos);
  }
  void displayRocket() {
    push();
    imageMode(CENTER);
    translate(rocketX, rocketY);
    image(rocket, 0, 0);
    pop();
  }

  void updatePos() {
    shottyPos.x = xPos-25;
    shottyPos.y = yPos+600;
    shottyPosTop.x = xPos+100;
    shottyPosTop.y = yPos+200;
    shottyPosBot.x = xPos+250;
    shottyPosBot.y = yPos+750;
    miniPos.x = xPos + 400;
    miniPos.y = yPos+650;
  }
  void drawBullets() {
    for (int i = krakenBullets.size(); i>=1; i--) {
      krakenBullets.get(i-1).run();
    }
  }

  void checkIfHit() {
    if (bullets.size()>0) {
      for (int i =1; i <= bullets.size(); i++ ) {

        if (bullets.get(i-1).pos.x >= xPos &&    
          bullets.get(i-1).pos.x <= xPos + 900 &&    
          bullets.get(i-1).pos.y  >= yPos &&    
          bullets.get(i-1).pos.y <= yPos + 800) {
          hp--;
          bullets.remove(i-1);
          Enemyhit1.play(0, 0.2);
        }
      }
    }
  }  



  void die() {
    push();
    imageMode(CENTER);
    translate(xPos+500, yPos+500);
    rotate(radians(rotator));
    image(krakenNoGun, 0, 0);
    pop();

    yPos+=2;
    if ((rotator < 40 && rotatorMod==2) || (rotatorMod == -2 && rotator > -40))
      rotator+=rotatorMod;
    else if (rotator == 40)
      rotatorMod *= -1;
    else if (rotator == -40)
      rotatorMod *= -1;
  }

  void fuBradley() {
    if (p.x-85+ p.W >= xPos &&
      p.x-85        <= xPos+1000 &&
      p.y+40 + p.H  >= yPos &&
      p.y+40        <= yPos+1000)
      if (!Sharkhit.isPlaying()) {
        p.hp--;
        Sharkhit.play(0);
      }
  }

  void fubence() {

    if (krakenBullets.size()>0) {
      for (int i =1; i <= krakenBullets.size(); i++ ) {
        if (krakenBullets.get(i-1).pos.x+ 25 >= p.x-85 &&    
          krakenBullets.get(i-1).pos.x <= p.x-85 + p.W &&    
          krakenBullets.get(i-1).pos.y + 25 >= p.y-40 &&    
          krakenBullets.get(i-1).pos.y <= p.y-40 + p.H) {
          p.hp--;
          krakenBullets.remove(i-1);
          Sharkhit.play(0);
        }
      }
    }
  }
}
