class circle {
  PVector position, velocity, acceleration;
  float r;

  circle(PVector target, float speed, float boost){
    ellipseMode(CENTER);
  r = 15;
  position = new PVector(random(width), random(0, target.y - 50));              //appear in a random x position but not below target

  // fall speed is "speed"; sideways speed keeps the path pointed at the target
  float vx = (target.x - position.x) * speed / (target.y - position.y);
  velocity = new PVector(vx, speed);

  // push along the same direction so the path stays a straight line
  acceleration = new PVector(velocity.x * boost, velocity.y * boost);
}

boolean atTarget(PVector target){
  return dist(position.x, position.y, target.x, target.y) < 15;
}

  void passing(){
    velocity.add(acceleration);
    position.add(velocity);
  }

  void exist(){
    fill(0, 120, 0);
    noStroke();
    ellipse(position.x, position.y, r, r);
  }

  boolean collide(){
    return position.x < 0 || position.x > width || position.y > height;
  }

}
