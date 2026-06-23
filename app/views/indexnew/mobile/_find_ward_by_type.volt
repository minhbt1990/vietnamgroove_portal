{% if(sidebarWards is defined and sidebarWards|length > 0) %}
    <div class="bl-seo">
        <h2 class="title">{{ propertyTypeName == 'Nhà' ? 'Nhà riêng' : propertyTypeName }} theo phường</h2>
        {% if (sidebarWards[0].wardItems is defined) %}</h2>
            {% for sidebarWard in sidebarWards %}
            <div class="district-label">{{ sidebarWard.districtName }}</div>
                <div class="bl-a-seo">
                {% for index, ward in sidebarWard.wardItems %}
                    <a href="{{ ward.slug }}">{{ ward.wardName }} ({{ ward.numberOfListings }})</a>
                {% endfor %}
            </div>
            {% endfor %}
        {% else %}
        <div class="bl-a-seo">
            {% for index, ward in sidebarWards %}
                <a href="{{ ward.slug }}">{{ ward.wardName }} ({{ ward.numberOfListings }})</a>
            {% endfor %}
        </div>
        {% endif %}
    </div>
{% endif %}
