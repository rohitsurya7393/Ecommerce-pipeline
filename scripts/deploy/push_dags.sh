#!/bin/bash

# DAG Deployment Script
# This script deploys DAGs to the Airflow instance

set -e

# Configuration
AIRFLOW_HOST="${AIRFLOW_HOST:-localhost}"
AIRFLOW_PORT="${AIRFLOW_PORT:-8080}"
AIRFLOW_USER="${AIRFLOW_USER:-airflow}"
AIRFLOW_PASSWORD="${AIRFLOW_PASSWORD:-airflow}"
DAGS_DIR="${DAGS_DIR:-./airflow/dags}"
LIB_DIR="${LIB_DIR:-./airflow/dags/lib}"

echo "Starting DAG deployment to Airflow..."

# Check if required directories exist
if [ ! -d "$DAGS_DIR" ]; then
    echo "Error: DAGS_DIR ($DAGS_DIR) does not exist"
    exit 1
fi

if [ ! -d "$LIB_DIR" ]; then
    echo "Error: LIB_DIR ($LIB_DIR) does not exist"
    exit 1
fi

# Function to copy files to Airflow
copy_to_airflow() {
    local source_dir="$1"
    local target_dir="$2"
    
    echo "Copying files from $source_dir to Airflow..."
    
    # Use rsync if available, otherwise use cp
    if command -v rsync &> /dev/null; then
        rsync -av --delete "$source_dir/" "$target_dir/"
    else
        cp -r "$source_dir"/* "$target_dir/"
    fi
}

# Check if Airflow is accessible
echo "Checking Airflow connectivity..."
if ! curl -s "http://$AIRFLOW_HOST:$AIRFLOW_PORT" > /dev/null; then
    echo "Warning: Cannot connect to Airflow at http://$AIRFLOW_HOST:$AIRFLOW_PORT"
    echo "Make sure Airflow is running and accessible"
fi

# Copy DAGs
if [ -n "$AIRFLOW_DAGS_PATH" ]; then
    # If AIRFLOW_DAGS_PATH is set, copy files there
    copy_to_airflow "$DAGS_DIR" "$AIRFLOW_DAGS_PATH"
    copy_to_airflow "$LIB_DIR" "$AIRFLOW_DAGS_PATH/lib"
    echo "DAGs copied to $AIRFLOW_DAGS_PATH"
else
    echo "AIRFLOW_DAGS_PATH not set. Please copy DAGs manually:"
    echo "  DAGs: $DAGS_DIR"
    echo "  Libraries: $LIB_DIR"
fi

# Restart Airflow scheduler to pick up new DAGs
echo "To reload DAGs, restart the Airflow scheduler:"
echo "  docker-compose restart airflow-scheduler"

echo "DAG deployment completed!"
