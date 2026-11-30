class textfile_gret {
  String[] storelines = loadStrings(sketchPath("Data/text.txt"));
  String storetext = join(storelines, " "); //store all text in one big string
  int alpha = 0;
  float x = width/2;
  float y = height/2;

  String randomWord() {
    String[] words = splitTokens(storetext, " ,.!?");
    return words[int(random(words.length))];
  }

  void displayText() { 
    fill(0, alpha += 5);
    textSize(24);
    rectMode(CENTER);
    textAlign(CENTER, CENTER);
    text(storetext, x, y, width - 30, height - 30);
    textAlign(LEFT, BASELINE);
  }

  void mouseDragged() {
    x = mouseX;
    y = mouseY;
  }
}