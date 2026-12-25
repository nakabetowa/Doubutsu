
GameStatus gs;
final int SQUARESIZE = 100;
Board board;
KomaList komaList;

void setup() {
  gs = new GameStatus();
  surface.setSize(6*SQUARESIZE, 4*SQUARESIZE);
  board = new Board();
  komaList = new KomaList();
}

void draw() {
  board.draw();
  komaList.draw();
  gs.checkWinner();
}
void mouseReleased() {
  int x = mouseX / SQUARESIZE;
  int y = mouseY / SQUARESIZE;
  board.select(x,y);
}
