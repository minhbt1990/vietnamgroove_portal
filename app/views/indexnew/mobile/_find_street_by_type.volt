{% if (sidebarStreets is defined and sidebarStreets|length > 0) %}
    <div class="bl-seo street">
        <h2 class="title">{{ propertyTypeName == 'Nhà' ? 'Nhà riêng' : propertyTypeName }} theo đường</h2>
        <div class="bl-a-seo">
            {% for index, street in sidebarStreets %}
                <a href="{{ street.slug }}">{{ street.streetName }} ({{ street.numberOfListings }})</a>
            {% endfor %}
        </div>
    </div>
{% endif %}
