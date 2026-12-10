# pyannote community-1: Segmentierung für sherpa-onnx

`segmentation-community-1.onnx` (5 916 630 Bytes, SHA-256
`4025bba0905b13ac24f2530aac4892c85a0371895ff40e2fb8347d172c9e401c`) ist das Segmentierungsmodell der Pipeline
[pyannote speaker-diarization-community-1](https://huggingface.co/pyannote/speaker-diarization-community-1)
von pyannote (Hervé Bredin und Mitwirkende), Lizenz **CC BY 4.0**.

**Änderung:** Nach ONNX exportiert (fp32, Opset 17) mit `export.py` aus `segmentation/pytorch_model.bin` des
ungesperrten Spiegels `pyannote-community/speaker-diarization-community-1` @ `8a527374977391da736e0daaef26855d949d9685`
(gleiche Datei-Hashes wie das Original), mit den Metadaten, die sherpa-onnx für pyannote-Segmentierungsmodelle
erwartet (wie der k2-fsa-Export von segmentation-3.0). Gewichte unverändert, nicht quantisiert (int8 war im
Benchmark deutlich schlechter).

Offscribe lädt die Datei beim Bauen über eine feste Commit-URL und prüft Größe und SHA-256
(`BundledModels.PYANNOTE_SEGMENTATION` im Offscribe-Repo). Messung und Begründung: `docs/benchmark.md`
und E-024 in `docs/entscheidungen.md` im Offscribe-Repo.
