class Bullet {
  
PVector position;
PVector accel = new PVector(-0.001,-0.01); 
PVector velocity;
float angle; 
PImage starBullet; 
 
  
  
  Bullet(PVector pos, PVector vel) {
    starBullet = loadImage("starBullet.png");
    position = pos;
    velocity = vel; 
    
  }
 
    
  
  
  // Logic for the pattern of a single bullet
  void move() {
    
    pushMatrix(); // Starts new canvas layer for rotation
    translate(200,200);
    angle += 1; // Incrementing Angle
    rotate(radians(angle)); //Rotating by the radians of angle degree
    position.x += velocity.x; // Incrementing position by velocity 
    position.y += velocity.y;
    position.y = constrain(position.x,0,500);  // Constraining the position to stop the bullet in the middle of the screen for the second phase 
    position.x = constrain(position.x,0,500);
    velocity.x += accel.x; 
    velocity.x += accel.y;
    image(starBullet,position.x,position.y,60,60); 
   
    // Placeholder bullet drawing, will sprite after logic and size are determined 
    
    popMatrix(); // Ends new canvas layer for rotation 
    
    
    
  }
  
  
  
  
  
}
