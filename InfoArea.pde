class InfoArea extends AbstractArea {
  InfoArea(int posX, int posY, int yoko, int tate) {
    super(posX, posY, yoko, tate);
  }
void draw() {
  fill(255);
  rect(posX * SQUARESIZE, posY * SQUARESIZE,
       yoko * SQUARESIZE, tate * SQUARESIZE);

  fill(0);
  textSize(20);

  float textY = (posY + 0.5) * SQUARESIZE;

  if (gs.win == 0) {
    text("Left win!!", (posX + 0.3) * SQUARESIZE, textY);
  } else if (gs.win == 1) {
    text("Right win!!", (posX + yoko - 1.3) * SQUARESIZE, textY);
  } else if (gs.turn == 0) {
    text("<- Left turn", (posX + 0.3) * SQUARESIZE, textY);
  } else {
    text("Right turn ->", (posX + yoko - 1.7) * SQUARESIZE, textY);
  }
}
}
