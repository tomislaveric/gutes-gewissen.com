---
layout: base
---
<div class="sf-band">
    <div class="container">
        {% include breadcrumbs.md %}
        <h1 class="sf-title sf-title-sm">{{ page.title }} im Vergleich {{ 'now' | date: "%Y" }}</h1>
        <p class="sf-lead">{{ page.headline }}</p>
        {% include shop-filters.html %}
    </div>
</div>
<div class="container sf-reading">
    <p>{{ page.description }}</p>
    <section>
        <h2 class="h4">Nachhaltige Anbieter in der Rubrik {{ page.title }}</h2>
        <div class="sf-grid" data-filter-grid>
        {% include rubric-list.md rubric=page.title %}
        </div>
    </section>
    {% if content != '' %}
    <section class="mt-4 rubric-guide sf-article">
        {{ content }}
    </section>
    {% endif %}
    {% assign guides = site.guides | where_exp: "g", "g.rubric == page.title" %}
    {% if guides.size > 0 %}
    <section class="mt-4 sf-article">
        <h2 class="h4">Ratgeber zu {{ page.title }}</h2>
        <ul>{% for g in guides %}<li><a href="{{ g.url }}">{{ g.title }}</a></li>{% endfor %}</ul>
    </section>
    {% endif %}
    <div class="sf-article">
    {% include faq.md %}
    </div>
    <aside class="mt-5 sf-rubric-tiles" aria-label="Alle Rubriken">
        {% include right-sidebar.md rubric=page.slug%}
    </aside>
</div>
