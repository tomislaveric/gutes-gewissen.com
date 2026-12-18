{% assign alternatives = site.posts | where: "categories", include.category %}
{% if alternatives.size > 1 %}
<h3 class="h5 my-3">{{page.title}} Alternativen</h3>
<ul class="list-unstyled">
{% for post in alternatives limit:6 %}
{% if post.title != page.title %}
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
