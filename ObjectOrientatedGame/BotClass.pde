class Bot {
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
  
  //boolean for if the player is in range 
  boolean inRange = false;

  Bot() {
    pos = new PVector(200, 10);
    vel = new PVector(3, 0);
    acc = new PVector(0, 0.23);
  }

  void display() {
    vel.y += acc.y;
    pos.y += vel.y;
    fill(0);
    rect(pos.x, pos.y, 50, 50);
    landedCheck();
    hitCheck();
    movement();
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
  void hitCheck() {
    if (player1.slash) {
     // println(dist(player1.p.x+55, player1.p.y, pos.x, pos.y));
      if (player1.left && ((dist(player1.p.x-55, player1.p.y, pos.x, pos.y) <= 10.0) && ((dist(player1.p.x-55, player1.p.y, pos.x, pos.y)) >= 0.0))) {
        println("BOT HIT!");
      } else if (player1.right && ((dist(player1.p.x+55, player1.p.y, pos.x, pos.y) <= 10.0) && ((dist(player1.p.x+55, player1.p.y, pos.x, pos.y)) >= 0.0))) {
        println("BOT HIT!");
      } else if (player1.jump && ((dist(player1.p.x, player1.p.y -55, pos.x, pos.y) <= 10.0) && ((dist(player1.p.x, player1.p.y - 55, pos.x, pos.y)) >= 0.0))) {
        println("BOT HIT!");
      }
    }
  }
  void movement() {
    if (multiplayer) {
      if (dist(player1.p.x, player1.p.y, pos.x, pos.y) > dist(player2.p.x, player2.p.y, pos.x, pos.y)) {
        println("moving bot now to player 2");
      } else if (dist(player1.p.x, player1.p.y, pos.x, pos.y) < dist(player2.p.x, player2.p.y, pos.x, pos.y)) {
        println("moving bot to player 1");
      }
    }
    if (single) {
      if (dist(player1.p.x, player1.p.y, pos.x, pos.y) > 150.0) {
       // println("moving to player");
       inRange = true;
        if (player1.p.x > pos.x) {
          pos.x += vel.x;
        } else if (player1.p.x < pos.x) {
          pos.x -= vel.x;
        }
        
      } else {
        inRange = false;
      }
    }
  }
}
