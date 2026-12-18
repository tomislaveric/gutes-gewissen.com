---
layout: base
---
<div class="container py-4">
    {% include breadcrumbs.md %}
    <h1 class="h3">{{ page.title }} im Vergleich {{ 'now' | date: "%Y" }}</h1>
    <p class="lead text-muted">{{ page.headline }}</p>
    <hr class="my-3">
    <p>{{ page.description }}</p>
    <div class="row">
            <div class="col-12 col-lg-9">
                    <section>
                    <h2 class="h4">Nachhaltige Anbieter in der Rubrik {{ page.title }}</h2>
                    {% include rubric-list.md rubric=page.title %}
                </section>
                {% if content != '' %}
                <section class="mt-4 rubric-guide">
                    {{ content }}
                </section>
                {% endif %}
                {% assign guides = site.guides | where_exp: "g", "g.rubric == page.title" %}
                {% if guides.size > 0 %}
                <section class="mt-4">
                    <h2 class="h4">Ratgeber zu {{ page.title }}</h2>
                    <ul>{% for g in guides %}<li><a href="{{ g.url }}">{{ g.title }}</a></li>{% endfor %}</ul>
                </section>
                {% endif %}
                {% include faq.md %}
                </div>
            <aside class="col-lg-3" aria-label="Alle Rubriken">
                    <div class="sticky-top">
                        {% include right-sidebar.md rubric=page.slug%}
                    </div>
            </aside>
    </div>
</div>