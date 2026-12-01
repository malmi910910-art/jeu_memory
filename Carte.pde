class Carte {
  float x, y, w, h;
  PImage img;
  SoundFile son;
  int id;

  boolean retournee = false;
  boolean trouvee = false;

  boolean masqueActif = false;
  PImage maskedImg;

  Carte(PImage img, int id) {
    this.img = img;
    this.id = id;
  }

  Carte(SoundFile son, int id) {
    this.son = son;
    this.id = id;
  }

  void afficher() {

    noStroke();
    fill(0, 40);
    rect(x + 4, y + 4, w, h, 20);

    if (retournee || trouvee) {
      fill(255);
      stroke(200);
      strokeWeight(2);
      rect(x, y, w, h, 20);

      if (img != null) {
        if (masqueActif) afficherImageMasquee();
        else image(img, x + w/2, y + h/2, w * 0.85, h * 0.85);
      }

      if (son != null) {
        fill(80);
        textAlign(CENTER, CENTER);
        textSize(22);
        text("SON", x + w/2, y + h/2);
      }

    } else {
      fill(100, 200, 255);
      stroke(255);
      strokeWeight(4);
      rect(x, y, w, h, 20);

      noStroke();
      fill(255, 100);
      ellipse(x + w/2, y + h/2, w * 0.5, w * 0.5);

      fill(255);
      textAlign(CENTER, CENTER);
      textSize(w * 0.4);
      text("?", x + w/2, y + h/2);
    }

    if (trouvee) {
      stroke(0, 255, 0);
      strokeWeight(4);
      noFill();
      rect(x, y, w, h, 20);
    }
  }

  void afficherImageMasquee() {
    if (maskedImg == null) {
      maskedImg = creerMasqueArrondi(img, int(w * 0.85), int(h * 0.85), 25);
    }
    image(maskedImg, x + w/2, y + h/2);
  }

  PImage creerMasqueArrondi(PImage source, int largeur, int hauteur, int rayon) {
    PImage resized = source.copy();
    resized.resize(largeur, hauteur);

    PGraphics mask = createGraphics(largeur, hauteur);
    mask.beginDraw();
    mask.background(0);
    mask.fill(255);
    mask.noStroke();
    mask.rect(0, 0, largeur, hauteur, rayon);
    mask.endDraw();

    resized.mask(mask);
    return resized;
  }

  boolean contient(float mx, float my) {
    return mx > x && mx < x + w && my > y && my < y + h;
  }
}
