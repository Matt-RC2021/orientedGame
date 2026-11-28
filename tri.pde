class tri {
  float r;
  PVector position;
  PVector velocity;
  PVector acceleration;  
  PVector gravityAcceleration;
  float gravity = 0.015;
   
  //int state = 0;
 // int exchange = 0;
  
   tri(float x, float y){
    r = random(10, 15);
    position = new PVector(x, y);
    velocity = new PVector(0, 0);  
    gravityAcceleration = new PVector(0, 0);
    acceleration = new PVector(0, 0);
  }
  
  void display(){
   fill(200, 0, 100);
   noStroke();
   triangle(position.x, position.y, r*2, r*2);
   fill(100, 0, 20);
   triangle(position.x, position.y, r, r);
  }
  
  void move(){
    
    //split out the gravity and thrust vectors
    gravityAcceleration = new PVector(0, gravity);

    //acceleration is combination of gravity & engine thrust
    acceleration = new PVector(0, 0);
    acceleration.add(gravityAcceleration);
    //get new velocity from acceleration
    velocity.add(acceleration);
    //get new position from velocity
    position.add(velocity);
    
  }
   
 // void checkEdge() {
  
   // boolean  limitImpact =
   //   position.x - r <= 0 || position.x + r >= width || position.y - r <= 0 || position.y + r >= height;
    
    //if (limitBreach && !count) {
     // count = true;
    //}
  
  //}

}
