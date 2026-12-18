{%- comment -%}
  Shop card for the homepage, rubric and guide lists. Expects `post`.
  Params: level (heading level, default 2).
  Active shops: screenshot window and "Zum Shop" button open the shop.
  Ended partner programs: compact card, shown after the active ones (CSS order).
{%- endcomment -%}
{%- assign card_ended = false -%}
{%- if post.targetUrl contains '../' -%}{%- assign card_ended = true -%}{%- endif -%}
{%- include shop-facts.html shippings=post.shippings payments=post.payments -%}
<div class="sf-card{% if card_ended %} is-ended{% endif %}"{% unless card_ended %} data-rechnung="{{ sf_rechnung }}" data-gratis="{{ sf_gratis }}"{% endunless %}>
  {%- unless card_ended %}
  {% include affili-open.html url=post.targetUrl label=post.title cta="card-window" %}{% include shop-window.html shot=post.screenshot logo=post.image label=post.title %}{{ affili_close }}
  {%- endunless %}
  <div class="sf-card-rubric"><a href="/{{post.categories[0]}}/">{{post.rubric}}</a></div>
  <a href="{{ post.url }}" class="sf-card-logo" tabindex="-1" aria-hidden="true"><img src="{{ post.image }}" alt="{{ post.title }} Logo" loading="lazy" decoding="async"></a>
  {%- if card_ended %}<div class="sf-card-closed">Partnerprogramm beendet</div>{% endif %}
  {% assign hl = include.level | default: 2 %}<h{{ hl }} class="sf-card-title"><a href="{{ post.url }}">{{ post.title }} – {{ post.slogan }}</a></h{{ hl }}>
  <p class="sf-card-text">{{ post.shortDescription }} {{ post.description }}</p>
  {%- unless card_ended %}
  {%- if sf_rechnung or sf_gratis %}
  <div class="sf-chips">{% if sf_rechnung %}<span>Kauf auf Rechnung</span>{% endif %}{% if sf_gratis %}<span>Gratis Versand</span>{% endif %}</div>
  {%- endif %}
  {%- endunless %}
  <div class="sf-card-actions">
    {%- unless card_ended %}
    {% include affili-open.html url=post.targetUrl label=post.title cta="card-button" class="d-inline-block" %}<span class="sf-btn sf-btn-sm">Zum Shop</span>{{ affili_close }}
    {%- endunless %}
    <a class="sf-more" href="{{ post.url }}">Über {{ post.title }} weiterlesen</a>
  </div>
</div>
