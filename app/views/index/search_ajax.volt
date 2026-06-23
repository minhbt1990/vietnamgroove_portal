{% for index, listing in listings %}
    {% include "index/_listing_block" with [ 'widthClass': "col-sm-6", "isLast": false] %}
{% endfor %}