#!/bin/bash

#########################################
# Package Script - Crear paquete distributable
# Genera archivos ZIP para distribución
#########################################

set -e

# Colores
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Banner
echo "╔════════════════════════════════════════════════════════════╗"
echo "║        Package System - Libro Interactivo                  ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Variables
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
DIST_DIR="$PROJECT_ROOT/dist"
PACKAGES_DIR="$PROJECT_ROOT/packages"
VERSION="1.0.0"
DATE_STAMP=$(date +"%Y%m%d")
PACKAGE_NAME="revoluciones-industriales-libro-v${VERSION}-${DATE_STAMP}"

# Verificar que existe dist
if [ ! -d "$DIST_DIR" ]; then
    log_error "El directorio dist no existe. Ejecuta primero: ./deployment/scripts/build.sh"
    exit 1
fi

# Crear directorio de paquetes
log_info "Creando directorio de paquetes..."
mkdir -p "$PACKAGES_DIR"
echo ""

# Paquete 1: Versión completa (con todo)
log_info "Creando paquete completo..."
FULL_PACKAGE="$PACKAGES_DIR/${PACKAGE_NAME}-full.zip"
cd "$PROJECT_ROOT"
zip -r "$FULL_PACKAGE" dist/* README.md book/IMAGE_PROMPTS.md book/QUICK_START.md -q
log_success "Paquete completo creado: $(basename $FULL_PACKAGE)"
log_info "Tamaño: $(du -h $FULL_PACKAGE | cut -f1)"
echo ""

# Paquete 2: Solo libro (sin documentación extra)
log_info "Creando paquete solo-libro..."
BOOK_ONLY_PACKAGE="$PACKAGES_DIR/${PACKAGE_NAME}-book-only.zip"
cd "$DIST_DIR"
zip -r "$BOOK_ONLY_PACKAGE" . -x "*.md" "BUILD_REPORT.txt" -q
log_success "Paquete solo-libro creado: $(basename $BOOK_ONLY_PACKAGE)"
log_info "Tamaño: $(du -h $BOOK_ONLY_PACKAGE | cut -f1)"
echo ""

# Paquete 3: Código fuente (para desarrolladores)
log_info "Creando paquete código fuente..."
SOURCE_PACKAGE="$PACKAGES_DIR/${PACKAGE_NAME}-source.zip"
cd "$PROJECT_ROOT"
zip -r "$SOURCE_PACKAGE" book/* deployment/* README.md .gitignore -x "*.git*" -q
log_success "Paquete código fuente creado: $(basename $SOURCE_PACKAGE)"
log_info "Tamaño: $(du -h $SOURCE_PACKAGE | cut -f1)"
echo ""

# Generar checksums
log_info "Generando checksums SHA256..."
cd "$PACKAGES_DIR"
sha256sum *.zip > checksums-${DATE_STAMP}.txt
log_success "Checksums generados: checksums-${DATE_STAMP}.txt"
echo ""

# Reporte final
echo "════════════════════════════════════════════════════════"
echo "PAQUETES GENERADOS"
echo "════════════════════════════════════════════════════════"
ls -lh "$PACKAGES_DIR"/*.zip
echo ""
echo "Checksums:"
cat "$PACKAGES_DIR/checksums-${DATE_STAMP}.txt"
echo "════════════════════════════════════════════════════════"
echo ""

log_success "¡Empaquetado completado!"
log_info "Paquetes disponibles en: $PACKAGES_DIR"
echo ""
echo "Distribución:"
echo "  - ${PACKAGE_NAME}-full.zip → Paquete completo con documentación"
echo "  - ${PACKAGE_NAME}-book-only.zip → Solo el libro para usuarios finales"
echo "  - ${PACKAGE_NAME}-source.zip → Código fuente para desarrolladores"
echo ""
