//Object Oriented Game Start

import processing.sound.*; // Sound library importation code
SoundFile file;

boolean startScreen = true; // Booleans for game state
boolean endScreen = false;
boolean playing = false;
boolean gameOver = false;



ArrayList<Bullet> bullets = new ArrayList<Bullet>();


Soul soul; //

Knight knight;

Bullet bullet;

void setup() {
  size(400, 400);
  bulletInSpiral(); 
  ellipseMode(CENTER);
  soul = new Soul(new PVector(200, 300));
  knight = new Knight(new PVector(200, 200));
  bullet = new Bullet(new PVector(-220, -220), new PVector(0.1, 0.1)); //-220,-220 Top Left, Top Right, 220, -200, 440 total distance   +88 is increment
  //file = new SoundFile(this,"black knife.mp3");
  //file.play();
}



void draw() {
  background(39, 39, 39);
  bullet.move();
  knight.displayKnight();
  soul.displaySoul();

// println(bullet.position);

  if (startScreen == true) {
    playing =! true;
    gameOver =! true;
    endScreen =! true;
  }
  //Looping through array to draw and move bullets
  for(int i = 0; i < bullets.size(); i = i+1) {
   bullets.get(i).move();  
  }
  
  
}



// Function for first bullet pattern (inward spiral)
void bulletInSpiral() {
// Lets us know how many bullets to spawn on our x
  for (int bPosY = 0; bPosY < 7; bPosY = bPosY+1) {

// Loop lets us know to only spawn 5 bullets on our y (vertical) 
    for (int bPosX = 0; bPosX < 7; bPosX = bPosX+1) {
      if (!(bPosX >= 1 && bPosX <=5 && bPosY >= 1 && bPosY <=5 )) {
        //This adds bullet in the array list with an incremented position
        bullets.add(new Bullet(new PVector(-100+(100*bPosX), -100+(100*bPosY)),    
        new PVector(0.00001, 0.00001))); //88 increment
        print(bPosX);
      }
      else {
       print(" "); 
      }
    }
    println("");
  }
}


void bulletOutSpiral() {
  
}







void startGame() {
}

void playingGame() {
}

void deathScreen () {
}


void gameEnd() {
}





void keyPressed() {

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
    playing = true;
    startScreen = false;
    gameOver = false;
    endScreen = false;
  }
  // Hitting enter on the final win screen restarts the game
  if ((keyCode == ENTER) && (endScreen == true)) {
    startScreen = true;
    playing = false;
    gameOver = false;
    endScreen = false;
  }

  //Hitting enter when the game ends by dying restarts the game
  if ((keyCode == ENTER) && (gameOver == true)) {
    playing = true;
    startScreen = false;
    gameOver = false;
    endScreen = false;
  }
}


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
