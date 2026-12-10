class Center {
  PVector position;
  float size;
  color c;

  Center(float x, float y){
    position = new PVector(x, y);
    size = 80;
    c = color(255);
  }

  void update(boolean hit){
    if (hit){
      c = color(0, 255, 0);    // flash green on a hit, only for a second
    } else {
      c = color(255);
    }
  }

  void reaction(){
    noFill();
    stroke(c);
    ellipse(position.x, position.y, size, size);
  }
}
