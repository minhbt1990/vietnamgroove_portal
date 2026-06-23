{% set dataDesktop = bannerType.dataDesktop | json_decode %}
<div class="text-center banner-marketting {{ (dataDesktop|length) > 1 ? 'bxslider': ''}}">
    {% for index, item in dataDesktop %}
        {% if(item.areas|length > 0) %}
            {% for area in item.areas if keys == 0 %}
                <a target="_BLANK" href="{{ area.link }}">
                    <img class="img-banner" src="{{ item.image }}">
                </a>
            {% endfor %}
        {% else %}
            <img class="img-banner" src="{{ item.image }}">
        {% endif %}
    {% endfor %}
</div>