{% for listing in listings %}
    {% include 'indexnew/mobile/_listing_block_project' with ["listing" : listing, "index" : index, "isLast": loop.last, 'type':'search', 'typePrice' : typePrice] %}
{% endfor %}