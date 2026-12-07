class Health{
  int health;
  Health(int max){
    health = max;
  }
  void display(){
    rect(20,20,30,health);
  }
  
}
