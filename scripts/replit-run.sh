#!/usr/bin/env bash
set -e

echo "[Replit] Instalando dependencias..."
npm --prefix server ci
npm --prefix client ci

echo "[Replit] Compilando frontend..."
npm --prefix client run build

echo "[Replit] Copiando build al servidor..."
rm -rf server/public
mkdir -p server/public
cp -r client/dist/* server/public/

echo "[Replit] Iniciando servidor..."
npm --prefix server run start