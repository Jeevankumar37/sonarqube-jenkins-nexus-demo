#!/bin/bash
set -e

echo "=== Starting Deployment ==="
WAR_FILE=$(find target -name "*.war" | head -n 1)
DEPLOY_DIR="/opt/tomcat/webapps"

if [ -f "$WAR_FILE" ]; then
    echo "Deploying $WAR_FILE to $DEPLOY_DIR"
    sudo cp "$WAR_FILE" "$DEPLOY_DIR"
    sudo systemctl restart tomcat
    echo "Deployment successful!"
else
    echo "WAR file not found!"
    exit 1
fi

