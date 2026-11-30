Word[] word;
Envelope myEnvelope;
PFont myFont;
textfile_gret textfile;

void setup() {
  size(600, 600);
  myFont = createFont("DejaVu Sans Mono", 32);
  textFont(myFont);
  textfile = new textfile_gret();
  word = new Word[10];
  for (int i = 0; i < word.length; i++) {
    word[i] = new Word(textfile.randomWord(), width/2, height/2 + i*30); 
    
  }

  myEnvelope = new Envelope(width/2, height/2, 300, 200);
}
int dy = 1;
void draw() {
  background(210, 240, 200);
    for (int i = 0; i < word.length; i++) {
      word[i].drawWord();
    }
    myEnvelope.drawEnvelope();
    for (int i = 0; i < word.length; i++) {
      word[i].yPosition -= dy;
      if (word[i].yPosition <= 30 || word[i].yPosition > height - 20) {
      dy = dy * -1;
    }
    
    }    
    if (myEnvelope.isOpen) {
    textfile.displayText();}
  }


void mouseClicked() { 
  myEnvelope.isOpen = !myEnvelope.isOpen;  
  if (myEnvelope.isOpen) textfile.alpha = 0;
  }

