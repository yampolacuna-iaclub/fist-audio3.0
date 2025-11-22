# 🚀 Sistema de Delivery - Deployment Tools

Este directorio contiene todas las herramientas necesarias para construir, empaquetar y desplegar "El Viaje de las 2 Revoluciones Industriales".

## 📁 Estructura

```
deployment/
├── scripts/              # Scripts de build y deployment
│   ├── build.sh         # Build principal del proyecto
│   ├── package.sh       # Empaquetado para distribución
│   ├── deploy-github-pages.sh    # Deploy a GitHub Pages
│   ├── deploy-netlify.sh         # Deploy a Netlify
│   └── deploy-vercel.sh          # Deploy a Vercel
├── configs/             # Archivos de configuración
│   ├── netlify.toml    # Configuración de Netlify
│   └── vercel.json     # Configuración de Vercel
├── DEPLOYMENT.md       # Guía completa de deployment
└── README.md           # Este archivo
```

## 🚀 Quick Start

### 1. Build del Proyecto

```bash
./deployment/scripts/build.sh
```

**Output**: Archivos listos en `dist/`

### 2. Deploy

Elige tu plataforma preferida:

```bash
# GitHub Pages
./deployment/scripts/deploy-github-pages.sh

# Netlify
./deployment/scripts/deploy-netlify.sh

# Vercel
./deployment/scripts/deploy-vercel.sh
```

### 3. Crear Paquetes para Distribución

```bash
./deployment/scripts/package.sh
```

**Output**: Archivos ZIP en `packages/`

## 📋 Scripts Disponibles

### `build.sh` - Build Principal

Prepara el proyecto para deployment.

**Uso:**
```bash
./deployment/scripts/build.sh
```

**Qué hace:**
- ✅ Limpia directorio `dist/`
- ✅ Copia archivos del libro
- ✅ Crea estructura de directorios
- ✅ Genera metadatos de build
- ✅ Crea reporte de build

### `package.sh` - Empaquetado

Crea archivos ZIP para distribución.

**Uso:**
```bash
./deployment/scripts/package.sh
```

**Genera:**
- 📦 Paquete completo (full)
- 📦 Solo libro (book-only)
- 📦 Código fuente (source)
- 🔒 Checksums SHA256

### `deploy-github-pages.sh` - GitHub Pages

Despliega a GitHub Pages usando la rama `gh-pages`.

**Requisitos:**
- Repositorio Git inicializado
- Permisos de push

**Uso:**
```bash
./deployment/scripts/deploy-github-pages.sh
```

**Con dominio personalizado:**
```bash
export CUSTOM_DOMAIN="tudominio.com"
./deployment/scripts/deploy-github-pages.sh
```

### `deploy-netlify.sh` - Netlify

Despliega a Netlify usando Netlify CLI.

**Requisitos:**
```bash
npm install -g netlify-cli
```

**Uso:**
```bash
./deployment/scripts/deploy-netlify.sh
```

**Opciones durante ejecución:**
- Deploy de producción (y/n)
- Preview deployment (temporal)

### `deploy-vercel.sh` - Vercel

Despliega a Vercel usando Vercel CLI.

**Requisitos:**
```bash
npm install -g vercel
```

**Uso:**
```bash
./deployment/scripts/deploy-vercel.sh
```

## ⚙️ Configuraciones

### `netlify.toml`

Configuración para deployment en Netlify.

**Incluye:**
- Build command y publish directory
- Headers HTTP de seguridad
- Cache optimizado para assets
- Redirecciones configurables

**Uso:**
Copia automáticamente al ejecutar `deploy-netlify.sh`

### `vercel.json`

Configuración para deployment en Vercel.

**Incluye:**
- Configuración de builds
- Rutas y rewrites
- Headers HTTP de seguridad
- Cache control

**Uso:**
Copia automáticamente al ejecutar `deploy-vercel.sh`

## 🤖 CI/CD Automático

El proyecto incluye workflows de GitHub Actions en `.github/workflows/`:

### `deploy.yml` - Deploy Automático

**Se ejecuta en:**
- Push a `main` o `master`
- Manualmente desde GitHub Actions

**Hace:**
1. Build del proyecto
2. Deploy a GitHub Pages

### `release.yml` - Releases Automáticos

**Se ejecuta en:**
- Creación de tags (`v*.*.*`)
- Manualmente desde GitHub Actions

**Hace:**
1. Build del proyecto
2. Crea paquetes
3. Genera GitHub Release
4. Adjunta paquetes ZIP

