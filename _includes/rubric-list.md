    {% for post in site.posts %}
     {% if post.rubric contains include.rubric %}
        {% include company-list-element.md content=post level=3 %}
    {% endif %}
    {% endfor %}
