#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
mvn -B -ntp clean package
rm -rf dist
mkdir -p dist
find . -path '*/target/*.jar' -type f ! -name 'original-*' ! -name '*-sources.jar' ! -name '*-javadoc.jar' -exec cp {} dist/ \;
echo "Fertig. JAR-Dateien liegen in ./dist"
