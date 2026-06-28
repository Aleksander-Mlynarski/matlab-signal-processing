# Przetwarzanie Sygnałów Cyfrowych (PSC)

Kolekcja laboratoriów z kursu **Przetwarzanie Sygnałów Cyfrowych** — implementacje w MATLAB Live Scripts, sprawozdania z wykresami i wnioskami.

**Autor:** Aleksander Młynarski · AGH · grupa 5 · 2025/2026

---

## O projekcie

Projekt obejmuje pełny cykl analizy sygnałów: od podstaw MATLAB-a i wizualizacji danych, przez analizę harmoniczną i transformatę Fouriera, po filtrację (FIR/IIR), parametry sygnałów cyfrowych oraz transformację falkową na nagraniach audio.

### Umiejętności

`MATLAB` · `FFT / DFT / CFT` · `analiza harmoniczna` · `próbkowanie` · `sygnały cyfrowe` · `filtry FIR` · `filtry IIR` · `transformacja falkowa` · `przetwarzanie audio` · `wizualizacja danych`

### Highlights

| Laboratorium | Temat | Co zrobiłem |
|---|---|---|
| [08 — DFT](labs/08-dft/report.pdf) | Dyskretna transformata Fouriera | Obliczenia widma, analiza składowych częstotliwościowych |
| [10 — Parametry](labs/10-parametry-sygnalow/report.pdf) | Parametry sygnałów cyfrowych | RMS, energia, rozpoznawanie wzorców na plikach WAV |
| [12 — IIR](labs/12-filtry-iir/report.pdf) | Filtracja IIR | Projektowanie filtrów, analiza stabilności (`zplane`, `fvtool`) |
| [13 — Falki](labs/13-transformacja-falkowa/report.pdf) | Transformacja falkowa | Dekompozycja audio (`wavedec`, falki Haar/db2/coif2) |

---

## Laboratoria

| Nr | Folder | Temat | PDF | Kod |
|:---:|---|---|:---:|:---:|
| 01 | [labs/01-matlab-podstawy](labs/01-matlab-podstawy) | MATLAB — podstawy | [report.pdf](labs/01-matlab-podstawy/report.pdf) | [cw1.mlx](labs/01-matlab-podstawy/cw1.mlx) |
| 03 | [labs/03-matlab-srodowisko](labs/03-matlab-srodowisko) | MATLAB — środowisko, import danych | [report.pdf](labs/03-matlab-srodowisko/report.pdf) | [lab.mlx](labs/03-matlab-srodowisko/lab.mlx) |
| 04 | [labs/04-analiza-harmoniczna-1](labs/04-analiza-harmoniczna-1) | Analiza harmoniczna, cz. 1 | [report.pdf](labs/04-analiza-harmoniczna-1/report.pdf) | [lab.mlx](labs/04-analiza-harmoniczna-1/lab.mlx) |
| 05 | [labs/05-analiza-harmoniczna-2](labs/05-analiza-harmoniczna-2) | Analiza harmoniczna, cz. 2 | [report.pdf](labs/05-analiza-harmoniczna-2/report.pdf) | [lab.mlx](labs/05-analiza-harmoniczna-2/lab.mlx) |
| 06 | [labs/06-cft](labs/06-cft) | Całkowe przekształcenie Fouriera | [report.pdf](labs/06-cft/report.pdf) | [lab.mlx](labs/06-cft/lab.mlx) |
| 07 | [labs/07-probkowanie](labs/07-probkowanie) | Próbkowanie i rekonstrukcja | [report.pdf](labs/07-probkowanie/report.pdf) | [lab.mlx](labs/07-probkowanie/lab.mlx) |
| 08 | [labs/08-dft](labs/08-dft) | Dyskretna transformata Fouriera | [report.pdf](labs/08-dft/report.pdf) | [lab.mlx](labs/08-dft/lab.mlx) |
| 09 | [labs/09-sygnaly-cyfrowe](labs/09-sygnaly-cyfrowe) | Sygnały cyfrowe | [report.pdf](labs/09-sygnaly-cyfrowe/report.pdf) | [lab.mlx](labs/09-sygnaly-cyfrowe/lab.mlx) |
| 10 | [labs/10-parametry-sygnalow](labs/10-parametry-sygnalow) | Parametry sygnałów cyfrowych | [report.pdf](labs/10-parametry-sygnalow/report.pdf) | [lab.mlx](labs/10-parametry-sygnalow/lab.mlx) |
| 11 | [labs/11-filtry-fir](labs/11-filtry-fir) | Filtry FIR, filtracja FFT | — | [lab.mlx](labs/11-filtry-fir/lab.mlx) |
| 12 | [labs/12-filtry-iir](labs/12-filtry-iir) | Filtracja IIR | [report.pdf](labs/12-filtry-iir/report.pdf) | [lab.mlx](labs/12-filtry-iir/lab.mlx) |
| 13 | [labs/13-transformacja-falkowa](labs/13-transformacja-falkowa) | Transformacja falkowa | [report.pdf](labs/13-transformacja-falkowa/report.pdf) | [lab.mlx](labs/13-transformacja-falkowa/lab.mlx) |

---

## Struktura repozytorium

```
PSC/
├── labs/           # laboratoria (report.pdf + lab.mlx)
├── data/
│   ├── csv/        # dane wejściowe (daneP.csv)
│   ├── audio/      # nagrania WAV/AAC
│   └── wavelet/    # dane pomocnicze do transformacji falkowej
├── src/            # funkcje pomocnicze (data_importowana.m, psc_path.m)
└── output/         # wyniki pośrednie (FFT filtracja)
```

---

## Uruchomienie w MATLAB

### Szybki start

1. Sklonuj repozytorium na dysk.
2. W MATLAB-ie otwórz plik `lab.mlx` (lub `cw1.mlx`) z wybranego folderu w `labs/`.
3. Kliknij **Run** (Uruchom) — cały skrypt albo pojedynczą sekcję.

To wszystko. Nie musisz ręcznie ustawiać ścieżek ani przenosić plików `data/` — skrypty robią to same.

### Skrypty z plikami danych (audio, CSV)

Dotyczy labów: **03, 10, 11, 13**.

Na początku tych skryptów są 2–3 linijki, które mówią MATLAB-owi, gdzie leżą dane w repozytorium. Wyglądają mniej więcej tak:

```matlab
ROOT = fullfile('..', '..');          % folder główny repozytorium
addpath(fullfile(ROOT, 'src'));       % funkcje pomocnicze
audioread(fullfile(ROOT, 'data', 'audio', 'wiatrak_20.wav'))
```

`ROOT` to po prostu droga „dwa poziomy w górę” od folderu laboratorium (`labs/10-.../`) do głównego katalogu projektu. Dzięki temu skrypt działa po sklonowaniu repo na dowolny dysk — wcześniej były tam na sztywno wpisane ścieżki typu `C:\Users\...`.

### Skrypty bez zewnętrznych plików

Laby **01, 04–09, 12** nie wczytują plików z `data/` — wystarczy je otworzyć i uruchomić, bez żadnej konfiguracji.

### Wymagania

- MATLAB R2020a lub nowszy (zalecane)
- Toolboxes używane w kursie: Signal Processing, Wavelet (lab 13)

---

## English summary

Signal processing course labs in MATLAB covering harmonic analysis, Fourier transforms (CFT/DFT/FFT), sampling, digital signal parameters, IIR/FIR filtering, and wavelet decomposition on audio signals. Each lab includes a PDF report with plots and MATLAB Live Script source code.

---

*Kurs: Przetwarzanie Sygnałów Cyfrowych · AGH Kraków*
