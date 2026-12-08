//LIBRARIES
import processing.sound.*;

//g-var
int state;
String petEvo;
int hand;
PImage cursor;
boolean show1;

//state 0
  
  PImage[] backgroundImg;
  Animation backgroundAni;
  
Button start;
Button info;
Button load;

SoundFile background1;
SoundFile pet0;

//state 1
int petNum;
int numItems; 
boolean madePet;
int petCount;


Button info2;
Button recipe;
Button collectPage;
Button shop;

Item coin;
Item meat;
Item leaf;
Item mSeed;
Item lSeed;

Farm f1;
Farm f2;
Farm f3;
Farm f4;
Farm f5;
Farm f6;
  
  Animation stillAni;
  Animation moveRightAni;
  Animation moveLeftAni;
  Animation eatAni;
  Animation pickupAni;
  Animation lookRT;
  Animation lookRB;
  Animation lookLT;
  Animation lookLB;
  
  PImage[] newStill;
  PImage[] newMR;
  PImage[] newML;
  PImage[] newEat;
  PImage[] newPU;
  PImage[] newLRT;
  PImage[] newLRB;
  PImage[] newLLT;
  PImage[] newLLB;
  
    

//state 2
Monster p0;
Monster pet;

void setup() {
  size(800, 600);
  rectMode(CENTER);
  textAlign(CENTER, CENTER);
  strokeWeight(5);

  cursor = loadImage("hand1cursor.png");
  cursor.resize(250,250);
  noCursor();
  show1 = true;
  
  state = 0;
  petEvo = "";
  petNum = 0;
  petCount = 0;
  numItems = 6; // current :
                    //meat + seed 2
                    //leaf + seed 4
                    //water can 5
                    // ??? 6
  madePet = false;
  
   background1 = new SoundFile(this,"background1.wav");
   pet0 = new SoundFile(this, "pet0.mp3");
  
  //buttons
  //case 0
  start = new Button(width/2, height/2 - 150, 200, 100, 
                      color(165, 96, 27), color(106, 58, 10), 
                        "Start", 75, color(106, 58, 10));
  load = new Button(width/2, height/2, 200, 100, 
                      color(165, 96, 27), color(106, 58, 10), 
                        "Load", 75, color(106, 58, 10));
  info = new Button(width/2, height/2 + 150, 200, 100, 
                      color(165, 96, 27), color(106, 58, 10), 
                        "Info", 75, color(106, 58, 10));
     backgroundImg = new PImage[2];
     for(int i = 0; i < backgroundImg.length; i++){
       backgroundImg[i] = loadImage("background"+ i+ ".png");
     }
     backgroundAni = new Animation(backgroundImg, 0.1,.3);
                        
  //case 1
   recipe = new Button(width/2 - 75, 50, 150, 75, 
                      color(165, 96, 27), color(106, 58, 10), 
                        "Recipe", 50, color(106, 58, 10));
  shop = new Button(width/2 + 125, 50, 150, 75, 
                      color(165, 96, 27), color(106, 58, 10), 
                        "Shop", 50, color(106, 58, 10));
  info2 = new Button(width/2 - 275, 50, 150, 75, 
                      color(165, 96, 27), color(106, 58, 10), 
                        "Info", 50, color(106, 58, 10));
   collectPage = new Button(25, height/2, 50, 100, 
                      color(165, 96, 27), color(106, 58, 10), 
                        " ", 75, color(106, 58, 10));
    f1 = new Farm(width - 100,height/2,100,50);
    f2 = new Farm(width - 100,height/2 + 125,100,50);
    f3 = new Farm(width - 100,height/2 - 125,100,50);
    f4 = new Farm(width - 250,height/2,100,50);
    f5 = new Farm(width - 250,height/2 + 125,100,50);
    f6 = new Farm(width - 250,height/2 - 125,100,50);

 //first animation
  newStill = new PImage[2];
     newMR = new PImage[2];
     newML = new PImage[2];
     newEat = new PImage[2];
     newPU = new PImage[2];
     newLRT = new PImage[2];
     newLRB = new PImage[2];
     newLLT = new PImage[2];
     newLLB = new PImage[2];
     
 
   for(int i=0; i < newStill.length; i++){
      newStill[i] = loadImage("pet"+ petCount +"Still" + i +".png");
    }
    for(int i=0; i < newMR.length; i++){
      newMR[i] = loadImage("pet"+ petCount +"MoveRight" + i +".png");
    }
    for(int i=0; i < newML.length; i++){
      newML[i] = loadImage("pet"+ petCount +"MoveLeft" + i +".png");
    }
    for(int i=0; i < newEat.length; i++){
      newEat[i] = loadImage("pet"+ petCount +"Eat" + i +".png");
    }
    for(int i=0; i < newPU.length; i++){
      newPU[i] = loadImage("pet"+ petCount +"Pickup" + i + "Hand" + hand +".png");
    }
    for(int i=0; i < newLRT.length; i++){
      newLRT[i] = loadImage("pet"+ petCount +"EyeFollowRT" + i +".png");
    }
    for(int i=0; i < newLRB.length; i++){
      newLRB[i] = loadImage("pet"+ petCount +"EyeFollowRB" + i +".png");
    }
    for(int i=0; i < newLLT.length; i++){
      newLLT[i] = loadImage("pet"+ petCount +"EyeFollowLT" + i +".png");
    }
    for(int i=0; i < newLLB.length; i++){
      newLLB[i] = loadImage("pet"+ petCount +"EyeFollowLB" + i +".png");
    }
    
    float scale = 0.08;
    float temp = 0.08;
    
    stillAni = new Animation(newStill,temp, scale);
    moveRightAni = new Animation(newMR, temp, scale);
    moveLeftAni = new Animation(newML, temp, scale);
    eatAni = new Animation(newEat, temp, scale);
    pickupAni = new Animation(newPU, temp, scale);
    lookRT = new Animation(newLRT, temp, scale);
    lookRB = new Animation(newLRB, temp, scale);
    lookLT = new Animation(newLLT, temp, scale);
    lookLB = new Animation(newLLB, temp, scale);
    
    stillAni.isAnimating = true;
    moveRightAni.isAnimating = true;
    moveLeftAni.isAnimating = true;
    eatAni.isAnimating = true;
    pickupAni.isAnimating = true;
    lookRT.isAnimating = true;
    lookRB.isAnimating = true;
    lookLT.isAnimating = true;
    lookLB.isAnimating = true;    
 
  //monsters
     pet = new Monster(width/4, height/2, 75, 75, 1,2, 8, stillAni,
  moveRightAni, moveLeftAni, eatAni, pickupAni, lookRT, lookRB, lookLT, lookLB, pet0);
  // pet.animation = stillAni or whatever other animation you want it to be
  
  //items
  coin = new Item(0,width - 60, 50,150,150, loadImage("coin.png"), width - 110, 50, 70);
  meat = new Item(0,width/2 - 60,height - 50,150,140, loadImage("Meat.png"), width/2 - 80, height - 35, 40);
  leaf = new Item(0,width/2 - 175,height - 60,150,150,loadImage("Leaf.png"),width/2 - 205, height - 35, 40);
  mSeed = new Item(32,width/2 + 70,height - 55,175,175, loadImage("MSeed.png"),width/2 + 40, height - 35, 40);
  lSeed = new Item(32,width/2 + 195,height - 55,175,175, loadImage("LSeed.png"),width/2 + 165, height - 35, 40);
}

