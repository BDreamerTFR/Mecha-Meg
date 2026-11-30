boolean bossini = false;


void waveDraw() {

  if ( wave1active == true ) {

    // Wave 1  //

    Theme.loop(0, 0.5);


    swordFishWave1.add(new swordFish(width * 2, 400, sharks));
    swordFishWave1.add(new swordFish(width * 2, 800, sharks));
    swordFishWave1.add(new swordFish(width * 2 + 600, 600, sharks));
    swordFishWave1.add(new swordFish(width * 2 + 1200, 400, sharks));  
    swordFishWave1.add(new swordFish(width * 2 + 1200, 600, sharks));  
    swordFishWave1.add(new swordFish(width * 2 + 1200, 800, sharks));

    swordFishWave1.add(new swordFish(width * 3, 400, sharks));
    swordFishWave1.add(new swordFish(width * 3, 800, sharks));
    swordFishWave1.add(new swordFish(width * 3 + 600, 600, sharks));
    swordFishWave1.add(new swordFish(width * 3 + 1200, 400, sharks));  
    swordFishWave1.add(new swordFish(width * 3 + 1200, 600, sharks));  
    swordFishWave1.add(new swordFish(width * 3 + 1200, 800, sharks));

    gunnerFishWave1.add(new gunnerFish(4 * width + 1200, 400, 1500, sharks));
    gunnerFishWave1.add(new gunnerFish(4 * width + 1200, 600, 1500, sharks));
    gunnerFishWave1.add(new gunnerFish(4 * width + 1200, 800, 1500, sharks)); 

    gunnerFishWave1.add(new gunnerFish(5 * width + 600, 300, 1500, sharks));
    gunnerFishWave1.add(new gunnerFish(5 * width + 600, 500, 1500, sharks));
    gunnerFishWave1.add(new gunnerFish(5 * width + 600, 700, 1500, sharks)); 

    swordFishWave1.add(new swordFish(5 * width + 1800, 400, sharks));  
    swordFishWave1.add(new swordFish(5 * width + 1800, 600, sharks));  
    swordFishWave1.add(new swordFish(5 * width + 1800, 800, sharks));

    pufferFishWave1.add(new pufferFish(6 * width + 1200, 401, 400, 800, sharks));
    pufferFishWave1.add(new pufferFish(6 * width + 1800, 600, 400, 800, sharks));
    pufferFishWave1.add(new pufferFish(7 * width + 600, 799, 400, 800, sharks));

    pufferFishWave1.add(new pufferFish(8 * width + 200, 401, 400, 800, sharks));
    pufferFishWave1.add(new pufferFish(8 * width + 400, 600, 400, 800, sharks));
    pufferFishWave1.add(new pufferFish(8 * width + 600, 799, 400, 800, sharks));

    pufferFishWave1.add(new pufferFish(8 * width + 1200, 401, 400, 800, sharks));
    pufferFishWave1.add(new pufferFish(8 * width + 1400, 600, 400, 800, sharks));
    pufferFishWave1.add(new pufferFish(8 * width + 1600, 799, 400, 800, sharks));

    swordFishWave1.add(new swordFish(9 * width + 600, 400, sharks));
    swordFishWave1.add(new swordFish(9 * width + 600, 800, sharks));
    swordFishWave1.add(new swordFish(9 * width + 600, 600, sharks));

    gunnerFishWave1.add(new gunnerFish(9 * width + 1200, 300, 1500, sharks));
    gunnerFishWave1.add(new gunnerFish(9 * width + 1200, 500, 1500, sharks));
    gunnerFishWave1.add(new gunnerFish(9 * width + 1200, 700, 1500, sharks)); 

    swordFishWave1.add(new swordFish(10 * width + 600, 400, sharks));
    swordFishWave1.add(new swordFish(10 * width + 600, 800, sharks));
    swordFishWave1.add(new swordFish(10 * width + 600, 600, sharks));

    pufferFishWave1.add(new pufferFish(11 * width + 600, 401, 400, 800, sharks));
    pufferFishWave1.add(new pufferFish(11 * width + 700, 600, 400, 800, sharks));
    pufferFishWave1.add(new pufferFish(11 * width + 800, 799, 400, 800, sharks));

    gunnerFishWave1.add(new gunnerFish(10 * width + 1200, 300, 1500, sharks));
    gunnerFishWave1.add(new gunnerFish(10 * width + 1200, 400, 1500, sharks));
    gunnerFishWave1.add(new gunnerFish(10 * width + 1200, 500, 1500, sharks));
    gunnerFishWave1.add(new gunnerFish(10 * width + 1200, 600, 1500, sharks));
    gunnerFishWave1.add(new gunnerFish(10 * width + 1200, 700, 1500, sharks));

    wave1active = false;
  }
  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  // Wave 2 //
  if (  wave2active == true) {

    if (!Theme.isPlaying()) {
      Theme.loop(0, 0.5);
    }
    hppickups.add(new hppickup(width, 750, sharks));

    helicopters2.add(new Helicopter(width + 600, 25, sharks));
    helicopters2.add(new Helicopter(width + 1420, 25, sharks));

    ships2.add(new Ship(width * 2 + 600, sharks));
    helicopters2.add(new Helicopter(width * 2 + 1160, 25, sharks));
    ships2.add(new Ship(width * 2 + 1570, sharks));


    helicopters2.add(new Helicopter(width * 3 + 600, 25, sharks));
    ships2.add(new Ship(width * 3 + 1010, sharks));
    helicopters2.add(new Helicopter(width * 3 + 1570, 25, sharks));
    ships2.add(new Ship(width * 4 + 150, sharks));

    wave2active = false;
  }

  if (  wave3active == true) {

    if (!Theme.isPlaying()) {
      Theme.loop(0, 0.5);
    }

    hppickups.add(new hppickup(width, 550, sharks));

    powerups.add(new powerup(width, 750, sharks));

    swordFishWave3.add(new swordFish(2 * width + 600, 400, sharks));  
    swordFishWave3.add(new swordFish(2 * width + 600, 600, sharks));  
    swordFishWave3.add(new swordFish(2 * width + 600, 800, sharks));

    swordFishWave3.add(new swordFish(2 * width + 1200, 400, sharks));  
    swordFishWave3.add(new swordFish(2 * width + 1200, 600, sharks));  
    swordFishWave3.add(new swordFish(2 * width + 1200, 800, sharks));

    gunnerFishWave3.add(new gunnerFish(3 * width, 400, 1500, sharks));
    gunnerFishWave3.add(new gunnerFish(3 * width, 600, 1500, sharks));
    gunnerFishWave3.add(new gunnerFish(3 * width, 800, 1500, sharks));

    swordFishWave3.add(new swordFish(3 * width + 600, 400, sharks));  
    swordFishWave3.add(new swordFish(3 * width + 600, 600, sharks));  
    swordFishWave3.add(new swordFish(3 * width + 600, 800, sharks));

    gunnerFishWave3.add(new gunnerFish(3 * width + 1200, 300, 1500, sharks));
    gunnerFishWave3.add(new gunnerFish(3 * width + 1200, 500, 1500, sharks));
    gunnerFishWave3.add(new gunnerFish(3 * width + 1200, 700, 1500, sharks));

    swordFishWave3.add(new swordFish(3 * width + 1800, 400, sharks));  
    swordFishWave3.add(new swordFish(3 * width + 1800, 600, sharks));  
    swordFishWave3.add(new swordFish(3 * width + 1800, 800, sharks));

    pufferFishWave3.add(new pufferFish(4 * width + 600, 401, 400, 800, sharks));
    pufferFishWave3.add(new pufferFish(4 * width + 900, 600, 400, 800, sharks));
    pufferFishWave3.add(new pufferFish(4 * width + 1200, 799, 400, 800, sharks));

    helicopters3.add(new Helicopter(5000, 25, sharks));
    ships3.add(new Ship(5000 + 485, sharks));
    helicopters3.add(new Helicopter(5000 + 970, 25, sharks));

    swordFishWave3.add(new swordFish(5 * width + 600, 400, sharks));  
    swordFishWave3.add(new swordFish(5 * width + 600, 600, sharks));  
    swordFishWave3.add(new swordFish(5 * width + 600, 800, sharks));

    swordFishWave3.add(new swordFish(5 * width + 1200, 400, sharks));  
    swordFishWave3.add(new swordFish(5 * width + 1200, 600, sharks));  
    swordFishWave3.add(new swordFish(5 * width + 1200, 800, sharks));

    gunnerFishWave3.add(new gunnerFish(5 * width + 1800, 300, 1500, sharks));
    gunnerFishWave3.add(new gunnerFish(5 * width + 1800, 500, 1500, sharks));
    gunnerFishWave3.add(new gunnerFish(5 * width + 1800, 700, 1500, sharks));

    pufferFishWave3.add(new pufferFish(6 * width + 600, 401, 400, 800, sharks));
    pufferFishWave3.add(new pufferFish(6 * width + 900, 600, 400, 800, sharks));
    pufferFishWave3.add(new pufferFish(6 * width + 1200, 799, 400, 800, sharks));

    swordFishWave3.add(new swordFish(6 * width + 1800, 400, sharks));  
    swordFishWave3.add(new swordFish(6 * width + 1800, 600, sharks));  
    swordFishWave3.add(new swordFish(6 * width + 1800, 800, sharks));

    gunnerFishWave3.add(new gunnerFish(7 * width + 600, 300, 1500, sharks));
    gunnerFishWave3.add(new gunnerFish(7 * width + 600, 500, 1500, sharks));
    gunnerFishWave3.add(new gunnerFish(7 * width + 600, 700, 1500, sharks));

    wave3active = false;
  }

  if ( waveboss == true) {

    hppickups.add(new hppickup(width, 550, sharks));
    powerups.add(new powerup(width, 650, sharks));
    hppickups.add(new hppickup(width, 750, sharks));

    Theme.stop();
    Boss.play(0, 1);
    minesact = false;
    boss.add(new Kraken( 2 * width + 960, sharks));

    waveboss = false;
  }
}

//swordFishWave1.add(new swordFish(width, 600, sharks));
//pufferFishWave1.add(new pufferFish(width, 401, 400, 800, sharks));
//gunnerFishWave1.add(new gunnerFish(width, 700, 1500, sharks));
//helicopters.add(new Helicopter(width, 25, sharks));
//ships.add(new Ship(width, sharks));
//powerups.add(new powerup(width, 750, sharks));
