class Farm {
  int x;
  int y;
  int w;
  int h;
  boolean isLeaf;
  boolean isMeat;
  int age;

  int start;
  int plantTime;
  int age1Time;
  int age2Time;

  PImage[] leaf0 = new PImage[2];
  PImage[] leaf1 = new PImage[2];
  PImage[] leaf2 = new PImage[2];
  PImage[] meat0 = new PImage[2];
  PImage[] meat1 = new PImage[2];
  PImage[] meat2 = new PImage[2];

  Animation leaf0Ani;
  Animation leaf1Ani;
  Animation leaf2Ani;
  Animation meat0Ani;
  Animation meat1Ani;
  Animation meat2Ani;

  boolean canHarvest;

  Farm(int sX, int sY, int sW, int sH) {
    x = sX;
    y = sY;
    w = sW;
    h = sH;

    age = 0;

    isLeaf = false;
    isMeat = false;
    canHarvest = false;

    for (int i=0; i < leaf0.length; i++) {
      leaf0[i] = loadImage("leafPlant0" + i +".png");
    }
    for (int i=0; i < leaf1.length; i++) {
      leaf1[i] = loadImage("leafPlant1" + i +".png");
    }
    for (int i=0; i < leaf2.length; i++) {
      leaf2[i] = loadImage("leafPlant2" + i +".png");
    }
    for (int i=0; i < meat0.length; i++) {
      meat0[i] = loadImage("meatPlant0" + i +".png");
    }
    for (int i=0; i < meat1.length; i++) {
      meat1[i] = loadImage("meatPlant1" + i +".png");
    }
    for (int i=0; i < meat2.length; i++) {
      meat2[i] = loadImage("meatPlant2" + i +".png");
    }

    leaf0Ani = new Animation(leaf0, .1, .1);
    leaf1Ani = new Animation(leaf1, .1, .1);
    leaf2Ani = new Animation(leaf2, .1, .1);
    meat0Ani = new Animation(meat0, .1, .1);
    meat1Ani = new Animation(meat1, .1, .1);
    meat2Ani = new Animation(meat2, .1, .1);
  }

  void render() {
    fill(#8B530E);
    rect(x, y, w, h);
    if (isLeaf == true) {
      int end = millis();
      if (age == 0) {
        leaf0Ani.display(x, y);
      }
      if (age == 1) {
        leaf1Ani.display(x, y);
      }
      if (age == 2) {
        leaf2Ani.display(x, y);
      }
      if (end - start >= plantTime) {
        canHarvest = true;
      }
      if (end - start >= age1Time) {
        age = 1;
      }
      if (end - start >= age2Time) {
        age = 2;
      }
    }
    if (isMeat == true) {
      int end = millis();
      if (age == 0) {
        meat0Ani.display(x, y);
      }
      if (age == 1) {
        meat1Ani.display(x, y);
      }
      if (age == 2) {
        meat2Ani.display(x, y);
      }
      if (end - start >= plantTime) {
        canHarvest = true;
      }
      if (end - start >= age1Time) {
        age = 1;
      }
      if (end - start >= age2Time) {
        age = 2;
      }
    }
  }

  void plantLeaf() {
    if(isMeat == false){
    isLeaf = true;
    start = millis();
    plantTime = 10000;
    age1Time = 3000;
    age2Time = 6000;
    }
  }

  void plantMeat() {
    if(isLeaf == false){
    isMeat = true;
    start = millis();
    plantTime = 7000;
    age1Time = 2333;
    age2Time = 4200;
    }
  }

  boolean harvestTrue() {
    int top = y - h;
    int bot = y + h;
    int lef = x - w;
    int rig = x + w;
    if (mouseX >= lef && mouseX <= rig && mouseY >= top && mouseY <= bot) {
      return true;
    } else {
      return false;
    }
  }

  int harvest() {

    if (canHarvest == true) {
      if (isLeaf == true) {
        isLeaf = false;
        canHarvest = false;
        age = 0;
        return 1;
      }
     else if (isMeat == true) {  
        isMeat = false;
        canHarvest = false;
        age = 0;
        return 2;
      }
     else{
       return 4;
     }
    }
    else{
       return 4;
    }
  }
}
