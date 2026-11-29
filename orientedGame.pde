tri tris;


void setup(){
  size(400, 400);
  
  tris = new tri(random(width), random(0, 50));
  
  
}

void draw(){
    background(0);
    tris.move();
    
}
