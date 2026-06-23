<div class="container-fluid bl-footer-top" style="{{control_search =='map' ? 'display: none;':''}}">
    <div class="row" itemscope="" itemtype="http://schema.org/ItemList">
        {% set hideFromCol = 6 %}
        {% for districtIndex, district in specialDistricts %}
            {% if districtIndex < 5 %}
            <div class="bl-district-footer col-sm-6">
                <h4>Bất Động Sản {{ district.title }}</h4>
                <ul class="ul-listing">
                    {% for index, link in district.links if index < 3 %}
                        <li itemscope="" itemtype="http://schema.org/ListItem" itemprop="itemListElement" title="{{ link.title }}" {{ index > hideFromCol ? "style='display:none'" : '' }}>
                            <a itemprop="url" href="/{{ link.link }}?src=footer">{{ link.title }}</a>
                            <meta itemprop="position" content="{{(10 * districtIndex + index) + 1 }}">
                        </li>
                    {% endfor %}
                </ul>
            </div>
            {% endif %}
        {% endfor %}
    </div>
</div>
