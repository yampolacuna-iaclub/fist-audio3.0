# 📖 El Viaje de las 2 Revoluciones Industriales

Un libro interactivo digital que narra la aventura de Lya y Thomas, dos viajeros del tiempo que exploran las Revoluciones Industriales desde sus inicios en 1760 hasta su consolidación en 1940.

## 🌟 Características

- **18 páginas** con contenido narrativo profesional
- **Navegación interactiva** página por página
- **Diseño responsivo** que se adapta a todos los dispositivos
- **Imágenes 3D superrealistas** (prompts incluidos para generación con IA)
- **Índice de contenidos** navegable
- **Guardado automático** del progreso de lectura
- **Navegación con teclado** y gestos táctiles
- **Modo impresión** optimizado
- **Efectos visuales** y animaciones fluidas

## 🚀 Cómo Usar

### Opción 1: Abrir directamente
1. Ve a la carpeta `book/`
2. Abre el archivo `index.html` en tu navegador web
3. ¡Disfruta de la lectura!

### Opción 2: Servidor local (recomendado)
```bash
# Si tienes Python instalado
cd book
python3 -m http.server 8000

# Si tienes Node.js instalado
npx serve book

# Luego abre en tu navegador:
# http://localhost:8000
```

## 🎮 Controles de Navegación

### Botones
- **Anterior / Siguiente**: Navega entre páginas
- **Índice (📖)**: Muestra el índice de contenidos completo
- **Número de página**: Indica tu posición actual (ej: 5 / 18)

### Teclado
- `←` Flecha izquierda: Página anterior
- `→` Flecha derecha: Página siguiente
- `Home`: Ir a la primera página
- `End`: Ir a la última página
- `Esc`: Cerrar el índice de contenidos
- **Escribir número (1-18)**: Saltar a página específica

### Gestos táctiles (móvil/tablet)
- **Swipe izquierda**: Siguiente página
- **Swipe derecha**: Página anterior

## 📚 Estructura del Proyecto

```
fist-audio3.0/
├── book/                  # Código fuente del libro
│   ├── index.html        # Archivo principal del libro
│   ├── styles.css        # Estilos y diseño
│   ├── script.js         # Funcionalidad interactiva
│   ├── IMAGE_PROMPTS.md  # Prompts para generar imágenes con IA
│   ├── QUICK_START.md    # Guía rápida
│   ├── images/           # Carpeta para las imágenes
│   │   ├── cover.jpg
│   │   ├── page-2.jpg
│   │   └── ... (hasta page-18.jpg)
│   └── assets/           # Recursos adicionales
├── deployment/           # Sistema de deployment
│   ├── scripts/         # Scripts de build y deploy
│   │   ├── build.sh
│   │   ├── package.sh
│   │   ├── deploy-github-pages.sh
│   │   ├── deploy-netlify.sh
│   │   └── deploy-vercel.sh
│   ├── configs/         # Configuraciones
│   │   ├── netlify.toml
│   │   └── vercel.json
│   ├── DEPLOYMENT.md    # Guía completa de deployment
│   └── README.md        # Documentación de scripts
├── .github/
│   └── workflows/       # GitHub Actions CI/CD
│       ├── deploy.yml   # Deploy automático
│       └── release.yml  # Releases automáticos
├── dist/                # Archivos generados (build)
├── packages/            # Paquetes ZIP para distribución
└── README.md            # Este archivo
```

## 🎨 Generación de Imágenes

Las imágenes 3D superrealistas no están incluidas, pero puedes generarlas fácilmente:

1. Abre el archivo `IMAGE_PROMPTS.md`
2. Encontrarás 18 prompts detallados (uno por página)
3. Usa cualquiera de estas herramientas de IA:
   - **Midjourney** (recomendado para calidad)
   - **DALL-E 3** (fácil de usar)
   - **Stable Diffusion XL** (gratuito y de código abierto)
   - **Leonardo.ai** (balance entre calidad y facilidad)

4. Guarda las imágenes en la carpeta `book/images/` con los nombres:
   - `cover.jpg` (portada)
   - `page-2.jpg` hasta `page-18.jpg`

5. Refresca el navegador y las imágenes aparecerán automáticamente

## 📖 Contenido del Libro

### Páginas y Temas

