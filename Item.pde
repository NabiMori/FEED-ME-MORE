class Item {
  int amt;
  int x;
  int y;
  int w;
  int h;
  int tX;
  int tY;
  int tS;

  int holdX;
  int holdY;

  boolean isGrabbed;

  PImage img;

  Item(int startAmt, int sX, int sY, int sW, int sH, PImage sImg, int sTX, int sTY, int sTS) {
    amt = startAmt;
    x = sX;
    y = sY;
    w = sW;
    h = sH;
    tX = sTX;
    tY = sTY;
    tS = sTS;
    

    holdX = x;
    holdY = y;
    isGrabbed = false;

    img = sImg;
  }

  void render() {
    fill(255);
    image(img, x, y, w, h);
    
    textSize(tS);
    text(amt, tX, tY);
    
  }

  void grab() {
    x = mouseX;
    y = mouseY;
  }
  boolean isGrab() {
    if (isGrabbed == true) {
      return true;
    } else {
      return false;
    }
  }
  boolean isGrabbedTrue() {
    int top = y - h/2;
    int bot = y + h/2;
    int lef = x - w/2;
    int rig = x + w/2;
    if (mouseX >= lef && mouseX <= rig && mouseY >= top && mouseY <= bot) {
      return true;
    } else {
      return false;
    }
  }

  void makeGrabTrue() {
    isGrabbed = true;
  }

  void release() {
    x= holdX;
    y = holdY;
    isGrabbed = false;
  }
  void addition() {
    amt += 1;
  }
  void subtract() {
    amt -= 1;
  }
  boolean hitPet(Monster pet) {
    int top = pet.y - pet.h/2;
    int bot = pet.y + pet.h/2;
    int lef = pet.x - pet.w/2;
    int rig = pet.x + pet.w/2;
    if (x <= rig && x >= lef && y >= top && y <= bot) {
      return true;
    } else {
      return false;
    }
  }
  boolean hitFarm(Farm plant) {
    int top = plant.y - plant.h/2;
    int bot = plant.y + plant.h/2;
    int lef = plant.x - plant.w/2;
    int rig = plant.x + plant.w/2;
    if (x <= rig && x >= lef && y >= top && y <= bot) {
      return true;
    } else {
      return false;
    }
  }
}
