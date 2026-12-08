class Monster {
  int x;
  int y;
  int w;
  int h;
  int xSpeed;
  int ySpeed;
  int holdX;
  int holdY;

  int evolveTarget;

  int food;
  int leaf;
  int meat;

  int moveInt;
  int startT;
  int endT;
  int moveTime;
  int moveStart;

  int penT;
  int penB;
  int penL;
  int penR;

  Animation animation;
  Animation still;
  Animation moveR;
  Animation moveL;
  Animation eat;
  Animation lookRT;
  Animation lookLT;
  Animation lookRB;
  Animation lookLB;
  Animation pickup;
  
  SoundFile noise;

  boolean isMoving = true;
  boolean isPickup = false;
  boolean isEat = false;
  boolean isFood = false;

  boolean isRT = false;
  boolean isRB = false;
  boolean isLT = false;
  boolean isLB = false;
  
  int startEat;
  int intEat;



  Monster(int startX, int startY, int startW, int startH, int sXSp, int sYSp, int sEvolveTarget,
    Animation sStill, Animation mR, Animation mL, Animation sEat, Animation pU, Animation lRT,
    Animation lRB, Animation lLT, Animation lLB, SoundFile sNoise) {
    x = startX;
    y = startY;
    w = startW;
    h = startH;
    xSpeed = sXSp;
    ySpeed = sYSp;
    holdX = x;
    holdY = y;
    evolveTarget = sEvolveTarget;

    food = 2;
    leaf = 1;
    meat = 1;
 

    moveInt = 15000;
    startT = millis();
    moveTime = 10000;
    moveStart = millis();

    penT = 100 + h/2;
    penB = height - 100 - h/2;
    penR = width/2 - w/2;
    penL = 50 + w/2;

    still = sStill;
    moveR = mR;
    moveL = mL;
    eat = sEat;
    lookRT = lRT;
    lookLT = lLT;
    lookRB = lRB;
    lookLB = lLB;
    pickup = pU;
    
    noise = sNoise;
    
    intEat = 10000;
  }

  void render() {
    if (isPickup == true) {
      x = mouseX;
      y = mouseY;
      animation = pickup;
    } else if (isEat == true) {
      animation = eat;
      int endEat = millis();
      if(endEat - startEat >= intEat){
        isEat = false;
      }
    } else if (isFood == true) {
      if (isRT == true) {
        animation = lookRT;
      } else if (isRB == true) {
        animation = lookRB;
      } else if (isLT == true) {
        animation = lookLT;
      } else if (isLB == true) {
        animation = lookLB;
      }
    } else if (isMoving == false) {
      animation = still;
    } else if (xSpeed > 0) {
      animation = moveR;
    } else if (xSpeed < 0) {
      animation = moveL;
    }

    animation.display(x, y);
  }

  void move() {
    //bouncing ball code but with timer
    if (isMoving == true && isPickup == false && isEat == false && isFood == false) {
      x += xSpeed;
      y += ySpeed;
    }
  }
    void pickup(){
      isPickup = true;
    }
    void release(){
      if(isPickup == true){
      isPickup = false; 
      x = holdX;
      y = holdY;
      }
    }
boolean isPickupTrue(){
  int top = y - h;
  int bot = y + h;
  int lef = x - w;
  int rig = x + w;
  if(mouseX >= lef && mouseX <= rig && mouseY >= top && mouseY <= bot){
    return true;
  }
  else{
    return false;
  }
}
  void isStop() {
    if (isPickup == false && isEat == false && isFood == false) {
      int moveEnd = millis();
      endT = millis();
      if (moveEnd >= moveStart + moveTime) {
        if (endT - startT >= moveInt) {
          startT = millis();
          moveStart = millis();
          isMoving = false;
        } else {
          isMoving = true;
        }
      }
    }
  }

  void wallDetect() {
    if (x - w/2 - 25 <= penL) {
      xSpeed = abs(xSpeed);
    } else if (x + w/2 >= penR) {
      xSpeed = -xSpeed;
    } else if (y + w/2 >= penB) {
      ySpeed = -ySpeed;
    } else if (y - w/2 <= penT) {
      ySpeed = abs(ySpeed);
    }
  }

  void eatLeaf(int amt) {
    if(amt > 0)
    {food += 1;
    leaf += 1;
    isEat = true;
    isFood = false;
    startEat = millis();}
  }
  void eatMeat(int amt) {
    if(amt > 0){
    food += 1;
    meat += 1;
    isEat = true;
    isFood = false;
    startEat = millis();}
  }
  void makeFoodFalse() {
    isFood = false;
  }
  boolean evolve() {
    if (evolveTarget <= food) {
      return true;
    }
    else {
      return false;
    }
  }
  void isLook(Item food) {
    isFood = true;
    if (food.x <= x) {
      if (food.y <= y) {
        isLB = false;
        isLT = true; //true
        isRT = false;
        isRB = false;
      } else {
        isLB = true; //true
        isLT = false;
        isRT = false;
        isRB = false;
      }
    } else if (food.x > x) {
      if (food.y <= y) {
        isLB = false;
        isLT = false;
        isRT = true; // true
        isRB = false;
      } else {
        isLB = false;
        isLT = false;
        isRT = false;
        isRB = true; //true
      }
    } else {
      isLB = false; ///ALLL FALSE
      isLT = false;
      isRT = false;
      isRB = false;
    }
  }
  boolean isLeaf(){
    if(leaf > meat){
      if(food/leaf >= food/(food*.33) || food/leaf <= food/(food*.66)){
      meat = 1;
      leaf = 1;
      food = 2;
      return true;
      }
      else{
        return false;
      }
    }
    else{
      return false;
    }
  }
  boolean isMeat(){
    if(leaf < meat){
      if(food/meat >= food/(food*.33) || food/meat <= food/(food*.66)){
      meat = 1;
      leaf = 1;
      food = 2;
      return true;
      }
      else{
        return false;
      }
    }
    else{
      return false;
    }
  }
  boolean isBoth(){
    if(food/leaf <= food/(food*.33) && food/leaf >= food/(food*.66)){
      meat = 1;
      leaf = 1;
      food = 2;
      
      return true;
    }
    else if(food/meat <= food/(food*.33) && food/meat >= food/(food*.66)){
      meat = 1;
      leaf = 1;
      food = 2;
      
      return true;
    }
    else{
      return false;
    }
  }
  
  void makeNoise(){
    noise.play();
  }
  
}
