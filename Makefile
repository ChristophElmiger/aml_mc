# MAKEFILE

# Variablen
VENV_DIR := .venv

ifeq ($(OS),Windows_NT)
    ACTIVATE      := $(VENV_DIR)\Scripts\activate
    PYTHON_VENV   := $(VENV_DIR)\Scripts\python.exe
    PYLAUNCH      := py -3.13
    RM            := if exist $(1) (rmdir /S /Q $(1)) || ver > nul
    CURL          := curl -s -L -o
	DETECT_BIN    := $(VENV_DIR)\Scripts\detect.exe
else
    ACTIVATE      := source $(VENV_DIR)/bin/activate
    PYTHON_VENV   := $(VENV_DIR)/bin/python
    PYLAUNCH      := python3.13
    RM            := rm -rf $(1)
    CURL          := curl -s -L -o
	DETECT_BIN    := $(VENV_DIR)/bin/detect
endif

# Targets
.PHONY: help setup setup-dev venv install-deps clean format format-check lint lint-fix test freeze typecheck render-html

# Zeigt alle verfügbaren Make-Befehle mit Kurzbeschreibung
help:
	@echo "Available targets:"
	@echo "  setup               - Create venv, install deps"
	@echo "  setup-dev			 - Create venv, install deps + dev deps"
	@echo "  venv                - Create virtual environment ($(VENV_DIR))"
	@echo "  install-deps        - Install pip dependencies from pyproject.toml (PEP 621)"
	@echo "  format              - Format code with Ruff"
	@echo "  format-check        - Check formatting with Ruff (no changes)"
	@echo "  lint                - Lint with Ruff"
	@echo "  lint-fix            - Lint with Ruff and apply auto-fixes"
	@echo "  typecheck			 - Run typecheck"
	@echo "  freeze              - Write requirements-locked.txt from current env"
	@echo "  clean               - Remove venv and common cache directories"
	@echo "  render-html		 - Uses quarto to render html file."
	@echo ""
	@echo "Activate venv:"
	@echo "   $(ACTIVATE)"

#Erstellt venv, installiert Abhängigkeiten und Git Hooks
setup: venv install-deps
	@echo Setup abgeschlossen!
	@echo Aktiviere das venv mit:
	@echo    $(ACTIVATE)

setup-dev: venv install-dev
	@echo Setup abgeschlossen!
	@echo Aktiviere das venv mit:
	@echo    $(ACTIVATE)

# Erstellt ein virtuelles Environment (.venv)
venv:
	@echo Erstelle virtuelles Environment...
	$(PYLAUNCH) -m venv $(VENV_DIR)

# Installiert Python-Abhängigkeiten aus pyproject.toml
install-deps:
	@echo Installiere Abhaengigkeiten...
	"$(PYTHON_VENV)" -m pip install --upgrade pip
	"$(PYTHON_VENV)" -m pip install -e .

# Installiert Python-Abhängigkeiten inkl dev aus pyproject.toml
install-dev:
	@echo Installiere Abhaengigkeiten...
	"$(PYTHON_VENV)" -m pip install --upgrade pip
	"$(PYTHON_VENV)" -m pip install -e ".[dev]"

# Formatiert den Code mit Ruff
format:
	"$(PYTHON_VENV)" -m ruff format

# Prüft Codeformatierung mit Ruff (ohne Änderungen)
format-check:
	"$(PYTHON_VENV)" -m ruff format --check

# Führt Linter Ruff aus
lint:
	"$(PYTHON_VENV)" -m ruff check

# Führt Ruff mit automatischen Fixes aus
lint-fix:
	"$(PYTHON_VENV)" -m ruff check --fix

# Typecheck
typecheck:
	"$(PYTHON_VENV)" -m nbqa mypy .

check-all: lint-fix format typecheck
	@echo "Lint, Format, Typecheck: Done"

render-html:
	quarto render .\aml_mc_elmiger.ipynb --to html
	@echo "html-file rendered."

# Schreibt aktuelle Abhängigkeiten in requirements-locked.txt
freeze:
	"$(PYTHON_VENV)" -m pip freeze > requirements-locked.txt
	@echo requirements-locked.txt aktualisiert.

# Entfernt venv und Cache-Verzeichnisse
clean:
	@echo Entferne venv und temporaere Dateien...
	@$(call RM,.venv)
	@$(call RM,__pycache__)
	@$(call RM,.pytest_cache)
	@$(call RM,.ipynb_checkpoints)
