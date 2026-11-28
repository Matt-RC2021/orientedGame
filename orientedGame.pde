tri[] tris;


void setup(){
  size(400, 400);
  background(0);
  
  tris = new tri[3];
  
  for (int i = 0; i < tris.length; i++) {
  tris[i] = new tri(random(160, 240), random(160, 240));
  }
}

void draw(){
  for (int i = 0; i < tris.length; i++) {
   tri t = tris[i];
    
    t.move();
    t.display();
    
}