void draw() {
 backgroundAni.display(width/2,height/2); // make background function (use it in every area)

   if(background1.isPlaying() == false){
     background1.play();
   }

  switch(state) {
            /// CASES
                  // 0 = start screen
                  // 1 = main game
                  // 2 = rebirth area
                  // 3 = recipe book
                  // 4 = shop
                  // 5 = load screen
                  // 6 = info page
                  // 7 = rebirth button page
    
  case 0:
    //start & Load Screen
    //ask about cursor
    
    start.render();
    load.render();
    info.render();
    if (mousePressed == true) {
      if (start.buttonPressed() == true) {
        //choose hand
        hand = 1;
        initializePet(petCount);
        state = 1;
      }
      else if(load.buttonPressed() == true){
        //load page
      }
      else if(info.buttonPressed() == true){
        // info page
      }
    }
   
    break;

  case 1:
    //main game play 
    main();
    int fud = pet.food - 2;
     int tar = pet.evolveTarget - 2;
     
    text(fud + "/" + tar, 100, height - 150);
    
    if (pet.evolve() == true ){
      petCount++;
      //animation for evolve
      //switch out animations and other vars we want to change
      if(petEvo.length() <= 2){
        if(pet.isBoth() == true){
       petEvo += "B";
      
       }
       if(pet.isLeaf() == true){
          petEvo += "L";
        
        }
       if(pet.isMeat() == true){
          petEvo += "M";
        }
      }
      else{
        petEvo = "";
      }
       if(petCount <= 2){
        switch(petEvo){
        case "":
            initializePet(0);
        break;
        
        case "M":
        initializePet(1);
        break;
        
        case "L":
       initializePet(3);
        break;
        
       case "B":
        initializePet(2);
        break;
        
       case "MM":
       initializePet(4);
       break;
       
       case "ML":
       initializePet(4);
       break;
       
       case "MB":
       initializePet(4);
       break;
       
       case "BB":
       initializePet(5);
       break;
       
       case "BM":
       initializePet(5);
       break;
       
       case "BL":
       initializePet(5);
       break;
       
       case "LL":
       initializePet(6);
       break;
       
       case "LM":
       initializePet(6);
       break;
       
       case "LB":
       initializePet(6);
       break;
      }
       }
    }
      
    
    break;

  case 2:
    //rebirth area (maybe multiple areas?)
     //when you collect(rebirth) a pet have a boolean to turn on pet in collection area
    break;

  case 3:
    //Recipe Book
    break;

  case 4:
    //shop
    break;
    
  case 5:
    //load screen
    break;
    
  case 6:
    //info page
    break;
   
  case 7:
  //rebirth button page
 
  
  break;
  }
  if(show1 == true){
   image(cursor,mouseX, mouseY);
  }
}

