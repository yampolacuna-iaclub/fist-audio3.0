#!/bin/bash

#########################################
# Deploy to GitHub Pages
# Despliega el libro en GitHub Pages usando la rama gh-pages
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
echo "║           Deploy to GitHub Pages                           ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Variables
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
DIST_DIR="$PROJECT_ROOT/dist"
BRANCH="gh-pages"

# Verificar que existe dist
if [ ! -d "$DIST_DIR" ]; then
    log_error "El directorio dist no existe. Ejecuta primero: ./deployment/scripts/build.sh"
    exit 1
fi

# Verificar que estamos en un repositorio git
if [ ! -d "$PROJECT_ROOT/.git" ]; then
    log_error "No es un repositorio Git"
    exit 1
fi

log_info "Preparando deployment a GitHub Pages..."
echo ""

# Guardar el branch actual
CURRENT_BRANCH=$(git rev-parse --abbrev-ref HEAD)
log_info "Branch actual: $CURRENT_BRANCH"

# Crear o actualizar rama gh-pages
log_info "Verificando rama gh-pages..."
if git show-ref --verify --quiet refs/heads/gh-pages; then
    log_info "Rama gh-pages existe, actualizando..."
    git checkout gh-pages
    git pull origin gh-pages || true
else
    log_info "Creando nueva rama gh-pages..."
    git checkout --orphan gh-pages
    git rm -rf . || true
fi

# Copiar archivos de dist
log_info "Copiando archivos de dist a gh-pages..."
cp -r "$DIST_DIR"/* .

# Crear archivo .nojekyll para GitHub Pages
touch .nojekyll
log_info "Archivo .nojekyll creado (desactiva Jekyll en GitHub Pages)"

# Crear CNAME si se proporciona un dominio personalizado
if [ ! -z "$CUSTOM_DOMAIN" ]; then
    echo "$CUSTOM_DOMAIN" > CNAME
    log_info "CNAME creado para dominio: $CUSTOM_DOMAIN"
fi

# Commit y push
log_info "Haciendo commit de los cambios..."
git add -A
git commit -m "Deploy: $(date +'%Y-%m-%d %H:%M:%S')" || {
    log_warning "No hay cambios para commitear"
}

log_info "Pusheando a GitHub..."
git push -u origin gh-pages

# Volver al branch original
git checkout "$CURRENT_BRANCH"

echo ""
log_success "¡Deployment completado!"
echo ""
echo "════════════════════════════════════════════════════════"
echo "Tu libro estará disponible en:"
echo "https://[tu-usuario].github.io/[tu-repo]/"
echo ""
echo "Configuración en GitHub:"
echo "1. Ve a Settings → Pages"
echo "2. Selecciona Source: Branch 'gh-pages'"
echo "3. Folder: / (root)"
echo "4. Save"
echo ""
echo "El sitio estará disponible en unos minutos."
echo "════════════════════════════════════════════════════════"
echo ""
