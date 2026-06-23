{% for listing in listings %}
    <div class="col-padding">
        {% include "indexnew/mobile/_listing_block_grid.volt" %}
    </div>
{% endfor %}