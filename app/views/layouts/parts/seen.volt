{% if (isDisplaySeenListing and (listseens|length) > 0) %}
    <div class="list_seen_desktop container-fluid">
        <div class="bl-border-title"><h2 class="block-title-h2">Bất động sản đã xem</h2></div>
        <input type="hidden" class="number-total-item-seen" value="{{ listseens|length }}"/>
        <script type="text/javascript">
            list_name = "Bất động sản đã xem";
        </script>
        {% include 'index/_scrollable_listseen' with ["listings" : listseens, 'isSearch': false, 'type':'seen'] %}
    </div>
{% endif %}