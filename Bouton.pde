class Bouton {
  float x, y, largeur, hauteur;
  String texte;
  color couleurNormale;
  color couleurSurvol;

  Bouton(float x, float y, float largeur, float hauteur, String texte) {
    this.x = x;
    this.y = y;
    this.largeur = largeur;
    this.hauteur = hauteur;
    this.texte = texte;

    couleurNormale = color(100, 200, 255);
    couleurSurvol = color(150, 230, 255);
  }

  void afficher() {
    fill(0, 0, 0, 50);
    noStroke();
    rect(x + 4, y + 4, largeur, hauteur, 30);

    fill(estSurvole() ? couleurSurvol : couleurNormale);
    stroke(255, 255, 255, 200);
    strokeWeight(4);
    rect(x, y, largeur, hauteur, 30);
    noStroke();

    fill(255);
    textSize(28);
    textAlign(CENTER, CENTER);
    text(texte, x + largeur/2, y + hauteur/2);
  }

  boolean estSurvole() {
    return mouseX > x && mouseX < x + largeur &&
           mouseY > y && mouseY < y + hauteur;
  }

  boolean estClique() {
    return estSurvole();
  }

  void setCouleurs(color normale, color survol) {
    couleurNormale = normale;
    couleurSurvol = survol;
  }
}
