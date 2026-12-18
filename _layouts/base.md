---
websiteTitle: gutes-gewissen
---
<!DOCTYPE html>
<html lang="de">

<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
{% include seo-head.html %}
  <meta name="theme-color" content="#173022" />
  <link rel="preload" href="/assets/fonts/dm-serif-display-400.woff2" as="font" type="font/woff2" crossorigin />
  <link rel="icon" type="image/x-icon" href="/favicon.ico" />
  <link rel="apple-touch-icon" href="/assets/images/logo_v1_alpha.png" />
  <link rel="stylesheet" href="/assets/css/main.css" />
  <link rel="stylesheet" href="/assets/fontawesome/css/font-awesome.min.css" />
  <link rel="stylesheet" href="/assets/css/theme.bootstrap_4.min.css" />

  {% if jekyll.environment == "production" %}
       <!-- Matomo -->
       <script>
         var _paq = window._paq = window._paq || [];
         /* tracker methods like "setCustomDimension" should be called before "trackPageView" */
         _paq.push(['trackPageView']);
         _paq.push(['enableLinkTracking']);
         (function() {
           var u="//analytics.gutes-gewissen.com/";
           _paq.push(['setTrackerUrl', u+'matomo.php']);
           _paq.push(['setSiteId', '1']);
           var d=document, g=d.createElement('script'), s=d.getElementsByTagName('script')[0];
           g.async=true; g.src=u+'matomo.js'; s.parentNode.insertBefore(g,s);
         })();
       </script>
       <!-- End Matomo Code -->
  {% endif %}
{% include schema.html %}
</head>

<body class="layout-{{ page.layout | default: 'base' }}">
  <a class="sr-only sr-only-focusable" href="#main">Zum Inhalt springen</a>
  <header>
  {% include header.md %}
  </header>
  <main id="main">
  {{ content }}
  </main>
  <footer id="footer">
    <div class="container py-4">
      <nav aria-label="Rubriken" class="text-center small mb-2">
        {% for rubric in site.rubrics %}<a class="mx-2 d-inline-block" href="{{ rubric.url }}">{{ rubric.title }}</a>{% endfor %}
        <a class="mx-2 d-inline-block" href="/preisvergleich/oekostrom-und-oekogas-tarife/">Ökostrom-Tarifvergleich</a>
      </nav>
      <nav aria-label="Über gutes-gewissen.com" class="text-center">
        <a class="btn btn-light btn-sm ml-1" href="/ueber-uns">Über uns</a>
        <a class="btn btn-light btn-sm ml-1" href="/ueber-uns#wie-wir-shops-auswaehlen">Wie wir Shops auswählen</a>
        <a class="btn btn-light btn-sm ml-1" href="/impressum">Impressum</a>
        <a class="btn btn-light btn-sm ml-1" href="/datenschutz">Datenschutz</a>
        <a class="btn btn-light btn-sm ml-1" href="https://twitter.com/gutes_gewissen" target="_blank" rel="noopener me">gutes-gewissen auf Twitter</a>
      </nav>
    </div>
  </footer>
  <script src="/assets/js/jquery-3.6.0.min.js" defer></script>
  <script src="/assets/js/jquery.tablesorter.min.js" defer></script>
  <script src="/assets/js/popper.min.js" defer></script>
  <script src="/assets/bootstrap/js/bootstrap.min.js" defer></script>
  <script src="/assets/js/simple-jekyll-search.min.js" defer></script>
  <script src="/assets/js/search-init.js" defer></script>
  <script src="/assets/js/link-masking.js" defer></script>
  <script src="/assets/js/scrolling.js" defer></script>
  <script src="/assets/js/filter.js" defer></script>
  <script src="/assets/js/shop-filter.js" defer></script>
</body>

</html>
