#!/bin/bash
# DevTag - Script de geracao automatica de CHANGELOG
# Semana 10 - Componente 5 - Versionamento

VERSION="v1.0.0"
DATA=$(date "+%d/%m/%Y")

echo "Gerando CHANGELOG.md para versao ${VERSION}..."

{
  echo "# CHANGELOG"
  echo ""
  echo "## [${VERSION}] - ${DATA}"
  echo ""
  echo "### Novas Funcionalidades (feat)"
  git log --pretty=format:"%s" | grep "^feat" | sed "s/^/- /"
  echo ""
  echo "### Correcoes de Bugs (fix)"
  git log --pretty=format:"%s" | grep "^fix" | sed "s/^/- /"
  echo ""
  echo "### Manutencao e Configuracao (chore)"
  git log --pretty=format:"%s" | grep "^chore" | sed "s/^/- /"
  echo ""
} > CHANGELOG.md

echo "Arquivo CHANGELOG.md criado com sucesso"
echo "================================"
cat CHANGELOG.md
echo "================================"