<div class="block-listing listing-scrollable-block lists-seen" >
    <div class="owl-carousel owl-theme col">
        {% for index, listing in listings %}
            {% if(listing.listingTypeId == 1) %}
                {% include 'index/_listseen_block' with ["widthClass" : "col-item","listing" : listing, "index" : index, "isLast": loop.last] %}
            {% elseif (listing.listingTypeId == 2 and listing.listingTypeId == 2) %}
                {% include 'index/_listseen_block_rent_home' with ["widthClass" : "col-item","listing" : listing, "index" : index, "isLast": loop.last] %}
            {% endif %}
        {% endfor %}
    </div>
</div>
