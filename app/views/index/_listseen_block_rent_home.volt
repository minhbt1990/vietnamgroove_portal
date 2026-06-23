<div itemscope="" itemtype="http://schema.org/SingleFamilyResidence" class="bl-listing-{{listing.rlistingId}} {{ widthClass|default('col-sm-3') }}" style="">
    <div class="bl-listing">
        <a itemprop="url" href="{{renderListingLink(listing)}}" class="redirectProductDetail" data-layer-click='data_click_{{index}}'>
            <script type="text/javascript">
                data_click_{{index}} = {
                    "event": "productClick",
                    "ecommerce": {
                        "click": {
                            "actionField": {"list": list_name},
                            "products": [{
                                    "name": "{{listing.title|escape|e}}",
                                    "id": "{{listing.rlistingId}}",
                                    "price": "{{listing.priceVnd}}",
                                    "category": "{{listing.districtName}}",
                                    "position": {{index}}+1
                                }]
                        }
                    },
                    'eventCallback': function () {
                        document.location = "{{renderListingLink(listing)}}";
                    }
                };
            </script>
            <div class="blocks">
                <span class="hidden" itemprop="address" itemscope="" itemtype="http://schema.org/PostalAddress">
                    <span itemprop="streetAddress">{{ listing.wardName }}, {{ listing.districtName }}</span>
                    <span itemprop="addressLocality">{{ listing.cityName }}</span>
                    <span itemprop="addressCountry">Việt Nam</span>
                </span>
                <span itemprop="geo" itemscope="" itemtype="http://schema.org/GeoCoordinates">
                    <meta itemprop="latitude" content="{{ listing.latitude }}">
                    <meta itemprop="longitude" content="{{ listing.longitude }}">
                </span>
                <div class="bxslider-listing">
                    {% if listing.statusId == 7 %}
                        <div class="bl-sold"></div>
                    {% endif %}
                    {% if listing.isGuaranteed %}
                        <div class="bl-monopoly">Đã thẩm định</div>
                    {% endif %}
                    <img itemprop="image" class="lazy item-listings" src="/assets/images/listing-no-image.jpg" data-src="{{ listing.photo.link|default("/assets/images/listing-no-image.jpg") }}" alt="{{ listing.title }}"  onerror="this.src='/assets/images/listing-no-image.jpg'" />
                </div>
            </div>
                
            <div class="block-info">
                <div class="bl-value">
                    <div class="bl-inline bl-price">
                        <span class="span-price-rent">{{ listing.formatPrice }}</span>
                    </div>
                    <div class="bl-inline pull-right bl-district">{{ listing.districtName }}</div>
                </div>
                <p>{{ listing.title|default("--") }}</p>
                {% if(type == 'hot') %}
                    <div class="bl-set-calendar">Có {{ listing.numberOfListingView|default('0') }} lượt quan tâm</div>
                {% endif %}
                <div class="bl-info-listing">
                    <span class="elements bedroom">{{ listing.bedRooms|default("--") }}</span>
                    <span class="elements bathroom">{{ listing.bathRooms|default("--") }}</span>
                    <span class="elements acreage">{{ listing.formatSize|default("--") }}</span>
                </div>
            </div>
        </a>
    </div>
</div>
