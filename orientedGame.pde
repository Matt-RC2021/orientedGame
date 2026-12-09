ArrayList<tri> tris = new ArrayList<tri>();
ArrayList<square> squares = new ArrayList<square>();
ArrayList<circle> circles = new ArrayList<circle>();
Center center;
float speed = 0.40;
float boost = 0;       // acceleration factor, grows with each hit
boolean hit = false;
int hitsTaken = 0;
String[] health = {"100%", "90%", "80%", "70%", "60%", "50%", "40%", "30%", "20%", "10%", "0%"};
boolean restart = false;

void setup(){
  size(400, 400);
  center = new Center(200, 200);
}

void draw(){
  background(0);
  death();
  
  if (restart == true){
    background(0);
    fill(255);
    textSize(25);
    text("Do you wish for", 120, 60);
    text("Redemption?", 130, 100);
    textSize(40);
    text("Click", 160, 300);
    
  } else {
    fill(255);
    text("HP", 180, 30);
    textSize(25);
    text(health[hitsTaken], 170, 55);
    
  if (frameCount % 100 == 0){
    tris.add(new tri(center.position, speed, boost));
    squares.add(new square(center.position, speed, boost));
    circles.add(new circle(center.position, speed, boost));
  }
  for (int i = tris.size() - 1; i >= 0; i--){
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
  center.reaction();
  hit = false;
  
  }
}

void death() {
    if (hitsTaken > health.length - 1) {
    restart = true;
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
}

void mousePressed(){
    restart = true;
  
  }
