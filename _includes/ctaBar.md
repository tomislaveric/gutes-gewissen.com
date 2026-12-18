{% if page.targetUrl contains '../' %}{% assign cta_default = 'Ähnliche Shops in der Rubrik ' | append: page.rubric %}{% else %}{% assign cta_default = page.title | append: ' besuchen!' %}{% endif %}
<div id="ctaBar" class="fixed-bottom border-top">
    <div class="container bg-white">
        {% include affili-open.html url=page.targetUrl label=page.title %}
            <div class="col d-lg-none py-2">
                <div class="text-center">
                    <div class="btn btn-success">
                        {{ page.ctaButtonText | default: cta_default }}
                    </div>
                </div>
            </div>
            <div class="d-none d-lg-block">
                <div class="row py-2 align-items-center">
                    <div class="col-auto">
                        <img src="{{page.image}}" alt="" class="img-cta-bar d-none d-lg-block" loading="lazy" decoding="async" />
                    </div>
                    <div class="col-auto">
                        <p class="h5">{{page.title}}</p>
                        <p>{{page.slogan}}</p>
                        <div class="btn btn-success">
                            {{ page.ctaButtonText | default: cta_default }}
                        </div>
                    </div>
                </div>
            </div>
        {{ affili_close }}
    </div>
</div>
