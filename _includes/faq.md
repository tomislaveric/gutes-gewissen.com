{%- comment -%}
  Visible FAQ block. Questions come from _includes/faq-data.html, which
  schema.html also uses for the FAQPage structured data.
  Params: title (optional heading).
{%- endcomment -%}
{%- include faq-data.html -%}
{%- if faq_q.size > 0 -%}
<section class="mt-4" id="faq" aria-labelledby="faq-heading">
  <h2 class="h4" id="faq-heading">{{ include.title | default: 'Häufige Fragen' }}</h2>
  {%- for q in faq_q %}
  <h3 class="h6 mt-3 mb-1">{{ q }}</h3>
  <p>{{ faq_a[forloop.index0] }}</p>
  {%- endfor %}
  {%- if page.layout == 'site' %}
  <p class="small text-muted">Alle Angaben ohne Gewähr. Zahlungs- und Versandbedingungen können sich ändern; maßgeblich sind die Angaben im Shop.</p>
  {%- endif %}
</section>
{%- endif -%}
