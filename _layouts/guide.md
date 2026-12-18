---
layout: base
---
{%- comment -%}
  Ratgeber page (collection _guides). Front matter:
    title, seoTitle, shortDescription, headline, rubric (optional, links the guide from that rubric page),
    shops: [post slugs]   – shops listed as cards, in this order
    shopFilter: rechnung  – instead of shops: list every active shop that offers Kauf auf Rechnung
    faq: [{q, a}]         – shown at the end and as FAQPage structured data
{%- endcomment -%}
{%- assign modified = page.last_modified_at | default: page.date | default: site.time -%}
<article class="container py-4">
  <nav aria-label="Brotkrümelnavigation">
    <ol class="breadcrumb bg-white m-1 px-0">
      <li class="breadcrumb-item"><a href="/">Start</a></li>
      <li class="breadcrumb-item"><a href="/ratgeber/">Ratgeber</a></li>
      <li class="breadcrumb-item active" aria-current="page">{{ page.title }}</li>
    </ol>
  </nav>
  <h1 class="h3">{{ page.title }}</h1>
  {% if page.headline %}<p class="lead text-muted">{{ page.headline }}</p>{% endif %}
  <p class="small text-muted">Von <a href="/ueber-uns" rel="author">{{ page.author | default: site.author }}</a>
    · Zuletzt aktualisiert <time datetime="{{ modified | date_to_xmlschema }}">{{ modified | date: "%d.%m.%Y" }}</time></p>
  <div class="row">
    <div class="col-12 col-lg-9">
      {{ content }}

      {%- assign listed = "" | split: "" -%}
      {%- if page.shopFilter == 'rechnung' -%}
        {%- for post in site.posts -%}
          {%- unless post.targetUrl contains '../' -%}
            {%- assign pays = post.payments | join: '|' -%}
            {%- if pays contains 'Rechnung' -%}{%- assign listed = listed | push: post -%}{%- endif -%}
          {%- endunless -%}
        {%- endfor -%}
      {%- else -%}
        {%- for slug in page.shops -%}
          {%- assign found = site.posts | where: "slug", slug | first -%}
          {%- if found -%}{%- assign listed = listed | push: found -%}{%- endif -%}
        {%- endfor -%}
      {%- endif -%}
      {% if listed.size > 0 %}
      <section class="mt-4">
        <h2 class="h4">{{ page.listTitle | default: 'Empfohlene Shops' }}</h2>
        {% for post in listed %}
          {% include company-list-element.md content=post level=3 %}
        {% endfor %}
      </section>
      {% endif %}
      {% include faq.md %}
      <p class="small text-muted border-top pt-2 mt-4">
        <strong>Werbehinweis:</strong> Einige Links zu Shops sind Werbelinks (Affiliate-Links). Das hat keinen Einfluss darauf,
        welche Shops wir empfehlen. <a href="/ueber-uns#wie-wir-shops-auswaehlen">Wie wir Shops auswählen</a>
      </p>
    </div>
    <aside class="col-lg-3" aria-label="Alle Rubriken">
      <div class="sticky-top">{% include right-sidebar.md %}</div>
    </aside>
  </div>
</article>
