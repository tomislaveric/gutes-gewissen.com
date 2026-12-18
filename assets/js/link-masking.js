// Shop links are kept out of the HTML as data-affili attributes and opened here.
// Keyboard users (Enter / Space) and screen readers get the same as a click.
function openAffili(element) {
    var url = $(element).attr('data-affili');
    if (!url) { return; }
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
