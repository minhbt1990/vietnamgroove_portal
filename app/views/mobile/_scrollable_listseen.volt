<div class="block-listing listing-scrollable-block" >
    {% if(listings|length > 1) %}
        <div class="bl-listing owl-carousel owl-theme">
    {% else %}
        <div class="bl-listing one-seen">
    {% endif %}
        {% for index, listing in listings %}
                {% include 'mobile/_listseen_block' with ["widthClass" : ' ' ,"listing" : listing, "index" : index, "isLast": loop.last] %}
                {% if index == 8 or (device=='page-mobile' and index == 3)%}
                    {% break %}
                {% endif %}
        {% endfor %}
    </div>
</div>
