class Bullet {

  PVector position; // Position 
  PVector accel = new PVector(0.00001, 0.00001); // Bullet acceleration
  PVector velocity; // Bullet velocity
  PVector startVelocity; 
  boolean movingIn = true; 
  PImage starBullet; // Bullet sprite



  Bullet(PVector pos, PVector vel) {
    starBullet = loadImage("starBullet.png");
    position = pos;
    velocity = vel;
 
    
    velocity = new PVector(200, 200).sub(pos);
    accel = new PVector(200,200).sub(pos);
    velocity.setMag(5); // Setting magnitude for bullet velocity
    startVelocity = velocity.copy(); 
    accel.setMag(0.01); // Setting magnitude for bullet acceleration 
  }




  // Logic for the pattern of a single bullet
  void move() {


    position.x += velocity.x; // Incrementing position by velocity
    position.y += velocity.y;
    // position.y = constrain(position.x,0,500);  // Constraining the position to stop the bullet in the middle of the screen for the second phase
    //  position.x = constrain(position.x,0,500);
    velocity.x += accel.x;
    velocity.y += accel.y;
    
    // If the bullet is not in the range of coords behind the knight, draw the bullets, when they are in the range, stop drawing them. 
    // This keeps the bullet hitboxes behind the knight, working as a knight hitbox
    if (!(position.x >= 195 && position.x <= 205 && position.y >=195 && position.y <=205)|| movingIn == false) {
      image(starBullet, position.x, position.y, 60, 60);
    }
    else if (movingIn == true) {
      velocity.x = 0;
      velocity.y = 0;
    }
    println(movingIn); 
  }
}
