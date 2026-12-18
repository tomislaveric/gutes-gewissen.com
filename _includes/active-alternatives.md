{%- comment -%}
  For shop pages whose partner program ended: lists active shops of the same
  rubric in the main column, so visitors who came for this shop find options.
  Params: category.
{%- endcomment -%}
{%- assign in_category = site.posts | where: "categories", include.category -%}
{%- assign active = in_category | where_exp: "p", "p.targetUrl != '../'" | where_exp: "p", "p.title != page.title" -%}
{%- if active.size > 0 -%}
<section class="mt-4" id="alternativen" aria-labelledby="alternativen-heading">
  <h2 class="h4" id="alternativen-heading">Nachhaltige Alternativen zu {{ page.title }}</h2>
  <p>Weitere Shops aus der Rubrik <a href="/{{ include.category }}/">{{ page.rubric }}</a>, die wir empfehlen:</p>
  <ul>
  {%- for post in active limit: 6 %}
    <li><a href="{{ post.url }}">{{ post.title }}</a> – {{ post.slogan }}</li>
  {%- endfor %}
  </ul>
</section>
{%- endif -%}
