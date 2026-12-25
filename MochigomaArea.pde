class MochigomaArea extends AbstractArea {
  MochigomaArea(int posX, int posY, int yoko, int tate) {
    super(posX, posY, yoko, tate);
  }
  void draw() {
    for (int i=posX; i<posX+yoko; i++) {
      for (int j=posY; j<posY+tate; j++) {
        fill(#dddddd);
        rect(i*SQUARESIZE, j*SQUARESIZE, SQUARESIZE, SQUARESIZE);
      }
    }
  }
  int getBlankYIndex() {
  for (int y = posY; y < posY + tate; y++) {
    if (komaList.getKomaFromPlace(posX, y) == null) {
      return y;
    }
  }
  return -1;
}
}
