#!/bin/bash

# Script de sincronização automática com GitHub
# Este script é executado após cada checkpoint para fazer push automático

set -e

PROJECT_DIR="/home/ubuntu/decathlon-solicitacao-materiais"
GITHUB_REMOTE="github"
BRANCH="main"

echo "[GitHub Sync] Iniciando sincronização..."

cd "$PROJECT_DIR"

# Verificar se há mudanças
if git diff-index --quiet HEAD --; then
    echo "[GitHub Sync] Nenhuma mudança para sincronizar"
    exit 0
fi

# Fazer push para GitHub
echo "[GitHub Sync] Fazendo push para GitHub..."
git push "$GITHUB_REMOTE" "$BRANCH" 2>&1 || {
    echo "[GitHub Sync] Erro ao fazer push para GitHub"
    exit 1
}

echo "[GitHub Sync] ✅ Sincronização concluída com sucesso!"
echo "[GitHub Sync] Repositório: https://github.com/vanzer80/material-request-system"
