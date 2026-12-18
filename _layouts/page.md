---
layout: base
---

<div class="container mt-4">
  <h1>{{ page.title }}</h1>
  {% if page.slogan %}<p class="h5 text-muted">{{ page.slogan }}</p>{% endif %}
  <p>{{page.description}}</p>
  {{ content }}
</div>
