# 🚀 Quick Start - Deployment

Guía rápida para deployar "El Viaje de las 2 Revoluciones Industriales" en menos de 5 minutos.

## ⚡ Opción 1: GitHub Pages (Más fácil)

### Deploy Automático

1. **Sube tu código a GitHub**
   ```bash
   git add .
   git commit -m "Add deployment system"
   git push origin main
   ```

2. **Activa GitHub Pages**
   - Ve a Settings → Pages
   - Source: "GitHub Actions"
   - ¡Listo! Se desplegará automáticamente

3. **Tu sitio estará en:**
   ```
   https://[usuario].github.io/[repositorio]/
   ```

### Deploy Manual (Alternativo)

```bash
# 1. Build
./deployment/scripts/build.sh

# 2. Deploy
./deployment/scripts/deploy-github-pages.sh
```

---

## ⚡ Opción 2: Netlify (Más rápido)

### Desde Git (Recomendado)

1. Ve a https://app.netlify.com
2. Click "New site from Git"
3. Conecta tu repositorio
4. Netlify detectará la configuración automáticamente
5. Click "Deploy site"
6. ¡Listo en 30 segundos!

### Con CLI

```bash
# Instalar
npm install -g netlify-cli

# Build y deploy
./deployment/scripts/build.sh
./deployment/scripts/deploy-netlify.sh
```

---

## ⚡ Opción 3: Vercel (Más moderno)

### Desde Git (Recomendado)

1. Ve a https://vercel.com/new
2. Importa tu repositorio
3. Vercel detectará la configuración
4. Click "Deploy"
5. ¡En línea en 15 segundos!

### Con CLI

```bash
# Instalar
npm install -g vercel

# Build y deploy
./deployment/scripts/build.sh
./deployment/scripts/deploy-vercel.sh
```

---

## 📦 Opción 4: Distribución Offline (ZIP)

Para compartir el libro sin internet:

```bash
# 1. Build
./deployment/scripts/build.sh

# 2. Crear paquetes
./deployment/scripts/package.sh

# 3. Los archivos ZIP están en packages/
```

Comparte los paquetes:
- `*-full.zip` → Completo con documentación
- `*-book-only.zip` → Solo libro (más ligero)
- `*-source.zip` → Código fuente

---

## 🎯 ¿Cuál elegir?

| Plataforma | Mejor para | Tiempo | Complejidad |
|------------|-----------|---------|-------------|
| **GitHub Pages** | Educadores, proyectos educativos | 3-5 min | ⭐ Fácil |
| **Netlify** | Uso profesional, CDN global | 30 seg | ⭐⭐ Media |
| **Vercel** | Máximo rendimiento | 15 seg | ⭐⭐ Media |
| **ZIP** | Distribución offline | 1 min | ⭐ Muy fácil |

---

## 🧪 Probar Localmente Primero

Antes de deployar, prueba localmente:

```bash
# Opción 1: Directamente
cd book
python3 -m http.server 8000

# Opción 2: Después de build
./deployment/scripts/build.sh
cd dist
python3 -m http.server 8000

# Abre: http://localhost:8000
```

---

## 🤖 Automatización (Opcional)

### Deploy automático en cada push

Ya está configurado con GitHub Actions. Solo:

1. Push a `main` o `master`
2. GitHub despliega automáticamente a GitHub Pages

### Crear releases con paquetes

```bash
# Crear tag
git tag -a v1.0.0 -m "Release 1.0.0"
git push origin v1.0.0

# GitHub Actions crea el release automáticamente con paquetes ZIP
```

---

## 📚 Documentación Completa

Para más opciones y configuración avanzada:

- **[deployment/DEPLOYMENT.md](deployment/DEPLOYMENT.md)** → Guía completa
- **[deployment/README.md](deployment/README.md)** → Documentación de scripts

---

## 🔧 Solución de Problemas

### Scripts no ejecutables

```bash
chmod +x deployment/scripts/*.sh
```

### Error en build

```bash
# Asegúrate de estar en el directorio raíz
cd /ruta/al/proyecto
./deployment/scripts/build.sh
```

### GitHub Pages no funciona

1. Settings → Pages → Source: "GitHub Actions"
2. Espera 2-5 minutos
3. Refresca el navegador (Ctrl+Shift+R)

---

## ✅ Checklist de Deployment

Antes de deployar:

- [ ] Código funciona localmente
- [ ] Build exitoso (`./deployment/scripts/build.sh`)
- [ ] Probado en `dist/` localmente
- [ ] Git commit realizado
- [ ] Listo para deploy

---

## 🎉 ¡Eso es todo!

Elige una opción arriba y tu libro estará en línea en minutos.

**¿Necesitas ayuda?** Consulta la [documentación completa](deployment/DEPLOYMENT.md).

---

**Última actualización:** 2025-11-22