1. **Portada** - Presentación de Lya y Thomas
2. **El Descubrimiento** - Encuentran la máquina del tiempo
3. **Llegada a 1760** - Inglaterra pre-industrial
4. **1769: La Máquina de Vapor** - Invención de James Watt
5. **1779: Fábricas Textiles** - Revolución en Manchester
6. **1825: La Locomotora** - Stephenson y el ferrocarril
7. **1840: Urbanización** - Crecimiento de las ciudades
8. **1844: El Telégrafo** - Comunicaciones instantáneas
9. **1870: Transición** - Inicio de la Segunda Revolución Industrial
10. **1879: Bombilla de Edison** - La era de la electricidad
11. **1885: Era del Acero** - Proceso Bessemer
12. **1886: Primer Automóvil** - Benz Patent-Motorwagen
13. **1890: Red Telefónica** - Expansión de las comunicaciones
14. **1913: Línea de Montaje Ford** - Producción en masa
15. **1920: Era de la Aviación** - Vuelos comerciales
16. **1930-1940: Consolidación** - Integración industrial global
17. **El Regreso** - Vuelta al presente
18. **Epílogo** - Lecciones del viaje

### Personajes Principales

**Lya**
- Ingeniera brillante de 25 años
- Mente técnica y curiosa
- Experta en tecnología

**Thomas**
- Historiador apasionado de 27 años
- Conocimiento profundo del pasado
- Documentalista meticuloso

## 🛠️ Características Técnicas

### Tecnologías Utilizadas
- HTML5 semántico
- CSS3 con variables personalizadas
- JavaScript vanilla (ES6+)
- LocalStorage para persistencia
- Responsive design con flexbox
- Animaciones CSS

### Compatibilidad
- ✅ Chrome/Edge 90+
- ✅ Firefox 88+
- ✅ Safari 14+
- ✅ Opera 76+
- ✅ Navegadores móviles modernos

### Funcionalidades Avanzadas

**Guardado automático:**
- Tu progreso se guarda automáticamente
- Continúa donde lo dejaste al volver
- Estadísticas de lectura guardadas

**Consola de desarrollador:**
Abre la consola (F12) y usa estos comandos:
```javascript
// Ver estadísticas
showStats()

// Ir a página específica
bookFunctions.goToPage(10)

// Compartir progreso
bookFunctions.shareProgress()

// Imprimir libro
bookFunctions.printBook()

// Exportar notas
bookFunctions.exportNotes()
```

## 🎓 Uso Educativo

Este libro es ideal para:
- **Estudiantes** de historia y tecnología
- **Profesores** como material didáctico
- **Entusiastas** de la historia industrial
- **Bibliotecas digitales** escolares
- **Proyectos educativos** interactivos

### Sugerencias pedagógicas
1. Leer una página por sesión de clase
2. Discutir los eventos históricos presentados
3. Investigar más sobre cada invención
4. Comparar con la tecnología actual
5. Crear presentaciones basadas en el contenido

## 📱 Instalación en Dispositivos Móviles

### iOS (Safari)
1. Abre el libro en Safari
2. Toca el botón de compartir
3. Selecciona "Agregar a pantalla de inicio"
4. El libro aparecerá como una app

### Android (Chrome)
1. Abre el libro en Chrome
2. Menú (tres puntos) → "Agregar a pantalla de inicio"
3. Accede rápidamente desde tu escritorio

## 🔧 Personalización

### Cambiar colores
Edita las variables CSS en `styles.css`:
```css
:root {
    --primary-color: #2c3e50;      /* Color principal */
    --secondary-color: #e67e22;    /* Color de acentos */
    --accent-color: #3498db;       /* Color de enlaces */
}
```

### Añadir contenido
Edita `index.html` para:
- Agregar más páginas
- Modificar el texto
- Incluir contenido adicional
- Personalizar la portada

### Modificar estilos
Edita `styles.css` para:
- Cambiar fuentes
- Ajustar espaciados
- Modificar animaciones
- Adaptar el diseño

## 📊 Estadísticas del Proyecto

- **18 páginas** de contenido narrativo
- **18 prompts** detallados para imágenes 3D
- **~3000 palabras** de historia narrada
- **150+ años** de historia cubiertos (1760-1940)
- **12+ inventos** clave documentados
- **2 revoluciones** industriales completas

## 🤝 Contribuir

Si deseas mejorar este proyecto:

1. Genera las imágenes 3D usando los prompts
2. Mejora el contenido narrativo
3. Añade más eventos históricos
4. Traduce a otros idiomas
5. Crea versiones alternativas

## 📄 Licencia

Este proyecto es de uso educativo y libre. Puedes:
- ✅ Usarlo en educación
- ✅ Modificarlo y mejorarlo
- ✅ Compartirlo libremente
- ✅ Crear versiones derivadas

