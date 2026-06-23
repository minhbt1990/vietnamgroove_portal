{% for index, listing in listings %}
    {% include "index/_listing_block" with ['widthClass': "detail-pin", "isLast": false, 'type':'map'] %}
{% endfor %}