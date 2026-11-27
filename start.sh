#!/bin/sh
set -e

# Ensure required directories exist
mkdir -p /etc/pufferpanel /var/lib/pufferpanel /var/log/pufferpanel

# Map Render's PORT (default 10000) to PufferPanel's web host config
export PUFFER_WEB_HOST="0.0.0.0:${PORT:-10000}"

# Run database migrations / initial setup
/pufferpanel/bin/pufferpanel db upgrade || true

# Create default admin user if environment variables are provided and user doesn't exist yet
if [ -n "$ADMIN_EMAIL" ] && [ -n "$ADMIN_PASSWORD" ] && [ -n "$ADMIN_USERNAME" ]; then
    /pufferpanel/bin/pufferpanel user add \
        --name "$ADMIN_USERNAME" \
        --email "$ADMIN_EMAIL" \
        --password "$ADMIN_PASSWORD" \
        --admin || true
fi

# Start PufferPanel
exec /pufferpanel/bin/pufferpanel run
