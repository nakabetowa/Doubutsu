class KomaList {
 AbstractKoma[] komaArray = {
   new Hiyoko("hiyoko", 2, 1, 0, true),
   new Hiyoko("hiyoko", 3, 1, 1, true),
   new Zou("zou", 1, 0, 0, true),
   new Zou("zou", 4, 2, 1, true),
   new Kirin("kirin", 1, 2, 0, true),
   new Kirin("kirin", 4, 0, 1, true),
   new Lion("lion", 1, 1, 0, true),
   new Lion("lion", 4, 1, 1, true),
   new Niwatori("niwatori", 0, 0, 0, false),
   new Niwatori("niwatori", 5, 0, 1, false)
 };
 void draw() {
   for (AbstractKoma k : komaArray) {
     k.draw();
   }
 }
 AbstractKoma getSelectedKoma() {
   for (AbstractKoma k : komaArray) {
     if (k.kStat.selected) {
       return k;
     }
   }
   return null;
 }
 void select(int x, int y) {
   AbstractKoma k = getKomaFromPlaceByTeam(x, y, gs.turn);
   if (k != null) {
     k.kStat.selected = true;
   }
 }
 AbstractKoma getKomaFromPlaceByTeam(int x, int y, int team) {
   for (AbstractKoma k : komaArray) {
     if (k.x == x && k.y == y
&& k.team == team && k.kStat.active) {
       return k;
     }
   }
   return null;
 }
 AbstractKoma getKomaFromPlace(int x, int y) {
  for (AbstractKoma k : komaArray) {
    if (k.kStat.active && k.x == x && k.y == y) {
      return k;
    }
  }
  return null;
}
}
