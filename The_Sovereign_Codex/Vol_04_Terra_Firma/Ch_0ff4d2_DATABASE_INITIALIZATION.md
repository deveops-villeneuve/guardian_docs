---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_0ff4d2_DATABASE_INITIALIZATION"
original_path: "Project_Documentations/05_infrastructure/DATABASE_INITIALIZATION.md"
migration_date: "2026-01-31"
---

# Database Initialization

> *From 📙 O Território Físico | Source: `Project_Documentations/05_infrastructure/DATABASE_INITIALIZATION.md`*

---

# 🗄️ Database Initialization & Data Loading

> **Status**: Verified
> **Last Updated**: 2026-01-13
> **Component**: Guardian Agent Data Pipeline

## 🔄 Overview

The Guardian Agent database (`guardian_agent`) is populated through a structured pipeline that transforms raw AWS service mockups into actionable security decrees.

### Data Flow

graph LR
    A[📂 16_Mockups_ISIS / THOTH] -->|generate_all_decrees.py| B[📂 17_Decree_Schema]
    B -->|load_all_decrees_to_mongo.py| C[(🍂 MongoDB - admin_decrees)]
    D[📂 12_Horus_Protocol] -->|load_horus_schemas.py| E[(📜 MongoDB - reference_schemas)]

## 🛠️ Scripts & Tools

### 1. Decree Generator

* **Script**: `Project_Documentations/17_Decree_Schema/generate_all_decrees.py`
* **Purpose**: Scans **Isis** (AWS) and **Thoth** (GCP) mockups, applies risk analysis, and generates JSON decree files.
* **Input**: `16_Mockups_ISIS/*`, `16_Mockups_THOTH_GCP/*`
* **Output**: `17_Decree_Schema/all_operations/*`

### 2. Decree Loader (Operational)

* **Script**: `Project_Documentations/17_Decree_Schema/load_all_decrees_to_mongo.py`
* **Purpose**: Loads all generated actionable decrees into MongoDB.
* **Target**: `admin_decrees` collection.

### 3. Horus Loader (Reference)

* **Script**: `Project_Documentations/17_Decree_Schema/load_horus_schemas.py`
* **Purpose**: Ingests the raw Horus Protocol definitions for reference.
* **Target**: `reference_schemas` collection.

---

## 🚀 Execution Guide

Follow these steps to initialize or reset the database configuration.

### Prerequisite: Environment Setup

Ensure you have the Python dependencies installed and the `MONGO_URI` set (or use the script's defaults).

```bash
# If running mainly locally
export MONGO_URI="mongodb://admin:guardian2024@192.168.1.83:27017/?authSource=admin"
```

### Step 1: Generate Decrees (Optional but Recommended)

If you have updated the Isis mockups or need to regenerate the schemas:

```bash
cd Project_Documentations/17_Decree_Schema
python3 generate_all_decrees.py
```

* **Expected Output**: `📊 Generation Complete! ... Total decrees generated: ~10,000+` (AWS + GCP)

### Step 2: Load Decrees to MongoDB

This reads the generated files and pushes them to the database, ensuring indexes are created and old data is refreshed.

```bash
cd Project_Documentations/17_Decree_Schema
python3 load_all_decrees_to_mongo.py
```

* **Expected Output**:
  * `✅ Connected to MongoDB`
  * `✅ Inserted ... decrees` (approx 10k+)

### Step 3: Load Horus References (Static Schemas)

Ingest the raw protocol definitions for agent lookups.

```bash
cd Project_Documentations/17_Decree_Schema
python3 load_horus_schemas.py
```

* **Expected Output**: `✅ Inserted ... schemas` (~21k)

---

## ℹ️ Reference Directories

* **12_Schema_Horus_Protocol**: Contains the raw definition of AWS service schemas. Currently serves as a reference for structure but is not directly ingested by the loader.
* **16_Mockups_ISIS**: Contains the JSON prototypes for AWS client calls (the source of truth for operations).
* **17_Decree_Schema**: The "compiled" output directory containing the actionable Decrees ready for the agent.
