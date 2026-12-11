class Health{
  int health;
  Health(int max){
    health = max;
  }
  void display(){
    push();
    rectMode(CORNER);
    fill(255,0,0);
    rect(width/3, 50, health, 40);
    pop();
  }
}
