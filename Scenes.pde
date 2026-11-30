boolean gameOver = false;
float resetC=0;

int animation;
int animationtimer;

void gameOver() {
  textFont(restart);
  textSize(100);
  fill(255);
  text("Press R to restart", 600, 550);

  if ( key == 'r' || key == 'R' && gameOver == true) {
    resetC++;
    if (resetC>=180)
    {
      gameOver = false;
      sharks.hp = 3;

      /////////////////////////////////////////

      wave1active = true;
      wave2active = false;
      wave3active = false;
      waveboss = false;

      ships2.clear();
      helicopters2.clear();
      powerups.clear();
      ships3.clear();
      helicopters3.clear(); 
      swordFishWave1.clear(); 
      pufferFishWave1.clear(); 
      gunnerFishWave1.clear();
      swordFishWave3.clear();
      pufferFishWave3.clear(); 
      gunnerFishWave3.clear();
      boss.clear();

      sharks.checkupgrade = false;
      bossintense = false;
      bossini     = false;
      minesact    = true;
      BossIntense.stop();
      BossLoop.stop();
      Boss.stop();
      Heli.stop(); 
      Theme.stop(); 
      Shipsound.stop(); 
      Shipbomb.stop(); 
      Explosion.stop(); 
      Sharkhit.stop(); 
      Enemyshot.stop(); 
      Sharkshot.stop(); 
      Enemyhit1.stop(); 
      Enemyhit2.stop(); 
      Sharkdeath.stop(); 
      Attackupgrade.stop();
      mines.destroyed = false;
      resetC = 0;
      key = ' ';
    }

    background(0);

    animationtimer++;
    if (animationtimer == 5)
    {
      animation++;
      animationtimer=0;
    }

    if (animation==loading.length)
    {
      animation=0;
    }

    image (loading[int(animation)], 0, 0);
  }
}
