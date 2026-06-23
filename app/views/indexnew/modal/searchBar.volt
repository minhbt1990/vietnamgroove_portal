<div class="modalSearch myModal searchBar" id="searchModal">
    <div class="inner">
        <div class="heading">
            <span>Tìm kiếm bất động sản</span>
            <a class="btnModal btn-search-common close"><i class="ic ic-close"> </i></a>
        </div>
        <div class="cttab-v1 content-filter">
            <div class="container">
                <!-- Listing type -->
                <div class="row grid-space-0 tab-menu type-listing">
                    <div class="col-4 search-type search-buy {{ listingTypeIdSearch == 1 ? 'active' : '' }}"
                        data-value="1"><span>Mua</span></div>
                    <div class="col-4 search-type search-rent {{ listingTypeIdSearch == 2 ? 'active' : '' }}"
                        data-value="2"><span>Thuê</span></div>
                    <div class="col-4 search-type search-project {{ listingTypeIdSearch == 99 ? 'active' : '' }}"
                        data-value="99"><span>Dự án</span></div>
                </div>
            </div>
            <div class="entry-content tab-inner">
                {% if isSearch %}
                {% include "indexnew/modal/_search_content-filter-searchpage.volt" %}
                {% else %}
                {% include "indexnew/modal/_search_content-filter.volt" %}
                {% endif %}
            </div>
        </div>
    </div>
</div>

<input type="hidden" name="price_for_buy" id="price_for_buy" data-min="0" data-max="15" data-step="1" data-text="Tỷ">
<input type="hidden" name="price_for_rent" id="price_for_rent" data-min="0" data-max="150" data-step="1"
    data-text="Triệu">
<!-- reload select propertyType when change listing type -->

<select class="select style-0 property_type" id="select-property-buy" hidden>

    <!-- {% for index, propertyType in propertyTypes[1] if index > 0 %}
        <option value="{{ propertyType.propertyTypeId }}" {{ propertyType.propertyTypeId == 100 ? 'selected' : '' }}>{{ propertyType.propertyTypeName }}</option>
    {% endfor %} -->

    {% for cat in propertyTypes[1] %}
    <optgroup label="{{cat.categoryTypeName}}" class="opt-group">
        {% for propType in cat.propertyTypes %}
        <option value="{{ propType.propertyTypeId }}" {{ propType.propertyTypeId == 100 ? 'selected' : '' }} >{{propType.propertyTypeName}}</option>
        {% endfor %}
    </optgroup>
    {% endfor %}

</select>


<select class="select style-0 property_type" id="select-property-rent" hidden>

    <!-- {% for index, propertyType in propertyTypes[2] if index > 0 %}
        <option value="{{ propertyType.propertyTypeId }}" {{ propertyType.propertyTypeId == 100 ? 'selected' : '' }}>{{ propertyType.propertyTypeName }}</option>
    {% endfor %} -->

    {% for cat in propertyTypes[2] %}
    <optgroup label="{{cat.categoryTypeName}}" class="opt-group">
        {% for propType in cat.propertyTypes %}
        <option value="{{ propType.propertyTypeId }}" {{ propType.propertyTypeId == 100 ? 'selected' : '' }} >{{propType.propertyTypeName}}</option>
        {% endfor %}
    </optgroup>
    {% endfor %}

</select>
<script type="text/javascript">
    var selectValuables = {{ propertyTypes| json_encode }};
    var currentPropertyData = selectValuables[{{ listingTypeId }}][0];
    var slugListingType = "{{ listingTypeId == 1 ? " / mua / " : (listingTypeId == 2 ? '/thue/' : '/du-an/') }}";
    var listingTypeId = "{{ listingTypeId }}";
    var propertyTypeName = "{{ propertyTypeName }}";
    var propertyTypeId = "{{ options.propertyList ? options.propertyList : 100 }}";
    var propertyTypeIdSearchKeyword = "{{ propertyTypeIdSearchKeyword }}";
</script>