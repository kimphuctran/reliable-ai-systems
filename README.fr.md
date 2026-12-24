# Reliable AI Systems: Federated, Explainable, and Physics-informed Intelligence

[English](README.md) · **Français** · [Nederlands](README.nl.md) · [Tiếng Việt](README.vi.md)

Sous la direction de · Kim Phuc Tran  
Springer · À paraître 24 mai 2027 · Springer Series in Reliability Engineering

[Fiche de l’ouvrage chez Springer](https://link.springer.com/book/9783032484055) · [Lancer l’expérience](https://kimphuctran.github.io/reliable-ai-systems/?lang=fr) · [Modèle Python](lab.py) · [Exercices](EXERCISES.md) · [BibTeX](book.bib)

## Un modèle de température reste-t-il valable dans une usine plus chaude ?

Trois sites partagent des statistiques de régression pour ajuster deux modèles de prévision à une minute. Sur un quatrième site, modifiez la température de l’air ou la vitesse de refroidissement et comparez chaque modèle à une prévision qui reprend la dernière mesure.

[![Aperçu de l’expérience avec les réglages initiaux](preview.webp)](https://kimphuctran.github.io/reliable-ai-systems/?lang=fr)

Sur le site D, la racine de l’erreur quadratique moyenne vaut 1,328 °C pour la prévision brute et 0,182 °C pour le modèle thermique. Divisez la vitesse de refroidissement par deux pour vérifier si cet avantage persiste.

Comparez le site D aux sites A à C. Modifiez le refroidissement sans changer l’écart de température ambiante. Quelle hypothèse physique n’est plus valable sur ce site ?

## Reproduire l’exemple

[Téléchargez l’atelier](https://github.com/kimphuctran/reliable-ai-systems/archive/refs/heads/master.zip), décompressez l’archive et ouvrez un terminal dans le dossier contenant `lab.py`. Utilisez Python 3.10 ou une version ultérieure. Le modèle repose uniquement sur la bibliothèque standard.

```sh
python lab.py
python lab.py --csv results.csv
python -m unittest -v
python lab.py --help
```

Pour travailler hors ligne, ouvrez `index.html`. Choisissez **Fixer la référence**, déplacez un curseur et comparez les nouvelles barres aux traits noirs. Le volet **Reproduire cette configuration en Python** indique la commande correspondant aux valeurs choisies. Le fichier CSV conserve les résultats sans arrondi.

Pour recalculer toutes les configurations et reconstruire `index.html`, lancez `python tools/build.py` à la racine du dépôt. Le script lit les [données bibliographiques](book.json) et exécute `lab.py` pour chaque configuration.

## Notice bibliographique

ISBN imprimé 978-3-032-48405-5 · ISBN numérique 978-3-032-48406-2

Les noms indiqués sont ceux des responsables de l’ouvrage. Cet exemple pédagogique indépendant utilise des données simulées. Il ne reproduit ni le texte du livre ni les résultats de ses chapitres.

[Tous les ateliers](https://kimphuctran.github.io/book-labs/?lang=fr) · [Livres et actes de conférences](https://sites.google.com/view/kim-phuc-tran#h.xxx9knt3r6xg)
