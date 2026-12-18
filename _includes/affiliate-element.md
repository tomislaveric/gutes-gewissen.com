<hr>
{% include affili-open.html url=include.url label=include.title rel="sponsored" %}
    <h3 class='h6 text-center'>{{ page.title }} {{ include.title }}</h3>
    <div class='text-center mb-4'>
        <img src='{{ include.image }}' alt="{{ include.title }}" class='card-img-top pt-2 px-4 max-width-300' loading="lazy" decoding="async">
    </div>
{{ affili_close }}
