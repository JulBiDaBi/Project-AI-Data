#!/bin/bash

# Nom du projet
PROJECT_NAME="yahoo-finance-azure-pipeline"

echo "🚀 Création de la structure du projet : $PROJECT_NAME"

# Création du dossier racine
mkdir -p $PROJECT_NAME
cd $PROJECT_NAME

# 1. Dossier Infrastructure (Terraform ou Bicep)
mkdir -p infrastructure/modules
mkdir -p infrastructure/environments/dev

# 2. Dossier Azure Data Factory (JSON des pipelines)
mkdir -p adf/pipelines
mkdir -p adf/linked-services
mkdir -p adf/datasets

# 3. Dossier Databricks (Notebooks PySpark)
mkdir -p databricks/notebooks/bronze
mkdir -p databricks/notebooks/silver
mkdir -p databricks/notebooks/gold
mkdir -p databricks/libraries

# 4. Dossier Scripts (Python local / Extraction)
mkdir -p scripts/extraction

# 5. Dossier SQL (Synapse / Modélisation)
mkdir -p sql/ddl
mkdir -p sql/views

# 6. Dossier CI/CD (GitHub Actions)
mkdir -p .github/workflows

# 7. Dossier Documentation & Tests
mkdir -p docs/images
mkdir -p tests

# Création des fichiers de base vides
touch README.md
touch .gitignore
touch scripts/extraction/extract_yahoo.py
touch requirements.txt
touch .github/workflows/deploy_pipelines.yml
touch .github/workflows/deploy_notebooks.yml

echo "✅ Structure terminée avec succès !"