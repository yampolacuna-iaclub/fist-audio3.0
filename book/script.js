// Estado del libro
let currentPage = 1;
const totalPages = 18;

// Elementos del DOM
const pages = document.querySelectorAll('.page');
const prevBtn = document.getElementById('prev-btn');
const nextBtn = document.getElementById('next-btn');
const currentPageSpan = document.getElementById('current-page');
const totalPagesSpan = document.getElementById('total-pages');
const tocToggle = document.getElementById('toc-toggle');
const tocContent = document.getElementById('toc-content');
const tocLinks = document.querySelectorAll('.toc-content a');

// Inicialización
function init() {
    totalPagesSpan.textContent = totalPages;
    updatePage();
    setupEventListeners();
    setupKeyboardNavigation();
    saveProgress();
}

// Configurar event listeners
function setupEventListeners() {
    prevBtn.addEventListener('click', previousPage);
    nextBtn.addEventListener('click', nextPage);
    tocToggle.addEventListener('click', toggleTOC);

    // Enlaces del índice
    tocLinks.forEach(link => {
        link.addEventListener('click', (e) => {
            e.preventDefault();
            const pageNum = parseInt(link.getAttribute('data-page'));
            goToPage(pageNum);
            closeTOC();
        });
    });

    // Cerrar TOC al hacer click fuera
    document.addEventListener('click', (e) => {
        if (!e.target.closest('.table-of-contents')) {
            closeTOC();
        }
    });
}

// Navegación con teclado
function setupKeyboardNavigation() {
    document.addEventListener('keydown', (e) => {
        if (e.key === 'ArrowLeft') {
            previousPage();
        } else if (e.key === 'ArrowRight') {
            nextPage();
        } else if (e.key === 'Home') {
            e.preventDefault();
            goToPage(1);
        } else if (e.key === 'End') {
            e.preventDefault();
            goToPage(totalPages);
        } else if (e.key === 'Escape') {
            closeTOC();
        }
    });
}

// Actualizar visualización de la página
function updatePage() {
    // Ocultar todas las páginas
    pages.forEach(page => {
        page.classList.remove('active');
    });

    // Mostrar página actual
    const currentPageElement = document.getElementById(`page-${currentPage}`);
    if (currentPageElement) {
        currentPageElement.classList.add('active');
    }

    // Actualizar indicador
    currentPageSpan.textContent = currentPage;

    // Actualizar botones
    prevBtn.disabled = currentPage === 1;
    nextBtn.disabled = currentPage === totalPages;

    // Scroll al inicio
    window.scrollTo({ top: 0, behavior: 'smooth' });

    // Guardar progreso
    saveProgress();

    // Actualizar enlaces activos en TOC
    updateActiveTOCLink();
}

// Ir a página específica
function goToPage(pageNum) {
    if (pageNum >= 1 && pageNum <= totalPages) {
        currentPage = pageNum;
        updatePage();
    }
}

// Página anterior
function previousPage() {
    if (currentPage > 1) {
        currentPage--;
        updatePage();
    }
}

// Página siguiente
function nextPage() {
    if (currentPage < totalPages) {
        currentPage++;
        updatePage();
    }
}

// Toggle tabla de contenidos
function toggleTOC() {
    tocContent.classList.toggle('hidden');
}

// Cerrar tabla de contenidos
function closeTOC() {
    tocContent.classList.add('hidden');
}

// Actualizar enlace activo en TOC
function updateActiveTOCLink() {
    tocLinks.forEach(link => {
        const pageNum = parseInt(link.getAttribute('data-page'));
        if (pageNum === currentPage) {
            link.style.background = '#f0f0f0';
            link.style.borderLeftColor = '#e67e22';
            link.style.paddingLeft = '20px';
        } else {
            link.style.background = '';
            link.style.borderLeftColor = 'transparent';
            link.style.paddingLeft = '15px';
        }
    });
}

// Guardar progreso en localStorage
function saveProgress() {
    try {
        localStorage.setItem('bookProgress', currentPage.toString());
        localStorage.setItem('bookLastVisit', new Date().toISOString());
    } catch (e) {
        console.log('No se pudo guardar el progreso');
    }
}

// Cargar progreso guardado
function loadProgress() {
    try {
        const savedPage = localStorage.getItem('bookProgress');
        if (savedPage) {
            const pageNum = parseInt(savedPage);
            if (pageNum >= 1 && pageNum <= totalPages) {
                currentPage = pageNum;
            }
        }
    } catch (e) {
        console.log('No se pudo cargar el progreso');
    }
}

// Swipe gestures para móviles
let touchStartX = 0;
let touchEndX = 0;

function handleSwipe() {
    const swipeThreshold = 50;
    const diff = touchStartX - touchEndX;

    if (Math.abs(diff) > swipeThreshold) {
        if (diff > 0) {
            // Swipe left - siguiente página
            nextPage();
        } else {
            // Swipe right - página anterior
            previousPage();
        }
    }
}

