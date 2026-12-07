/* USE WASD TO MOVE PLAYER 1 IF PLAYING SINGLE PLAYER.
 
 IF YOU'RE PLAYING 2 PLAYER, WASD AND FGH FOR PLAYER 1, ARROW KEYS AND L;' FOR PLAYER 2
 */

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
boolean setChoices = false;

//int
int randomMap;
int timer;

//PVector (gravity)
PVector gravity = new PVector(0, -9.8);

//arrayListsrandom(255)
ArrayList<Lives> lives = new ArrayList<Lives>();
ArrayList<PImage> cat1Animations = new ArrayList<PImage>();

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
//Player player2 = new Player();

Bot bot = new Bot();


void setup() {
  size(700, 500);
  rectMode(CENTER);
  ellipseMode(CENTER);
  for (int i = 0; i < 700; i= i+ 100) {
    line(i, 0, i, 500);
  }
  for (int i = 0; i < 500; i= i+ 100) {
    line(0, i, 700, i);
  }
  singlePlayer = loadImage("Asset 1.png");
  multiPlayer = loadImage("Asset 2.png");
  training = loadImage("Asset 3.png");
  icon = loadImage("Asset 4.png");
}

void draw() {
  background(startingScreen);
  if (!gameStart) {
    //multiplayer button image
    image(multiPlayer, 375, 210, 275, 90);
    filter(GRAY);
    //training button image
    image(training, 290, 310, 355, 100);
    filter(ERODE);
    //singleplayer button
    image(singlePlayer, 300, 100, 350, 100);
  }
  if (trainingBool) {
    gameStart = true;
    player1.display();
    player1.move();
    for (int i = 0; i < 75; i += 25) {
      lives.add(new Lives(i+25));
    }
  }
  if (single) {
    gameStart = true;
    player1.display();
    player1.move();
    for (int i = 0; i < 75; i += 25) {
      lives.add(new Lives(i+25));
    }
    bot.display();
    bot.botHealth.display();
  }
  
  if (choiceDone) {
    println("Player Choice Selected");
  }
  
  if(gameOver){
    frameRate = 10;
    rect(width/2, height/2, 400, 350);
    fill(0);
    text("Game Over, press 1 to try again.", width/2, 200);
  } else {
    println("Reset game");
  }
}
void mousePressed() {
  if (!gameStart) {
    //check if the mouse is clicking where the single player button is
    if ((mouseX > 300 && mouseX < 600) && (mouseY >100 && mouseY <200)) {
      println("pressed singleplayer");
      single = true;
      setChoices = true;
    }
    //check if the mouse is clicking where the multiplayer button is
    if ((mouseX > 380 && mouseX < 645) && (mouseY >210 && mouseY <300)) {
      println("pressed multiplayer");
      text("Multiplayer Not Available", 40, 200);
      //multiplayer = true;
    //  setChoices = true;
    }
    //check if the mouse is clicking where the training button is.
    if ((mouseX > 300 && mouseX < 600) && (mouseY >310 && mouseY <410)) {
      println("Pressed training");
      trainingBool = true;
      setChoices = true;
    }
  }
}
void keyPressed() {
  if (!gameStart) {
    if (key == '1') {
      println("pressed singleplayer");
      single = true;
    }
    /*if (key == '2') {
      println("pressed multiplayer");
      multiplayer = true;
    }*/
    if (key == '3') {
      println("Pressed training");
      trainingBool = true;
    }
    if (single) {
      if (key == '1') {
        //world
        println("World exploration not available in demo.");
      }
      if (key == '2') {
        println("Battle Mode Activated");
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
  if(gameOver){
    if(key == '1'){
      gameOver = false;
      println("reset");
    }
  }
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
  
}