void main(){
    int invX = width/2 + 60 ;
    int invY = height - 50;
    int invW = 75;
    int invH = 75;
    
    int coinX = width - width/8 ;
    int coinY = 50;
    int coinW = 100;
    int coinH = 75;
   
    
  fill(149, 91, 18);
  stroke(color(106, 58, 10));
  rect(width/2, 50, width, 100); 
  rect(width/2, height - 50, width, 100);
  
  recipe.render();
  shop.render();
  info2.render();
  collectPage.render();

  for(int i = 0; i <= numItems/2; i += 1){
    fill(240,202,155);
    strokeWeight(5);
      rect(invX,invY,invW,invH, 15);
      invX += invW + 50;
  }
  invX = width/2 - 60;
   for(int i = 0; i < numItems/2; i += 1){
      rect(invX,invY,invW,invH, 15);
      invX -= invW + 50;  
  }
  
  //coin box
      rect(coinX, coinY, coinW, coinH, 15);
  
    if (mousePressed == true) {
      if (recipe.buttonPressed() == true) {
        state = 1;
      }
      else if(info2.buttonPressed() == true){
        //info page
      }
      else if(shop.buttonPressed() == true){
        // shop page
      }
      else if(collectPage.buttonPressed() == true){
        //rebirth pen page
      }
    }
    f6.render();
    f3.render();

   
    f4.render();
    f1.render();
    
    f2.render();
     f5.render();
     
    coin.render();
    pet.render();
    pet.move();
    pet.isStop();
    pet.wallDetect();
    meat.render();
    leaf.render();
    lSeed.render();
    mSeed.render();
}
void mousePressed(){
   if(f1.harvestTrue() == true){
     
     int harvestNum = f1.harvest();
     if(harvestNum == 1){
       leaf.addition();
     }
     if(harvestNum == 2){  
       meat.addition();  
     }
     
   }
    if(f2.harvestTrue() == true){
      int harvestNum = f2.harvest();
     if(harvestNum == 1){
       leaf.addition();
     }
     if(harvestNum == 2){
       meat.addition();
     }
   }
    if(f3.harvestTrue() == true){
      int harvestNum = f3.harvest();
     if(harvestNum == 1){
       leaf.addition();
     }
     if(harvestNum == 2){
       meat.addition();
     }
   }
    if(f4.harvestTrue() == true){
       int harvestNum = f4.harvest();
     if(harvestNum == 1){
       leaf.addition();
     }
     if(harvestNum == 2){
       meat.addition();
     }
   }
    if(f5.harvestTrue() == true){
      int harvestNum = f5.harvest();
     if(harvestNum == 1){
       leaf.addition();
     }
     if(harvestNum == 2){
       meat.addition();
     }
   }
    if(f6.harvestTrue() == true){
      int harvestNum = f6.harvest();
     if(harvestNum == 1){
       leaf.addition();
     }
     if(harvestNum == 2){
       meat.addition();
     }
   }
  if(pet.isPickupTrue() == true){
    pet.pickup();
    pet.makeNoise();
    show1 = false;
  }
  if(coin.isGrabbedTrue() == true){
    coin.makeGrabTrue();
  }
  if(meat.isGrabbedTrue() == true){
    meat.makeGrabTrue();
    pet.isLook(meat);
  }
  if(leaf.isGrabbedTrue() == true){
    leaf.makeGrabTrue();
    pet.isLook(leaf);
  }
  if(lSeed.isGrabbedTrue() == true){
    lSeed.makeGrabTrue();
  }
  if(mSeed.isGrabbedTrue() == true){
    mSeed.makeGrabTrue();
  }
}
void mouseDragged(){
  if(meat.isGrab() == true){
    meat.grab();
    pet.isLook(meat);
  }
  if(leaf.isGrab() == true){
    leaf.grab();
    pet.isLook(leaf);
  }
  if(lSeed.isGrab() == true){
    lSeed.grab();
  }
  if(mSeed.isGrab() == true){
    mSeed.grab();
  }
}

