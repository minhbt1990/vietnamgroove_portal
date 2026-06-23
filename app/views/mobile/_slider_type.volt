{% set dataMobile = bannerType.dataMobile | json_decode %}
<div class="bl-slider-home">
    <div class="text-center banner-marketting {{ (dataMobile|length) > 1 ? 'owl-carousel  owl-theme': ''}}">
        {% for index, item in dataMobile %}
            <div class="bl-slider-home" style="background: url('{{ item.image }}'); background-size: cover; background-position:center;">
                {% for area in item.areas %}
                    <a href="{{ area.link }}" style="position: absolute; top: {{ (area.y/item.info_image.height)*100 }}%; left: {{ (area.x/item.info_image.width)*100 }}%; width: {{ (area.width/item.info_image.width)*100 }}%; height:{{ (area.height/item.info_image.height)*100 }}%;"></a>
                {% endfor %}
            </div>
        {% endfor %}
    </div>
</div>