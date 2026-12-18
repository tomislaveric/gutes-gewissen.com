{% assign in_category = site.posts | where: "categories", include.category %}
{% assign active = in_category | where_exp: "p", "p.targetUrl != '../'" %}
{% assign ended = in_category | where_exp: "p", "p.targetUrl == '../'" %}
{% assign alternatives = active | concat: ended %}
{% if alternatives.size > 1 %}
<h3 class="h5 my-3">{{page.title}} Alternativen</h3>
<ul class="list-unstyled">
{% assign shown = 0 %}
{% for post in alternatives %}
{% if post.title != page.title and shown < 6 %}
{% assign shown = shown | plus: 1 %}
<li class="card mb-2">
    <a href="{{ post.url }}" title="{{ post.title }} – {{ post.slogan | escape }}">
        <div class="card-body align-items-center d-flex justify-content-center">
            <img src="{{ post.image }}" class="alternative-list-img" alt="{{ post.title }}" loading="lazy" decoding="async">
        </div>
    </a>
</li>
{% endif %}
{% endfor %}
</ul>
{% endif %}
