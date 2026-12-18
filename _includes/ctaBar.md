{% if page.targetUrl contains '../' %}{% assign cta_default = 'Ähnliche Shops in der Rubrik ' | append: page.rubric %}{% else %}{% assign cta_default = 'Zum Shop von ' | append: page.title %}{% endif %}
<div id="ctaBar">
    <div class="container sf-bar">
        <img src="{{ page.image }}" alt="" class="sf-bar-img d-none d-sm-block" loading="lazy" decoding="async" />
        <div class="sf-bar-text">
            <p class="sf-bar-name">{{ page.title }}</p>
            <p class="sf-bar-slogan d-none d-md-block">{{ page.slogan }}</p>
        </div>
        {% include affili-open.html url=page.targetUrl label=page.title cta="sticky-bar" %}
            <span class="sf-btn"><span class="d-none d-md-inline">{{ page.ctaButtonText | default: cta_default }}</span><span class="d-md-none">{% if page.targetUrl contains '../' %}Ähnliche Shops{% else %}Zum Shop{% endif %}</span></span>
        {{ affili_close }}
    </div>
</div>
