PImage Livingroom, PBedroom, Garage, Study, Bathroom, Basement, Kitchen, CBedroom, Hallway1, Hallway2, Hallway3, Hallway4;
int x, y;
int imagescore = 0;
int blimagescore = 0;
int crimagescore = 0;
int Wait = 0;
int maybe = 0;
int saybe = 0;
int haybe = 0;
int stop = millis() + 50;
Player play1;

void setup() {
  size(600, 400);
  Livingroom = loadImage("Livingroom (1).png");
  play1 = new Player(width/2, height/2);
  background(255, 0, 255);
  PBedroom=loadImage("PBedroom.png");
  CBedroom=loadImage("CBedroom.png");
  Livingroom=loadImage("Livingroom (1).png");
  Garage=loadImage("Garage.png");
  Study=loadImage("Study.png");
  Bathroom=loadImage("Bathroom.png");
  Basement=loadImage("Basement.png");
  Kitchen=loadImage("Kitchen.png");
  Hallway1 = loadImage("Hallway (1).png");
  Hallway2 = loadImage("Hallway (2).png");
  Hallway3 = loadImage("Hallway (3).png");
  Hallway4 = loadImage("Hallway (4).png");
}

void draw() {
  if (imagescore == 0) {
    image(PBedroom, 0, 0);
  }
  if (imagescore == 1) {
    image(Livingroom, 0, 0);
  }
  if (imagescore == 2) {
    image(CBedroom, 0, 0);
  }
  if (imagescore == 3) {
    image(Hallway1, 0, 0);
  }
  if (imagescore == 4) {
    image(Study, 0, 0);
  }
  if (imagescore == 5) {
    image(Bathroom, 0, 0);
  }
  if (imagescore == 6) {
    image(Basement, 0, 0);
  }
  if (imagescore == 7) {
    image(Kitchen, 0, 0);
  }
  if (imagescore == 8) {
    image(Garage, 0, 0);
  }
  if (imagescore == 9) {
    image(Hallway2, 0, 0);
  }
  if (blimagescore == 10) {
    image(Hallway3, 0, 0);
  }
  if (blimagescore == 11) {
    image(Hallway4, 0, 0);
  }
  if (crimagescore == 12) {
    image(Hallway3, 0, 0);
  }
  if (crimagescore == 13) {
    image(Livingroom, 0, 0);
  }
  play1.move(mouseX, mouseY);
  play1.display();
  if (imagescore == 7) {
    fill(255, 0, 0);
    rect(25, 175, 20, 20);// this one is left
  }
  if (imagescore == 9) {
    fill(255, 0, 0);
    rect(25, 175, 20, 20);// this one is left
  }
  if (blimagescore == 10) {
    fill(255, 0, 0);
    rect(25, 175, 20, 20);// this one is left
  }
  if (imagescore == 3) {
    fill(255, 0, 0);
    rect(25, 175, 20, 20);// this one is left
  }
  if (imagescore == 8) {
    fill(255, 255, 0);
    rect(275, 20, 20, 20); // this one is up
  }
  if (imagescore == 3) {
    fill(255, 255, 0);
    rect(275, 20, 20, 20); // this one is up
  }
  if (blimagescore == 10) {
    fill(255, 255, 0);
    rect(275, 20, 20, 20); // this one is up
  }
  if (imagescore == 1) {
    fill(255, 255, 0);
    rect(275, 20, 20, 20); // this one is up
  }
  if (imagescore ==1) {
    fill(255, 255, 0);
    rect(275, 20, 20, 20); //this one is down
  }
  if (imagescore ==2) {
    fill(0, 255, 0);
    rect(275, 360, 20, 20); //this one is down
  }
  if (imagescore ==4) {
    fill(0, 255, 0);
    rect(275, 360, 20, 20); //this one is down
  }
  if (imagescore ==5) {
    fill(0, 255, 0);
    rect(275, 360, 20, 20); //this one is down
  }
  if (imagescore ==6) {
    fill(0, 255, 0);
    rect(275, 360, 20, 20); //this one is down
  }
  if (imagescore ==0) {
    fill(0, 255, 0);
    rect(275, 360, 20, 20); //this one is down
  }
  if (imagescore ==7) {
    fill(0, 255, 0);
    rect(275, 360, 20, 20); //this one is down
  }
  if (blimagescore == 10) {
    fill(0, 255, 0);
    rect(275, 360, 20, 20); //this one is down
  }
  if (imagescore == 3) {
    fill(0, 0, 255);
    rect(560, 175, 20, 20); //this one is right
  }
  if (imagescore == 9) {
    fill(0, 0, 255);
    rect(560, 175, 20, 20); //this one is right
  }
  if (imagescore == 9) {
    fill(0, 0, 255);
    rect(560, 175, 20, 20); //this one is right
  }
  if (blimagescore == 10) {
    fill(0, 0, 255);
    rect(560, 175, 20, 20); //this one is right
  }
}