void mouseReleased(){
  pet.release();
  show1 = true;
  
   if(leaf.hitPet(pet) == true && leaf.amt > 0){
    pet.eatLeaf(leaf.amt);
    leaf.subtract();
  }
  else{
    pet.makeFoodFalse();
   
  }
  if(meat.hitPet(pet) == true && meat.amt > 0){
    pet.eatMeat(meat.amt);
    meat.subtract();
  }
  else{
    pet.makeFoodFalse();
  }
  if(lSeed.hitFarm(f1) == true && lSeed.amt > 0){
    f1.plantLeaf();
    lSeed.subtract();
  }
  if(lSeed.hitFarm(f2) == true && lSeed.amt > 0){
    f2.plantLeaf();
        lSeed.subtract();
  }
  if(lSeed.hitFarm(f3) == true && lSeed.amt > 0){
    f3.plantLeaf();
        lSeed.subtract();
  }
  if(lSeed.hitFarm(f4) == true && lSeed.amt > 0){
    f4.plantLeaf();
    lSeed.subtract();
  }
  if(lSeed.hitFarm(f5) == true && lSeed.amt > 0){
    f5.plantLeaf();
    lSeed.subtract();
  }
  if(lSeed.hitFarm(f6) == true && lSeed.amt > 0){
    f6.plantLeaf();
    lSeed.subtract();
  }
  if(mSeed.hitFarm(f1) == true && mSeed.amt > 0){
    f1.plantMeat();
    mSeed.subtract();
  }
  if(mSeed.hitFarm(f2) == true && mSeed.amt > 0){
    f2.plantMeat();
    mSeed.subtract();
  }
  if(mSeed.hitFarm(f3) == true && mSeed.amt > 0){
    f3.plantMeat();
    mSeed.subtract();
  }
  if(mSeed.hitFarm(f4) == true && mSeed.amt > 0){
    f4.plantMeat();
    mSeed.subtract();
  }
  if(mSeed.hitFarm(f5) == true && mSeed.amt > 0){
    f5.plantMeat();
    mSeed.subtract();
  }
  if(mSeed.hitFarm(f6) == true && mSeed.amt > 0){
    f6.plantMeat();
    mSeed.subtract();
  }
  coin.release();
  meat.release();
  leaf.release();
  lSeed.release();
  mSeed.release();
}

