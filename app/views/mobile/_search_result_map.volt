<div class="map-wrapper" {{ control_search == 'list' ? 'style="display:none"' : '' }}>
	<div id="btn-maps-mobile" class="bl-group-btn">
		<button class="btn btn-posted {{control_search =='list' ? 'active':''}} btn-toggle-map" data-remote="min-map">Danh sách</button>
	    <button class="btn btn-select btn-draw">Chọn vùng</button>
	    <button class="btn btn-location">Vị trí</button>
	</div>
    <div id="map-canvas" style="width: 100%; height: calc(122vh - 200px); {{control_search == 'list' ? 'display: none;':''}}">*</div>
    <!-- mua + thuê nhà riêng : chung layout block listing, còn thuê ccch layout riêng -->
    {% if(listingTypeId == 1 or (listingTypeId == 2 and options.propertyList == 2)) %}
        <div id="map-listing-detail" class="bl-listing-map buy" style="display: none;"></div>
    {% else %}
        <div id="map-listing-detail" class="bl-listing-map rent" style="display: none;"></div>
    {% endif %}
</div>