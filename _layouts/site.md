---
layout: base
---
{%- if page.targetUrl contains '../' -%}
  {%- assign partner_ended = true -%}
  {%- assign content_default = 'Ähnliche Shops in der Rubrik ' | append: page.rubric -%}
  {%- assign sidebar_default = content_default -%}
{%- else -%}
  {%- assign partner_ended = false -%}
  {%- assign content_default = 'Website von ' | append: page.title | append: ' besuchen!' -%}
  {%- assign sidebar_default = 'Gehe zum ' | append: page.title | append: ' Shop' -%}
{%- endif -%}
{%- assign modified = page.last_modified_at | default: page.date -%}
{%- assign category = page.categories[0] -%}
<article>
<div class="container">
    <div class="row">
{% include breadcrumbs.md %}
</div>
<div class="row">
        <div class="col-lg-9 col-sm-12 mt-2">
            <div>
                <h1 class="h2">{{ page.title }}</h1>
                {% if page.slogan %}<p class="text-muted h5">{{ page.slogan }}</p>{% endif %}
                <p class="small text-muted">
                    Von <a href="/ueber-uns" rel="author">{{ page.author | default: site.author }}</a>
                    · Veröffentlicht <time datetime="{{ page.date | date_to_xmlschema }}">{{ page.date | date: "%d.%m.%Y" }}</time>
                    · Zuletzt aktualisiert <time datetime="{{ modified | date_to_xmlschema }}">{{ modified | date: "%d.%m.%Y" }}</time>
                </p>
                <p>{{ page.shortDescription }} {{ page.description }}</p>
                <div id="productCta">
                {% include affili-open.html url=page.targetUrl label=page.title %}
                {% if page.highlight %}
                <div class="alert alert-success text-center" role="note">
                    {{ page.highlight }}
                </div>
                {% endif %}
                    <div class="btn btn-outline-success mb-4 w-100">
                        {{ page.contentButtonText | default: content_default }}
                    </div>
                {{ affili_close }}
                </div>
            </div>
            <div class="align-items-center">
                {{ content }}
            </div>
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
        <aside class="col-lg-3 col-sm-12" aria-label="Fakten zu {{ page.title }}">
            {% include affili-open.html url=page.targetUrl label=page.title %}
                <div class="text-center mb-3">
                    <div>
                        <img class="img-fluid mt-4" src="{{ page.image }}" alt="{{ page.title }} Logo" decoding="async" />
                    </div>
                    <div class="btn btn-success mt-4 mb-3">
                        {{ page.sidebarButtonText | default: sidebar_default }}
                    </div>
                </div>
            {{ affili_close }}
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
