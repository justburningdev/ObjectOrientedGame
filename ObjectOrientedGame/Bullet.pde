class Bullet {

  PVector position;
  PVector accel = new PVector(0.00001, 0.00001);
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
    velocity.setMag(0.1);
    accel.setMag(0.02);
  }




  // Logic for the pattern of a single bullet
  void move() {


    position.x += velocity.x; // Incrementing position by velocity
    position.y += velocity.y;
    // position.y = constrain(position.x,0,500);  // Constraining the position to stop the bullet in the middle of the screen for the second phase
    //  position.x = constrain(position.x,0,500);
    velocity.x += accel.x;
    velocity.y += accel.y;
    
    
    if (!(position.x >= 195 && position.x <= 205 && position.y >=195 && position.y <=205)) {
      image(starBullet, position.x, position.y, 60, 60);
    }
    else {
      velocity.x = 0;
      velocity.y = 0;
    }
    
  }
}
