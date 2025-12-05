#!/bin/sh
set -e

# If /app is empty (no composer.json), bootstrap minimal Symfony skeleton
if [ ! -f "composer.json" ]; then
  echo "No Symfony project detected in /app. Bootstrapping minimal skeleton..."
  composer create-project symfony/skeleton .
fi

# Hand off to whatever CMD was passed (default: symfony serve)
exec "$@"