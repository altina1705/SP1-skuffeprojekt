PImage[][] flags;  

String[][] groups = {
  {"RUSSIA", "SAUDI ARABIA", "EGYPT", "URUGUAY"},   // A
  {"PORTUGAL", "SPAIN", "MOROCCO", "IRAN"},         // B
  {"FRANCE", "AUSTRALIA", "PERU", "DENMARK"},       // C
  {"ARGENTINA", "ICELAND", "CROATIA", "NIGERIA"}    // D
};

String[] groupNames = {"GROUP A", "GROUP B", "GROUP C", "GROUP D"};

// alle images tilføjes
String[][] flagFiles = {
  {"russia.png", "saudiarabia.png", "egypt.png", "uruguay.png"},
  {"portugal.png", "spain.png", "morocco.png", "iran.png"},
  {"france.png", "australia.png", "peru.png", "denmark.png"},
  {"argentina.png", "iceland.png", "croatia.png", "nigeria.png"}
};

void setup() {
  size(700, 600);
  background(0);
  textSize(18);
  textAlign(LEFT, CENTER);

// load alle flag
  flags = new PImage[groups.length][4];
  for (int g = 0; g < groups.length; g++) {
    for (int i = 0; i < groups[g].length; i++) {
      flags[g][i] = loadImage(flagFiles[g][i]);  // load billede fra data-mappen
    }
  }

  drawLayout();
}

void drawLayout() {
// baggrundsrektangler (blå)
  fill(#2F3889);
  rect(15, 0, 330, 280);   // venstre top (A)
  rect(350, 0, 330, 280);  // højre top  (C)
  rect(15, 300, 330, 280); // venstre bund (B)
  rect(350, 300, 330, 280);// højre bund  (D)

  drawGroups();
}

void drawGroups() {
  int rectW = 300;
  int rectH = 35;
  int spacing = 8;
  int flagW = 40;
  int flagH = 28;

  // rækkefølge A (0), B (1), C (2), D (3)
  int[][] positions = {
    {0, 0}, // A: col=0, row=0
    {0, 1}, // B: col=0, row=1
    {1, 0}, // C: col=1, row=0
    {1, 1}  // D: col=1, row=1
  };

  for (int g = 0; g < groups.length; g++) {
    int col = positions[g][0];
    int row = positions[g][1];

    int startX = 30 + col * 335;
    int startY = 40 + row * 300;

// overskrift boks (hvid)
    fill(#F2F3FA);
    rect(startX, startY, rectW, 30);

// overskrift tekst (gul skrift)
    fill(#FFD700);
    text(groupNames[g], startX + 10, startY + 15);

// lande + flag
    for (int i = 0; i < groups[g].length; i++) {
      int y = startY + 50 + i * (rectH + spacing);

      fill(#F2F3FA);
      rect(startX, y, rectW, rectH);

// flag centreret lodret i boksen
      if (flags[g][i] != null) {
        float flagY = y + (rectH - flagH)/2; // centrer lodret
        image(flags[g][i], startX + 5, flagY, flagW, flagH);
      }

// tekst til højre for flaget, også centreret lodret
      fill(0);
      text(groups[g][i], startX + 55, y + rectH/2);
    }
  }
}
