{% if listings|length !=0 and total > 0 %}
    {% if (totalProperties > 0) %}
        <div class="row">
    {% endif %}
        {% if(listingTypeList == 2 and propertyList == 1) %}
            {% for index, listing in listings %}
                {% include 'index/_listing_block_ccch' with ['widthClass': "col-lg-4 col-md-12 col-sm-12", "isLast": false, 'isSearch': true, 'type':'search', 'index': index] %}
            {% endfor %}
        {% else %}
            {% for index, listing in listings %}
                {% include 'index/_listing_block' with ['widthClass': "col-lg-4 col-md-12 col-sm-12", "isLast": false, 'isSearch': true, 'type':'search', 'index': index] %}
            {% endfor %}
        {% endif %}
    {% if (totalPages > 0) %}
        </div>
    {% endif %}
    {% if (totalPages > 1) %}
        <div class="bl-pagination pagination-ajax">
            <a class="{{ currentPage <= 1 ? 'hidden' : 'inactive' }}" href="{{ renderPage(currentPage - 1) }}">Previous</a>

            {{ renderPageLink(currentPage, totalPages) }}

            <a class="{{ currentPage == totalPages ? 'hidden' : 'paginate' }}" href="{{ renderPage(currentPage + 1) }}">Next</a>
        </div>
    {% endif %}
{% else %}
    <div class="col-no-listing">
        <span class="span-img"></span>
        <h3>Oops!</h3>
        <p>
            Chưa có bất động sản phù hợp với từ khóa cần tìm
        </p>
        <div class="clear-search text-center">
            {% if(listingTypeList == 1) %}
                <button type="button" onclick="location.href='/mua/nha/hcm'; return false;">Bất động sản khác</button>
            {% else %}
                <button type="button" onclick="location.href='/thue/can-ho-chung-cu-tphcm'; return false;">Bất động sản khác</button>
            {% endif %}
        </div>
    </div>
    <!-- mua + thuê nhà riêng : chung layout block listing, còn thuê ccch layout riêng -->
    {% if(listingTypeList == 1 or (listingTypeList == 2 and propertyList == 2)) %}
        <div class="bl-border-title"><h2 class="block-title-h2">Bạn có thể quan tâm</h2></div>
        {% include 'index/_scrollable_listings' with ["listings" : listings, 'isSearch': false, 'type':'same'] %}
    {% endif %}
{% endif %}