<div id="front-jumbo" class="jumbotron">
  <div class="mb-2"><a href="/{{post.categories[0]}}/">{{post.rubric}}</a></div>
  <a href="{{ post.url }}" class="black-link" tabindex="-1" aria-hidden="true">
  <img src="{{ post.image }}" class="mb-2" style="width: 8rem;" alt="{{ post.title }} Logo" loading="lazy" decoding="async">
  </a>
  {% assign hl = include.level | default: 2 %}<h{{ hl }} class="lead"><a href="{{ post.url }}" class="black-link">{{ post.title }} – {{ post.slogan }}</a></h{{ hl }}>
  <p>{{ post.shortDescription }} {{ post.description }}</p>
  <a class="btn btn-success" href="{{ post.url }}">Über {{ post.title }} weiterlesen</a>
</div>
