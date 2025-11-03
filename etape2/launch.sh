#!/usr/bin/env bash
# =========================================
# TP3 - Etape 2 : NGINX + PHP-FPM (mysqli) + MariaDB
# =========================================

set -e

# --- Nettoyage d'éventuels conteneurs ---
docker rm -f http script data 2>/dev/null || true

# --- Réseau ---
docker network inspect tp3-net >/dev/null 2>&1 || docker network create tp3-net

# --- Build PHP personnalisé avec mysqli ---
echo "🔨 Construction de l'image PHP-FPM avec mysqli..."
docker build -t php-fpm-mysqli ./php

# --- Démarrage de la base de données ---
echo "🐬 Lancement du conteneur MariaDB..."
docker run -d --name data \
  --network tp3-net \
  -v "$(pwd)/db/init:/docker-entrypoint-initdb.d:ro" \
  -e MARIADB_RANDOM_ROOT_PASSWORD=1 \
  mariadb:11

# --- Démarrage du conteneur PHP-FPM ---
echo "🐘 Lancement du conteneur PHP..."
docker run -d --name script \
  --network tp3-net \
  -v "$(pwd)/src:/app" \
  php-fpm-mysqli

# --- Démarrage du conteneur NGINX ---
echo "🌐 Lancement du conteneur NGINX..."
docker run -d --name http \
  --network tp3-net \
  -p 8080:80 \
  -v "$(pwd)/config/nginx/default.conf:/etc/nginx/conf.d/default.conf:ro" \
  -v "$(pwd)/src:/app:ro" \
  nginx:1.27

# --- Résumé ---
echo "========================================="
echo "✅ Containers lancés :"
docker ps --format "table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}"
echo "🌐 Ouvre :"
echo "  http://localhost:8080/        (phpinfo)"
echo "  http://localhost:8080/test.php (test CRUD)"
echo "========================================="
