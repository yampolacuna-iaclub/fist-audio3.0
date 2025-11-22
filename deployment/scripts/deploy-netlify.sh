#!/bin/bash

#########################################
# Deploy to Netlify
# Despliega el libro en Netlify usando Netlify CLI
#########################################

set -e

# Colores
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

log_info() { echo -e "${BLUE}[INFO]${NC} $1"; }
log_success() { echo -e "${GREEN}[SUCCESS]${NC} $1"; }
log_warning() { echo -e "${YELLOW}[WARNING]${NC} $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1"; }

echo "╔════════════════════════════════════════════════════════════╗"
echo "║              Deploy to Netlify                             ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Variables
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
DIST_DIR="$PROJECT_ROOT/dist"

# Verificar que existe dist
if [ ! -d "$DIST_DIR" ]; then
    log_error "El directorio dist no existe. Ejecuta primero: ./deployment/scripts/build.sh"
    exit 1
fi

# Verificar Netlify CLI
if ! command -v netlify &> /dev/null; then
    log_error "Netlify CLI no está instalado"
    echo ""
    echo "Instala Netlify CLI con:"
    echo "  npm install -g netlify-cli"
    echo ""
    echo "O usa el deployment automático:"
    echo "  1. Sube el código a GitHub"
    echo "  2. Conecta tu repo en https://app.netlify.com"
    echo "  3. Netlify desplegará automáticamente usando netlify.toml"
    exit 1
fi

log_info "Verificando autenticación de Netlify..."
if ! netlify status &> /dev/null; then
    log_warning "No estás autenticado en Netlify"
    log_info "Iniciando proceso de autenticación..."
    netlify login
fi

# Copiar configuración
log_info "Copiando configuración de Netlify..."
cp "$PROJECT_ROOT/deployment/configs/netlify.toml" "$PROJECT_ROOT/"

# Deployment
log_info "Iniciando deployment..."
echo ""

# Preguntar tipo de deployment
read -p "¿Deployment de producción? (y/n) [n]: " prod_deploy
prod_deploy=${prod_deploy:-n}

if [[ "$prod_deploy" =~ ^[Yy]$ ]]; then
    log_info "Desplegando a PRODUCCIÓN..."
    netlify deploy --prod --dir="$DIST_DIR"
else
    log_info "Desplegando preview/draft..."
    netlify deploy --dir="$DIST_DIR"
fi

echo ""
log_success "¡Deployment completado!"
echo ""
echo "════════════════════════════════════════════════════════"
echo "Próximos pasos:"
echo "  - Verifica el sitio en la URL proporcionada"
echo "  - Configura un dominio personalizado en Netlify (opcional)"
echo "  - Configura variables de entorno si es necesario"
echo "════════════════════════════════════════════════════════"
echo ""
