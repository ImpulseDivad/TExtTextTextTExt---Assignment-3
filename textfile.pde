class textfile_greet {
    //load in text from text.txt
String [] storelines = loadStrings("text.txt");

//store all text in one big string
String storetext = join(storelines, " ");

//seperate on " " for having every word apart
String [] storestrings = split(storetext, " ");

}