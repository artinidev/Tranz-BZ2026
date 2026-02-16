// ========================================
// Navigation Toggle for Mobile
// ========================================
const navToggle = document.getElementById('navToggle');
const navMenu = document.getElementById('navMenu');
const navbar = document.getElementById('navbar');

navToggle.addEventListener('click', () => {
    navMenu.classList.toggle('active');
    navToggle.classList.toggle('active');
});

// Close menu when clicking on a link
navMenu.querySelectorAll('a').forEach(link => {
    link.addEventListener('click', () => {
        navMenu.classList.remove('active');
        navToggle.classList.remove('active');
    });
});

// ========================================
// Navbar Scroll Effect
// ========================================
let lastScrollTop = 0;

window.addEventListener('scroll', () => {
    const scrollTop = window.pageYOffset || document.documentElement.scrollTop;

    // Add shadow on scroll
    if (scrollTop > 50) {
        navbar.classList.add('scrolled');
    } else {
        navbar.classList.remove('scrolled');
    }

    lastScrollTop = scrollTop;
});

// ========================================
// Intersection Observer for Scroll Animations
// ========================================
const observerOptions = {
    threshold: 0.1,
    rootMargin: '0px 0px -100px 0px'
};

const observer = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
        if (entry.isIntersecting) {
            entry.target.classList.add('visible');
            // Optional: unobserve after animation to improve performance
            // observer.unobserve(entry.target);
        }
    });
}, observerOptions);

// Observe all elements with fade-in class
const fadeElements = document.querySelectorAll('.fade-in');
fadeElements.forEach(element => {
    observer.observe(element);
});

// ========================================
// Parallax Effect for Images
// ========================================
const parallaxImages = document.querySelectorAll('.parallax-image img');

window.addEventListener('scroll', () => {
    const scrolled = window.pageYOffset;

    parallaxImages.forEach(image => {
        const rect = image.getBoundingClientRect();
        const imageTop = rect.top + scrolled;
        const imageHeight = image.offsetHeight;
        const windowHeight = window.innerHeight;

        // Only apply parallax when image is in viewport
        if (rect.top < windowHeight && rect.bottom > 0) {
            const speed = 0.3; // Parallax speed (lower = slower)
            const yPos = -(scrolled - imageTop) * speed;
            image.style.transform = `translateY(${yPos}px)`;
        }
    });
});

// ========================================
// Smooth Scroll for Anchor Links
// ========================================
document.querySelectorAll('a[href^="#"]').forEach(anchor => {
    anchor.addEventListener('click', function (e) {
        e.preventDefault();
        const targetId = this.getAttribute('href');

        if (targetId === '#' || targetId === '#home') {
            window.scrollTo({
                top: 0,
                behavior: 'smooth'
            });
        } else {
            const targetElement = document.querySelector(targetId);
            if (targetElement) {
                const navHeight = document.getElementById('navbar').offsetHeight;
                const targetPosition = targetElement.offsetTop - navHeight;

                window.scrollTo({
                    top: targetPosition,
                    behavior: 'smooth'
                });
            }
        }
    });
});

// ========================================
// Card Hover Effects with Tilt (Optional Enhancement)
// ========================================
const cards = document.querySelectorAll('.category-card, .product-card');

cards.forEach(card => {
    card.addEventListener('mouseenter', function () {
        this.style.transition = 'transform 0.1s ease-out';
    });

    card.addEventListener('mousemove', function (e) {
        const rect = this.getBoundingClientRect();
        const x = e.clientX - rect.left;
        const y = e.clientY - rect.top;

        const centerX = rect.width / 2;
        const centerY = rect.height / 2;

        const rotateX = (y - centerY) / 20;
        const rotateY = (centerX - x) / 20;

        this.style.transform = `perspective(1000px) rotateX(${rotateX}deg) rotateY(${rotateY}deg) translateY(-8px)`;
    });

    card.addEventListener('mouseleave', function () {
        this.style.transition = 'transform 0.4s cubic-bezier(0.4, 0, 0.2, 1)';
        this.style.transform = 'perspective(1000px) rotateX(0) rotateY(0) translateY(0)';
    });
});

// ========================================
// Lazy Loading Images (Performance Optimization)
// ========================================
if ('IntersectionObserver' in window) {
    const imageObserver = new IntersectionObserver((entries, observer) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                const img = entry.target;
                if (img.dataset.src) {
                    img.src = img.dataset.src;
                    img.removeAttribute('data-src');
                }
                imageObserver.unobserve(img);
            }
        });
    });

    // Observe all images with data-src attribute
    const lazyImages = document.querySelectorAll('img[data-src]');
    lazyImages.forEach(img => imageObserver.observe(img));
}

// ========================================
// Stagger Animation for Category Cards
// ========================================
const categoryCards = document.querySelectorAll('.category-card');
const productCards = document.querySelectorAll('.product-card');

const staggerObserver = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
        if (entry.isIntersecting) {
            const cards = entry.target.querySelectorAll('.category-card, .product-card');
            cards.forEach((card, index) => {
                setTimeout(() => {
                    card.classList.add('visible');
                }, index * 100); // 100ms delay between each card
            });
            staggerObserver.unobserve(entry.target);
        }
    });
}, { threshold: 0.1 });

// Observe parent containers
const categorySection = document.querySelector('.category-grid');
const productsSection = document.querySelector('.products-grid');

if (categorySection) staggerObserver.observe(categorySection);
if (productsSection) staggerObserver.observe(productsSection);

// ========================================
// Page Load Animation
// ========================================
window.addEventListener('load', () => {
    // Animate hero section on page load
    const heroContent = document.querySelector('.hero-content');
    if (heroContent) {
        setTimeout(() => {
            heroContent.classList.add('visible');
        }, 100);
    }
});

// ========================================
// Scroll Progress Indicator (Optional Enhancement)
// ========================================
function updateScrollProgress() {
    const scrollTop = window.pageYOffset || document.documentElement.scrollTop;
    const scrollHeight = document.documentElement.scrollHeight - document.documentElement.clientHeight;
    const scrollProgress = (scrollTop / scrollHeight) * 100;

    // You can use this to create a progress bar if desired
    // document.querySelector('.scroll-progress').style.width = scrollProgress + '%';
}

window.addEventListener('scroll', updateScrollProgress);

// ========================================
// Disable Animations on Reduced Motion Preference
// ========================================
const prefersReducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)');

if (prefersReducedMotion.matches) {
    // Disable animations for users who prefer reduced motion
    document.querySelectorAll('.fade-in').forEach(el => {
        el.classList.add('visible');
    });

    // Remove parallax effects
    parallaxImages.forEach(img => {
        img.style.transform = 'none';
    });
}

// ========================================
// Console Message (Optional)
// ========================================
console.log('%c✨ Ayoub Designs', 'font-size: 24px; font-weight: bold; color: #8B7355;');
console.log('%cCrafting digital experiences that inspire and transform', 'font-size: 14px; color: #666;');
