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
    accel = new PVector(200, 200).sub(pos);
    velocity.setMag(5);
    startVelocity = velocity.copy();
    accel.setMag(0.00001);
  }




  // Logic for the pattern of a single bullet
  void move() {

    // If the bullet is not in the range of coords (middle of the screen) then draw and move the bullets
    // When they are in the range, stop drawing and moving them.
    // This keeps the bullet hitboxes behind the knight, working as a hitbox for the knight sprite
    if (!(position.x >= 195 && position.x <= 205 && position.y >=195 && position.y <=205)|| movingIn == false) {
      image(starBullet, position.x, position.y, 60, 60);
      position.x += velocity.x; // Incrementing position by velocity
      position.y += velocity.y;

      velocity.x += accel.x;
      velocity.y += accel.y;
    }
  }
}
