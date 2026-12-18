---
layout: base
---
{%- if page.targetUrl contains '../' -%}
  {%- assign partner_ended = true -%}
  {%- assign content_default = 'Ähnliche Shops in der Rubrik ' | append: page.rubric -%}
  {%- assign sidebar_default = content_default -%}
{%- else -%}
  {%- assign partner_ended = false -%}
  {%- assign content_default = 'Zum Shop von ' | append: page.title -%}
  {%- assign sidebar_default = content_default -%}
{%- endif -%}
{%- assign modified = page.last_modified_at | default: page.date -%}
{%- assign category = page.categories[0] -%}
{%- include shop-facts.html shippings=page.shippings payments=page.payments -%}
<article class="sf-shop{% if partner_ended %} is-ended{% endif %}">
<div class="sf-band sf-shop-hero">
  <div class="container">
    {% include breadcrumbs.md %}
    <div class="row align-items-center">
      <div class="col-lg-5">
        <h1 class="sf-title">{{ page.title }}</h1>
        {% if page.slogan %}<p class="sf-slogan">{{ page.slogan }}</p>{% endif %}
        {% if partner_ended %}
        <p class="sf-ended-note">Das Partnerprogramm mit {{ page.title }} ist beendet. Diese Shops aus der Rubrik {{ page.rubric }} empfehlen wir dir stattdessen:</p>
        {% else %}
        {% if sf_fact_ship or sf_fact_pay != '' %}
        <dl class="sf-facts">
          {% if sf_fact_ship %}<div><dt>Versand</dt><dd>{{ sf_fact_ship }}</dd></div>{% endif %}
          {% if sf_fact_pay != '' %}<div><dt>Zahlung</dt><dd>{{ sf_fact_pay }}</dd></div>{% endif %}
        </dl>
        {% endif %}
        <div id="productCta">
          {% if page.highlight %}
          <div class="sf-highlight" role="note">{{ page.highlight }}</div>
          {% endif %}
          {% include affili-open.html url=page.targetUrl label=page.title cta="hero-button" class="d-inline-block" %}<span class="sf-btn">{{ content_default }}</span>{{ affili_close }}
          <span class="sf-ad-note">Werbelink, öffnet in neuem Tab</span>
        </div>
        {% endif %}
        <p class="sf-byline">
            Von <a href="/ueber-uns" rel="author">{{ page.author | default: site.author }}</a>
            · Veröffentlicht <time datetime="{{ page.date | date_to_xmlschema }}">{{ page.date | date: "%d.%m.%Y" }}</time>
            · Zuletzt aktualisiert <time datetime="{{ modified | date_to_xmlschema }}">{{ modified | date: "%d.%m.%Y" }}</time>
        </p>
      </div>
      <div class="col-lg-7 mt-4 mt-lg-0{% if partner_ended %} d-none d-lg-block{% endif %}">
        {% if partner_ended %}
        <span class="sf-flag">Partnerprogramm beendet</span>
        {% include shop-window.html shot=page.screenshot logo=page.image label=page.title closed=true eager=true %}
        {% else %}
        {% include affili-open.html url=page.targetUrl label=page.title cta="hero-window" %}
          {% include shop-window.html shot=page.screenshot logo=page.image label=page.title go="Im Shop stöbern" eager=true %}
        {{ affili_close }}
        {% endif %}
      </div>
    </div>
    {% if partner_ended %}
    {%- assign alt_active = site.posts | where: "categories", category | where_exp: "p", "p.targetUrl != '../'" | where_exp: "p", "p.title != page.title" -%}
    {% if alt_active.size > 0 %}
    <div class="sf-alts" id="productCta">
      <div class="row">
        {% for post in alt_active limit: 3 %}
        {%- include shop-facts.html shippings=post.shippings payments=post.payments -%}
        <div class="col-md-4 mb-3">
          <div class="sf-alt">
            {% include affili-open.html url=post.targetUrl label=post.title cta="ended-alt-window" %}{% include shop-window.html shot=post.screenshot logo=post.image label=post.title %}{{ affili_close }}
            <div>
              <a class="sf-alt-name" href="{{ post.url }}">{{ post.title }}</a>
              <span class="sf-alt-fact">{% if sf_rechnung %}Kauf auf Rechnung{% elsif sf_gratis %}Gratis Versand{% else %}{{ post.slogan }}{% endif %}</span>
              {% include affili-open.html url=post.targetUrl label=post.title cta="ended-alt-button" class="d-inline-block" %}<span class="sf-btn sf-btn-sm">Zum Shop</span>{{ affili_close }}
            </div>
          </div>
        </div>
        {% endfor %}
      </div>
    </div>
    {% endif %}
    {%- include shop-facts.html shippings=page.shippings payments=page.payments -%}
    {% endif %}
  </div>
</div>
<div class="container sf-shop-body">
  <div class="row">
    <div class="col-lg-8 sf-article">
      <p class="sf-intro">{{ page.shortDescription }} {{ page.description }}</p>
      {{ content }}
      {% if partner_ended %}
      {% include active-alternatives.md category=category %}
      {% endif %}
      {% capture faq_title %}Häufige Fragen zu {{ page.title }}{% endcapture %}
      {% include faq.md title=faq_title %}
      {% unless partner_ended %}
      <p class="small text-muted border-top pt-2 mt-4" id="werbehinweis">
          <strong>Werbehinweis:</strong> Die Schaltflächen zu {{ page.title }} sind Werbelinks (Affiliate-Links).
          Kaufst du darüber ein, erhalten wir unter Umständen eine kleine Provision. Für dich ändert sich am Preis nichts,
          und auf unsere Auswahl hat das keinen Einfluss. <a href="/ueber-uns#wie-wir-shops-auswaehlen">Wie wir Shops auswählen</a>
      </p>
      {% endunless %}
    </div>
    <aside class="col-lg-4 sf-aside mt-4 mt-lg-0" aria-label="Fakten zu {{ page.title }}">
      <div class="sf-counter">
        {% include affili-open.html url=page.targetUrl label=page.title cta="sidebar" %}
          <img class="sf-counter-logo" src="{{ page.image }}" alt="{{ page.title }} Logo" decoding="async" loading="lazy" />
          <span class="sf-btn">{{ page.sidebarButtonText | default: sidebar_default }}</span>
        {{ affili_close }}
      </div>
      {% for element in page.affiliateElements %}
      {% assign title = element[0] %}
      {% assign url = element[1] %}
      {% assign image = element[2] %}
      <section>
      {% include affiliate-element.md title=title url=url image=image %}
      </section>
      {% endfor %}
      {% if page.payments %}
      <section>
      {% include simple-list.md title="Zahlungsoptionen" content=page.payments %}
      </section>
      {% endif %}
      {% if page.shippings %}
      <section>
      {% include simple-list.md title="Versandoptionen" content=page.shippings %}
      </section>
      {% endif %}
      {% if page.contact %}
      <section>
      {% include simple-list.md title="Kontakt" content=page.contact %}
      </section>
      {% endif %}
      {% if page.tags %}
      <section>
      {% include tag-list.md title="Themen" content=page.tags %}
      </section>
      {% endif %}
      {% assign category = page.categories[0] %}
      <section>
      {% include alternatives.md category=category %}
      </section>
      {% if page.media %}
      <section>
      {% include media.md media=page.media %}
      </section>
      {% endif %}
    </aside>
  </div>
</div>
</article>
{% include ctaBar.md %}
