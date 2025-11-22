# 🚀 Guía de Deployment - El Viaje de las 2 Revoluciones Industriales

Esta guía detalla todas las opciones de deployment disponibles para distribuir el libro interactivo.

## 📋 Tabla de Contenidos

1. [Build Local](#build-local)
2. [GitHub Pages (Recomendado)](#github-pages)
3. [Netlify](#netlify)
4. [Vercel](#vercel)
5. [Deployment Manual](#deployment-manual)
6. [CI/CD Automático](#cicd-automático)
7. [Empaquetado y Distribución](#empaquetado-y-distribución)

---

## 🔨 Build Local

### Quick Start

```bash
# Ejecutar el build
./deployment/scripts/build.sh

# Los archivos estarán en dist/
cd dist && python3 -m http.server 8000
```

### Detalles del Build

El script `build.sh` realiza:

1. ✅ Limpia el directorio `dist/`
2. ✅ Copia todos los archivos del libro
3. ✅ Verifica la estructura de directorios
4. ✅ Crea archivos de metadatos
5. ✅ Genera reporte de build

**Output**: Archivos listos para deployment en `dist/`

---

## 📦 Empaquetado y Distribución

### Crear Paquetes ZIP

```bash
# 1. Ejecutar build primero
./deployment/scripts/build.sh

# 2. Crear paquetes
./deployment/scripts/package.sh
```

### Paquetes Generados

El script crea 3 tipos de paquetes:

1. **Full** (`-full.zip`)
   - Libro completo + documentación
   - Para distribución completa
   - Incluye README, prompts de imágenes, guías

2. **Book Only** (`-book-only.zip`)
   - Solo archivos del libro
   - Para usuarios finales
   - Más ligero y simple

3. **Source** (`-source.zip`)
   - Código fuente completo
   - Para desarrolladores
   - Incluye scripts de deployment

### Verificación de Integridad

Todos los paquetes incluyen checksums SHA256:

```bash
# Verificar integridad
cd packages
sha256sum -c checksums-YYYYMMDD.txt
```

---

## 🌐 GitHub Pages (Recomendado)

### Opción 1: Deployment Automático con GitHub Actions

**✅ Configuración automática incluida**

1. Sube tu código a GitHub
2. Ve a Settings → Pages
3. Selecciona Source: "GitHub Actions"
4. Haz push a la rama `main` o `master`

¡El workflow se ejecutará automáticamente!

**URL del sitio**: `https://[usuario].github.io/[repositorio]/`

### Opción 2: Deployment Manual con Script

```bash
# Ejecutar build
./deployment/scripts/build.sh

# Deployar a GitHub Pages
./deployment/scripts/deploy-github-pages.sh
```

**Qué hace el script:**
- Crea/actualiza la rama `gh-pages`
- Copia archivos de `dist/`
- Crea `.nojekyll` (desactiva Jekyll)
- Push automático

### Configuración en GitHub

1. Ve a Settings → Pages
2. Source: Branch `gh-pages`
3. Folder: `/ (root)`
4. Save

**Tiempo de deployment**: 2-5 minutos

### Dominio Personalizado (Opcional)

```bash
# Antes de ejecutar el script, define:
export CUSTOM_DOMAIN="tudominio.com"
./deployment/scripts/deploy-github-pages.sh
```

Luego configura el DNS:
- Tipo A: 185.199.108.153, 185.199.109.153, 185.199.110.153, 185.199.111.153
- O CNAME: [usuario].github.io

---

## 🎯 Netlify

### Opción 1: Deployment desde Git (Más fácil)

1. **Conectar repositorio**
   - Ve a https://app.netlify.com
   - Click "New site from Git"
   - Conecta tu repositorio

2. **Configuración automática**
   - Netlify detectará `netlify.toml`
   - Build command: `./deployment/scripts/build.sh`
   - Publish directory: `dist`

3. **Deploy**
   - Click "Deploy site"
   - ¡Listo! Tu sitio estará en línea

### Opción 2: Deployment con CLI

```bash
# 1. Instalar Netlify CLI
npm install -g netlify-cli

# 2. Ejecutar build
./deployment/scripts/build.sh

# 3. Deployar
./deployment/scripts/deploy-netlify.sh
```

El script te preguntará:
- ¿Deployment de producción? (y/n)
- Si es preview, obtendrás una URL temporal
- Si es producción, se publica en tu sitio

### Configuración Incluida

El archivo `deployment/configs/netlify.toml` incluye:

- ✅ Headers de seguridad
- ✅ Cache optimizado para assets
- ✅ Configuración de redirects
- ✅ Variables de entorno

### Dominio Personalizado

En Netlify Dashboard:
1. Domain settings → Add custom domain
2. Sigue las instrucciones de DNS
3. SSL automático incluido (Let's Encrypt)

---

## ⚡ Vercel

### Opción 1: Deployment desde Git (Recomendado)

1. **Importar proyecto**
   - Ve a https://vercel.com/new
   - Importa tu repositorio de GitHub

2. **Configuración**
   - Vercel detectará `vercel.json`
   - Framework Preset: Other
   - Build Command: `./deployment/scripts/build.sh`
   - Output Directory: `dist`

3. **Deploy**
   - Click "Deploy"
   - Tu sitio estará en línea en segundos

### Opción 2: Deployment con CLI

```bash
# 1. Instalar Vercel CLI
npm install -g vercel

# 2. Ejecutar build
./deployment/scripts/build.sh

# 3. Deployar
./deployment/scripts/deploy-vercel.sh
```

### Características de Vercel

- ⚡ Deploy ultra-rápido (5-15 segundos)
- 🌍 CDN global automático
- 🔒 SSL automático
- 🔄 Preview deployments para cada push
- 📊 Analytics incluido

### Dominio Personalizado

En Vercel Dashboard:
1. Settings → Domains
2. Add domain
3. Configura DNS según instrucciones
4. SSL automático

---

## 📋 Deployment Manual

Si prefieres deployar manualmente a cualquier servidor:

### 1. Preparar archivos

```bash
./deployment/scripts/build.sh
```

### 2. Subir a tu servidor

**Via FTP/SFTP:**
```bash
# Sube todo el contenido de dist/ al directorio web de tu servidor
```

**Via SCP:**
```bash
scp -r dist/* usuario@servidor:/ruta/del/sitio/
```

**Via rsync:**
```bash
rsync -avz dist/ usuario@servidor:/ruta/del/sitio/
```

### 3. Configurar servidor web

**Apache (.htaccess):**
```apache
# Cache para assets estáticos
<FilesMatch "\.(css|js|jpg|png|gif)$">
  Header set Cache-Control "max-age=31536000, public"
</FilesMatch>

# Seguridad
Header set X-Frame-Options "SAMEORIGIN"
Header set X-Content-Type-Options "nosniff"
```

**Nginx (nginx.conf):**
```nginx
location ~* \.(css|js|jpg|png|gif)$ {
    expires 1y;
    add_header Cache-Control "public, immutable";
}

add_header X-Frame-Options "SAMEORIGIN";
add_header X-Content-Type-Options "nosniff";
```

---

## 🤖 CI/CD Automático

### GitHub Actions (Incluido)

**Dos workflows configurados:**

#### 1. Deploy Automático (`deploy.yml`)

**Se ejecuta en:**
- Push a `main` o `master`
- Manualmente desde Actions

**Hace:**
1. Build del proyecto
2. Deploy a GitHub Pages
3. Actualiza el sitio automáticamente

**Ver progreso:**
- GitHub → Actions → Deploy Libro a GitHub Pages

#### 2. Releases Automáticos (`release.yml`)

**Se ejecuta en:**
- Cuando creas un tag: `git tag v1.0.0 && git push --tags`
- Manualmente desde Actions

**Hace:**
1. Build del proyecto
2. Crea paquetes ZIP
3. Genera checksums
4. Crea GitHub Release
5. Adjunta paquetes al release

**Crear release:**
```bash
# Crear y pushear tag
git tag -a v1.0.0 -m "Versión 1.0.0"
git push origin v1.0.0

# GitHub Actions creará el release automáticamente
```

---

## 🎓 Casos de Uso Recomendados

### Para Educadores

**Recomendación**: GitHub Pages
- ✅ Gratis
- ✅ Fácil de actualizar
- ✅ URL estable para estudiantes
- ✅ Sin límites de ancho de banda

### Para Proyectos Profesionales

**Recomendación**: Netlify o Vercel
- ✅ Performance superior
- ✅ Analytics incluido
- ✅ Preview deployments
- ✅ Dominio personalizado fácil

### Para Distribución Offline

**Recomendación**: Empaquetado ZIP
```bash
./deployment/scripts/package.sh
```
- ✅ Funciona sin internet
- ✅ Fácil de compartir
- ✅ No requiere servidor

---

## 🔧 Troubleshooting

### Build falla

```bash
# Verificar permisos
chmod +x deployment/scripts/*.sh

# Ejecutar con verbose
bash -x deployment/scripts/build.sh
```

### GitHub Pages no actualiza

1. Verifica que el workflow completó exitosamente
2. Settings → Pages → Check source
3. Fuerza refresh: Ctrl+Shift+R
4. Espera 2-5 minutos para propagación

### Netlify/Vercel CLI no funciona

```bash
# Reinstalar CLI
npm uninstall -g netlify-cli
npm install -g netlify-cli

# Verificar instalación
netlify --version
```

### Imágenes no aparecen

Las imágenes deben generarse usando `IMAGE_PROMPTS.md` y colocarse en `book/images/`:
- cover.jpg
- page-2.jpg hasta page-18.jpg

---

## 📊 Comparación de Plataformas

| Característica | GitHub Pages | Netlify | Vercel |
|----------------|--------------|---------|--------|
| **Precio** | Gratis | Gratis* | Gratis* |
| **Deploy Speed** | 2-5 min | 30-60 seg | 5-15 seg |
| **CDN** | ✅ | ✅ | ✅ |
| **SSL** | ✅ Auto | ✅ Auto | ✅ Auto |
| **Analytics** | ❌ | ✅ Pagado | ✅ Incluido |
| **Preview Deploys** | ❌ | ✅ | ✅ |
| **Dominio Custom** | ✅ | ✅ | ✅ |
| **Build Time** | 10 min | Ilimitado | Ilimitado |
| **Bandwidth** | 100GB/mes | 100GB/mes | 100GB/mes |

*Con límites generosos en plan gratuito

---

## 🎯 Quick Reference

### Build
```bash
./deployment/scripts/build.sh
```

### Package
```bash
./deployment/scripts/package.sh
```

### Deploy
```bash
# GitHub Pages
./deployment/scripts/deploy-github-pages.sh

# Netlify
./deployment/scripts/deploy-netlify.sh

# Vercel
./deployment/scripts/deploy-vercel.sh
```

### Test Local
```bash
cd dist
python3 -m http.server 8000
# Abre: http://localhost:8000
```

---

## 📞 Soporte

**Documentación adicional:**
- GitHub Pages: https://pages.github.com
- Netlify: https://docs.netlify.com
- Vercel: https://vercel.com/docs

**Problemas con los scripts:**
- Revisa los logs de ejecución
- Verifica permisos de archivos
- Consulta la sección Troubleshooting

---

**¡Feliz deployment!** 🚀

Última actualización: 2025-11-22
