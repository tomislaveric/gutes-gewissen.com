{% if page.screenshot %}
<h3>Die Website von {{ page.title }}</h3>
{% include affili-open.html url=page.targetUrl label=page.title %}
    <img src="{{ page.screenshot }}" class="img-fluid" alt="Screenshot der Website von {{ page.title }}" loading="lazy" decoding="async" />
{{ affili_close }}
{% endif %}
