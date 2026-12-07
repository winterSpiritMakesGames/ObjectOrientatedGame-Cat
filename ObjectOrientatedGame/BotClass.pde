class Bot {
  boolean boss = false; // checks if the boss is summoned yet

  //boss attack booleans
  boolean roar = false;
  boolean pounce = false;
  boolean hairball = false;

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

  int randomInt = 0;
  int randomJump = 0;
  
  Gif lionIdle;
  
  Bot() {
    pos = new PVector(200, 10);
    vel = new PVector(3, 0);
    acc = new PVector(0, 0.23); 
  }

  void display() {
    vel.y += acc.y;
    pos.y += vel.y;
    drawAnimations(0);
   // fill(0);
    //rect(pos.x, pos.y, 50, 50);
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
  //set the bots movement
  void movement() {
    //create a timer for jump patterns
    timer++;
    //jump timer int
    randomJump = int(random(600, 6000));
    if (timer > randomJump) {
      timer = 0;
      jump();
      randomJump = int(random(600, 6000));
      
    }
    //timer for random attacks
    if(timer> int(random(100,1000))){
      randomInt = int(random(1, 6));
    }
    //check if the bots x position is out of the screen
    if (pos.x < 0 || pos.x > width) {
      println("bot health - 1");
      pos = new PVector(200, 10);
    }
    //check if the player chose multiplayer
    if (multiplayer) {
      //if the player 2 is closer to the bot
      if (dist(player1.p.x, player1.p.y, pos.x, pos.y) > dist(player2.p.x, player2.p.y, pos.x, pos.y)) {
        println("moving bot now to player 2");
        //if the second player
        if (dist(player2.p.x, player2.p.y, pos.x, pos.y) < 100.0) {
          // println("moving to player");
          inRange = true;
        } else {
          inRange = false;
          if (player2.p.x > pos.x) {
            pos.x += vel.x;
            randomInt = int(random(1, 6));
            attack(randomInt);
          } else if (player2.p.x < pos.x) {
            pos.x -= vel.x;
            randomInt = int(random(1, 6));
            attack(randomInt);
          }
        }
      } else if (dist(player1.p.x, player1.p.y, pos.x, pos.y) < dist(player2.p.x, player2.p.y, pos.x, pos.y)) {
        println("moving bot to player 1");
        if (dist(player1.p.x, player1.p.y, pos.x, pos.y) < 100.0) {
          // println("moving to player");
          inRange = false;
        } else {
          inRange = true;
          if (player1.p.x > pos.x) {
            pos.x += vel.x;
            randomInt = int(random(1, 6));
            attack(randomInt);
          } else if (player1.p.x < pos.x) {
            pos.x -= vel.x;
            randomInt = int(random(1, 6));
            attack(randomInt);
          }
        }
      }
    }
    if (single) {
      if (dist(player1.p.x, player1.p.y, pos.x, pos.y) < 100.0) {
        // println("moving to player");
        inRange = false;
      } else {
        inRange = true;
        if (player1.p.x > pos.x) {
          pos.x += vel.x;
          randomInt = int(random(1, 6));
          attack(randomInt);
        } else if (player1.p.x < pos.x) {
          pos.x -= vel.x;
          
          attack(randomInt);
        }
      }
    }
    if(slash){
      ellipse(pos.x + 50, pos.y, 5,5);
    }else if(kick){
      println("kick!");
    }
  }

  void attack(int attackNum) {
    if (inRange) {
      if (attackNum == 1) {
        slash = true;
      } else if (attackNum == 2) {
        kick = true;
      } else if (attackNum == 3) {
        special = true;
      } else if (attackNum == 4) {
        roar = true;
      } else if (attackNum == 5) {
        pounce = true;
      } else if (attackNum == 6) {
        hairball = true;
      }
    }
  }
}
