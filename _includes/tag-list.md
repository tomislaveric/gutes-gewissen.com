<h3 class="h5">{{ include.title }}</h3>
<ul class="list-inline">
{% for tag in include.content %}
  <li class="list-inline-item badge badge-success mr-1">{{ tag }}</li>
{% endfor %}
</ul>
