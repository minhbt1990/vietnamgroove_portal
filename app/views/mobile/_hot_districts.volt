{% if device=='page-mobile' %}
    <link rel="stylesheet" href="/assets/css/hot-districts-mobile.css?v={{version}}">
    <div class="hot-districts">
        {% for index, district in districts %}
            <div class="bl-districts">
                <a href="{{ district.link }}">
                    <img src="{{ district.mobilePhoto }}" alt="{{ district.alt }}">
                    <div class="bl-info">
                        <h3>{{ district.description }}<span>{{ district.title }}</span></h3>
                    </div>
                </a>
            </div>
        {% endfor  %}
    </div>
{% else %}
    <link rel="stylesheet" href="/assets/css/hot-districts.css">
    <div class="hot-districts">
    {% set colWidth = [6,3,3, 3,3,6, 6,3,3] %}
    {% for index, district in districts %}
        {% if (index) % 3 ==0 or index ==0 %}
            {% if index !=0 %}
                </div>
            {% endif %}
            <div class="hot-districts-item">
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
{% endif %}