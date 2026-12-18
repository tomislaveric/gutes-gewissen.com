---
layout: base
---

<div class="jumbotron">
    <div class="container">
        <h1 class="h2">{{ page.title }} im Vergleich {{ 'now' | date: "%Y" }}</h1>
        <p class="h5 text-muted">{{ page.headline }}</p>
    </div>
</div>
<div class="container">
{% include breadcrumbs.md %}
<p>{{ page.description }}</p>
    {{content}}
</div>