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

## Neues Modell oder neue Version

1. `models/<id>.json` anlegen bzw. `version` erhöhen.
2. Dieselben Prüfsummen in der App eintragen (`ModelSpec` in `offscribe`). Die App vertraut nur
   ihren eingebauten Summen, nicht dieser Datei.
3. Actions → **Modell-Release** → Run workflow.
4. Link und ZIP-Prüfsumme in `site/index.html` anpassen.

## Lizenz der Modelle

NVIDIA `stt_de_fastconformer_hybrid_large_pc`: CC BY 4.0. Nach ONNX konvertiert und auf int8
quantisiert vom Projekt sherpa-onnx; die Dateien sind unverändert. Die ZIP enthält `LICENSE-MODEL.txt`.
