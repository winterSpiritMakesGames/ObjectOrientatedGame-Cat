/* USE WASD TO MOVE PLAYER 1 IF PLAYING SINGLE PLAYER.
 
 IF YOU'RE PLAYING 2 PLAYER, WASD AND FGH FOR PLAYER 1, ARROW KEYS AND L;' FOR PLAYER 2
 */

import gifAnimation.*;


// global variables
boolean gameOver = false;
boolean multiplayer = false;
boolean isReset = false;
boolean gameStart = false;
boolean choiceDone = false;
boolean trainingBool = false;
boolean single = false;
boolean world = false;
boolean randomBattle = false;
boolean flip = false;


//int
int randomMap;
int timer;

//0 = idle
//1 = walk
int botAnimation = 0;

//1 = scratch
//2 = kick
int botAttack = 0;

//PVector (gravity)
PVector gravity = new PVector(0, -9.8);

//arrayListsrandom(255)
ArrayList<Lives> lives = new ArrayList<Lives>();
ArrayList<PImage> cat1Animations = new ArrayList<PImage>();


Gif[] lionArray = new Gif[3];
PImage[] lionAttack = new PImage[4];


//string for player choice
String catChoice = "";

//colors
color startingScreen = color(178, 244, 255);

//PImages

//button images
PImage singlePlayer;
PImage multiPlayer;
PImage training;
PImage icon;


//Classes

Player player1 = new Player();
Player player2 = new Player();

Bot bot = new Bot();

void setup() {
  size(1280, 1024);
  rectMode(CENTER);
  ellipseMode(CENTER);
  imageMode(CENTER);
  for (int i = 0; i < width; i= i+ 100) {
    line(i, 0, i, width);
  }
  for (int i = 0; i < height; i= i+ 100) {
    line(0, i, height, i);
  }
  singlePlayer = loadImage("Asset 1.png");
  multiPlayer = loadImage("Asset 2.png");
  training = loadImage("Asset 3.png");
  icon = loadImage("Asset 4.png");

  lionArray[0] = new Gif(this, "lionIdle.gif");
  lionArray[0].play();
  lionArray[1] = new Gif(this, "lionWalk.gif");
  lionArray[1].play();
  lionAttack[0] = loadImage("lionSlash.png");
  lionAttack[1] = loadImage("lionKick.png");
}


void draw() {
  background(startingScreen);
  if (!gameStart) {
    //singleplayer button
    fill(100, 0, 0);
    //   rect(500, 200, 200, 100);
    image(singlePlayer, width - 500, height/3, 350*1.25, 100*1.25);
    //multiplayer button image
    image(multiPlayer, 375, 210, 275, 90);
    //training button image
    image(training, 290, 310, 355, 100);
  }
  if (trainingBool) {
    gameStart = true;
    player1.display();
    player1.move();
    for (int i = 0; i < 150; i += 50) {
      lives.add(new Lives(i+50));
    }
  }
  if (single) {
    gameStart = true;
    player1.display();
    player1.move();
    for (int i = 0; i < 150; i += 50) {
      lives.add(new Lives(i+50));
    }
    bot.display();
  }
 /* if (multiplayer) {
    gameStart = true;
    player1.display();
    player1.move();
    player2.display();
    player2.move();
    bot.display();
    for (int i = 0; i < 75; i += 25) {
      lives.add(new Lives(i+25));
    }
    for (int i = 0; i < 75; i += 25) {
      lives.add(new Lives(i + 500));
    }
  }*/

  if (choiceDone) {
    println("Player Choice Selected");
  }
}
void mousePressed() {
  if (!gameStart) {
    //check if the mouse is clicking where the single player button is
    if ((mouseX > 300 && mouseX < 600) && (mouseY >100 && mouseY <200)) {
      println("pressed singleplayer");
      single = true;
      reset();
    }
    //check if the mouse is clicking where the multiplayer button is
    if ((mouseX > 380 && mouseX < 645) && (mouseY >210 && mouseY <300)) {
      println("pressed multiplayer");
      multiplayer = true;
      reset();
    }
    //check if the mouse is clicking where the training button is.
    if ((mouseX > 300 && mouseX < 600) && (mouseY >310 && mouseY <410)) {
      println("Pressed training");
      trainingBool = true;
      reset();
    }
  }
}
void keyPressed() {
  if (!gameStart) {
    if (key == '1') {
      println("pressed singleplayer");
      single = true;
      reset();
    }
    if (key == '2') {
      println("pressed multiplayer");
      multiplayer = true;
      reset();
    }
    if ((key == '3') || (key == '4')) {
      println("Pressed training");
      trainingBool = true;
      reset();
    }
    if (single) {
      if (key == '1') {
        //world
        println("World exploration not available in demo.");
      }
      if (key == '2') {
        println("random battle mode activated!");
        randomBattle = true;
      }
    }
  }
  if (single) {
    if (key == 'w') {
      player1.jump();
      //bot.jump();
    }
    if (key == 'a') {
      player1.left = true;
    }
    if (key == 's') {
      player1.dodge = true;
    }
    if (key == 'd') {
      player1.right = true;
    }
    if (key == 'f') {
      player1.slash = true;
    }
    if (key == 'g') {
      player1.kick = true;
    }
    if (key == 'h') {
      player1.special = true;
    }
  }
 /* if (multiplayer) {
    if (key == 'w') {
      player1.jump();
    }
    if (key == 'a') {
      player1.left = true;
    }
    if (key == 's') {
      player1.dodge = true;
    }
    if (key == 'd') {
      player1.right = true;
    }
    if (key == 'f') {
      player1.slash = true;
    }
    if (key == 'g') {
      player1.kick = true;
    }
    if (key == 'h') {
      player1.special = true;
    }
    if (keyCode == UP) {
      player2.jump();
    }
    if (keyCode == LEFT) {
      player2.left = true;
    }
    if (keyCode == DOWN) {
      player2.dodge = true;
    }
    if (keyCode == RIGHT) {
      player2.right = true;
    }
    if (key == 'l') {
      player2.slash = true;
    }
    if (key == ';') {
      player2.kick = true;
    }
    if (key == '\'') {
      player2.special = true;
    }
  }*/
}
void keyReleased() {
  if (single) {
    if (key == 'a') {
      player1.left = false;
    }
    if (key == 's') {
      player1.dodge = false;
    }
    if (key == 'd') {
      player1.right = false;
    }
    if (key == 'f') {
      player1.slash = false;
    }
    if (key == 'g') {
      player1.kick = false;
    }
    if (key == 'h') {
      player1.special = false;
    }
  }
  if (multiplayer) {
    if (key == 'a') {
      player1.left = false;
    }
    if (key == 's') {
      player1.dodge = false;
    }
    if (key == 'd') {
      player1.right = false;
    }
    if (key == 'f') {
      player1.slash = false;
    }
    if (key == 'g') {
      player1.kick = false;
    }
    if (key == 'h') {
      player1.special = false;
    }
    if (keyCode == LEFT) {
      player2.left = false;
    }
    if (keyCode == DOWN) {
      player2.dodge = false;
    }
    if (keyCode == RIGHT) {
      player2.right = false;
    }
    if (key == 'l') {
      player2.slash = false;
    }
    if (key == ';') {
      player2.kick = false;
    }
    if (key == '\'') {
      player2.special = false;
    }
  }
}

void drawLion(int animation, boolean attack) {
  if (!attack) {
    image(lionArray[animation], bot.pos.x, bot.pos.y - 50);
  } //else {
//    image(lionAttack[animation], bot.pos.x, bot.pos.y-50);
//  }
}
void reset() {
  
}