void initializePet( int petInt){
  // pet.animation = stillAni or whatever other animation you want it to be
  PImage[] newStill;
  PImage[] newMR;
  PImage[] newML;
  PImage[] newEat;
  PImage[] newPU;
  PImage[] newLRT;
  PImage[] newLRB;
  PImage[] newLLT;
  PImage[] newLLB;
  SoundFile noise;
  
     newStill = new PImage[2];
     newMR = new PImage[2];
     newML = new PImage[2];
     newEat = new PImage[2];
     newPU = new PImage[2];
     newLRT = new PImage[2];
     newLRB = new PImage[2];
     newLLT = new PImage[2];
     newLLB = new PImage[2];
     noise = new SoundFile(this, "pet0.mp3");
     
 
   for(int i=0; i < newStill.length; i++){
      newStill[i] = loadImage("pet"+ petInt +"Still" + i +".png");
    }
    for(int i=0; i < newMR.length; i++){
      newMR[i] = loadImage("pet"+ petInt +"MoveRight" + i +".png");
    }
    for(int i=0; i < newML.length; i++){
      newML[i] = loadImage("pet"+ petInt +"MoveLeft" + i +".png");
    }
    for(int i=0; i < newEat.length; i++){
      newEat[i] = loadImage("pet"+ petInt +"Eat" + i +".png");
    }
    for(int i=0; i < newPU.length; i++){
      newPU[i] = loadImage("pet"+ petInt +"Pickup" + i + "Hand" + hand +".png");
    }
    for(int i=0; i < newLRT.length; i++){
      newLRT[i] = loadImage("pet"+ petInt +"EyeFollowRT" + i +".png");
    }
    for(int i=0; i < newLRB.length; i++){
      newLRB[i] = loadImage("pet"+ petInt +"EyeFollowRB" + i +".png");
    }
    for(int i=0; i < newLLT.length; i++){
      newLLT[i] = loadImage("pet"+ petInt +"EyeFollowLT" + i +".png");
    }
    for(int i=0; i < newLLB.length; i++){
      newLLB[i] = loadImage("pet"+ petInt +"EyeFollowLB" + i +".png");
    }
    
    float scale = 0.08;
    float temp = 0.08;
    
    stillAni = new Animation(newStill,temp, scale);
    moveRightAni = new Animation(newMR, temp, scale);
    moveLeftAni = new Animation(newML, temp, scale);
    eatAni = new Animation(newEat, temp, scale);
    pickupAni = new Animation(newPU, temp, scale);
    lookRT = new Animation(newLRT, temp, scale);
    lookRB = new Animation(newLRB, temp, scale);
    lookLT = new Animation(newLLT, temp, scale);
    lookLB = new Animation(newLLB, temp, scale);
    
    stillAni.isAnimating = true;
    moveRightAni.isAnimating = true;
    moveLeftAni.isAnimating = true;
    eatAni.isAnimating = true;
    pickupAni.isAnimating = true;
    lookRT.isAnimating = true;
    lookRB.isAnimating = true;
    lookLT.isAnimating = true;
    lookLB.isAnimating = true;  

           pet.still = stillAni; 
           pet.moveR = moveRightAni;  
           pet.moveL = moveLeftAni;  
           pet.eat = eatAni;  
           pet.pickup = pickupAni;  
           pet.lookRT = lookRT; 
           pet.lookRB = lookRB; 
           pet.lookLT = lookLT; 
           pet.lookLB = lookLB; 
 
  
}
