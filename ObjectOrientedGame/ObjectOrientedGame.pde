//Object Oriented Game Start



import processing.sound.*; // Sound library importation code
SoundFile file;

boolean startScreen = true; // Booleans for game state
boolean endScreen = false;
boolean firstPattern = false;
boolean secondPattern = false;
boolean gameOver = false;
int timer = 0; // Timer for gamestates
int bulletIndex = 0; // Bullet index to count how many bullets we've sent

PImage gameover; // Game Over
PImage backdrop; // Background for the fight


//ArrayLists for different sets of bullets, used W3 schools for help on arraylist syntax https://www.w3schools.com/java/java_arraylist.asp
ArrayList<Bullet> bullets = new ArrayList<Bullet>();
ArrayList<Bullet> bullets2 = new ArrayList<Bullet>();
ArrayList<Bullet> bullets3 = new ArrayList<Bullet>();
ArrayList<Bullet> bullets4 = new ArrayList<Bullet>();

Soul soul;

Knight knight;



void setup() {
  size(400, 400);
  firstBulletPattern(-100, -100, 120, 120, 4, 4, bullets); // Initial bullet positions
  firstBulletPattern(500, 500, -120, -120, 4, 4, bullets2);
  firstBulletPattern(500, -100, -120, 120, 4, 4, bullets3);
  firstBulletPattern(-100, 500, 120, -120, 4, 4, bullets4);
  ellipseMode(CENTER);
  imageMode(CENTER);
  gameover = loadImage("gameover.png");
  backdrop = loadImage("backgroundDepths.png");
  soul = new Soul(new PVector(200, 300));
  knight = new Knight(new PVector(200, 200));
  file = new SoundFile(this, "black knifeOST.mp3"); // Soundtrack for the fight!
}



void draw() {
  background(0);


  // Start screen gamestate
  if (startScreen == true) {
    firstPattern =! true;
    gameOver =! true;
    endScreen =! true;
    textSize(20);
    text("Survive the roaring knight! \n \n \n \n \n \n \n \n \n \n \n \n WASD To Move \n \n  Hit ENTER to start", 130, 50);
  }


  //First bullet pattern gamestate
  if (firstPattern == true) {
    displayBackDrop();
    bulletPattern();
    soul.displaySoul();
    fill(255, 0, 0);
    textSize(60);
    text(soul.health, 340, 50);
    timer = timer +1;
  }

  // Starting the music whenever the timer begins
  if (timer == 1) {
    file.cue(26.0);
    file.play();
  }

  // First knight sprite
  if (timer <370) {
    knight.knightFlourish();
  }


  //Second knight sprite mid charge
  if (timer > 370 && timer < 500) {
    knight.knightCharge();
  }


  // Third knight sprite for the second bullet pattern
  if (timer > 500 && timer < 829) {
    knight.knightRoar();
  }




  //These next two conditionals with the timers are for the second bullet pattern gamestate

  // Timer check to call second attack function and gamestate properties once.
  if (timer == 500) {
    bulletOutPattern();
    timer = timer+1;
    bulletIndex = 0;
  }

  //Timer check for repeating elements of second bullet pattern gamestate
  if (timer > 500) {
    //This if checks if the bullet is off the screen in the x or y, if either is true and moving in is false, move to the next bullet.
    if ((( bullets.get(bulletIndex).position.x >= 400 ||  bullets.get(bulletIndex).position.x <= 0) ||  (bullets.get(bulletIndex).position.y >=400 || bullets.get(bulletIndex).position.y <=0))
      && (bullets.get(bulletIndex).movingIn == false)) {

      // Check if the index has not passed the desired number of bullets
      if (bulletIndex < bullets.size()-1) {
        //If both conditions are met, increment index to move onto next bullet
        bulletIndex += 1;
      }
    }

    bullets.get(bulletIndex).movingIn = false;
    bullets2.get(bulletIndex).movingIn = false;
    bullets3.get(bulletIndex).movingIn = false;
    bullets4.get(bulletIndex).movingIn = false;
  }

  // Gamestate for triggering a game over
  if ((soul.health == 0 || soul.health == 5)) {
    gameOver = true;
    startScreen = false;
    endScreen = false;
    firstPattern = false;
    secondPattern = false;
    displayGameOver();
    file.stop();
    soul.health = 5;
  }

  //Setting gamestate to the end screen (victory!)
  if (timer == 833) {
    gameOver = false;
    startScreen = false;
    endScreen = true;
    firstPattern = false;
    secondPattern = false;
    file.stop();
    soul.health = 4;
    knight.knightDefeat();
  }


  // Check each arraylist of bullets position for hit detection
  soul.hitDetect(bullets.get(bulletIndex).position);
  soul.hitDetect(bullets2.get(bulletIndex).position);
  soul.hitDetect(bullets3.get(bulletIndex).position);
  soul.hitDetect(bullets4.get(bulletIndex).position);
}


