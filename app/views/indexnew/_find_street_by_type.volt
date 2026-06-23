{% if (sidebarStreets is defined and sidebarStreets|length > 0) %}
    <div class="widget-menu bl-seo-1">
        <h2 class="h2-title">{{ propertyTypeName == 'Nhà' ? 'Nhà riêng' : propertyTypeName }} theo đường</h2>
        <div class="widget-content">
            <ul>
                {% for index, street in sidebarStreets %}
                    <li>
                        <h3>
                            <a href="{{ street.slug }}">
                                <span class="text">{{ street.streetName }}</span>
                                <span class="count">({{ street.numberOfListings }})</span>
                            </a>
                        </h3>
                    </li>
                {% endfor %}
            </ul>
        </div>
    </div>
{% endif %}