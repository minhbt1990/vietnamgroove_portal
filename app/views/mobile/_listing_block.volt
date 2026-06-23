<div itemscope="" itemtype="http://schema.org/SingleFamilyResidence" class="bl-listing-{{listing.rlistingId}} bl-listing-container bl-listing">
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
                            "id": "{{listing.rlistingId}}",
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
                <!-- {% if (listingTypeId == 1 and listing.statusId == 7) %}
                    <div class="bl-sold"></div>
                {% elseif (listingTypeId == 2 and listing.statusId == 7) %}
                    <div class="bl-rented"></div>
                {% endif %}
                {% if listing.isGuaranteed %}
                    <div class="bl-monopoly">Đã thẩm định</div>
                {% endif %} -->
                {% if (listing.stampType == 5) %}
                    <div class="icon-lst-dac-biet"></div>
                {% elseif (listing.stampType == 7) %}
                    <div class="icon-lst-dang-tham-dinh"></div>
                {% elseif (listing.stampType == 1 and listing.listingTypeId == 2) %}
                    <div class="icon-lst-da-thue"></div>
                {% elseif (listing.stampType == 1 and listing.listingTypeId == 1) %}
                    <div class="icon-lst-da-ban"></div>
                {% endif %}
                {% if listing.statusListingSchedule==1 %}
                    <div class="bl-see-house" data-toggle="tooltip" title="" data-original-title="Đang đi xem"></div>
                {% endif %}
                {% if(listing.useDefaultPhoto == true) %}
                    <img itemprop="image" class="lazy" src="/assets/images/Property_Default_Portrait.jpg" data-src="/assets/images/Property_Default_Portrait.jpg" alt="{{ listing.title }}"  onerror="this.src='/assets/images/Property_Default_Portrait.jpg'" />
                {% else %}
                    <img itemprop="image" src="/assets/images/image-loading-2.png" class="lazy" data-src="{{ listing.photo.link|default("/assets/images/listing-no-image.jpg") }}" alt="{{ listing.title }}" onerror="this.src='/assets/images/listing-no-image.jpg'" />
                {% endif %}
                {% if(listing.statusId != 7 and listing.listingTypeId == 1) %}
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
                        "name": "{{ listing.title|escape|e }}",
                        "id": {{ listing.rlistingId }},  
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
                        "id": {{ listing.rlistingId }},  
                        "price": {{ listing.price }},
                        "category": "{{ listing.districtName }}"
                        }]
                        }
                        }
                        }' data-ecommerce='{       
                        "name": "{{ listing.title|escape|e }}",
                        "id": {{ listing.rlistingId }},
                        "price": {{ listing.price }},
                        "category": "{{ listing.districtName }}"
                        }'>
                    </div>
                {% endif %}
            </div>
        </div>

        <div class="block-info">
            <div class="bl-value">
                <div class="bl-inline bl-price">
                    <!-- mua : hiển thị chỗ này khác với : thuê nhà riêng -->
                    {% if(listing.listingTypeId == 1) %}
                        {% if(listing.formatPrice == 'Thương lượng') %}
                            <span class="span-price price-deposit">{{ listing.formatPrice }}</span>
                        {% else %}
                            <span class="span-price">{{ listing.formatPrice }}</span>
                        {% endif %}
                        <span class="span-acreage">{{ listing.formatSize|default("--") }}</span>
                    {% else %}
                        <span class="span-price-rent">{{ listing.formatPrice }}</span>
                    {% endif %}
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
                <!-- mua : hiển thị chỗ này khác với : thuê nhà riêng -->
                {% if(listing.listingTypeId == 1) %}
                    {% if(listing.directionName == 'Không xác định') %}
                        <span class="elements incense">--</span>
                    {% else %}
                        <span class="elements incense">{{ listing.directionName|default("--") }}</span>
                    {% endif %}
                {% else %}
                    <span class="elements acreage">{{ listing.formatSize|default("--") }}</span>
                {% endif %}
            </div>
        </div>
    </a>
</div>
