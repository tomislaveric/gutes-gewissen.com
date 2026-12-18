---
layout: base
---

<div class="sf-band">
  <div class="container">
    <h1 class="sf-title sf-title-sm">{{ page.title }}</h1>
    {% if page.slogan %}<p class="sf-lead">{{ page.slogan }}</p>{% endif %}
  </div>
</div>
<div class="container sf-reading sf-article">
  <p>{{page.description}}</p>
  {{ content }}
</div>
