{% set dataMobile = bannerType.dataMobile | json_decode %}
<div class="bl-marketing">
    <div class="text-center {{ (dataMobile|length) > 1 ? 'slider-home': ''}} owl-theme">
        {% for index, item in dataMobile %}
            <div class="block-imag-banner">
                <img src="{{ item.image }}">
                {% for area in item.areas %}
                    <a href="{{ area.link }}" style="position: absolute; top: {{ (area.y/item.info_image.height)*100 }}%; left: {{ (area.x/item.info_image.width)*100 }}%; width: {{ (area.width/item.info_image.width)*100 }}%; height:{{ (area.height/item.info_image.height)*100 }}%;"></a>
                {% endfor %}
            </div>
        {% endfor %}
    </div>
</div>