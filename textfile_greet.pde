class textfile_gret {
  String[] storelines = loadStrings("text.txt"); // load  text from text.txt
  String storetext = join(storelines, " "); //store all text in one big string
  void displayText() { 
    textSize(24);
    textAlign(CENTER, CENTER);
    text(storetext, 30, 30, width - 30, height - 30);
    textAlign(LEFT, BASELINE);
  }
}
