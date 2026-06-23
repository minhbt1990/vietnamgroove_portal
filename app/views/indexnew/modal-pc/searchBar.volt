<input type="hidden" name="price_for_buy" id="price_for_buy" data-min="0" data-max="15" data-step="1" data-text="Tỷ">
<input type="hidden" name="price_for_rent" id="price_for_rent" data-min="0" data-max="150" data-step="1" data-text="Triệu">
<!-- reload select propertyType when change listing type -->
<select class="select style-0 property_type" id="select-property-buy" hidden>

    <!-- {% for index, propertyType in propertyTypes[1] if index > 0 %}
        <option value="{{ propertyType.propertyTypeId }}" {{ propertyType.propertyTypeId == 100 ? 'selected' : '' }}>{{ propertyType.propertyTypeName }}</option>
    {% endfor %} -->

    {% for cat in propertyTypes[1] %}
        <optgroup label="{{cat.categoryTypeName}}" class="opt-group">
            {% for propType in cat.propertyTypes %}
                <option value="{{ propType.propertyTypeId }}" {{ propType.propertyTypeId == 100 ? 'selected' : '' }}>{{propType.propertyTypeName}}</option>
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
                <option value="{{ propType.propertyTypeId }}" {{ propType.propertyTypeId == 100 ? 'selected' : '' }}>{{propType.propertyTypeName}}</option>
            {% endfor %}
        </optgroup>
    {% endfor %}

</select>

<script type="text/javascript">
    var selectValuables = {{ propertyTypes|json_encode }};
    var currentPropertyData = selectValuables[{{listingTypeId}}][0];
    var slugListingType = "{{ listingTypeId == 1 ? "/mua/" : (listingTypeId == 2 ? '/thue/' : '/du-an/') }}";
    var listingTypeId = "{{ listingTypeId }}";
    var propertyTypeName = "{{ propertyTypeName }}";
    var propertyTypeId = "{{ options.propertyList ? options.propertyList : 100 }}";
    var propertyTypeIdSearchKeyword = "{{ propertyTypeIdSearchKeyword }}";
</script>