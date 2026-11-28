class Word {
  
 String myWord;
 float xPosition, yPosition;
 Letter [] letters;
int letteroffset = 200;
 Word (String word, float xPosition, float yPosition) {
    myWord = word;
    this.xPosition = xPosition;
    this.yPosition = yPosition;
    letters = new Letter [myWord.length()];
    
    // split te word in an array of the individual letters
    for(int i = 0; i< letters.length; i++) {
      letters[i] = new Letter (myWord.charAt(i), width/2 + i * 20 - 50, height/2);
    }
 }
 
 void drawWord(){
   pushMatrix();
   translate(xPosition, yPosition);
   fill(200,10,200);
   textSize(35);
   textAlign(CENTER, BOTTOM);
   text(myWord, 0,0);
   popMatrix();
 }
 
 void drawLetters(){
   for(int i = 0; i< letters.length; i++) {
      letters[i].drawLetter();
    } 
 }
 void letterFall() {
  for (int i = 0; i < letters.length; i++) {
    yPosition += random(1, 5);
    xPosition += random(-2, 2);
  }
 }
 
 void updateWord(){
  for(int i = 0; i< letters.length; i++) {
      letters[i].updateLetter();
    }
 }
 
 
}
