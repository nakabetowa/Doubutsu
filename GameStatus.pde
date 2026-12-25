class GameStatus {
  int turn = 0;
  int win = -1;

  void checkWinner() {
    for (AbstractKoma k : komaList.komaArray) {
      if (!k.name.equals("lion")) {
        continue;
      }

      if (k.kStat.captured ||
          (k.team == 0 && k.x == board.bArea.posX + board.bArea.yoko - 1) ||
          (k.team == 1 && k.x == board.bArea.posX)) {

        win = k.team;
        break;
      }
    }
  }
}
