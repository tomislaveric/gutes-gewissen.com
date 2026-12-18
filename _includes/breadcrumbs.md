<nav aria-label="Brotkrümelnavigation">
  <ol class="breadcrumb bg-white m-1 px-0">
    <li class="breadcrumb-item"><a href="/">Start</a></li>
    {% if page.layout == 'site' %}
    <li class="breadcrumb-item"><a href="/{{ page.categories[0] }}/">{{ page.rubric }}</a></li>
    {% endif %}
    <li class="breadcrumb-item active" aria-current="page">{{ page.title }}</li>
  </ol>
</nav>
