class textfile_gret {
  String[] storelines = loadStrings(sketchPath("Data/text.txt"));
  String storetext = join(storelines, " "); //store all text in one big string
  int alpha = 0;

  String randomWord() {
    String[] words = splitTokens(storetext, " ,.!?");
    return words[int(random(words.length))];
  }

  void displayText() { 
    fill(0, alpha += 5);
    textSize(24);
    textAlign(CENTER, CENTER);
    text(storetext, width/2, height/2, width - 30, height - 30);
    textAlign(LEFT, BASELINE);
  }
}