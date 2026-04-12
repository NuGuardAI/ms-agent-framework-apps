# End-to-End Sample Apps — Setup, Configuration, and Run Guide

This guide covers the two end-to-end sample applications in this directory:

| App | Directory | What it does |
|-----|-----------|--------------|
| **ag-handoff** | `ag_ui_workflow_handoff/` | AG-UI workflow with multi-agent handoff (triage, refund, order agents) and human-in-the-loop approval |
| **chatkit** | `chatkit-integration/` | ChatKit-based weather assistant with interactive widgets and image analysis |

Both apps have a **backend** (Python/FastAPI) and a **frontend** (Vite/React) that must run simultaneously in separate terminal sessions.

---

## Prerequisites

| Tool | Minimum version | Purpose |
|------|----------------|---------|
| Python | 3.10+ | Backend |
| [uv](https://docs.astral.sh/uv/) | latest | Python dependency management and running backend |
| Node.js | 18+ | Frontend |
| npm | 9+ | Frontend package management |
| Azure CLI (`az`) | latest | Authentication via `AzureCliCredential` |

Verify your tools:

```bash
python --version
uv --version
node --version
npm --version
az --version
```

---

## 1. Setup

All Python dependencies are managed by `uv` in the workspace `uv.lock`. No manual `pip install` is needed. From the `python/` directory, sync the workspace once:

```bash
cd python/
uv sync
```

Frontend dependencies are installed automatically the first time you run a frontend target via `run-app.sh`.

### Azure Authentication

Both apps authenticate to Azure AI Foundry using your Azure CLI identity. Log in once before running either app:

```bash
az login
```

---

## 2. Configuration

Both apps share the same configuration. A single `.env` file at `python/.env` is all that is needed — both backends call `load_dotenv()` and pick it up automatically because `run-app.sh` is executed from the `python/` directory.

A template is provided at `python/.env.example`. Copy it and fill in the two required values:

```bash
cp python/.env.example python/.env
```

Then edit `python/.env` and set:

```bash
FOUNDRY_PROJECT_ENDPOINT=https://<your-resource>.services.ai.azure.com/api/projects/<your-project>
FOUNDRY_MODEL=gpt-4o    # your model deployment name
```

All other variables in `.env.example` are optional and only needed by other samples. These two are the only ones required by the apps in this guide.

Alternatively, you can export the variables in your shell session instead of using a file:

```bash
export FOUNDRY_PROJECT_ENDPOINT="https://<your-resource>.services.ai.azure.com/api/projects/<your-project>"
export FOUNDRY_MODEL="gpt-4o"
```

> **Note:** `ag-handoff` backend binds to `http://127.0.0.1:8891` and `chatkit` backend to `http://127.0.0.1:8001` by default. No additional network configuration is needed for local development.

---

## 3. Running the Apps

Use `run-app.sh` from the `python/` directory. Pass two arguments: `<app>` and `<type>`.

```
bash run-app.sh <app> <type>

  <app>   ag-handoff | chatkit
  <type>  backend    | frontend
```

Open **two terminal sessions** for each app — one for the backend, one for the frontend.

### ag-handoff

**Terminal 1 — backend:**

```bash
cd python/
bash run-app.sh ag-handoff backend
# Server starts at http://127.0.0.1:8891
```

**Terminal 2 — frontend:**

```bash
cd python/
bash run-app.sh ag-handoff frontend
# UI starts at http://127.0.0.1:5173
```

Open `http://127.0.0.1:5173` in your browser. Click a starter prompt or type a refund/order request to begin.

### chatkit

**Terminal 1 — backend:**

```bash
cd python/
bash run-app.sh chatkit backend
# Server starts at http://127.0.0.1:8001
```

**Terminal 2 — frontend:**

```bash
cd python/
bash run-app.sh chatkit frontend
# UI starts at http://127.0.0.1:5171
```

Open `http://127.0.0.1:5171` in your browser. Ask about the weather in a city, or upload an image to analyze it.

---

## Quick Reference

```bash
bash run-app.sh --help          # Show usage
bash run-app.sh ag-handoff backend
bash run-app.sh ag-handoff frontend
bash run-app.sh chatkit backend
bash run-app.sh chatkit frontend
```

For deeper details on each app — including demo flow walkthroughs, architecture diagrams, and production deployment notes — see the `README.md` in each app's directory.
