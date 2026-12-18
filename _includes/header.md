<div>
  {% include menu.md %}
</div>
{% if page.layout == 'site' and page.image %}
<div class="d-none d-xl-block">
  <div class="position-fixed">
    <div id="cta-bar" class="cta-bar">
      <div class="card" style="width: 12vw;">
        <img class="card-img-top p-2" src="{{page.image}}" alt="{{ page.title }} Logo" decoding="async">
        <div class="card-body text-center">
          <p class="card-text">{{page.slogan}}</p>
          {% include affili-open.html url=page.targetUrl label=page.title %}
            <div class="btn btn-success">
              {% if page.targetUrl contains '../' %}Weitere Shops: {{ page.rubric }}{% else %}Besuche {{page.title}}{% endif %}
            </div>
          {{ affili_close }}
        </div>
      </div>
    </div>
  </div>
</div>
{% endif %}
