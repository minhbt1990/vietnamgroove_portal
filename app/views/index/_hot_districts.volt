<link rel="stylesheet" href="/assets/css/hot-districts.css?v={{version}}">
<div class="{{ full_width }} hot-districts">
    {% set colWidth = [6,3,3, 3,3,6, 6,3,3] %}
    {% for index, district in districts %}
        {% if (index) % 4 ==0 or index ==0 %}
            {% if index !=0 %}
                </div>
            {% endif %}
            <div class="row item-hot-block">
        {% endif %}
        <div class="item col-sm-3">
            <a href="{{ district.link }}">
                <img src="{{ district.photo }}" alt="{{ district.alt }}" class="img-responsive" />
                <div class="bl-info">
                    <h3><span>{{ district.description }}</span> {{ district.title }}</h3>
                </div>
            </a>
        </div>
    {% endfor  %}
</div>
</div>