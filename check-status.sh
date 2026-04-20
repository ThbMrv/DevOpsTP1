#!/usr/bin/env bash

set -euo pipefail

CONTAINER_NAME="${1:-mongo_blog_container}"
DB_USER="${MONGO_INITDB_ROOT_USERNAME:-admin}"
DB_PASS="${MONGO_INITDB_ROOT_PASSWORD:-changeme}"

echo "=== Vérification du conteneur ${CONTAINER_NAME} ==="

if ! docker ps --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
  echo "ERREUR: le conteneur ${CONTAINER_NAME} n'est pas en cours d'exécution."
  exit 1
fi

echo "[1/3] Vérification de l'utilisateur interne..."
CURRENT_USER="$(docker exec "${CONTAINER_NAME}" sh -c 'whoami')"

if [ "${CURRENT_USER}" = "root" ]; then
  echo "ERREUR: le service s'exécute en root."
  exit 1
fi

echo "OK: utilisateur interne = ${CURRENT_USER}"

echo "[2/3] Vérification de la réponse MongoDB..."
PING_RESULT="$(docker exec "${CONTAINER_NAME}" mongosh \
  -u "${DB_USER}" \
  -p "${DB_PASS}" \
  --authenticationDatabase admin \
  --quiet \
  --eval 'db.getSiblingDB("blog_db").runCommand({ ping: 1 }).ok')"

if [ "${PING_RESULT}" != "1" ]; then
  echo "ERREUR: blog_db ne répond pas correctement."
  exit 1
fi

echo "OK: blog_db répond"

echo "[3/3] Vérification de la collection posts..."
COUNT="$(docker exec "${CONTAINER_NAME}" mongosh \
  -u "${DB_USER}" \
  -p "${DB_PASS}" \
  --authenticationDatabase admin \
  --quiet \
  --eval 'db.getSiblingDB("blog_db").posts.countDocuments()')"

if [ "${COUNT}" -lt 5 ]; then
  echo "ERREUR: la collection posts contient moins de 5 documents. Count=${COUNT}"
  exit 1
fi

echo "OK: posts contient ${COUNT} documents"
echo "SUCCÈS: tous les contrôles sont valides."