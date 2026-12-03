class Bot{
  boolean boss = false; // checks if the boss is summoned yet
  
  //boss attack booleans
  boolean roar = false;
  boolean pounce = false;
 // boolean 
  
  //pvectors for position, velocity, acceleration
  PVector pos;
  PVector vel;
  PVector acc;
  
  //use same booleans from player since bots have same attacks, except for the bosses which have more.
  boolean jump = false;
  boolean dodge = false;
  boolean left = false;
  boolean right = false;
  boolean slash = false;
  boolean kick = false;
  boolean special = false;
  boolean isJumping = false;
  
  Bot(){
    pos = new PVector(200,10);
    vel = new PVector(5, 5);
    acc = new PVector(0, 0.23);
  }
  
  void display(){
    vel.y += acc.y;
    pos.y += vel.y;
    fill(0);
    rect(pos.x, pos.y, 50,50);
    landedCheck();
  }
   void jump() {
    if (jump) {
      jump = false;
      isJumping = true;
      vel.y = -10;
      acc.y = 0.32;
    }
  }
  void landedCheck() {
    if (pos.y >= 400) {
      pos.y = 400;
      vel.y = 0;
      acc.y = 0;
      isJumping = false;
      jump = true;
    }
  }
}
