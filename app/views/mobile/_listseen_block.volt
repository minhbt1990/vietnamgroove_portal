<div itemscope="" itemtype="http://schema.org/SingleFamilyResidence" class="bl-listing bl-listing-{{listing.rlistingId}} {{ widthClass|default('col-sm-3')}}">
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
            {% if listing.rlistingId in seenListing %}
                <div class="seen"><span class="text-seen icon-svg checked"></span> Đã xem</div>
            {% endif %}
            <img itemprop="image" src="{{ listing.photos[0].link|default("/assets/images/listing-no-image.png") }}" alt="{{ listing.title }}" onerror="this.src='/assets/images/listing-no-image.png'" />
            <div class="bl-value">
                {% if listing.isGuaranteed %}
                    <div class="bl-checked">Độc quyền</div>
                {% endif %}
                <div class="bl-price">{{ listing.formatPrice }}</div>
                <div class="bl-info-listing">
                    <span class="elements acreage">{{ listing.formatSize|default("--") }}</span>
                    <span class="elements bedroom">{{ listing.bedRooms|default("--") }}</span>
                    <span class="elements bathroom">{{ listing.bathRooms|default("--") }}</span>
                    <span class="elements incense">{{ listing.directionName|default("--") }}</span>
                </div>
            </div>
            <div class="bg-gradient-blocks"></div>
            {% if(listing.statusId != 7) %}
                <div link="{{renderListingLink(listing)}}" listingid="{{listing.rlistingId}}" object='{"id":{{listing.rlistingId}} }' class="bl-like {{in_array(listing.rlistingId, cartFav) ? 'active' : '' }} save-listing save-listing-{{listing.rlistingId}}" data-remarketing='{
                    "content_ids": {{ listing.rlistingId }},               
                    "content_category": {{ listing.districtId }},  
                    "content_type": "{{ url_active }}",
                    "value": {{ listing.price }},
                    "currency": "VND"
                    }' data-removecart='{
                    "event": "removeFromCart",
                    "ecommerce": {
                    "remove": {   
                    "products": [{
                    "name": "{{ listing.title|escape|e}}",
                    "id": {{ listing.rlistingId }},  
                    "price": {{ listing.priceVnd }},
                    "category": "{{ listing.districtName }}"
                    }]
                    }
                    }
                    }' data-addcart='{
                    "event": "addToCart",
                    "ecommerce": {
                    "currencyCode": "VND",
                    "add": {             
                    "products": [{      
                    "name": "{{ listing.title|escape|e }}",
                    "id": {{ listing.rlistingId }},  
                    "price": {{ listing.priceVnd }},
                    "category": "{{ listing.districtName }}"
                    }]
                    }
                    }
                    }' data-ecommerce='{       
                    "name": "{{ listing.title|escape|e }}",
                    "id": {{ listing.rlistingId }},
                    "price": {{ listing.priceVnd }},
                    "category": "{{ listing.districtName }}" 
                    }'>
                </div>
            {% endif %}
        </div>
        <div class="block-info">
            <h3 itemprop="name" class="module line-clamp">{{ listing.title|default("--")|escape }}</h3>
        </div>
    </a>
</div>
