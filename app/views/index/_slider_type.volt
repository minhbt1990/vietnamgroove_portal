{% set dataDesktop = bannerType.dataDesktop | json_decode %}
<div class="text-center banner-marketting {{ (dataDesktop|length) > 1 ? 'owl-carousel owl-theme': ''}}">
    {% for index, item in dataDesktop %}
        <div class="block-imag-slider">
            <div class="block-image-slider" style="background: url('{{ item.image }}'); background-size: cover; height: 420px; width: 100%;background-position: center;">
                {% for area in item.areas %}
                    <a href="{{ area.link }}" style="position: absolute; top: {{ (area.y/item.info_image.height)*100 }}%; left: {{ (area.x/item.info_image.width)*100 }}%; width: {{ (area.width/item.info_image.width)*100 }}%; height:{{ (area.height/item.info_image.height)*100 }}%;"></a>
                {% endfor %}
            </div>
        </div>
    {% endfor %}
</div>