**Crear release:**
```bash
git tag -a v1.0.0 -m "Release v1.0.0"
git push origin v1.0.0
```

## 🎯 Flujos de Trabajo Recomendados

### Desarrollo Local

```bash
# 1. Hacer cambios en book/
# 2. Probar localmente
cd book && python3 -m http.server 8000

# 3. Cuando esté listo, build
./deployment/scripts/build.sh

# 4. Verificar dist/
cd dist && python3 -m http.server 8000
```

### Deploy a Producción

```bash
# 1. Build
./deployment/scripts/build.sh

# 2. Deploy (elige uno)
./deployment/scripts/deploy-github-pages.sh
# O
./deployment/scripts/deploy-netlify.sh
# O
./deployment/scripts/deploy-vercel.sh
```

### Crear Release

```bash
# 1. Build y empaquetado
./deployment/scripts/build.sh
./deployment/scripts/package.sh

# 2. Crear tag y push
git tag -a v1.0.0 -m "Release 1.0.0"
git push origin v1.0.0

# GitHub Actions creará el release automáticamente
```

### Distribución Offline

```bash
# 1. Build y empaquetado
./deployment/scripts/build.sh
./deployment/scripts/package.sh

# 2. Los paquetes ZIP están en packages/
# 3. Distribuye según necesites:
#    - Email
#    - USB
#    - Plataforma de compartición de archivos
```

## 🔧 Troubleshooting

### Scripts no ejecutables

```bash
chmod +x deployment/scripts/*.sh
```

### Error de permisos en build

```bash
# Asegúrate de estar en el directorio raíz del proyecto
cd /ruta/al/proyecto
./deployment/scripts/build.sh
```

### Netlify/Vercel CLI no encontrado

```bash
# Instalar globalmente
npm install -g netlify-cli vercel

# Verificar instalación
netlify --version
vercel --version
```

### GitHub Pages no actualiza

1. Verifica que el script completó sin errores
2. Espera 2-5 minutos para propagación
3. Fuerza refresh del navegador (Ctrl+Shift+R)
4. Revisa Settings → Pages en GitHub

## 📚 Documentación Adicional

Para guías detalladas de deployment, consulta:

**→ [DEPLOYMENT.md](./DEPLOYMENT.md)** - Guía completa de deployment

Incluye:
- Instrucciones paso a paso para cada plataforma
- Configuración avanzada
- Comparación de plataformas
- Troubleshooting detallado

## 🎓 Casos de Uso

### Educadores
- Build local para desarrollo
- Deploy a GitHub Pages (gratis, estable)
- Distribución de paquetes ZIP para uso offline

### Desarrolladores
- Build automatizado con GitHub Actions
- Deploy a Netlify/Vercel para máximo rendimiento
- Releases versionados automáticos

### Distribución Masiva
- Paquetes ZIP con checksums
- Releases en GitHub
- CDN global con Netlify/Vercel

## 🔐 Seguridad

Todos los scripts incluyen:
- ✅ Headers de seguridad HTTP
- ✅ Protección XSS
- ✅ Protección contra clickjacking
- ✅ HTTPS/SSL automático (en plataformas cloud)

## 📊 Métricas

Después del build, revisa:
- `dist/build-info.json` - Metadatos del build
- `dist/BUILD_REPORT.txt` - Reporte detallado
- `packages/checksums-*.txt` - Verificación de integridad

## 💡 Tips

1. **Siempre ejecuta build antes de deploy**
   ```bash
   ./deployment/scripts/build.sh && ./deployment/scripts/deploy-github-pages.sh
   ```

2. **Verifica el build localmente primero**
   ```bash
   ./deployment/scripts/build.sh
   cd dist && python3 -m http.server 8000
   ```

3. **Usa GitHub Actions para automatizar**
   - Push a main → Deploy automático
   - Tag → Release automático

4. **Para distribución, incluye checksums**
   ```bash
   ./deployment/scripts/package.sh
   # Comparte los checksums junto con los ZIPs
   ```

## 🚀 Próximos Pasos

1. Ejecuta tu primer build: `./deployment/scripts/build.sh`
2. Verifica los archivos en `dist/`
3. Elige tu plataforma de deployment
4. Lee [DEPLOYMENT.md](./DEPLOYMENT.md) para instrucciones detalladas

---

**¿Preguntas?** Consulta [DEPLOYMENT.md](./DEPLOYMENT.md) o la documentación de cada plataforma.

**Última actualización:** 2025-11-22
