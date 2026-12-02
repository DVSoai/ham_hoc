abstract interface class LearningResourcesRepository {
  void awardLessonXp(int xp);
  int get hearts;
  int get gems;
  void loseHeart();
  void refillHearts();
  bool purchaseHearts(int cost);
}
