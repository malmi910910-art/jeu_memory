class Menu {
  Memory parent;
  int ecranActuel = 0; 
  // 0 = Menu principal
  // 1 = Choix niveau
  // 2 = Jeu
  // 3 = Victoire
  // 4 = Sous-menu FACILE

  // Boutons généraux
  Bouton btnJouer, btnFacile, btnMoyen, btnDifficile, btnRetour;

  // Sous-menu FACILE
  Bouton btnFacileClassique, btnFacileSon;

  // Victoire
  Bouton btnRejouer, btnMenuPrincipal;

  // Pour relancer la même grille
  String dernierFichier = "";
  int dernierNbPaires = 0;
  boolean dernierModeSon = false;

  Menu(Memory p) {
    parent = p;

    // --- MENU PRINCIPAL ---
    btnJouer = new Bouton(parent.width/2 - 120, parent.height/2 - 10, 240, 65, "JOUER !");
    btnJouer.setCouleurs(color(255, 140, 180), color(255, 170, 200));

    // --- CHOIX NIVEAU ---
    btnFacile = new Bouton(parent.width/2 - 100, 315, 200, 60, "FACILE");
    btnFacile.setCouleurs(color(130, 210, 110), color(160, 230, 140));

    btnMoyen = new Bouton(parent.width/2 - 100, 465, 200, 60, "MOYEN");
    btnMoyen.setCouleurs(color(255, 200, 100), color(255, 220, 130));

    btnDifficile = new Bouton(parent.width/2 - 100, 615, 200, 60, "DIFFICILE");
    btnDifficile.setCouleurs(color(255, 130, 130), color(255, 160, 160));

    btnRetour = new Bouton(50, parent.height - 80, 150, 50, "RETOUR");
    btnRetour.setCouleurs(color(150, 180, 230), color(180, 200, 250));

    // --- SOUS-MENU FACILE ---
    btnFacileClassique = new Bouton(parent.width/2 - 150, 350, 300, 70, "IMAGE / IMAGE");
    btnFacileSon       = new Bouton(parent.width/2 - 150, 500, 300, 70, "SON / IMAGE");

    // --- VICTOIRE ---
    btnRejouer = new Bouton(parent.width/2 - 110, parent.height/2 + 20, 220, 60, "REJOUER !");
    btnRejouer.setCouleurs(color(130, 210, 110), color(160, 230, 140));

    btnMenuPrincipal = new Bouton(parent.width/2 - 110, parent.height/2 + 100, 220, 60, "MENU");
    btnMenuPrincipal.setCouleurs(color(150, 180, 230), color(180, 200, 250));
  }

  // -------------------------
  // AFFICHAGE DES ÉCRANS
  // -------------------------
  void afficher() {
    if (ecranActuel == 0) afficherMenuPrincipal();
    else if (ecranActuel == 1) afficherSelectionNiveau();
    else if (ecranActuel == 4) afficherChoixFacile();
    else if (ecranActuel == 3) afficherVictoire();
  }

  void afficherMenuPrincipal() {
    textAlign(CENTER, CENTER);
    textSize(90);

    fill(100, 150, 200, 100);
    text("MEMORY", parent.width/2 + 4, 240 + 4);

    fill(255);
    text("MEMORY", parent.width/2, 240);

    btnJouer.afficher();
  }

  void afficherSelectionNiveau() {
    textAlign(CENTER, CENTER);
    textSize(50);

    fill(100, 150, 200, 100);
    text("CHOISIS TON NIVEAU", parent.width/2 + 3, 110 + 3);

    fill(255);
    text("CHOISIS TON NIVEAU", parent.width/2, 110);

    btnFacile.afficher();
    fill(60, 120, 60);
    text("12 cartes - 6 paires", parent.width/2, 400);

    btnMoyen.afficher();
    fill(180, 100, 40);
    text("16 cartes - 8 paires", parent.width/2, 550);

    btnDifficile.afficher();
    fill(180, 60, 60);
    text("24 cartes - 12 paires", parent.width/2, 700);

    btnRetour.afficher();
  }

  void afficherChoixFacile() {
    textAlign(CENTER, CENTER);
    fill(255);
    textSize(50);
    text("MODE FACILE", parent.width/2, 150);

    textSize(28);
    fill(80);
    text("Choisis le type de paires :", parent.width/2, 250);

    btnFacileClassique.afficher();
    btnFacileSon.afficher();
    btnRetour.afficher();
  }

  void afficherVictoire() {
    fill(0, 0, 0, 150);
    rect(0, 0, parent.width, parent.height);

    fill(255);
    stroke(255, 200, 100);
    strokeWeight(10);
    rect(parent.width/2 - 200, parent.height/2 - 200, 400, 400, 40);

    textAlign(CENTER, CENTER);
    fill(255, 120, 150);
    textSize(60);
    text("BRAVO !", parent.width/2, parent.height/2 - 120);

    fill(80);
    textSize(24);
    text("Partie terminée !", parent.width/2, parent.height/2 - 50);

    int coups = (parent.jeu != null) ? parent.jeu.coups : 0;
    text("Nombre de coups : " + coups, parent.width/2, parent.height/2 - 10);

    btnRejouer.afficher();
    btnMenuPrincipal.afficher();
  }

  // -------------------------
  // GESTION DES CLICS
  // -------------------------
  void gererClic() {

    // MENU PRINCIPAL
    if (ecranActuel == 0 && btnJouer.estClique()) {
      ecranActuel = 1;
    }

    // CHOIX NIVEAU
    else if (ecranActuel == 1) {
      if (btnFacile.estClique()) ecranActuel = 4;
      else if (btnMoyen.estClique()) lancerJeu("partie12.txt", false, 8);
      else if (btnDifficile.estClique()) lancerJeu("partie13.txt", false, 12);
      else if (btnRetour.estClique()) ecranActuel = 0;
    }

    // SOUS-MENU FACILE
    else if (ecranActuel == 4) {
      if (btnFacileClassique.estClique()) lancerJeu("partie1.txt", false, 6);
      else if (btnFacileSon.estClique()) lancerJeu("partie2.txt", true, 6);
      else if (btnRetour.estClique()) ecranActuel = 1;
    }

    // VICTOIRE
    else if (ecranActuel == 3) {
      if (btnRejouer.estClique()) {
        parent.jeu = new Jeu(parent, dernierFichier, dernierNbPaires, dernierModeSon);
        ecranActuel = 2;
      }
      else if (btnMenuPrincipal.estClique()) {
        ecranActuel = 0;
        parent.jeu = null;
      }
    }
  }

  // -------------------------
  // LANCEMENT DU JEU
  // -------------------------
  void lancerJeu(String fichier, boolean modeSon, int nbPaires) {
    parent.jeu = new Jeu(parent, fichier, nbPaires, modeSon);
    ecranActuel = 2;

    dernierFichier = fichier;
    dernierNbPaires = nbPaires;
    dernierModeSon = modeSon;
  }

  int getEcran() { return ecranActuel; }
  void setEcran(int e) { ecranActuel = e; }
}
