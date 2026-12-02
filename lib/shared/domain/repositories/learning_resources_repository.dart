abstract interface class LearningResourcesRepository {
  int get hearts;
  int get gems;
  void loseHeart();
  void refillHearts();
  bool purchaseHearts(int cost);
}
