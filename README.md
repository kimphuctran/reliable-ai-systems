# Reliable AI Systems: Federated, Explainable, and Physics-informed Intelligence

**English** · [Français](README.fr.md) · [Nederlands](README.nl.md) · [Tiếng Việt](README.vi.md)

Editor · Kim Phuc Tran  
Springer · Forthcoming 24 May 2027 · Springer Series in Reliability Engineering

[Book at Springer](https://link.springer.com/book/9783032484055) · [Launch experiment](https://kimphuctran.github.io/reliable-ai-systems/) · [Python model](lab.py) · [Exercises](EXERCISES.md) · [BibTeX](book.bib)

## Will a temperature model travel to a warmer factory?

Three sites share regression summaries to fit two models for the next minute. At a fourth site, change the air temperature or cooling rate and compare each model with carrying the last reading forward.

[![Federated thermal prediction experiment at its default settings](preview.webp)](https://kimphuctran.github.io/reliable-ai-systems/)

At site D, the raw forecast has a root mean squared error of 1.328 °C. The heat model gives 0.182 °C. Halve the cooling rate to check whether this advantage persists.

Compare site D with A–C. Change cooling while holding the ambient shift fixed. Which physical assumption has stopped transferring?

## Reproduce the example

[Download this lab](https://github.com/kimphuctran/reliable-ai-systems/archive/refs/heads/master.zip), extract the archive and open a terminal in the folder containing `lab.py`. Use Python 3.10 or later. The model uses only the standard library.

```sh
python lab.py
python lab.py --csv results.csv
python -m unittest -v
python lab.py --help
```

Open `index.html` to use the experiment offline. Select **Pin comparison**, move a slider and compare the new bars with the black marks. **Reproduce this setting in Python** gives the command for the selected values. The CSV contains unrounded model outputs.

To recompute all available settings and rebuild `index.html`, run `python tools/build.py` from the repository root. The build reads the [book record](book.json) and runs `lab.py` for each setting.

## Project history

This lab draws on my work in 2016–2023 on how prediction models respond to changing operating conditions. In 2026–2027 I prepared and shared this four-factory example so readers can test what happens when the new site is warmer or its cooling system behaves differently.  
— Kim Phuc Tran

## Book record

Print ISBN 978-3-032-48405-5 · eBook ISBN 978-3-032-48406-2

The credited names apply to the book. This independent teaching example uses synthetic data. It does not reproduce the book text or report findings from its chapters.

[All companion labs](https://kimphuctran.github.io/book-labs/) · [Books and edited proceedings](https://sites.google.com/view/kim-phuc-tran#h.xxx9knt3r6xg)
