void FPS() {
  if ( gameOver == false) {
    

    textFont(restart );
    textSize(20);
    fill(0);
    text(int(frameRate), 15, 80);
    text("FPS", 45, 80);
    
  }
}
