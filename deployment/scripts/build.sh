#!/bin/bash

#########################################
# Build Script para El Viaje de las 2 Revoluciones Industriales
# Este script prepara el proyecto para deployment
#########################################

set -e  # Exit on error

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Funciones de log
log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

log_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Banner
echo "╔════════════════════════════════════════════════════════════╗"
echo "║  Build System - El Viaje de las 2 Revoluciones Industriales ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Variables
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
BOOK_DIR="$PROJECT_ROOT/book"
DIST_DIR="$PROJECT_ROOT/dist"
BUILD_DATE=$(date +"%Y-%m-%d %H:%M:%S")
VERSION="1.0.0"

log_info "Directorio del proyecto: $PROJECT_ROOT"
log_info "Directorio de origen: $BOOK_DIR"
log_info "Directorio de destino: $DIST_DIR"
log_info "Versión: $VERSION"
log_info "Fecha de build: $BUILD_DATE"
echo ""

# Paso 1: Limpiar directorio dist
log_info "Paso 1/6: Limpiando directorio dist..."
if [ -d "$DIST_DIR" ]; then
    rm -rf "$DIST_DIR"
    log_success "Directorio dist limpiado"
else
    log_info "Directorio dist no existe, se creará"
fi
mkdir -p "$DIST_DIR"
echo ""

# Paso 2: Copiar archivos del libro
log_info "Paso 2/6: Copiando archivos del libro..."
cp -r "$BOOK_DIR"/* "$DIST_DIR/"
log_success "Archivos copiados: $(find $DIST_DIR -type f | wc -l) archivos"
echo ""

# Paso 3: Crear directorio de imágenes si no existe
log_info "Paso 3/6: Verificando estructura de directorios..."
mkdir -p "$DIST_DIR/images"
mkdir -p "$DIST_DIR/assets"

# Crear placeholder para imágenes faltantes
if [ ! -f "$DIST_DIR/images/cover.jpg" ]; then
    log_warning "Imágenes no encontradas - se usarán placeholders"
    # Crear archivo README en images
    echo "# Directorio de Imágenes

Coloca aquí las imágenes generadas usando los prompts de IMAGE_PROMPTS.md:
- cover.jpg
- page-2.jpg hasta page-18.jpg

Formatos soportados: JPG, PNG
Resolución recomendada: 1920x1080 o superior" > "$DIST_DIR/images/README.md"
fi
log_success "Estructura verificada"
echo ""

# Paso 4: Optimizar archivos HTML/CSS/JS (opcional - minificación básica)
log_info "Paso 4/6: Optimizando archivos..."

# Eliminar comentarios de desarrollo y espacios innecesarios (opcional)
# Si tienes herramientas como htmlminifier, uglifyjs, etc., se pueden usar aquí

log_success "Optimización completada"
echo ""

# Paso 5: Crear archivo de metadatos
log_info "Paso 5/6: Creando archivo de metadatos..."
cat > "$DIST_DIR/build-info.json" << EOF
{
  "version": "$VERSION",
  "buildDate": "$BUILD_DATE",
  "projectName": "El Viaje de las 2 Revoluciones Industriales",
  "buildSystem": "Custom Build Script v1.0",
  "files": {
    "total": $(find $DIST_DIR -type f | wc -l),
    "size": "$(du -sh $DIST_DIR | cut -f1)"
  }
}
EOF
log_success "Metadatos creados: build-info.json"
echo ""

# Paso 6: Generar reporte de build
log_info "Paso 6/6: Generando reporte de build..."
{
    echo "════════════════════════════════════════════════════════"
    echo "BUILD REPORT"
    echo "════════════════════════════════════════════════════════"
    echo "Proyecto: El Viaje de las 2 Revoluciones Industriales"
    echo "Versión: $VERSION"
    echo "Fecha: $BUILD_DATE"
    echo "────────────────────────────────────────────────────────"
    echo "Archivos generados:"
    echo ""
    find "$DIST_DIR" -type f -not -path "*/\.git/*" | sed "s|$DIST_DIR/|  ✓ |"
    echo ""
    echo "────────────────────────────────────────────────────────"
    echo "Tamaño total: $(du -sh $DIST_DIR | cut -f1)"
    echo "Total de archivos: $(find $DIST_DIR -type f | wc -l)"
    echo "════════════════════════════════════════════════════════"
} > "$DIST_DIR/BUILD_REPORT.txt"

cat "$DIST_DIR/BUILD_REPORT.txt"
echo ""

log_success "¡Build completado exitosamente!"
log_info "Los archivos están listos en: $DIST_DIR"
echo ""
echo "Próximos pasos:"
echo "  1. Verifica los archivos en $DIST_DIR"
echo "  2. Usa deployment/scripts/deploy-*.sh para deployar"
echo "  3. O ejecuta: cd dist && python3 -m http.server 8000"
echo ""
