class Soul {
  PVector position; // PVector variable for position of the player

  boolean left = false; // Booleans for moving the player being able to move in any direction, up down left or right.
  boolean right = false;
  boolean up = false;
  boolean down = false;


  int health = 4; // Health counter

  float iframes = 0; // Iframe counter

  PImage player; // Image for soul

  //Constructor for Soul Object
  Soul(PVector tempPos) {
    ellipseMode(CENTER);
    imageMode(CENTER);
    position = tempPos;
    player = loadImage("playerSoul.png");
    iframes = 1.0*frameRate; // Amount of iframes (1 second)
  }

  // Movement for the player
  void move() {

    if (up == true) {
      position.y  = position.y - 4;
    }


    if (down == true) {
      position.y  = position.y + 4;
    }

    if (left == true) {
      position.x  = position.x - 4;
    }


    if (right == true) {
      position.x  = position.x + 4;
    }

    iframes = iframes + 1; // Increment iframes to make it a counter
  }


  // Display function for the soul sprite
  void displaySoul() {
    image(player, position.x, position.y, 20, 20);
    move();
  }

  // Collision detection for the player soul
  void hitDetect(PVector bulletPos) {
    float distance; // Function variable for distance

    // Compares distance from soul position coords to bullet position coords
    distance = dist(position.x, position.y, bulletPos.x, bulletPos.y);

    // What happens when we collide, subtract 1 from HP and reset iframes
    if (distance < 40 && iframes > 1.0*frameRate) {
      iframes = 0;
      health = health - 1;
    }
  }
}
