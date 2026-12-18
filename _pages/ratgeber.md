---
layout: page
title: Ratgeber für nachhaltigen Konsum
seoTitle: "Ratgeber: nachhaltig einkaufen, Shops & Tipps"
permalink: /ratgeber/
shortDescription: "Ratgeber von gutes-gewissen.com: nachhaltige Geschenke, faire Kleidung, Naturkosmetik, plastikfrei einkaufen und die passenden Online-Shops dazu."
description: "Hier findest du unsere Ratgeber zu Themen rund um nachhaltigen Konsum, jeweils mit den passenden Online-Shops aus unserem Verzeichnis."
---
<ul class="list-unstyled">
{% for g in site.guides %}
  <li class="mb-3"><a class="h5" href="{{ g.url }}">{{ g.title }}</a><br><span class="text-muted">{{ g.shortDescription }}</span></li>
{% endfor %}
</ul>
