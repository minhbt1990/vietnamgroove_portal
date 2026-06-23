{% set dataMobile = bannerType.dataMobile | json_decode %}
<div class="text-center {{ (dataMobile|length) > 1 ? 'slider-home owl-carousel': ''}} owl-theme">
    {% for index, item in dataMobile %}
        {% if(item.areas|length > 0) %}
            {% for area in item.areas if keys == 0 %}
                <a target="_BLANK" href="{{ area.link }}">
                    <img id="img-mobile-banner" class="img-mobile-banner" src="{{ item.image }}">
                </a>
            {% endfor %}
        {% else %}
            <img id="img-mobile-banner" class="img-mobile-banner" src="{{ item.image }}">
        {% endif %}
    {% endfor %}
</div>