# Credit Card Affinity Modeling for Targeted Marketing Campaigns

This project aims to build a predictive model to identify bank customers most likely to accept a credit card offer, using their historical transactional banking data. The goal is to develop an "affinity model" that can drive targeted marketing campaigns by pinpointing high-affinity customers, thereby improving campaign efficiency and response rates.

**Notebook Structure:** The notebook is organized into several key sections:
- **Data Preparation:** Combining and preprocessing transactional data to create a clean modeling dataset.
- **Exploratory Data Analysis (EDA):** Investigating data distributions and behavioral patterns to understand differences between customers who accepted the offer and those who did not.
- **Feature Engineering:** Creating informative features (e.g., spending frequency, recency, aggregates) to capture signals that could predict credit card affinity.
- **Modeling:** Training baseline predictive models (such as logistic regression) and advanced models (like tree-based algorithms) to classify which customers are likely to accept the credit card offer.
- **Model Evaluation:** Assessing model performance using metrics (e.g., ROC-AUC, precision/recall) and conducting business-oriented evaluations like top-N analysis and lift curves to measure the potential impact on marketing campaigns.
- **Interpretability:** Using SHAP values and other interpretability tools to explain model predictions and identify key factors driving the acceptance probability.

This notebook complies with all deliverables outlined in the AML Mini-Challenge 2025 specification, ensuring that each required component, from data preparation and model comparison to top-N analysis and interpretability, is addressed in detail.

---

# Setup

## Prerequisites

- **Python 3.13.x** (this project pins `requires-python = "==3.13.*"`, if this leads to problems, please use installation method 3.).
- (Optional but recommended) **Make** for the `make setup` shortcut.
- **Graphviz system binary** (`dot`) if you want to use all `diagrams` features.

---

## Python 3.13 installation (CLI)

### Windows

**Option A (simple):**
```powershell
winget install -e --id Python.Python.3.13
py -3.13 --version
```

**Option B (Python Install Manager, if you use it):**
```powershell
winget install 9NQ7512CXL7T -e --accept-package-agreements --disable-interactivity
py install 3.13
py -3.13 --version
```

> If `py install ...` doesn’t work, you likely have the classic Python Launcher (`py.exe`) but not the install manager.  
> In that case, use Option A or install Python manually.

### macOS

**Option A (python.org pkg):**
```bash
curl -L -O https://www.python.org/ftp/python/3.13.11/python-3.13.11-macos11.pkg
sudo installer -pkg python-3.13.11-macos11.pkg -target /
python3.13 --version
```

**Option B (Homebrew):**
```bash
brew install python@3.13
python3.13 --version
```

### Linux

Recommended (cross-distro): **pyenv**  
```bash
# after installing pyenv…
pyenv install 3.13.11
pyenv local 3.13.11
python --version
```

---

## Option 1: If Make is installed (most convenient)

1. Use `make setup` to create `.venv` and install dependencies (incl. dev tools).
2. Activate the venv:
   - Windows: `.venv\Scripts\activate`
   - Linux/macOS: `source .venv/bin/activate`

---

## Option 2: Manually via pyproject.toml

1. Create venv (use Python **3.13** explicitly):

   - Windows:
     ```powershell
     py -3.13 -m venv .venv
     ```
   - Linux/macOS:
     ```bash
     python3.13 -m venv .venv
     ```

2. Activate the venv:
   - Windows: `.venv\Scripts\activate`
   - Linux/macOS: `source .venv/bin/activate`

3. Install dependencies:
    ```bash
    python -m pip install -e .
    ```
    If you also want dev tools (ruff/mypy/pytest):
    ```bash
    python -m pip install -e ".[dev]"
    ```

---

## Option 3: Manually from requirements-locked.txt

1. Create venv (use Python **3.13** explicitly):

   - Windows:
     ```powershell
     py -3.13 -m venv .venv
     ```
   - Linux/macOS:
     ```bash
     python3.13 -m venv .venv
     ```

2. Activate the venv:
   - Windows: `.venv\Scripts\activate`
   - Linux/macOS: `source .venv/bin/activate`

3. Install locked dependencies:
    ```bash
    python -m pip install -r requirements-locked.txt
    ```

---

## Graphviz (system binary)

Needed for `diagrams` (provides the `dot` executable).

### Windows
```powershell
winget install -e --id Graphviz.Graphviz
dot -V
```
> If `dot` is not found, open a new terminal so PATH updates apply.

### macOS
```bash
brew install graphviz
dot -V
```

### Linux (apt-based distros like Debian/Ubuntu)
```bash
sudo apt update && sudo apt install -y graphviz
dot -V
```
> On other distros, install the equivalent `graphviz` package via your package manager.