**Atribución apreciada pero no requerida.**

## 🐛 Solución de Problemas

### Las imágenes no aparecen
- Verifica que las imágenes estén en `book/images/`
- Comprueba que los nombres coincidan (cover.jpg, page-2.jpg, etc.)
- Asegúrate de que sean archivos JPG válidos

### La navegación no funciona
- Verifica que `script.js` esté en la misma carpeta
- Comprueba la consola del navegador (F12) por errores
- Intenta refrescar la página (Ctrl+F5)

### El diseño se ve roto
- Verifica que `styles.css` esté cargado correctamente
- Asegúrate de usar un navegador moderno
- Intenta limpiar la caché del navegador

### El progreso no se guarda
- Verifica que las cookies/localStorage estén habilitadas
- Algunos navegadores en modo privado no guardan datos
- Comprueba los permisos de almacenamiento del navegador

## 📞 Soporte

Para problemas, sugerencias o mejoras:
- Revisa este README
- Consulta los comentarios en el código
- Abre un issue en el repositorio
- Contacta al desarrollador

## 🚀 Sistema de Delivery y Deployment

Este proyecto incluye un **sistema completo de deployment** para distribuir el libro en múltiples plataformas.

### Quick Start - Deploy

```bash
# 1. Build del proyecto
./deployment/scripts/build.sh

# 2. Deploy (elige tu plataforma)
./deployment/scripts/deploy-github-pages.sh    # GitHub Pages
./deployment/scripts/deploy-netlify.sh         # Netlify
./deployment/scripts/deploy-vercel.sh          # Vercel
```

### Plataformas Soportadas

- ✅ **GitHub Pages** - Deploy automático con GitHub Actions
- ✅ **Netlify** - Deploy con CLI o Git integration
- ✅ **Vercel** - Deploy ultra-rápido
- ✅ **Cualquier servidor** - Build y deployment manual

### Empaquetado para Distribución

```bash
./deployment/scripts/package.sh
```

Genera 3 tipos de paquetes ZIP:
- 📦 **Full** - Paquete completo con documentación
- 📦 **Book Only** - Solo el libro para usuarios finales
- 📦 **Source** - Código fuente para desarrolladores

### CI/CD Automático

El proyecto incluye GitHub Actions para:
- ✅ Deploy automático a GitHub Pages en cada push
- ✅ Creación de releases con paquetes al crear tags

### Documentación Completa

Para instrucciones detalladas de deployment, consulta:

**→ [deployment/DEPLOYMENT.md](deployment/DEPLOYMENT.md)** - Guía completa de deployment

**→ [deployment/README.md](deployment/README.md)** - Documentación de scripts

## 🎯 Roadmap Futuro

Posibles mejoras futuras:
- [ ] Modo oscuro completo
- [ ] Audio narración
- [ ] Quiz interactivos por capítulo
- [ ] Línea de tiempo visual
- [ ] Mapas interactivos
- [ ] Realidad aumentada (AR)
- [ ] Versión en múltiples idiomas
- [ ] Descargar como PDF
- [ ] Notas y marcadores personales
- [ ] Compartir citas en redes sociales

## 🌟 Agradecimientos

- A los inventores e innovadores de las Revoluciones Industriales
- A los educadores que inspiran el aprendizaje de la historia
- A la comunidad de desarrolladores web
- A los creadores de herramientas de IA generativa

---

## 📚 Recursos Adicionales

### Para aprender más sobre las Revoluciones Industriales:

**Libros recomendados:**
- "The Industrial Revolution" - T.S. Ashton
- "The Second Industrial Revolution" - Joel Mokyr
- "The Age of Machinery" - David Landes

**Documentales:**
- "The Men Who Built America"
- "How We Got to Now"
- "Connections" por James Burke

**Sitios web:**
- Museo de Ciencia e Industria
- Biblioteca del Congreso - Colección de Revolución Industrial
- Khan Academy - Historia Mundial

---

**Versión:** 1.0.0
**Fecha:** 2025-11-21
**Autor:** Proyecto educativo interactivo
**Tecnología:** HTML5 + CSS3 + JavaScript ES6

---

## ⭐ ¿Te gustó este proyecto?

Si encuentras útil este libro interactivo:
- Compártelo con estudiantes y profesores
- Úsalo en tus clases de historia
- Genera las imágenes y compártelas
- Crea versiones mejoradas
- Inspírate para crear más libros interactivos

**¡Feliz lectura y viaje a través del tiempo!** 🚂⚙️💡
