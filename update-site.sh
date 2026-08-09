#!/usr/bin/env bash
set -e

cd "$(dirname "$0")"

# Render the Quarto site and deploy the generated docs/ folder to Apache.
# Adjust the branch or Git remote if your repo uses a different layout.

source ~/venv-gpu/bin/activate
quarto render
sudo rsync -av --delete docs/ /var/www/mywebsite/html/
sudo chown -R www-data:www-data /var/www/mywebsite/html/
sudo systemctl reload apache2

echo "✅ Site updated and deployed to Apache from docs/"
