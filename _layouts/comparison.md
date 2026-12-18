---
layout: base
---

<div class="sf-band">
    <div class="container">
        <h1 class="sf-title sf-title-sm">{{ page.title }} im Vergleich {{ 'now' | date: "%Y" }}</h1>
        <p class="sf-lead">{{ page.headline }}</p>
    </div>
</div>
<div class="container sf-reading">
{% include breadcrumbs.md %}
<p>{{ page.description }}</p>
    <div class="sf-tool">
    {{content}}
    </div>
</div>
