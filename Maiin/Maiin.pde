Word word;
Envelope myEnvelope;
PFont myFont;
textfile_gret textfile;

void setup() {
  size(600, 600);
  myFont = createFont("DejaVu Sans Mono", 32);
  textFont(myFont);
  word = new Word("Epic", width/2, height/2);
  textfile = new textfile_gret();
  myEnvelope = new Envelope(width/2, height/2, 300, 200);
}
int dy = 1;

void draw() {
  background(210, 240, 200);
    myEnvelope.drawEnvelope();
    word.yPosition -= dy;
    if (word.yPosition <= 30 || word.yPosition > height - 20) {
      dy = dy * -1;
    }    
    if (myEnvelope.isOpen) {
    textfile.displayText();}
  }


void mouseClicked() { 
  myEnvelope.isOpen = !myEnvelope.isOpen;  
  if (myEnvelope.isOpen) textfile.alpha = 0;
  }

