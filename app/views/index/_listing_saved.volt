<div class="bl-listings bl-listing-{{ listing.rlistingId }}" data-remarketing='{"name": "{{ listing.title }}", "id": {{ listing.rlistingId }}, "price": {{ listing.price}}, "category": "{{ listing.districtName }}"}'>
    <a href="{{renderListingLink(listing)}}">
        <div class="media">
            {% if (showCheckbox) %}
                <div class="checkbox bl-checkbox">
                    <input link="{{renderListingLink(listing)}}" listingid="{{listing.rlistingId}}" id="checkbox{{listing.rlistingId}}" type="checkbox" class="checkboxListing {{ type == 'love' ? 'select' : '' }}" checked="checked" datalayerid="dataLayerMarketing{{listing.rlistingId}}" datalayerEco="dataLayerEcommerce{{listing.rlistingId}}">
                    <label for="checkbox{{listing.rlistingId}}"></label>
                </div>
                <script type="text/javascript">
                    var dataLayerMarketing{{listing.rlistingId}} = {
                        content_ids: {{listing.rlistingId}},               
                        content_category: {{ listing.districtId }},  
                        content_type: "{{ url_active }}",
                        value: {{ listing.price }},
                        currency: '{{ listing.currency }}'
                    };
                    var dataLayerEcommerce{{listing.rlistingId}} = {       
                        "name": "{{ listing.title }}",                           
                        "id": {{ listing.rlistingId }},
                        "price": {{ listing.price }},
                        "category": "{{ listing.districtName }}" 
                    };
                </script>
            {% endif %}
            <div class="media-left">
                {% if listing.statusId == 7 %}
                    <div class="bl-sold"></div>
                {% endif %}
                <img class="media-object" src="{{ listing.photo.link }}" alt="{{ listing.photo.caption|default("vietnamgroove ảnh mặc định")  }}" onerror="this.src='/assets/images/listing-no-image.jpg'" >
                <div class="bl-like active"></div>
            </div>
            <div class="media-body">
                <h4 class="media-heading">{{ listing.title }}</h4>
                <p class="p-price"><b>{{ listing.formatPrice|default("--") }}</b></p>
                <p class="p-district">{{ listing.districtName }}</p>
                <div class="bl-button-group">
                    <button class="btn btn-share" onclick="window.open('http://www.facebook.com/sharer.php?u={{_SERVER['SERVER_NAME']}}{{renderListingLink(listing)}}','','width=450,height=450');return false;"></button>
                    <button listingid="{{ listing.rlistingId }}" class="btn btn-recycle removeListing removeScheduleListing"></button>
                </div>
                {% if(type == 'schedule') %}
                    <p class="p-set-calendar">Đặt lịch xem - {{ date('d/m/Y H:i', listing.scheduleTime/1000) }}</p>
                {% endif %}
            </div>
        </div>
    </a>
</div>