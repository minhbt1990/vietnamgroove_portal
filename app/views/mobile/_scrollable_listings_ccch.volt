<div class="block-listing listing-scrollable-block" >
    <div class="scroll_bar">
        {% for index, listing in listings %}
            {% include 'mobile/_listing_block_ccch' with ["notLazy": notLazy? notLazy:false,"widthClass" : ' ' ,"listing" : listing, "index" : index, "isLast": loop.last, 'type':type] %}
        {% endfor %}
    </div>
</div>