// Function for first bullet pattern
void firstBulletPattern(int startPosX, int startPosY, int incrementX, int incrementY, int loopX, int loopY, ArrayList<Bullet> bulletList ) {



  // Change starting position and increment, number of width and height (forloop condition)
  // Lets us know how many bullets to spawn on our x
  for (int bPosY = 0; bPosY < loopY; bPosY = bPosY+1) {

    // Loop lets us know to only spawn 5 bullets on our y (vertical)
    for (int bPosX = 0; bPosX < loopX; bPosX = bPosX+1) {
      if (!(bPosX >= 1 && bPosX <=7 && bPosY >= 1 && bPosY <=5 )) {
        //This adds bullet in the array list with an incremented position
        bulletList.add(new Bullet(new PVector(startPosX+(incrementX*bPosX), startPosY+(incrementY*bPosY)),
          new PVector(0.00001, 0.00001)));
      }
    }
  }
}

void bulletOutPattern() {
  //Looping through arrays to move bullets out
  for (int b = 0; b < bullets.size()-1; b+=1) {
    bullets.get(b).velocity.x*=-1;
    bullets.get(b).velocity.y*=-1;
    bullets2.get(b).velocity.x*=-1;
    bullets2.get(b).velocity.y*=-1;
    bullets3.get(b).velocity.x*=-1;
    bullets3.get(b).velocity.y*=-1;
    bullets4.get(b).velocity.x*=-1;
    bullets4.get(b).velocity.y*=-1;
    bullets.get(b).movingIn = false;
    bullets2.get(b).movingIn = false;
    bullets3.get(b).movingIn = false;
    bullets4.get(b).movingIn = false;
  }
}








// Logic for the first bullet pattern
void bulletPattern() {

  bullets.get(bulletIndex).move();
  bullets2.get(bulletIndex).move();
  bullets3.get(bulletIndex).move();
  bullets4.get(bulletIndex).move();

  //Checking if bullets are inside the middle of the screen and movingIn is true
  if (( bullets.get(bulletIndex).position.x >= 195 &&  bullets.get(bulletIndex).position.x <= 205 &&  bullets.get(bulletIndex).position.y >=195 &&  bullets.get(bulletIndex).position.y <=205) &&
    (bullets.get(bulletIndex).movingIn == true)) {
    // Check if the index has not passed the desired number of bullets
    if (bulletIndex < bullets.size()-1) {
      //If both conditions are met, increment index to move onto next bullet
      bulletIndex += 1;
    }
  }
}


// Display functions for assets
void displayGameOver() {
  image(gameover, 200, 200, 400, 400);
}


void displayBackDrop() {
  image(backdrop, 200, 200, 400, 400);
}






void keyPressed() {

  // Conditionals to create movement with the soul (player) object

  if (key == 'W' || key == 'w') {
    soul.up = true;
  }


  if (key == 'S' || key == 's') {
    soul.down = true;
  }


  if (key == 'D' || key == 'd') {
    soul.right = true;
  }



  if (key == 'A' || key == 'a') {
    soul.left = true;
  }

  //Hitting enter starts the game by switching gamestate boolean toggles
  if ((keyCode == ENTER) && (startScreen == true)) {
    firstPattern = true;
    startScreen = false;
    gameOver = false;
    endScreen = false;
  }
  // Hitting enter on the final win screen restarts the game
  if ((keyCode == ENTER && endScreen == true)) {
    startScreen = false;
    firstPattern = true;
    gameOver = false;
    endScreen = false;
    //soul.health = soul.health -2;
    bulletIndex = 0;
    timer = 0;
    soul.health = 4;
    bullets.get(bulletIndex).movingIn = true;
  }

  //Hitting enter when the game ends by dying restarts the game
  if ((keyCode == ENTER && gameOver == true)) {
    firstPattern = true;
    startScreen = false;
    gameOver = false;
    endScreen = false;
    soul.health = soul.health -1;
    bulletIndex = 0;
    timer = 0;
  }

  //If player is on either end screens, hitting X will exit the program
  if ((key == 'X' || key == 'x') && gameOver == true || endScreen == true) {
    exit();
  }
}


//Movement with keyreleased to move the player
void keyReleased() {

  if (key == 'W' || key == 'w') {
    soul.up = false;
  }


  if (key == 'S' || key == 's') {
    soul.down = false;
  }


  if (key == 'D' || key == 'd') {
    soul.right = false;
  }


  if (key == 'A' || key == 'a') {
    soul.left = false;
  }
}