void mouseReleased() {
  if (imagescore == 9) {
    if (dist(mouseX, mouseY, 25, 175) < 25) { //left
      println("yayyyuyuyuy");
      imagescore = 3;
      mouseX= width/2;
    mouseY = height/2;
    
    }
  }
  if (blimagescore == 10) {
    if (dist(mouseX, mouseY, 25, 175) < 25) { //left
      println("yaoy");
      imagescore = 9;
      blimagescore = 0;
      mouseX= width/2;
    mouseY = height/2;
    }
  }
  if (blimagescore == 10) {
    if (dist(mouseX, mouseY, 560, 175 ) < 25) { //right
      imagescore = 7;
      println("ooooo");
      blimagescore =0;
      mouseX= width/2;
    mouseY = height/2;
    }
  }
  if (imagescore == 9) {
    if (dist(mouseX, mouseY, 560, 175 ) < 25) { //right
      println("yoooooo");
      blimagescore = 10;
      mouseX= width/2;
    mouseY = height/2;
    }
  }

  if (imagescore == 7) {
    if (dist(mouseX, mouseY, 25, 175) < 25) { //left
      println("yay");
      blimagescore = 10;
      mouseX= width/2;
    mouseY = height/2;
    }
  }
  if (imagescore == 3) {
    if (dist(mouseX, mouseY, 25, 175) < 25) { //left
      println("yaey");
      imagescore = 4;
      mouseX= width/2;
    mouseY = height/2;
    }
  }
  if (imagescore == 8) {
    if (dist(mouseX, mouseY, 275, 20) < 25) { //up
      println("ye");
      imagescore = 7;
      mouseX= width/2;
    mouseY = height/2;
    }
  }
  if (imagescore == 3) {
    if (dist(mouseX, mouseY, 275, 20) < 25) { //up
      println("ye");
      imagescore = 0;
      mouseX= width/2;
    mouseY = height/2;
    }
  }
  if (imagescore == 8) {
    if (dist(mouseX, mouseY, 275, 20) < 25) { //up
      println("ye");
      imagescore = 7;
      mouseX= width/2;
    mouseY = height/2;
    }
  }

  if (imagescore == 0) {
    if (dist(mouseX, mouseY, 275, 360) < 25) { //down
      println("ye");
      imagescore = 3;
      mouseX= width/2;
    mouseY = height/2;
    }
  }
  if (imagescore == 2) {
    if (dist(mouseX, mouseY, 275, 360) < 25) { //down
      println("ye");
      imagescore = 3;
      mouseX= width/2;
    mouseY = height/2;
    }
  }
  if (imagescore == 4) {
    if (dist(mouseX, mouseY, 275, 360) < 25) { //down
      println("ye");
      imagescore = 3;
      mouseX= width/2;
    mouseY = height/2;
    }
  }
  if (imagescore == 7) {
    if (dist(mouseX, mouseY, 275, 360) < 25) { //down
      println("ye");
      imagescore = 8;
      mouseX= width/2;
    mouseY = height/2;
    }
  }
  if (blimagescore == 10) {
    if (dist(mouseX, mouseY, 275, 360) < 25) { //down
      println("ye");
      imagescore = 1;
      blimagescore = 0;
      mouseX= width/2;
    mouseY = height/2;
    }
  }
  if (imagescore == 9) {
    if (dist(mouseX, mouseY, 275, 360) < 25) { //down
      println("ye");
      imagescore = 1;
      mouseX= width/2;
    mouseY = height/2;
    }
  }
  if (blimagescore == 10) {
    if (dist(mouseX, mouseY, 275, 20) < 25) { //up
      println("yepper");
      imagescore = 5;
      blimagescore =0;
      mouseX= width/2;
    mouseY = height/2;
    }
  }
  if (imagescore == 5) {
    if (dist(mouseX, mouseY, 275, 360) < 25) { //down
      println("yooe");
      blimagescore = 10;
      mouseX= width/2;
    mouseY = height/2;
    }
  }
  if (imagescore == 3) {
    if (dist(mouseX, mouseY, 560, 175 ) < 25) { //right
      imagescore = 9;
      mouseX= width/2;
    mouseY = height/2;
    }
  }
  if (imagescore == 1) {
    if (dist(mouseX, mouseY, 275, 20) < 25) { //up
      println("yeer");
      blimagescore =10;
      mouseX= width/2;
    mouseY = height/2;
    }
  }
}

class Player {
  int x, y;
  PImage player;


  Player (int x, int y) {
    this.x = x;
    this.y = y;
    player=loadImage("Right.png");
  }

  void display () {
    image(player,x,y);
  }

  void move(int tempX, int tempY) {
    x = tempX;
    y = tempY;
  }
}
