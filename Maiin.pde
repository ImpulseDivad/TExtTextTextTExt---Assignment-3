Word word;
PFont myFont;
int state;  // this program has two states so far

void setup() {
  size(600, 600);
  myFont = createFont("DejaVu Sans Mono", 32);
  textFont(myFont);
  word = new Word("Epic", width/2, height/2);
  
  state = 0;  // the initial stat is 0
}
int dy = 1;

void draw() {
  background(210, 240, 200);
  switch(state) {      // here a case distinction using a switch instruction
  case 0:
    word.yPosition -= dy;
    if (word.yPosition <= 30 || word.yPosition > height - 20) {
      dy = dy * -1;
    }    
    word.drawWord();
    break;
  case 1:
    word.drawLetters();
    for (Letter letter : word.letters) {
      letter.updateLetter();
    }
  }
}

void mouseClicked() { 
    state = 1 - state;   // the state changes on mouse click
}
