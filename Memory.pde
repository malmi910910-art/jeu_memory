import processing.sound.*;

Menu menu;
Jeu jeu;

void setup() {
  size(800, 900);
  rectMode(CORNER);
  imageMode(CENTER);
  textAlign(CENTER, CENTER);

  menu = new Menu(this);
}

void draw() {
  background(135, 206, 235);

  dessinerFond();

  if (menu.getEcran() == 2 && jeu != null) {
    jeu.mettreAJour();
    jeu.afficher();
    menu.btnRetour.afficher();

    if (jeu.estGagne()) {
      menu.setEcran(3);
    }
  } else {
    menu.afficher();
  }
}

void mousePressed() {
  if (menu.getEcran() == 2 && jeu != null) {
    jeu.clic(mouseX, mouseY);

    if (menu.btnRetour.estClique()) {
      menu.setEcran(0);
      jeu = null;
    }
  } else {
    menu.gererClic();
  }
}

void dessinerFond() {
  fill(255, 220, 70);
  noStroke();
  circle(width/2, 150, 200);

  fill(255, 235, 100, 150);
  for (int i = 0; i < 12; i++) {
    float angle = radians(i * 30);
    pushMatrix();
    translate(width/2, 150);
    rotate(angle);
    ellipse(0, -120, 40, 80);
    popMatrix();
  }

  dessinerNuage(150, 80);
  dessinerNuage(width - 150, 100);
  dessinerNuage(100, height/2 - 50);
  dessinerNuage(width - 120, height/2);

  fill(120, 195, 90);
  rect(0, height - 150, width, 150);


  // Fleurs
  dessinerFleur(80, height - 80, color(255, 150, 180));
  dessinerFleur(150, height - 60, color(255, 200, 100));
  dessinerFleur(width - 100, height - 70, color(255, 150, 180));
  dessinerFleur(width - 180, height - 90, color(255, 180, 220));
  dessinerFleur(220, height - 100, color(255, 200, 100));
  dessinerFleur(width - 250, height - 65, color(255, 150, 180));
}




void dessinerNuage(float x, float y) {
  fill(255);
  noStroke();
  ellipse(x, y, 80, 60);
  ellipse(x - 35, y + 5, 60, 50);
  ellipse(x + 35, y + 5, 60, 50);
}

void dessinerFleur(float x, float y, color c) {
  stroke(90, 160, 70);
  strokeWeight(3);
  line(x, y, x, y + 25);
  noStroke();

  fill(c);
  for (int i = 0; i < 6; i++) {
    float angle = radians(i * 60);
    float px = x + cos(angle) * 12;
    float py = y + sin(angle) * 12;
    circle(px, py, 15);
  }
}
