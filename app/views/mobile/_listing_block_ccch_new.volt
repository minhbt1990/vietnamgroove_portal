<div itemscope="" itemtype="http://schema.org/SingleFamilyResidence" class="bl-listing-{{listing.listingId}} bl-listing-container bl-listing-mobile rent">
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
    <a itemprop="url" href="{{renderListingLinkApartment(listing)}}{{tracking}}" class="redirectProductDetail" data-layer-click='data_click_{{index}}'>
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
                    {% if(listing.photos|length > 0) %}
                        <img itemprop="image" src="/assets/images/image-loading-2.png" class="lazy" data-src="{{ listing.photos[0].link|default("/assets/images/listing-no-image.jpg") }}" alt="{{ listing.title }}" onerror="this.src='/assets/images/listing-no-image.jpg'" />
                    {% else %}
                        <img itemprop="image" class="lazy item-listings {{index>=4?"owl-lazy": ""}}" {{index<=4? "src='"~ listing.photo.link~"'": ""}}  data-src="{{ listing.photo.link|default("/assets/images/listing-no-image.jpg") }}" alt="{{ listing.title }}"  onerror="this.src='/assets/images/listing-no-image.jpg'" />
                    {% endif %}
                {% endif %}
            </div>
            <div class="bl-inline col-70 bl-info">
                <div class="bl-value">
                    <div class="bl-inline bl-price">
                        <p class="p-title-rent">{{ listing.title|default("--") }}</p>
                    </div>
                </div>
                <div class="bl-info-listing">
                    <div class="bl-table bl-detail">
                        <p class="p-describe"><b>{{ listing.formatPrice }}</b> - {{ listing.address|default("--") }}</p>
                    </div>
                    <div class="bl-table bl-describe">
                        <p class="p-number-apartment">{{ listing.numRecord|default("--") }} căn hộ cho thuê</p>
                    </div>
                </div>
            </div>
        </div>
    </a>
</div>
