{% if(sidebarDistricts is defined and sidebarDistricts|length > 0) %}
    <div class="bl-seo">
        <h2 class="title">{{ propertyTypeName }} quận lân cận</h2>
        <div class="bl-a-seo">
            {% for index, district in sidebarDistricts %}
                <a href="{{ district.slug }}">{{ district.districtName }} ({{ district.numberOfListings }})</a>
            {% endfor %}
        </div>
    </div>
{% endif %}
