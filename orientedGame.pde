ArrayList<tri> tris = new ArrayList<tri>();                           //make arrays for each shape
ArrayList<square> squares = new ArrayList<square>();
ArrayList<circle> circles = new ArrayList<circle>();
Center center;

float speed = 0.50;
float boost = 0;       // acceleration factor, grows with each hit
boolean hit = false;                //if shape has been hit
int hitsTaken = 0;                    //shapes that pass from center & reach edge of screen
String[] health = {"100%", "90%", "80%", "70%", "60%", "50%", "40%", "30%", "20%", "10%", "0%"};
boolean restart = false;              //condition to restart game

void setup(){
  size(400, 400);
  center = new Center(200, 200);           //center part - target for shapes
}

void draw(){
  background(0);
  death();                            //lose HP condition
  
  if (restart == true){                          //if restart condition is met, then all black and text mentioning the click to restart game
    background(0);
    fill(255);
    textSize(25);
    text("Do you wish for", 120, 60);
    text("Redemption?", 130, 100);
    textSize(40);
    text("Click", 160, 300);
    
  } else {
    fill(255);
    text("HP", 180, 30);                                   //HP text
    textSize(25);
    text(health[hitsTaken], 170, 55);                       //life % considering the hitsTaken
    
  if (frameCount % 100 == 0){                                             //Shapes appear constantly
    tris.add(new tri(center.position, speed, boost));                      //all based on the target, speed and boost are mentioned on the start
    squares.add(new square(center.position, speed, boost));
    circles.add(new circle(center.position, speed, boost));
  }
  for (int i = tris.size() - 1; i >= 0; i--){                             //No limit of shapes, and if they reach the other side of screenk, then hitsTaken +1
    tri t = tris.get(i);
    t.movement();
    t.display();
    if (t.offScreen()){
      tris.remove(i);
      hitsTaken ++;
    }

  }
  for (int l = squares.size() - 3; l >= 0; l--){
    square s = squares.get(l);
    s.motion();
    s.appear();
    if (s.limiter()){
      squares.remove(l);
      hitsTaken ++;
    }

  }

  for (int e = circles.size() - 4; e >= 0; e--){
    circle o = circles.get(e);
    o.passing();
    o.exist();
    if (o.collide()){
      circles.remove(e);
      hitsTaken ++;
    }

  }
  
  center.update(hit);
  center.reaction();                           // reaction is just display, hit is set and starts as false
  hit = false;
  
  }
}

void death() {
    if (hitsTaken > health.length - 1) {                 // health decreases by 1 per with every hitsTaken and when it's more than current health then restart is true
    restart = true;
    }
  }
  
  
void keyPressed(){
  for (int i = tris.size() - 1; i >= 0; i--){                                     //if the correct key is pressed when a shape passes through the target then it is removed (hit = true)
    tri t = tris.get(i);
    if (key == 'q' && t.atTarget(center.position)){
      tris.remove(i);
      hit = true;
      boost += 0.0005;   // the "speeds up on a condition" rule
    }
  }
  
  for (int l = squares.size() - 1; l >= 0; l--){
    square s = squares.get(l);
    if (key == 'w' && s.atTarget(center.position)){
      squares.remove(l);
      hit = true;
      boost += 0.0005;   // the "speeds up on a condition" rule
    }
  }
  
  for (int e = circles.size() - 1; e >= 0; e--){
    circle o = circles.get(e);
    if (key == 'e' && o.atTarget(center.position)){
      circles.remove(e);
      hit = true;
      boost += 0.0005;   // the "speeds up on a condition" rule
    }
  }
}

void mousePressed(){                                              //doesn't have condition but only works when restart is true
  hitsTaken = 0;                                                  //every shape is eliminated, hitsTaken is back at 0 and restart is back at false.
  circles.clear();
  squares.clear();
  tris.clear();
  restart = false;
  
  }
