class Knight {

  PVector knightPosition; // Knight position
  PImage knight1; // First knight sprite (flourish)
  PImage knight2; // Knight charging sprite
  PImage knight3; // Knight roaring sprite
  PImage knight4; // Knight defeated sprite
  Knight(PVector knightPos) {
    knight1 = loadImage("roaringKnight.png");
    knight2 = loadImage("knightCharge.png");
    knight3 = loadImage("knightRoar.png");
    knight4 = loadImage("knightDefeated.png");
    knightPosition = knightPos;
    ellipseMode(CENTER);
    imageMode(CENTER);
  }






  void knightFlourish() { // Display of the knight's first sprite (flourish)

    fill(255);
    ellipse(200, 170, 20, 20); // Helmet White
    ellipse(146, 220, 12, 12); // Left Hand
    ellipse(251, 220, 12, 12); // Right Hand
    image(knight1, knightPosition.x, knightPosition.y, 130, 150);
  }

  // Sprite for the knight's charging sprite
  void knightCharge() {
    image(knight2, knightPosition.x, knightPosition.y, 130, 150);
  }

  //Sprite for the knight's second phase (roaring)
  void knightRoar() {
    image(knight3, knightPosition.x, knightPosition.y, 130, 150);
  }
  // Sprite for the defeat screen
  void knightDefeat() {
    image(knight4, 200, 200, 400, 400);
  }
}
