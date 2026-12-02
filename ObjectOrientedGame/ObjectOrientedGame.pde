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

  ellipseMode(CENTER);
  soul = new Soul(new PVector(200, 300));
  knight = new Knight(new PVector(200, 200));
  bullet = new Bullet(new PVector(240,240), new PVector(-0.1,0.1)); 
  //file = new SoundFile(this,"black knife.mp3");   
  //file.play();
}



void draw() {
  background(39,39,39);
  knight.displayKnight();
  soul.displaySoul();
  bullet.move();
  println(bullet.position); 
  
  if (startScreen == true) {
    playing =! true;
    gameOver =! true;
    endScreen =! true;
    
    
 
    
    
  }
  
  
  
  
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
