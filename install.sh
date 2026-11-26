#!/bin/sh
# Install the templates in this repo into herdr-core's templates dir.
set -e
DIR="$(cd "$(dirname "$0")" && pwd)"
mkdir -p ~/.config/herdr-core/templates
cp "$DIR"/templates/*.md ~/.config/herdr-core/templates/
echo "Installed into ~/.config/herdr-core/templates:"
ls ~/.config/herdr-core/templates/
