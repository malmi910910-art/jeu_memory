class Jeu {
  ArrayList<Carte> cartes = new ArrayList<Carte>();

  Carte c1 = null;
  Carte c2 = null;

  boolean bloquer = false;
  int timer = 0;
  int coups = 0;

  boolean imageSon;
  PApplet app;
  int nbPaires;

  Jeu(PApplet app, String fichier, int nbPaires, boolean imageSon) {
    this.app = app;
    this.imageSon = imageSon;
    this.nbPaires = nbPaires;
    chargerCartes(fichier, nbPaires);
  }

  void chargerCartes(String fichier, int nbPaires) {
    cartes.clear();

    String[] lignes = app.loadStrings(fichier);
    ArrayList<Carte> temp = new ArrayList<Carte>();
    int id = 0;

    for (String ligne : lignes) {
      if (id >= nbPaires) break;

      String[] parts = split(ligne, ';');
      String val1 = split(parts[0], ':')[1];
      String val2 = split(parts[1], ':')[1];

      temp.add(new Carte(app.loadImage(val1), id));

      if (imageSon)
        temp.add(new Carte(new SoundFile(app, val2), id));
      else
        temp.add(new Carte(app.loadImage(val2), id));

      id++;
    }

    for (int i = temp.size() - 1; i > 0; i--) {
      int j = int(random(i + 1));
      Carte c = temp.get(i);
      temp.set(i, temp.get(j));
      temp.set(j, c);
    }

    int cols, rows;

    if (nbPaires == 12) {
      cols = 6;
      rows = 4;
    } else {
      int total = temp.size();
      cols = ceil(sqrt(total));
      rows = ceil(total / float(cols));
    }

    float taille = 90;
    float espace = 10;

    float grilleW = cols * (taille + espace) - espace;
    float grilleH = rows * (taille + espace) - espace;

    float startX = app.width/2 - grilleW/2;
    float startY = app.height/2 - grilleH/2;

    if (nbPaires == 6) startY += 40;
    if (nbPaires == 8) startY += 30;

    for (int i = 0; i < temp.size(); i++) {
      int cx = i % cols;
      int cy = i / cols;

      Carte c = temp.get(i);
      c.x = startX + cx * (taille + espace);
      c.y = startY + cy * (taille + espace);
      c.w = taille;
      c.h = taille;

      if (nbPaires == 12) c.masqueActif = true;

      cartes.add(c);
    }
  }

  void afficher() {
    for (Carte c : cartes) c.afficher();

    fill(0);
    textSize(20);
    text("Coups : " + coups, 80, 20);
  }

  void clic(float mx, float my) {
    if (bloquer) return;

    for (Carte c : cartes) {
      if (!c.trouvee && !c.retournee && c.contient(mx, my)) {
        c.retournee = true;

        if (imageSon && c.son != null) c.son.play();

        if (c1 == null) c1 = c;
        else {
          c2 = c;
          coups++;
          bloquer = true;
          timer = millis();
        }
        break;
      }
    }
  }

  void mettreAJour() {
    if (bloquer && millis() - timer > 900) {
      if (c1.id == c2.id) {
        c1.trouvee = true;
        c2.trouvee = true;
      } else {
        c1.retournee = false;
        c2.retournee = false;
      }

      c1 = null;
      c2 = null;
      bloquer = false;
    }
  }

  boolean estGagne() {
    int pairesTrouvees = 0;
    for (Carte c : cartes) if (c.trouvee) pairesTrouvees++;
    return pairesTrouvees == cartes.size() && !bloquer;
  }
}
