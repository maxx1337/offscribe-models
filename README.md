# offscribe-models

Sprachmodelle für [Offscribe](https://github.com/maxx1337/offscribe) zum Herunterladen aufs Handy.
Die Seite liegt unter https://maxx1337.github.io/offscribe-models/.

Hier liegt **kein Code von Offscribe** und **keine Nutzerdaten**, nur:

| Pfad | Inhalt |
|---|---|
| `models/<id>.json` | Herkunft (Hugging-Face-Repo + feste Revision), Größe und SHA-256 jeder Datei, Lizenz |
| `scripts/build-zip.sh` | Lädt die Dateien, prüft Größe und SHA-256, baut eine reproduzierbare ZIP |
| `.github/workflows/release-model.yml` | Baut die ZIP und veröffentlicht sie als Release (von Hand starten) |
| `site/` | Download-Seite (GitHub Pages), ohne Tracking und ohne Skripte von Dritten |
| `speakers/` | Kleine Sprechermodelle, die beim Bauen in die App kommen (fest per Commit und SHA-256), mit Herkunft |

## Neues Modell oder neue Version

1. `models/<id>.json` anlegen bzw. `version` erhöhen.
2. Dieselben Prüfsummen in der App eintragen (`AsrModelSpec` in `offscribe`, Liste `ALL`). Die App vertraut nur
   ihren eingebauten Summen, nicht dieser Datei.
3. Actions → **Modell-Release** → Run workflow.
4. Abschnitt mit Anker `id="<id>"`, Link und ZIP-Prüfsumme in `site/index.html` anlegen bzw. anpassen.

## Modelle

| ID | Modell | Größe | Wofür |
|---|---|---|---|
| `fastconformer-de-int8` | NVIDIA FastConformer DE | 137 MB | Standard: schnell, klare Sprache |
| `cohere-transcribe-2-nano-int4` | Cohere Transcribe 2 Nano, 4 Bit (Export von Dritten) | 480 MB | Empfohlen: Hall, Nebengeräusche, freie Rede; ~3× langsamer |

Vergleich und Begründung: `docs/benchmark.md` und E-022 in `docs/entscheidungen.md` im Offscribe-Repo.
Die Seite hat je Modell einen Anker (`#<id>`), die App öffnet direkt den Abschnitt des gewählten Modells.

## Lizenz der Modelle

- NVIDIA `stt_de_fastconformer_hybrid_large_pc`: CC BY 4.0. Nach ONNX konvertiert und auf int8
  quantisiert vom Projekt sherpa-onnx; die Dateien sind unverändert.
- `CohereLabs/cohere-transcribe-2.0-nano` (Cohere, Cohere Labs): Apache 2.0. 4-Bit-ONNX von whisperian
  (neu veröffentlicht von melser), für sherpa-onnx angeordnet von Sporer; die Dateien sind unverändert.

Jede ZIP enthält `LICENSE-MODEL.txt` mit dem Namensnachweis.

- pyannote `speaker-diarization-community-1`, Segmentierung (`speakers/pyannote-community-1-segmentation/`):
  CC BY 4.0, von pyannote. Von uns nach ONNX exportiert, Gewichte unverändert; Einzelheiten im README dort.
