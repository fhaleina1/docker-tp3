#!/usr/bin/env bash
# =========================================
# TP3 - Étape 3 : Stack Docker Compose (HTTP + PHP-FPM + MariaDB)
# =========================================

set -e

echo "🧹 Arrêt et nettoyage de l'environnement précédent..."
docker compose down -v 2>/dev/null || true

echo "🔨 (Re)construction des images si nécessaire..."
docker compose build

echo "🚀 Lancement de la plateforme..."
docker compose up -d

echo "========================================="
echo "✅ Stack lancée avec succès !"
echo
docker compose ps
echo
echo "🌐 Accède à :"
echo "  http://localhost:8080/        (phpinfo)"
echo "  http://localhost:8080/test.php (test CRUD)"
echo "========================================="
