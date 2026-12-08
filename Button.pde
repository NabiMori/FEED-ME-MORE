class Button {
  int x;
  int y;
  int w;
  int h;
  color cFill;
  color cStroke;
  
  String text;
  int textS;
  color tColor;
  
  Button(int sX, int sY, int sW, int sH, color f, color s, String sText, int sTextS, int sTC){
    x = sX;
    y = sY;
    w = sW;
    h = sH;
    cFill = f;
    cStroke = s;
    text = sText;
    textS = sTextS;
    tColor = sTC;
  }
  
  void render(){
    fill(cFill);
    stroke(cStroke);
    rect(x,y,w,h, 15);
    
    fill(tColor);
    textSize(textS);
    text(text, x,y);
  }
  
  boolean buttonPressed(){
    int top = y - h/2;
    int bot = y + h/2 ;
    int lef = x - w/2;
    int rig = x + w/2;
    
    if(mouseX >= lef
        && mouseX <= rig
        && mouseY >= top
        && mouseY <= bot){
         return true;
        }
    else{
      return false;
    }
  }
  
  
  
  
  
}
