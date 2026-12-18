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
                </div>
            <aside class="col-lg-3" aria-label="Alle Rubriken">
                    <div class="sticky-top">
                        {% include right-sidebar.md rubric=page.slug%}
                    </div>
            </aside>
    </div>
</div>