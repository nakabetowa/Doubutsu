abstract class AbstractKoma {
  String name;
  int x, y;
  int team;
  KomaStatus kStat;

  AbstractKoma(String name, int x, int y, int team, boolean active) {
    this.name = name;
    this.x = x;
    this.y = y;
    this.team = team;
    this.kStat = new KomaStatus(active);
  }

  // コマの描画
  void draw() {
    if (!kStat.active) {
      return;
    }

    String komaImage = name + (team == 0 ? "A.png" : "B.png");
    PImage img = loadImage(komaImage);

    image(img, x * SQUARESIZE + 2,
               y * SQUARESIZE + 2,
               SQUARESIZE - 4,
               SQUARESIZE - 4);

    if (kStat.selected) {
      drawSelected();
    }
  }

  // 選択中のコマを赤く表示
  void drawSelected() {
    fill(255, 0, 0, SQUARESIZE);
    rect(x * SQUARESIZE, y * SQUARESIZE,
         SQUARESIZE, SQUARESIZE);
  }

  // コマの移動
  void move(int toX, int toY) {
    AbstractKoma target = komaList.getKomaFromPlace(toX, toY);

    if (target == null) {
      updatePos(toX, toY);
    } else if (target.team != gs.turn) {
      moveAndCapture(target, toX, toY);
    }
  }

  // 座標の更新とターンの切り替え
  void updatePos(int toX, int toY) {
    x = toX;
    y = toY;
    kStat.captured = false;
    gs.turn = (gs.turn + 1) % 2;
  }

  // 敵のコマを取得
  void moveAndCapture(AbstractKoma enemy, int toX, int toY) {
    updatePos(toX, toY);

    if (enemy != null) {
      enemy.captured();
    }
  }

  // 取られたコマを持ち駒エリアに移動
  void captured() {
    kStat.captured = true;
    team = (team + 1) % 2;
    y = board.mArea[team].getBlankYIndex();
    x = board.mArea[team].posX;
  }
}
