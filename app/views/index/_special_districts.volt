<div class="bl-footer-top">
    <div class="container-fluid">
        <div class="row" itemscope="" itemtype="http://schema.org/ItemList">
            {% set hideFromCol = 6 %}
            {% for districtIndex, district in specialDistricts %}
                {% if districtIndex < 5 %}
                    <div class="col-sm-3">
                    <h4>Bất Động Sản {{ district.title }}</h4>
                    <ul class="ul-listing">
                        {% for index, link in district.links %}
                            <li itemscope="" itemtype="http://schema.org/ListItem" itemprop="itemListElement" title="{{ link.title }}" {{ index > hideFromCol ? "style='display:none'" : '' }}>
                                <a itemprop="url" href="/{{ link.link }}?src=footer">{{ link.title }}</a>
                                <meta itemprop="position" content="{{(10 * districtIndex + index) + 1 }}">
                            </li>
                            {% if index == hideFromCol %}
                                <li class="more"><p class="p-readmore" onclick='App.UI.showAllSpecialSearch();'>Xem thêm</p></li>
                            {% endif %}
                        {% endfor %}
                    </ul>
                </div>
                {% endif %}
            {% endfor %}
        </div>
    </div>
</div>