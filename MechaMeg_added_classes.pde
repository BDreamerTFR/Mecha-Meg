import processing.sound.*;

SoundFile Theme, Boss, BossLoop, BossIntense, HPPickup, Heli, Shipsound, Shipbomb, Explosion, Sharkhit, Enemyshot, Sharkshot, Enemyhit1, Enemyhit2, Sharkdeath, Attackupgrade;


PImage [] shark= new PImage [9], chest = new PImage[34], Ocean = new PImage [6], gunnerPic= new PImage [3], sFish = new PImage[3], puffer = new PImage [4], mine= new PImage[9], 
  helicopter = new PImage [5], mountains = new PImage [6], bFlare = new PImage[2], deathanimation1 = new PImage[9], deathanimation2 = new PImage[9], deathanimation3 = new PImage[9], explosion = new PImage[9], 
  sgPull =new PImage[13], sgPut = new PImage[13], launcherPull = new PImage[7], launcherPut = new PImage[4], mgPull = new PImage[7], mgPut = new PImage[7], loading = new PImage[37];

PImage  ship, gun, seaweed, sand, boat, coral, coral2, airplane, ruins, krakenShotty, krakenMini, krakenLauncher, rocket, 
  heart, eBullet, sBullet, sFishHurt, pufferhit, gunnerPicHit, powerup, BOMB, krakenNoGun;

PFont restart;

Background background         = new Background();
Mine mines                    = new Mine();
Shark sharks                  = new Shark ();

boolean mouseRel = false;
boolean resizedone = false;

boolean wave1active = false;
boolean wave2active = false;
boolean wave3active = false;
boolean waveboss    = true;

int wave1inactive;
int wave2inactive;
int wave3inactive;

ArrayList<powerup> powerups        = new ArrayList();
ArrayList<hppickup> hppickups       = new ArrayList();
ArrayList<Ship> ships2              = new ArrayList();
ArrayList<Helicopter> helicopters2  = new ArrayList();
ArrayList<Ship> ships3              = new ArrayList();
ArrayList<Helicopter> helicopters3  = new ArrayList();
ArrayList<swordFish>swordFishWave1 = new ArrayList();
ArrayList<pufferFish>pufferFishWave1 = new ArrayList();
ArrayList<gunnerFish>gunnerFishWave1 = new ArrayList();
ArrayList<swordFish>swordFishWave3 = new ArrayList();
ArrayList<pufferFish>pufferFishWave3 = new ArrayList();
ArrayList<gunnerFish>gunnerFishWave3 = new ArrayList();
ArrayList <Kraken> boss              = new ArrayList();


