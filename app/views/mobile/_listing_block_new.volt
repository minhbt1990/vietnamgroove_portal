<div itemscope="" itemtype="http://schema.org/SingleFamilyResidence" class="bl-listing-{{listing.listingId}} bl-listing-container bl-listing-mobile buy">
    {% if(type == 'bdsdq') %}
        {% set tracking = '?src=home_xl_box' %}
    {% elseif (type == 'hot') %}
        {% set tracking = '?src=home_hot_box' %}
    {% elseif (type == 'mntnc1015') %}
        {% set tracking = '?src=home_price_1015_box' %}
    {% elseif (type == 'mntnc1520') %}
        {% set tracking = '?src=home_price_1520_box' %}
    {% elseif (type == 'mntnc20') %}
        {% set tracking = '?src=home_price_20_box' %}
    {% elseif (type == 'search' and listing.isGuaranteed) %}
        {% set tracking = '?src=location_xl_listing' %}
    {% elseif (type == 'same') %}
        {% set tracking = '?src=detail_related_listing' %}
    {% elseif (type == 'rent_hot') %}
        {% set tracking = '?src=rent_hot_box' %}
    {% elseif (type == 'rent_project') %}
        {% set tracking = '?src=rent_project_box' %}
    {% else %}
        {% set tracking = '' %}
    {% endif %}
    <a itemprop="url" href="{{renderListingLink(listing)}}{{tracking}}" class="redirectProductDetail" data-layer-click='data_click_{{index}}'>
        <script type="text/javascript">
            data_click_{{index}} = {
                "event": "productClick",
                "ecommerce": {
                    "click": {
                        "actionField": {"list": list_name},
                        "products": [{
                            "name": "{{listing.title|escape|e}}",
                            "id": "{{listing.listingId}}",
                            "price": "{{listing.price}}",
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
        <div class="bg-white"></div>
        <div class="bl-listing-app blocks">
            <span class="hidden" itemprop="address" itemscope="" itemtype="http://schema.org/PostalAddress">
                <span itemprop="streetAddress">{{ listing.wardName }}, {{ listing.districtName }}</span>
                <span itemprop="addressLocality">{{ listing.cityName }}</span>
                <span itemprop="addressCountry">Việt Nam</span>
            </span>
            <span itemprop="geo" itemscope="" itemtype="http://schema.org/GeoCoordinates">
                <meta itemprop="latitude" content="{{ listing.latitude }}">
                <meta itemprop="longitude" content="{{ listing.longitude }}">
            </span>
            <div class="bl-inline col-30 bl-img">
                {% if (listing.propertyTypeId != 1) %}
                    {% if (listing.stampType == 5) %}
                        <div class="icon-lst-dac-biet"></div>
                    {% elseif (listing.stampType == 7) %}
                        <div class="icon-lst-dang-tham-dinh"></div>
                    {% elseif (listing.stampType == 1 and listing.listingTypeId == 2) %}
                        <div class="icon-lst-da-thue"></div>
                    {% elseif (listing.stampType == 1 and listing.listingTypeId == 1) %}
                        <div class="icon-lst-da-ban"></div>
                    {% endif %}
                {% endif %}
                {% if(listing.useDefaultPhoto == true) %}
                    <img itemprop="image" class="lazy" src="/assets/images/Property_Default_Portrait.jpg" data-src="/assets/images/Property_Default_Portrait.jpg" alt="{{ listing.title }}"  onerror="this.src='/assets/images/Property_Default_Portrait.jpg'" />
                {% else %}
                    <img itemprop="image" src="/assets/images/image-loading-2.png" class="lazy" data-src="{{ listing.photo.link|default("/assets/images/listing-no-image.jpg") }}" alt="{{ listing.title }}" onerror="this.src='/assets/images/listing-no-image.jpg'" />
                {% endif %}
            </div>
            <div class="bl-inline col-70 bl-info">
                <div class="bl-value">
                    <div class="bl-inline bl-price">
                        <span class="span-price">{{ listing.formatPrice }}</span>
                        <span class="span-acreage">{{ listing.formatSize|default("--") }}</span>
                    </div>
                    {% if(listing.statusId != 7 and listing.listingTypeId == 1) %}
                        <div link="{{renderListingLink(listing)}}" listingid="{{listing.listingId}}" object='{"id":{{listing.listingId}} }' class="bl-inline pull-right bl-like {{in_array(listing.listingId, cartFav) ? 'active' : '' }} save-listing save-listing-{{listing.listingId}}" data-remarketing='{
                            "content_ids": {{ listing.listingId }},               
                            "content_category": {{ listing.districtId }},  
                            "content_type": "{{ url_active }}",
                            "value": {{ listing.price }},
                            "currency": "VND"
                            }' data-removecart='{
                            "event": "removeFromCart",
                            "ecommerce": {
                            "remove": {   
                            "products": [{
                            "name": "{{ listing.title|escape|e }}",
                            "id": {{ listing.listingId }},  
                            "price": {{ listing.price }},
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
                            "id": {{ listing.listingId }},  
                            "price": {{ listing.price }},
                            "category": "{{ listing.districtName }}"
                            }]
                            }
                            }
                            }' data-ecommerce='{       
                            "name": "{{ listing.title|escape|e }}",
                            "id": {{ listing.listingId }},
                            "price": {{ listing.price }},
                            "category": "{{ listing.districtName }}"
                            }'>
                        </div>
                    {% endif %}
                </div>
                <div class="bl-info-listing">
                    <div class="bl-table bl-detail">
                        <div class="bl-inline col-utilities col-bedroom">
                            <p class="p-number">{{ listing.bedRooms|default("0") }}</p>
                            <p class="p-text">Phòng ngủ</p>
                        </div>
                        <div class="bl-inline col-utilities col-bathroom">
                            <p class="p-number">{{ listing.bathRooms|default("0") }}</p>
                            <p class="p-text">Phòng tắm</p>
                        </div>
                        <div class="bl-inline col-utilities col-incense">
                            {% if(listing.directionName == 'Không xác định') %}
                                <p class="p-number">--</p>
                            {% else %}
                                <p class="p-number">{{ listing.directionName|default("--") }}</p>
                            {% endif %}
                            <p class="p-text">Hướng</p>
                        </div>
                    </div>
                    <div class="bl-table bl-describe">{{ listing.title|default("--") }}</div>
                </div>
            </div>
        </div>
    </a>
</div>
