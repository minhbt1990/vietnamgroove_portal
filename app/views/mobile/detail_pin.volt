{% for index, listing in listings %}
    <!-- mua + thuê nhà riêng : chung layout block listing, còn thuê ccch layout riêng -->
    {% if(listing.listingTypeId == 1 or (listing.listingTypeId == 2 and listing.propertyTypeId == 2)) %}
        {% include "mobile/_listing_block_search_maps" with ['widthClass': "detail-pin", "isLast": false, 'type':'map'] %}
    {% else %}
        {% include "mobile/_listing_block_search_maps_ccch" with ['widthClass': "detail-pin", "isLast": false, 'type':'map'] %}
    {% endif %}
{% endfor %}