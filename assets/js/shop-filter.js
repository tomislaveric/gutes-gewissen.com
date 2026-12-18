// Filter buttons for shop card grids (see _includes/shop-filters.html).
// Cards carry data-rechnung / data-gratis ("true" or "false"); ended partner
// programs have neither and are hidden while a filter is on.
(function () {
    var bar = document.querySelector('[data-shop-filters]');
    var grid = document.querySelector('[data-filter-grid]');
    if (!bar || !grid) { return; }
    var count = document.querySelector('[data-filter-count]');
    var cards = Array.prototype.slice.call(grid.querySelectorAll('.sf-card'));
    var active = cards.filter(function (c) { return !c.classList.contains('is-ended'); });
    if (!active.length) { return; }
    bar.hidden = false;

    function apply(key) {
        var shown = 0;
        cards.forEach(function (c) {
            var ok = key ? c.getAttribute('data-' + key) === 'true' : true;
            c.classList.toggle('is-hidden', !ok);
            if (ok && !c.classList.contains('is-ended')) { shown++; }
        });
        grid.classList.toggle('is-filtered', !!key);
        if (count) {
            count.hidden = false;
            count.textContent = shown === 1 ? '1 aktiver Shop' : shown + ' aktive Shops';
        }
        Array.prototype.forEach.call(bar.querySelectorAll('button'), function (b) {
            b.setAttribute('aria-pressed', String(b.getAttribute('data-filter') === key));
        });
    }

    bar.addEventListener('click', function (e) {
        var b = e.target.closest('button[data-filter]');
        if (b) { apply(b.getAttribute('data-filter')); }
    });
    apply('');
})();
