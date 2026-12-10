class tri {
  PVector position, velocity, acceleration;
  float r;
  boolean count = false;

  tri(PVector target, float speed, float boost){
  r = 13;
  position = new PVector(random(width), random(0, target.y - 50));

  // fall speed is "speed"; sideways speed keeps the path pointed at the target
  float vx = (target.x - position.x) * speed / (target.y - position.y);
  velocity = new PVector(vx, speed);

  // push along the same direction so the path stays a straight line
  acceleration = new PVector(velocity.x * boost, velocity.y * boost);
}

boolean atTarget(PVector target){
  return dist(position.x, position.y, target.x, target.y) < 15;          //gets the distance between it and the target for it's initial direction
}

  void movement(){
    velocity.add(acceleration);
    position.add(velocity);
  }

  void display(){
    fill(80, 0, 120);
    noStroke();
    triangle(position.x, position.y - r,
             position.x - r, position.y + r,
             position.x + r, position.y + r);
  }
  boolean offScreen() {
    return position.x - r <= 0 ||
         position.x + r >= width ||
         position.y - r <= 0 ||
         position.y + r >= height;
  }
}
