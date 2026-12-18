// Shows the sticky shop bar (#ctaBar) once the first shop button (#productCta)
// has scrolled out of view above, and hides it again when scrolling back up.
(function () {
    var bar = document.getElementById('ctaBar');
    var anchor = document.getElementById('productCta') || document.querySelector('.sf-shop-hero');
    if (!bar || !anchor || !('IntersectionObserver' in window)) { return; }
    var observer = new IntersectionObserver(function (entries) {
        entries.forEach(function (entry) {
            var above = !entry.isIntersecting && entry.boundingClientRect.top < 0;
            bar.classList.toggle('is-visible', above);
        });
    });
    observer.observe(anchor);
})();