//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
void setup ()
{

  int resolution = 1000;
  float[] sinewave = new float[resolution];
  for (int i = 0; i < resolution; i++) {
    sinewave[i] = sin(TWO_PI*i/resolution);
  }


  frameRate(60);
  noCursor();
  fullScreen(FX2D);



  for (int i =1; i<=4; i++)
  {
    helicopter[i]  = loadImage ("helicopter"+ i +".png");
    helicopter[i].resize(200, 100);
  }

  for (int i =1; i <=8; i++)
  {
    explosion[i]  = loadImage ("ExplosionA/Explosion"+ i +".png");
    explosion[i].resize(198, 144);
  }

  for (int i =1; i <=8; i++)
  {
    mine[i]  = loadImage ("MineAnimation/Mine"+ i +".png");
    mine[i].resize(100, 500);
  }

  for (int i =1; i <=8; i++)
  {
    deathanimation1[i]  = loadImage ("Enemydeaths/EnemieDeath"+ i +".png");
    deathanimation1[i].resize(132, 96);
  }

  for (int i =1; i<=8; i++)
  {
    deathanimation2[i]  = loadImage ("Enemydeaths/EnemieDeath"+ i +".1.png");
    deathanimation2[i].resize(132, 96);
  }

  for (int i =1; i<=8; i++)
  {
    deathanimation3[i]  = loadImage ("Enemydeaths/EnemieDeath"+ i +".2.png");
    deathanimation3[i].resize(132, 96);
  }

  for (int i =1; i <= 8; i++)
  {
    shark[i] = loadImage("Mechmeg"+i+".png");
    shark[i].resize(200, 200);
  }
  for (int i=1; i<=33; i++)
  {
    chest[i] = loadImage("ChestAnimation/Chest"+i+".png");
  }

  for (int i =0; i<=36; i++)
  {
    loading[i]  = loadImage ("loading/Loading"+ i +".png");
    loading[i].resize(width, height);
  }

  for (int i =1; i <= 5; i++)
  {
    Ocean[i] = loadImage ("Background/waterfront"+i+".png");
    Ocean[i].resize (width, height);
  }

  for (int i = 1; i<=5; i++)
  {
    mountains[i] = loadImage("Background/mountains"+i+".png");
    mountains[i].resize (width, height+27);
  }
  for (int i = 1; i<=2; i++)
  {
    gunnerPic [i]    = loadImage("tuna"+i+".png");
    gunnerPic [i].resize(200, 200);
  }
  for (int i = 1; i<=2; i++)
  {
    sFish [i]        = loadImage("swordfish"+i+".png");
    sFish [i].resize(200, 200);
  }

  for (int i = 1; i<=3; i++)
  {
    puffer [i]       = loadImage("puffer"+i+".png");
    puffer [i].resize(200, 200);
  }

  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  int k = 12;
  int j = 6;
  int l = 3;
  for (int i =0; i<13; i++)
  {

    sgPull[i]  = loadImage ("sg"+ i +".png");
    sgPull[i].resize(1000, 1000);

    sgPut[i]  = loadImage ("sg"+ k +".png");
    sgPut[i].resize(1000, 1000);
    k--;
  }

  for (int i =0; i<7; i++)
  {

    mgPull[i]  = loadImage ("miniGun"+ i +".png");
    mgPull[i].resize(1000, 1000);

    mgPut[i]  = loadImage ("miniGun"+ j +".png");
    mgPut[i].resize(1000, 1000);
    j--;
  }

  for (int i =0; i<7; i++)
  {

    launcherPull[i]  = loadImage ("launcher"+ i +".png");
    launcherPull[i].resize(1000, 1000);

    if (l>=0) {
      launcherPut[i]  = loadImage ("launcher"+ l +".png");
      launcherPut[i].resize(1000, 1000);
      l--;
    }
  }

  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  ship           = loadImage ("Ship.png");
  heart          = loadImage ("Heart.png");
  gun            = loadImage ("Gun.png");
  sand           = loadImage("Background/ground3purple.png");
  seaweed        = loadImage ("Background/seaweedp.png");
  boat           = loadImage("Background/boat purple.png");
  coral          = loadImage("Background/coral1.png");
  coral2         = loadImage("Background/coral2.png");
  airplane       = loadImage ("Background/airplane purple.png");
  ruins          = loadImage ("Background/ruins.png");
  gunnerPicHit   = loadImage("tunaHit.png");
  sBullet        = loadImage("bulletShark.png");
  eBullet        = loadImage("bulletEnemyR.png");
  sFishHurt      = loadImage("swordfishHit.png");
  bFlare[0]      = loadImage("bflare2.png");
  bFlare[1]      = loadImage("bflare1.png");    
  pufferhit      = loadImage("pufferhit.png");  
  powerup        = loadImage ("powerup.png");
  BOMB           = loadImage ("BOMB.png");
  krakenShotty   = loadImage ("krakenShotty.png");
  krakenMini     = loadImage ("krakenMini.png");
  krakenLauncher = loadImage ("krakenLauncher.png");
  rocket         = loadImage ("rocket.png");
  krakenNoGun    = loadImage ("noGun.png");

  restart        = loadFont("Power_Green-100.vlw");

  HPPickup      = new SoundFile (this, "Sounds/HealthUp.wav", false);
  Attackupgrade = new SoundFile (this, "Sounds/Attack_upgrade.wav", false);
  Enemyhit1     = new SoundFile (this, "Sounds/Enemy_hit_1.wav", false);
  Enemyhit2     = new SoundFile (this, "Sounds/Enemy_hit_2.wav", false);
  Sharkshot     = new SoundFile (this, "Sounds/Shark_shot.wav", false);
  Sharkdeath    = new SoundFile (this, "Sounds/Shark_death.wav", false);
  Heli          = new SoundFile (this, "Sounds/Helisound_8bit.wav", false);
  Shipsound     = new SoundFile (this, "Sounds/Ship.wav", false);
  Shipbomb      = new SoundFile (this, "Sounds/Shipbomb.wav", false);
  Explosion     = new SoundFile (this, "Sounds/Explosion.wav", false);
  Sharkhit      = new SoundFile (this, "Sounds/Shark_hit.wav", false);
  Enemyshot     = new SoundFile (this, "Sounds/Gunshot.wav", false);

  Theme         = new SoundFile (this, "Sounds/theme.wav", false);
  Boss          = new SoundFile (this, "Sounds/Boss.wav", false);
  BossLoop      = new SoundFile (this, "Sounds/BossLoop.wav", false);
  BossIntense   = new SoundFile (this, "Sounds/BossIntense.wav", false);



  sand.resize (width, height);
  seaweed.resize (400, 700);
  boat.resize (250, 150);
  ship.resize (300, 150);
  coral.resize(550, 300);
  coral2.resize(450, 200);
  airplane.resize(460, 380);
  ruins.resize(400, 320);
  heart.resize(50, 50);
  gun.resize(50, 25);
  bFlare[0].resize(50, 50);
  bFlare[1].resize(50, 50);
  gun.resize(50, 25);
  gunnerPicHit.resize(200, 200);
  sBullet.resize(51, 9);
  eBullet.resize(25, 25);
  pufferhit.resize(200, 200);
  sFishHurt.resize(200, 200);
  powerup.resize(50, 50);
  BOMB.resize(50, 42);
  krakenShotty.resize(1000, 1000);
  krakenMini.resize(1000, 1000);
  krakenLauncher.resize(1000, 1000);
  rocket.resize(200, 200);

  sharks.y      = height/2;
  mines.x = random (width*1.5, width*2);
  mines.y = random(150, 500);
  background.x2 = width;
  background.x4 = width;
  background.x6 = width;
  background.x8 = width;
  background.x10 = width;
  background.sandX2 = width;
  background.mountainsX2=width;
  background.mountainsX3=width*2;
  background.mountainsX4=width*3;
  background.mountainsX5=width*4;

  background.boatX = random(width + boat.width, width + boat.width * 1.5);
  background.boatY = random(height-255, height-boat.height);
  background.coralX = random(width + coral.width*0.5, width + coral.width);
  background.coralY = random(height-330, height-coral.height);
  background.coral2X = random(width+coral.width*1.5, width+coral.width*2);
  background.coral2Y = random(height-330, height-coral2.height);
  background.airplaneX = random(width+airplane.width*4, width+airplane.width*4.5);
  background.airplaneY = random(height-330, height-airplane.height);
  background.ruinsX = random(width);
  background.chestX = random(width+chest[1].width, width*2);
  background.chestY = random(200, 275);
}

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
void draw() {

  println( bossintense);

  //mov.play();
  //image(mov,0,0,width,height);

  if ( gameOver == true ) {   
    gameOver();
  }

  if (gameOver == false) {
    waveDraw();


    if (minesact == false &&  !Boss.isPlaying() && !BossLoop.isPlaying()) {
      bossini = true;
    }

    if (bossintense == true) {
      Boss.stop();
      BossLoop.stop();
      bossini = false;
    }


    if ( bossintense == true && !BossIntense.isPlaying() ) { 
      BossIntense.play(0, 1);
    } else if (bossini == true && !BossLoop.isPlaying()) {
      BossLoop.play(0, 1);
      bossini = false;
    }

    background.display();

    if (minesact == true ) {
      mines.display();
    }

    sharks.display();
    FPS();

    ////////////////////////////////////////////////////////////////////////////////////////////////////////

    for ( int i = powerups.size()-1; i >=0; i--) 
    {
      powerups.get(i).display(); 
      powerups.get(i).update();
      powerups.get(i).collision();
    }

    for ( int i = hppickups.size()-1; i >=0; i--) 
    {
      hppickups.get(i).display(); 
      hppickups.get(i).update();
      hppickups.get(i).collision();
    }

    ////////////////////////////////////////////////////////////////////////////////////////////////////////

    for (int i = boss.size()-1; i >=0; i--) {
      boss.get(i).display();
    }

    /////////////////////////////////////////////////////////////////////////////////////////////////////////

    for (int i = helicopters2.size()-1; i >=0; i--)
    {
      helicopters2.get(i).sound();
      if (helicopters2.get(i).x + helicopter[1].width+200 < 0)
      {
        wave2inactive++;
        helicopters2.remove(i);
      }
    }

    for (int i = helicopters3.size()-1; i >=0; i--)
    {
      helicopters3.get(i).sound();
      if (helicopters3.get(i).x + helicopter[1].width+200 < 0)
      {
        wave3inactive++;
        helicopters3.remove(i);
      }
    }

    ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

    for (int i = ships2.size()-1; i >=0; i--)
    {
      ships2.get(i).spawnpoint();
      if (ships2.get(i).x + ship.width+3 < 0)
      {
        ships2.remove(i);
        wave2inactive++;
      }
    }

    for (int i = ships3.size()-1; i >=0; i--)
    {
      ships3.get(i).spawnpoint();
      if (ships3.get(i).x + ship.width+3 < 0)
      {
        ships3.remove(i);
        wave3inactive++;
      }
    }

    ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

    for (int g = gunnerFishWave1.size(); g > 0; g--) {
      gunnerFishWave1.get(g-1).attack();
      if (gunnerFishWave1.get(g-1).isDead() && !gunnerFishWave1.get(g-1).handled) {
        wave1inactive++;
        gunnerFishWave1.get(g-1).handled = true;
      }
    }
    for (int p = pufferFishWave1.size(); p > 0; p--) {
      pufferFishWave1.get(p-1).attack();
      if (pufferFishWave1.get(p-1).isDead() && !pufferFishWave1.get(p-1).handled) {
        wave1inactive++;
        pufferFishWave1.get(p-1).handled = true;
      }
    }
    for (int s = swordFishWave1.size(); s > 0; s--) {
      swordFishWave1.get(s-1).attack();
      if (swordFishWave1.get(s-1).isDead() && !swordFishWave1.get(s-1).handled) {
        wave1inactive++;
        swordFishWave1.get(s-1).handled=true;
      }
    }

    ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

    for (int g = gunnerFishWave3.size(); g > 0; g--) {
      gunnerFishWave3.get(g-1).attack();
      if (gunnerFishWave3.get(g-1).isDead() && !gunnerFishWave3.get(g-1).handled) {
        wave3inactive++;
        gunnerFishWave3.get(g-1).handled = true;
      }
    }
    for (int p = pufferFishWave3.size(); p > 0; p--) {
      pufferFishWave3.get(p-1).attack();
      if (pufferFishWave3.get(p-1).isDead() && !pufferFishWave3.get(p-1).handled) {
        wave3inactive++;
        pufferFishWave3.get(p-1).handled = true;
      }
    }
    for (int s = swordFishWave3.size(); s > 0; s--) {
      swordFishWave3.get(s-1).attack();
      if (swordFishWave3.get(s-1).isDead() && !swordFishWave3.get(s-1).handled) {
        wave3inactive++;
        swordFishWave3.get(s-1).handled=true;
      }
    }

    ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

    if ( wave1inactive == 47 && wave1active == false) {
      wave1inactive = 0;
      wave1active = false;
      wave2active = true;
      wave3active = false;
      waveboss=false;
    }

    if ( wave2inactive == 9 && wave1active == false) {
      wave2inactive = 0;
      wave1active = false;
      wave2active = false;
      wave3active = true;
      waveboss=false;
    }

    if ( wave3inactive == 42 && wave1active == false) {
      wave3inactive = 0;
      wave1active = false;
      wave2active = false;
      wave3active = false;
      waveboss=true;
      Boss.play(0, 0.5);
    }

    resizedone = true;
  }
}
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
void mousePressed() {

  if (mouseButton == LEFT) {
    mouseRel = true;
  }
}

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
void mouseReleased() {

  if (mouseButton == LEFT) {
    mouseRel = false;
  }
}
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
void keyPressed() {
}
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
