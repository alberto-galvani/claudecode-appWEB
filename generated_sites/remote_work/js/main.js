// Initialize AOS (Animate On Scroll)
AOS.init({
    duration: 800,
    once: true,
    offset: 100
});

// Smooth scrolling for anchor links
document.querySelectorAll('a[href^="#"]').forEach(anchor => {
    anchor.addEventListener('click', function (e) {
        e.preventDefault();
        const target = document.querySelector(this.getAttribute('href'));
        if (target) {
            target.scrollIntoView({
                behavior: 'smooth',
                block: 'start'
            });
        }
    });
});

// Track clicks on affiliate links (for analytics)
document.querySelectorAll('a[href*="amazon"]').forEach(link => {
    link.addEventListener('click', function() {
        console.log('Affiliate link clicked:', this.href);
        // Add your analytics tracking here
    });
});