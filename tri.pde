class tri {
  float r;
  float w;
  PVector position;
  PVector velocity;
  PVector acceleration;  
  PVector gravityAcceleration;
  float gravity = 0.020;
  PVector target = new PVector(300, 400);
   
  //int state = 0;
 // int exchange = 0;
  
   tri(float x, float y){
    w = random(20, 25);
    r = random(30, 40);
    position = new PVector(x, y);
    velocity = new PVector(0, 0);  
    gravityAcceleration = new PVector(0, 0);
    acceleration = new PVector(0.9, 0);
    
   // aimAt(targetX, targetY);
  
    float d = target.y - y;                      // must be > 0
    float n = (-1 + sqrt(1 + 8 * d / gravity)) / 2;
    velocity.x = (target.x - x) / n;    
  }
  
  void display(){
   fill(80, 0, 120);
   noStroke();
   beginShape();
    vertex(0, -r);        // top
    vertex(-r, r);        // bottom left
    vertex(r, r); 
    endShape(CLOSE);
   fill(30, 0, 50);
   beginShape();
    vertex(0, -w);        // top
    vertex(-w, w);        // bottom left
    vertex(w, w); 
    endShape(CLOSE);
   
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
    
    pushMatrix();
    translate(position.x, position.y);
    display();
    popMatrix();
  }
   
 // void checkEdge() {
  
   // boolean  limitImpact =
   //   position.x - r <= 0 || position.x + r >= width || position.y - r <= 0 || position.y + r >= height;
    
    //if (limitBreach && !count) {
     // count = true;
    //}
  
  //}

}
