#!/usr/bin/env bash
#############
# run-app.sh — Unified launcher for end-to-end microsoft agent framework-based sample apps.
#
# Accepts two required arguments: <app> selects the sample application
# (ag-handoff or chatkit) and <type> selects the component to run (backend
# or frontend). The backend targets start Python servers via `uv run`, which
# resolves dependencies from the workspace uv.lock; they must be run from the
# python/ directory. The frontend targets run `npm install && npm run dev`
# inside the respective frontend directory and require Node.js to be installed.
# Both the backend and frontend must be running simultaneously for each sample
# to function end-to-end; start them in separate terminal sessions.
#
# Prerequisites: uv (Python), Node.js/npm (frontend), and a configured .env
# file in the relevant sample directory (see the sample's README for details).
#############
set -euo pipefail

usage() {
    echo ""
    echo "Unified launcher for end-to-end microsoft agent framework-based sample applications."
    echo ""
    echo "Usage: bash run-app.sh <app> <type>"
    echo ""
    echo "  <app>   ag-handoff | chatkit"
    echo "  <type>  backend    | frontend"
    echo ""
    echo "Examples:"
    echo "  bash run-app.sh ag-handoff backend"
    echo "  bash run-app.sh ag-handoff frontend"
    echo "  bash run-app.sh chatkit    backend"
    echo "  bash run-app.sh chatkit    frontend"
    echo ""
}

if [[ "${1:-}" == "--help" || "${1:-}" == "-h" ]]; then
    usage
    exit 0
fi

APP="${1:-}"
TYPE="${2:-}"

if [[ -z "$APP" || -z "$TYPE" ]]; then
    echo "Error: both <app> and <type> are required."
    usage
    exit 1
fi

case "$APP/$TYPE" in
    ag-handoff/backend)
        echo ">>>>>> Starting ag-handoff backend <<<<<<"
        uv run samples/05-end-to-end/ag_ui_workflow_handoff/backend/server.py
        ;;
    ag-handoff/frontend)
        F_DIR=samples/05-end-to-end/ag_ui_workflow_handoff/frontend
        echo ">>>>>> Starting ag-handoff frontend from $F_DIR (npm install, npm run dev) <<<<<<"
        cd "$F_DIR"
        npm install
        npm run dev
        ;;
    chatkit/backend)
        echo ">>>>>> Starting chatkit backend <<<<<<"
        uv run samples/05-end-to-end/chatkit-integration/app.py
        ;;
    chatkit/frontend)
        F_DIR=samples/05-end-to-end/chatkit-integration/frontend
        echo ">>>>>> Starting chatkit frontend from $F_DIR (npm install, npm run dev) <<<<<<"
        cd "$F_DIR"
        npm install
        npm run dev
        ;;
    *)
        echo "Error: unknown combination app='$APP' type='$TYPE'."
        usage
        exit 1
        ;;
esac
