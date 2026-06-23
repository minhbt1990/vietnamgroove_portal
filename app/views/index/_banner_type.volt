{% set dataDesktop = bannerType.dataDesktop | json_decode %}
<section class="bl-marketing">
    <div class="text-center banner-marketting {{ (dataDesktop|length) > 1 ? 'bxslider': ''}}">
        {% for index, item in dataDesktop %}
            <div class="block-imag-banner">
            <img src="{{ item.image }}">
            {% for area in item.areas %}
                <a href="{{ area.link }}" style="position: absolute; top: {{ (area.y/item.info_image.height)*100 }}%; left: {{ (area.x/item.info_image.width)*100 }}%; width: {{ (area.width/item.info_image.width)*100 }}%; height:{{ (area.height/item.info_image.height)*100 }}%;"></a>
            {% endfor %}
            </div>
        {% endfor %}
    </div>
</section>