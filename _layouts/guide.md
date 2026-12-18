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
{%- assign rail = listed | where_exp: "p", "p.targetUrl != '../'" -%}
<article>
  <div class="sf-band">
    <div class="container">
      <nav aria-label="Brotkrümelnavigation">
        <ol class="breadcrumb bg-white m-1 px-0">
          <li class="breadcrumb-item"><a href="/">Start</a></li>
          <li class="breadcrumb-item"><a href="/ratgeber/">Ratgeber</a></li>
          <li class="breadcrumb-item active" aria-current="page">{{ page.title }}</li>
        </ol>
      </nav>
      <h1 class="sf-title sf-title-sm">{{ page.title }}</h1>
      {% if page.headline %}<p class="sf-lead">{{ page.headline }}</p>{% endif %}
      <p class="sf-byline">Von <a href="/ueber-uns" rel="author">{{ page.author | default: site.author }}</a>
        · Zuletzt aktualisiert <time datetime="{{ modified | date_to_xmlschema }}">{{ modified | date: "%d.%m.%Y" }}</time></p>
    </div>
  </div>
  <div class="container sf-reading">
  <div class="row">
    <div class="col-12 col-lg-8 sf-article">
      {{ content }}
      {% if listed.size > 0 %}
      <section class="mt-4">
        <h2 class="h4">{{ page.listTitle | default: 'Empfohlene Shops' }}</h2>
        <div class="sf-grid">
        {% for post in listed %}
          {% include company-list-element.md content=post level=3 %}
        {% endfor %}
        </div>
      </section>
      {% endif %}
      {% include faq.md %}
      <p class="small text-muted border-top pt-2 mt-4">
        <strong>Werbehinweis:</strong> Einige Links zu Shops sind Werbelinks (Affiliate-Links). Das hat keinen Einfluss darauf,
        welche Shops wir empfehlen. <a href="/ueber-uns#wie-wir-shops-auswaehlen">Wie wir Shops auswählen</a>
      </p>
    </div>
    <aside class="col-lg-4 mt-4 mt-lg-0" aria-label="Empfohlene Shops">
      {% if rail.size > 0 %}
      <div class="sf-rail sf-sticky">
        <div class="sf-rail-title">{{ page.listTitle | default: 'Empfohlene Shops' }}</div>
        {% for post in rail limit: 8 %}
        {%- include shop-facts.html shippings=post.shippings payments=post.payments -%}
        <div class="sf-rail-item">
          {% include affili-open.html url=post.targetUrl label=post.title cta="guide-rail-image" %}{% include shop-window.html shot=post.screenshot logo=post.image label=post.title %}{{ affili_close }}
          <div>
            <b>{{ post.title }}</b>
            <span class="sf-alt-fact">{% if sf_rechnung %}Kauf auf Rechnung{% elsif sf_gratis %}Gratis Versand{% else %}{{ post.rubric }}{% endif %}</span>
            {% include affili-open.html url=post.targetUrl label=post.title cta="guide-rail" class="d-inline-block" %}<span class="sf-rail-go">Zum Shop</span>{{ affili_close }}
          </div>
        </div>
        {% endfor %}
      </div>
      {% endif %}
    </aside>
  </div>
  <div class="mt-5 sf-rubric-tiles">{% include right-sidebar.md %}</div>
  </div>
</article>
