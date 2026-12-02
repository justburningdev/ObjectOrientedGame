class Bullet {
  
PVector position;
PVector accel;
PVector velocity;
float angle; 
  
  Bullet(PVector pos, PVector vel) {
    
    position = pos;
    velocity = vel; 
    
  }
 
    
  
  
  
  void move() {
    
    pushMatrix(); // Starts new canvas layer for rotation
    angle += 1; // Incrementing Angle
    rotate(radians(angle)); //Rotating by the radians of angle degree
    position.x += velocity.x; // Incrementing position by velocity x axis only
    
    
    fill(39,39,39);
    ellipse(position.x,position.y,30,30); 
    popMatrix(); // Ends new canvas layer for rotation 
    
  }
  
  
  
  
  
}
