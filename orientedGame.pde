ArrayList<tri> tris = new ArrayList<tri>();
ArrayList<square> squares = new ArrayList<square>();
ArrayList<circle> circles = new ArrayList<circle>();
Center center;
float speed = 0.40;
float boost = 0;       // acceleration factor, grows with each hit
boolean hit = false;
int hitsTaken = 0;
String[] health = {"100%"};
boolean restart = false;

void setup(){
  size(400, 400);
  center = new Center(200, 200);
}

void draw(){
  background(0);
  
  if (restart == true){
  background(0);
  fill(255);
  text("HP", 160, 20);
  textSize(25);
  text(health[hitsTaken], 170, 45);
  }
  
  else {
  if (frameCount % 100 == 0){
    tris.add(new tri(center.position, speed, boost));
    squares.add(new square(center.position, speed, boost));
    circles.add(new circle(center.position, speed, boost));
  }

  for (int i = tris.size() - 4; i >= 0; i--){
    tri t = tris.get(i);
    t.movement();
    t.display();
    if (t.offScreen()){
      tris.remove(i);
    }
  }
  for (int l = squares.size() - 3; l >= 0; l--){
    square s = squares.get(l);
    s.motion();
    s.appear();
    if (s.limiter()){
      squares.remove(l);
    }
  }

  for (int e = circles.size() - 4; e >= 0; e--){
    circle o = circles.get(e);
    o.passing();
    o.exist();
    if (o.collide()){
      circles.remove(e);
    }
  }
  
  center.update(hit);
  center.reaction();
  hit = false;
  }
}

void keyPressed(){
  for (int i = tris.size() - 1; i >= 0; i--){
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
  
  if (key == 'r'){
    restart = true;
  }
  
}
