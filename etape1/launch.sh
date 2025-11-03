#!/usr/bin/env bash
# =========================================
# TP3 - Etape 1 : NGINX + PHP-FPM
# =========================================

# --- Nettoyage d'éventuels containers déjà lancés ---
docker rm -f http script 2>/dev/null

# --- Création du réseau (si pas déjà présent) ---
docker network inspect tp3-net >/dev/null 2>&1 || docker network create tp3-net

# --- Lancement du container PHP-FPM ---
docker run -d --name script \
  --network tp3-net \
  -v "$(pwd)/src:/app" \
  php:8.2-fpm

# --- Lancement du container NGINX ---
docker run -d --name http \
  --network tp3-net \
  -p 8080:80 \
  -v "$(pwd)/config/nginx/default.conf:/etc/nginx/conf.d/default.conf:ro" \
  -v "$(pwd)/src:/app:ro" \
  nginx:1.27

# --- Affichage du statut final ---
echo "========================================="
echo "✅ Containers lancés :"
docker ps --format "table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}"
echo "🌐 Accède à : http://localhost:8080"
echo "========================================="
