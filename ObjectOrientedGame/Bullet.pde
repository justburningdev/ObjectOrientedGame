class Bullet {
  
PVector position;
PVector accel = new PVector(-0.001,-0.01); 
PVector velocity;
float angle; 
  
 
  
  
  Bullet(PVector pos, PVector vel) {
    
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
    
   
    fill(255); // Placeholder bullet drawing, will sprite after logic and size are determined 
    ellipse(position.x,position.y,30,30); 
    popMatrix(); // Ends new canvas layer for rotation 
    
  }
  
  
  
  
  
}
