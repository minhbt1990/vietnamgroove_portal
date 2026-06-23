{% if(sidebarWards is defined and sidebarWards|length > 0) %}
    <div class="widget-menu">
        <h2 class="h2-title">{{ propertyTypeName == 'Nhà' ? 'Nhà riêng' : propertyTypeName }} theo phường</h2>
        <div class="widget-content">
			{% if (sidebarWards[0].wardItems is defined) %}
				{% for sidebarWard in sidebarWards %}
					<div class="district-label">{{ sidebarWard.districtName }}</div>
                    <ul>
                        {% for index, ward in sidebarWard.wardItems %}
                            <li>
                                <h3>
                                    <a href="{{ ward.slug }}">
                                        <span class="text">{{ ward.wardName }}</span>
                                        <span class="count">({{ ward.numberOfListings }})</span>
                                    </a>
                                </h3>
                            </li>
                        {% endfor %}
                    </ul>
				{% endfor %}
			{% else %}
                <ul>
                    {% for index, ward in sidebarWards %}
                        <li>
                            <h3>
                                <a href="{{ ward.slug }}">
                                    <span class="text">{{ ward.wardName }}</span>
                                    <span class="count">({{ ward.numberOfListings }})</span>
                                </a>
                            </h3>
                        </li>
                    {% endfor %}
                </ul>
			{% endif %}
        </div>
    </div>
{% endif %}