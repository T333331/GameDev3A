import gifAnimation.*;

Gif Animation;
Button [] buttons = new Button[4];

ToneGenerator Tones;

int [] Sentence = new int[16];
int posInSentence = 0;
int timeOut = 0;
int currentSentenceLength = 0;
int TalkTime = 420;

boolean Turn = true;
boolean isWrong = false;
PImage Joshua;

void setup () {
  size(600, 600);
Animation = new Gif(this, "JoshuaBlinks (1).gif");
Animation.play();

  buttons[0] = new Button(0, 0, 0, 300, #FF1C2B);
  buttons[1] = new Button(1, 300, 0, 300, #1772FF);
  buttons[2] = new Button(2, 0, 300, 300, #02A500);
  buttons[3] = new Button(3, 300, 300, 300, #FFF708);

  Tones = new ToneGenerator(this);

  startAgain();
  Joshua = loadImage("JoshuaBlinks.png");
}


void draw () {
  Tones.checkTime();

  if (Tones.isPlaying == false) setLightsOff();

  if (Turn)Says();

  for (Button currentButton : buttons) {
    currentButton.display();
  }
  
  fill(0);
  textSize(40);
  textAlign(CENTER, CENTER);
  // Just to be clear, I'll be using images here 
  if(Turn) {
    image(Joshua, 450,0);
    if(currentSentenceLength == 0) text("Joshua starts :p", width/2, height/2); else
  text("joosuas turn", width/2, height/2);
  } else {image(Animation, 450, 0);
  text("ur turn", width/2, height/2);
  }
  
}

void Says() {
  if (millis() >= timeOut) {


    int Word = Sentence[posInSentence];
    Tones.playTone(Word, TalkTime);
    buttons[Word].isLightOn = false;

    if (posInSentence < currentSentenceLength) {
      posInSentence++;
    } else {
      Turn = false;
      posInSentence = 0;
    }

    //if (posInSentence>Sentence.length) {
    //  posInSentence = 0;
    //}

    timeOut = millis() + TalkTime + 100;
  }
}

void mousePressed () {

  if (Turn == false) {
    for (Button currentButton : buttons) {
      if (currentButton.isMouseOver() == true) {

        currentButton.isLightOn = false;

        if (Sentence[posInSentence] != currentButton.myID) {
          Tones.playTone(4, 420);
          isWrong = true;
        } else {
          Tones.playTone(currentButton.myID, 420 );
        }
      }
    }
  }
}

void mouseReleased() {

  if (Turn == false) {

    Tones.stopTone();
    setLightsOff();

    if (isWrong) {
      
      startAgain();
      isWrong = false;
    } else {

      if (posInSentence < currentSentenceLength) {
        posInSentence++;
        println(posInSentence);
      } else {

        if(currentSentenceLength == Sentence.length -1) {
        println("ya won");
        startAgain();
        } else {
        
        
        currentSentenceLength++;
        
        if(currentSentenceLength < 4) TalkTime = 420;
        else if(currentSentenceLength < 10) TalkTime = 320;
        else TalkTime = 220;
        
        posInSentence = 0;
        
        timeOut = millis() + 1000;
        
        Turn = true;
      }}
    }
  }
}

void setLightsOff() {
  for (Button currentButton : buttons) {
    currentButton.isLightOn = true;
  }
}

void startAgain() {
NewSentence();
timeOut = millis() + 1000;
Turn = true;
}



void NewSentence() {
  for (int i = 0; i<Sentence.length; i++) {
    Sentence[i] = int(random(0, 4));
  }

  posInSentence = 0;
  currentSentenceLength = 0;
  println(join(nf(Sentence, 0), ","));
}
