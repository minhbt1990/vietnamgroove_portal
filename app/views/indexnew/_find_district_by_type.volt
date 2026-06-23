{% if(sidebarDistricts is defined and sidebarDistricts|length > 0) %}
    <div class="widget-menu bl-seo-2">
        <h2 class="h2-title">{{ propertyTypeName }} QUẬN LÂN CẬN</h2>
        <div class="widget-content">
            <ul>
                {% for index, district in sidebarDistricts %}
                    <li>
                        <h3>
                            <a href="{{ district.slug }}">
                                <span class="text"> {{ district.districtName }} </span>
                                <span class="count">({{ district.numberOfListings }})</span>
                            </a>
                        </h3>
                    </li>
                {% endfor %}
            </ul>
        </div>
    </div>
{% endif %}