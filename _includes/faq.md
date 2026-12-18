{%- comment -%}
  Visible FAQ block. Questions come from _includes/faq-data.html, which
  schema.html also uses for the FAQPage structured data.
  Rendered as an editorial box so it reads apart from the article text,
  which on shop pages may come from the shop itself. Answers sit in
  <details>, collapsed except the first; they stay in the HTML, so the
  structured data still matches the visible content.
  Params: title (optional heading).
{%- endcomment -%}
{%- include faq-data.html -%}
{%- if faq_q.size > 0 -%}
<section class="sf-faq" id="faq" aria-labelledby="faq-heading">
  {%- if page.layout == 'site' %}
  <p class="sf-faq-eyebrow">Kurz &amp; geprüft von der Redaktion · Stand {{ checked }}</p>
  {%- endif %}
  <h2 id="faq-heading">{{ include.title | default: 'Häufige Fragen' }}</h2>
  {%- for q in faq_q %}
  <details class="sf-faq-item"{% if forloop.first %} open{% endif %}>
    <summary><h3>{{ q }}</h3></summary>
    <p>{{ faq_a[forloop.index0] }}</p>
  </details>
  {%- endfor %}
  {%- if page.layout == 'site' %}
  <p class="sf-faq-note">Alle Angaben ohne Gewähr. Zahlungs- und Versandbedingungen können sich ändern; maßgeblich sind die Angaben im Shop. <a href="/ueber-uns#wie-wir-shops-auswaehlen">Wie wir Shops auswählen</a></p>
  {%- endif %}
</section>
{%- endif -%}
