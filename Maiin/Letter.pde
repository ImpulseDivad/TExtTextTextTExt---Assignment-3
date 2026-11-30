class Letter {
  
 char myLetter;
 float xPosition, yPosition;
 color letterColor;
 int textsize;
 
 Letter (char letter, float xPosition, float yPosition) {
    myLetter = letter;
    this.xPosition = xPosition;
    this.yPosition = yPosition;
    letterColor = color( int(random(150,250)), int(random(50)), int(random(150,200)));
    textsize = 50;
 }
 
 void drawLetter(){
   pushMatrix();
   translate(xPosition, yPosition);
   fill(letterColor);
   textSize(textsize);
   text(myLetter, 0,0);
   popMatrix();
 }
 
 
}
