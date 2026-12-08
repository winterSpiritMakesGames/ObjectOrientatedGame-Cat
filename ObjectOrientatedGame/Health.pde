class Health{
  int health;
  Health(int max){
    health = max;
  }
  void display(){
    fill(255,0,0);
    rect(width/2, 50, health, 40);
  }
}
