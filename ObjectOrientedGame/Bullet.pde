class Bullet {

  PVector position;
  PVector accel = new PVector(0.01, 0.01);
  PVector velocity;
  float angle;
  PImage starBullet;



  Bullet(PVector pos, PVector vel) {
    starBullet = loadImage("starBullet.png");
    position = pos;
    velocity = vel;
    //println(position);
    
    velocity = new PVector(200, 200).sub(pos);
    accel = new PVector(200,200).sub(pos);
    velocity.setMag(1);
    accel.setMag(0.1);
  }




  // Logic for the pattern of a single bullet
  void move() {


    position.x += velocity.x; // Incrementing position by velocity
    position.y += velocity.y;
    // position.y = constrain(position.x,0,500);  // Constraining the position to stop the bullet in the middle of the screen for the second phase
    //  position.x = constrain(position.x,0,500);
    velocity.x += accel.x;
    velocity.y += accel.y;
    
    
    if ((position.x != 0) && position.y != 0) {
      image(starBullet, position.x, position.y, 60, 60);
    }
  }
}