---

## Start JupyterLab

After activating the venv:  
```bash
python -m jupyter lab
``` 

---

# Render fresh html

The html can be rendered with this Make command:  
```bash
make render-html
```

---

# Core Deliverables and where to find them

## Files / Deliverables
- Repo-zip: `aml_mc_elmiger.zip`
- Notebook: `aml_mc_elmiger.ipynb`
- Rendered report: `aml_mc_elmiger.html` (generated via `make render-html`)

## Data setup
Place the raw CSV files in `data/csv/` (not included in the repo):
- `account.csv`, `card.csv`, `client.csv`, `disp.csv`, `district.csv`, `loan.csv`, `order.csv`, `trans.csv`

## Outputs
Generated figures/diagrams are written to `data/images/` (e.g. `data/images/modeling_pipeline.png`).

## Mapping: Minimale Lieferobjekte → Notebook Chapters


| Lieferobjekt (gemäss Aufgabenstellung, Abschnitt 2.4)                                                                                                                              | Kapitel im Notebook/Report (aml_mc_elmiger.html)                                                                            |
|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|-----------------------------------------------------------------------------------------------------------------------------|
| Entity-Relationship Diagramm der Grunddaten                                                                                                                                        | **3.2 Entity Relationship Diagram (ERD)**                                                                                   |
| Exploration der Daten                                                                                                                                                              | **7 Exploratory Data Analysis (EDA)**, insb. **7.1** (+ weitere EDA-Unterkapitel **7.2–7.10**)                              |
| Übersicht der Data Pipeline zur Kombination der Daten                                                                                                                              | **6.1 Data Pipeline** und **6.2 Pipeline Diagram**                                                                          |
| Anzahl Kreditkarten-Käufer und Nicht-Käufer mit kompletter 12 Monate-Rollup Information                                                                                            | **7.6 Rollup Window Analysis: Transaction History Coverage**                                                                |
| Verteilung der Kaufzeitpunkte der Kreditkarten-Käufer bzw. Vergleichszeitpunkte der Nicht-Käufer                                                                                   | **5.2 Time Normalization** (inkl. *Distribution of Comparison Timepoints t₀*) und **7.5 Credit Card Acquisition Over Time** |
| Übersicht der selber konstruierten Predictive Features                                                                                                                             | **7.2 Feature Overview (Final Training Dataset)** (ergänzend: **5.8–5.9** Feature-Engineering-Implementierung)              |
| Übersicht der gesamten zeitlichen Entwicklung von Vermögen und Umsatz für Konto Nr. 14 und Nr. 18 pro Monat über die gesamte Transaktionshistorie                                  | **7.7 Account-Level Time Series Behavior**                                                                                  |
| Visualisierung und Beschreibung der Strategie zur Aufteilung der Daten                                                                                                             | **6.2 Pipeline Diagram** (Stage “Train/Test Split” + Erläuterung; stratified 80/20)                                         |
| Definition, Entwicklung und Beschreibung eines Baseline Modelles (Logistische Regression; Alter, Geschlecht, Domizilregion, Vermögen, Umsatz)                                      | **8.2 Baseline Model** (Modell) und **9.6 Feature Importance Baseline Model** (Interpretation)                              |
| Entwicklung und Beschreibung von Kandidaten-Modellen inkl. Parametrisierung und Predictive Features                                                                                | **8.3 Hyperparameter Tuned Models** (+ **8.5 Feature Reduction…** falls verwendet)                                          |
| Performance-Vergleich von Baseline und Kandidaten-Modellen via Kreuzvalidierung mit sinnvollen, visuellen Metriken und Kennzahlen (nach Modellselektion auch analog für Testdaten) | **8.4 Model Comparison and Selection** (CV) sowie **9.1 Test-Set Performance Comparison** + **9.2 ROC/PR Curves**           |
| Übersicht der Funktionsweise der Wichtigkeit der Predictive Features für Baseline und Kandidaten-Modelle mittels Interpretable ML / Explainable AI Verfahren                       | **9.6 Feature Importance Baseline Model** sowie **9.7 SHAP Summary Plot (Global)** und **9.8 SHAP Waterfall (Local)**       |
| Quantifizierender Vergleich der Unterschiede von Top-5%, Top-10% Kunden-Listen für Baseline und Kandidaten-Modelle (Konsistenz/Differenz)                                          | **9.5 Top-N Customer Overlap Analysis**                                                                                     |
| Lift Kurve und quantitative Beschreibung zentraler Predictive Features des finalen Modelles für Non-Data Scientists                                                                | **9.3 Gains, Lift, and Response Curves** sowie **10.2–10.3 Business Summary (Champion & Expected Value)**                   |
