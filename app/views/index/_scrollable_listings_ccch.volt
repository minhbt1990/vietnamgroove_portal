<div class="block-listing listing-scrollable-block" >
    <div class="owl-carousel owl-theme">
        {% if(isFirstLoad) %}
            {% set widthClass = "col-item col-md-3" %}
        {% else %}
            {% set widthClass = "col-item" %}
        {% endif %}
        {% for index, listing in listings %}
            {% include 'index/_listing_block_ccch' with ["widthClass" : widthClass,"listing" : listing, "index" : index, "isLast": loop.last, 'type':type] %}
        {% endfor %}
    </div>
</div>
