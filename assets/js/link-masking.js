// Shop links are kept out of the HTML as data-affili attributes and opened here.
// Keyboard users (Enter / Space) and screen readers get the same as a click.
// Each click is sent to Matomo as an event: category "Shop-Klick", action is
// the button position (data-cta), name is the shop.
function openAffili(element) {
    var url = $(element).attr('data-affili');
    if (!url) { return; }
    if (window._paq) {
        var label = ($(element).attr('aria-label') || '').replace(/ \(Werbelink.*$/, '');
        window._paq.push(['trackEvent', 'Shop-Klick', $(element).attr('data-cta') || 'other', label]);
    }
    var win = window.open(url, '_blank', 'noopener');
    if (win) { win.opener = null; }
}

$(document).on('click', '.affili', function () {
    openAffili(this);
});

$(document).on('keydown', '.affili', function (event) {
    if (event.key === 'Enter' || event.key === ' ') {
        event.preventDefault();
        openAffili(this);
    }
});