document.addEventListener('touchstart', (e) => {
    touchStartX = e.changedTouches[0].screenX;
});

document.addEventListener('touchend', (e) => {
    touchEndX = e.changedTouches[0].screenX;
    handleSwipe();
});

// Precargar imágenes (cuando existan)
function preloadImages() {
    for (let i = 1; i <= totalPages; i++) {
        const img = new Image();
        img.src = `images/page-${i}.jpg`;
    }
}

// Función para imprimir el libro
function printBook() {
    window.print();
}

// Función para compartir progreso
function shareProgress() {
    const shareData = {
        title: 'El Viaje de las 2 Revoluciones Industriales',
        text: `Estoy leyendo "El Viaje de las 2 Revoluciones Industriales" - Página ${currentPage} de ${totalPages}`,
        url: window.location.href
    };

    if (navigator.share) {
        navigator.share(shareData).catch(err => console.log('Error al compartir:', err));
    } else {
        // Fallback: copiar al portapapeles
        const text = `${shareData.title}\n${shareData.text}\n${shareData.url}`;
        navigator.clipboard.writeText(text).then(() => {
            alert('¡Enlace copiado al portapapeles!');
        });
    }
}

// Función para modo oscuro (opcional)
function toggleDarkMode() {
    document.body.classList.toggle('dark-mode');
    const isDark = document.body.classList.contains('dark-mode');
    localStorage.setItem('darkMode', isDark);
}

// Cargar preferencia de modo oscuro
function loadDarkModePreference() {
    const isDark = localStorage.getItem('darkMode') === 'true';
    if (isDark) {
        document.body.classList.add('dark-mode');
    }
}

// Estadísticas de lectura
function getReadingStats() {
    const pagesRead = currentPage;
    const percentComplete = Math.round((currentPage / totalPages) * 100);
    const lastVisit = localStorage.getItem('bookLastVisit');

    return {
        pagesRead,
        totalPages,
        percentComplete,
        lastVisit: lastVisit ? new Date(lastVisit).toLocaleString() : 'Primera visita'
    };
}

// Mostrar estadísticas (función auxiliar)
function showStats() {
    const stats = getReadingStats();
    console.log('📚 Estadísticas de lectura:');
    console.log(`   Páginas leídas: ${stats.pagesRead}/${stats.totalPages}`);
    console.log(`   Progreso: ${stats.percentComplete}%`);
    console.log(`   Última visita: ${stats.lastVisit}`);
}

// Animación de entrada de página
function animatePageEntry() {
    const activePage = document.querySelector('.page.active');
    if (activePage) {
        activePage.style.opacity = '0';
        activePage.style.transform = 'translateX(20px)';

        setTimeout(() => {
            activePage.style.opacity = '1';
            activePage.style.transform = 'translateX(0)';
        }, 10);
    }
}

// Easter egg: comando secreto para ir a cualquier página
let commandBuffer = '';
document.addEventListener('keypress', (e) => {
    if (e.key >= '0' && e.key <= '9') {
        commandBuffer += e.key;

        setTimeout(() => {
            const pageNum = parseInt(commandBuffer);
            if (pageNum >= 1 && pageNum <= totalPages) {
                goToPage(pageNum);
                console.log(`🎯 Comando secreto activado: Página ${pageNum}`);
            }
            commandBuffer = '';
        }, 1000);
    }
});

// Función para exportar notas (futuro)
function exportNotes() {
    const notes = {
        title: 'El Viaje de las 2 Revoluciones Industriales',
        currentPage: currentPage,
        totalPages: totalPages,
        date: new Date().toISOString(),
        stats: getReadingStats()
    };

    const dataStr = JSON.stringify(notes, null, 2);
    const dataBlob = new Blob([dataStr], { type: 'application/json' });
    const url = URL.createObjectURL(dataBlob);

    const link = document.createElement('a');
    link.href = url;
    link.download = 'lectura-progreso.json';
    link.click();
}

// Iniciar cuando el DOM esté listo
document.addEventListener('DOMContentLoaded', () => {
    loadProgress();
    loadDarkModePreference();
    init();
    preloadImages();

    // Mensaje de bienvenida en consola
    console.log('%c📖 El Viaje de las 2 Revoluciones Industriales', 'font-size: 20px; font-weight: bold; color: #e67e22;');
    console.log('%c🚀 Usa las flechas del teclado para navegar', 'font-size: 14px; color: #3498db;');
    console.log('%c💡 Escribe un número (1-18) para saltar a una página', 'font-size: 14px; color: #3498db;');
    console.log('%c📊 Escribe showStats() para ver tus estadísticas', 'font-size: 14px; color: #3498db;');
});

// Exponer funciones útiles globalmente
window.bookFunctions = {
    goToPage,
    printBook,
    shareProgress,
    showStats,
    exportNotes,
    toggleDarkMode
};
