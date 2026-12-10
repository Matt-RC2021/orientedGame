class square {
  PVector position, velocity, acceleration;
  float r;

  square(PVector target, float speed, float boost){
  r = 20;
  position = new PVector(random(width), random(0, target.y - 50));

  // fall speed is "speed"; sideways speed keeps the path pointed at the target
  float vx = (target.x - position.x) * speed / (target.y - position.y);
  velocity = new PVector(vx, speed);

  // push along the same direction so the path stays a straight line
  acceleration = new PVector(velocity.x * boost, velocity.y * boost);
}

boolean atTarget(PVector target){
  return dist(position.x, position.y, target.x, target.y) < 15;
}

  void motion(){
    velocity.add(acceleration);
    position.add(velocity);
  }

  void appear(){
    fill(0, 0, 120);
    noStroke();
    rect( position.x, position.y, r, r);
  }

  boolean limiter(){                                                         //verifies if shape reaches the edge
    return position.x < 0 || position.x > width || position.y > height;
  }

}
