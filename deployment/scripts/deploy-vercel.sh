#!/bin/bash

#########################################
# Deploy to Vercel
# Despliega el libro en Vercel usando Vercel CLI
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
echo "║              Deploy to Vercel                              ║"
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

# Verificar Vercel CLI
if ! command -v vercel &> /dev/null; then
    log_error "Vercel CLI no está instalado"
    echo ""
    echo "Instala Vercel CLI con:"
    echo "  npm install -g vercel"
    echo ""
    echo "O usa el deployment automático:"
    echo "  1. Sube el código a GitHub"
    echo "  2. Importa tu repo en https://vercel.com/new"
    echo "  3. Vercel desplegará automáticamente"
    exit 1
fi

log_info "Verificando autenticación de Vercel..."

# Copiar configuración
log_info "Copiando configuración de Vercel..."
cp "$PROJECT_ROOT/deployment/configs/vercel.json" "$PROJECT_ROOT/"

# Crear archivo .vercelignore
cat > "$PROJECT_ROOT/.vercelignore" << EOF
deployment/
packages/
.git/
.gitignore
README.md
EOF

log_info "Configuración lista"
echo ""

# Preguntar tipo de deployment
read -p "¿Deployment de producción? (y/n) [n]: " prod_deploy
prod_deploy=${prod_deploy:-n}

cd "$PROJECT_ROOT"

if [[ "$prod_deploy" =~ ^[Yy]$ ]]; then
    log_info "Desplegando a PRODUCCIÓN..."
    vercel --prod
else
    log_info "Desplegando preview..."
    vercel
fi

echo ""
log_success "¡Deployment completado!"
echo ""
echo "════════════════════════════════════════════════════════"
echo "Próximos pasos:"
echo "  - Verifica el sitio en la URL proporcionada"
echo "  - Configura un dominio personalizado en Vercel (opcional)"
echo "  - Revisa los logs de deployment en vercel.com/dashboard"
echo "════════════════════════════════════════════════════════"
echo ""
