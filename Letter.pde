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
    textsize = int(random(20, 50));
 }
 
 void drawLetter(){
   pushMatrix();
   translate(xPosition, yPosition);
   fill(letterColor);
   textSize(textsize);
   text(myLetter, 0,0);
   popMatrix();
 }
 
 void updateLetter(){
    xPosition += random(-1, 1);
    yPosition += random(-1, 1);
    textsize += int(random(-1, 1));
    if (textsize < 10) {
      textsize = 10;
    }
 }
 
}
