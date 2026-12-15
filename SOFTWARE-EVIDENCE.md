# Leaf Vibration · software checks

15 December 2026 · Stage: Concept (TRL 2). These are software checks on synthetic data, not a hardware or field result.

**Tested function** — Delivered vibration calculation. All inputs are synthetic.

## Result

9 automated tests passed. The example gave −10% delivery error and a 20 dB signal-to-background ratio. The browser calculation and Python agreed on 300 generated inputs. Allocation and the separate blocked trial summary ran from the command line.

## Repeat the run

Run from this project directory using Python 3.13 and pytest. Use NumPy for sensor models and signal simulations, Pillow for AquaGreen, Node.js for browser parity and Drumline, and a C++17 compiler for firmware replay. The combined package includes the tested versions.

```
python -m pytest -q
python analyze.py example.csv
python trial.py allocate --seed 2026
python trial.py summarize synthetic-trial.csv
```

## Evidence still needed

Measure real leaf motion and include a silent attachment control.

Base revision before this release: [5b8efeda2a](https://github.com/oasisagritech/oasis-leaf-vibration/commit/5b8efeda2a9610726132c38e1fb5a3c2d4de6245). See [test log](software-evidence/run.txt).
