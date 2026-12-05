ArrayList<tri> tris = new ArrayList<tri>();
Center center;
float speed = 2;
float boost = 0;       // acceleration factor, grows with each hit
boolean hitNow = false;

void setup(){
  size(500, 500);
  center = new Center(250, 300);
}

void draw(){
  background(0);

  if (frameCount % 60 == 0){
    tris.add(new tri(center.position, speed, boost));
  }

  for (int i = tris.size() - 1; i >= 0; i--){
    tri t = tris.get(i);
    t.update();
    t.display();
    if (t.offScreen()){
      tris.remove(i);
    }
  }

  center.update(hitNow);
  center.display();
  hitNow = false;
}

void keyPressed(){
  for (int i = tris.size() - 1; i >= 0; i--){
    tri t = tris.get(i);
    if (key == 'a' && t.atTarget(center.position)){
      tris.remove(i);
      hitNow = true;
      boost += 0.0005;   // the "speeds up on a condition" rule
    }
  }
}
