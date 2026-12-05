class Soul {
  PVector position; // PVector variable for position of the player

  boolean left = false; // Booleans for moving the player being able to move in any direction, up down left or right.
  boolean right = false;
  boolean up = false;
  boolean down = false;
  int health = 4; 
  float iframes = 0; 
  PImage player;

  //Constructor for Soul Object
  Soul(PVector tempPos) {
    ellipseMode(CENTER);
    imageMode(CENTER);
    position = tempPos;
    player = loadImage("playerSoul.png");
    iframes = 1.0*frameRate;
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
    
   iframes = iframes + 1; 
    
  }



  void displaySoul() {
    image(player, position.x, position.y, 20, 20);
    move();
  }
  
  // Collision detection for the player object
  void hitDetect(PVector bulletPos) {
    float distance; // Function variable for distance
    
    distance = dist(position.x,position.y,bulletPos.x,bulletPos.y);
    
    if (distance < 70 && iframes > 1.0*frameRate) {
      iframes = 0;
      health = health - 1; 
      println(health); 
    }
   // println(distance+"             "+bulletPos+"                  "+position); 
  }
  
}
