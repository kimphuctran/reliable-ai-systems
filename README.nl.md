# Reliable AI Systems: Federated, Explainable, and Physics-informed Intelligence

[English](README.md) · [Français](README.fr.md) · **Nederlands** · [Tiếng Việt](README.vi.md)

Redacteur · Kim Phuc Tran  
Springer · Te verschijnen 24 mei 2027 · Springer Series in Reliability Engineering

[Boek bij Springer](https://link.springer.com/book/9783032484055) · [Experiment starten](https://kimphuctran.github.io/reliable-ai-systems/?lang=nl) · [Pythonmodel](lab.py) · [Oefeningen](EXERCISES.md) · [BibTeX](book.bib)

## Werkt een temperatuurmodel ook in een warmere fabriek?

Drie locaties delen samenvattende regressiestatistieken om twee modellen voor de volgende minuut te schatten. Verander op een vierde locatie de luchttemperatuur of de koelsnelheid en vergelijk elk model met een voorspelling die de laatste meting overneemt.

[![Voorbeeld van het experiment met de standaardinstellingen](preview.webp)](https://kimphuctran.github.io/reliable-ai-systems/?lang=nl)

Op locatie D bedraagt de wortel van de gemiddelde kwadratische fout 1,328 °C voor de ruwe voorspelling en 0,182 °C voor het thermische model. Halveer de koelsnelheid en ga na of het voordeel blijft bestaan.

Vergelijk locatie D met A–C. Wijzig de koeling en houd de verandering in omgevingstemperatuur constant. Welke natuurkundige aanname geldt hier niet meer?

## Het voorbeeld reproduceren

[Download het practicum](https://github.com/kimphuctran/reliable-ai-systems/archive/refs/heads/master.zip), pak het archief uit en open een terminal in de map met `lab.py`. Gebruik Python 3.10 of hoger. Het model gebruikt alleen de standaardbibliotheek.

```sh
python lab.py
python lab.py --csv results.csv
python -m unittest -v
python lab.py --help
```

Open `index.html` om offline te werken. Kies **Vergelijking vastzetten**, verplaats een schuifregelaar en vergelijk de nieuwe balken met de zwarte streepjes. Onder **Deze instellingen in Python reproduceren** vind je de opdracht voor de gekozen waarden. Het CSV-bestand bevat de onafgeronde resultaten.

Voer in de hoofdmap van de repository `python tools/build.py` uit om alle instellingen opnieuw door te rekenen en `index.html` opnieuw op te bouwen. Het script leest de [boekgegevens](book.json) en voert voor elke instelling `lab.py` uit.

## Boekgegevens

ISBN gedrukt boek 978-3-032-48405-5 · ISBN e-boek 978-3-032-48406-2

De naamsvermelding heeft betrekking op het boek. Dit zelfstandige lesvoorbeeld gebruikt gesimuleerde gegevens. Het bevat geen tekst of onderzoeksresultaten uit de hoofdstukken.

[Alle practica](https://kimphuctran.github.io/book-labs/?lang=nl) · [Boeken en conferentiebundels](https://sites.google.com/view/kim-phuc-tran#h.xxx9knt3r6xg)
