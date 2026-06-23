<div class="col-md-4 col-padding">
    <div class="item-listing item-popular">
        <div class="bl-img">
            <a target="_blank" href="{{ renderLinkProject(listing) }}" class="img">
                <img src="{{ listing.photo.link }}" alt="{{ listing.projectName }}" onerror="this.src='/assets/images/Property_Default.jpg'"/>
            </a>
        </div>
        <div class="bl-info">
            <div class="bl-info-listing">
                <a target="_blank" href="{{ renderLinkProject(listing) }}">
                    <h3 class="h3-title-price">
                        {% if options.typePrice == 1 %}
                            {% if listing.minPriceSale == listing.maxPriceSale %}
                                {% if listing.minPriceSale == 0 %}
                                    Giá đang cập nhật
                                {% else %}
                                    Giá từ {{ renderPriceNotUnitRound(listing.minPriceSale) }} tỷ/căn
                                {% endif %}
                            {% else %}
                                Giá từ {{ renderPriceNotUnitRound(listing.minPriceSale) }} ~ {{ renderPriceNotUnitRound(listing.maxPriceSale) }} tỷ/căn
                            {% endif %}
                        {% else %}
                            {% if listing.minPriceRent == listing.maxPriceRent %}
                                {% if listing.minPriceRent == 0 %}
                                    Giá đang cập nhật
                                {% else %}
                                    Giá từ {{ renderPriceNotUnitRound(listing.minPriceRent) }} triệu/tháng
                                {% endif %}
                            {% else %}
                                Giá từ {{ renderPriceNotUnitRound(listing.minPriceRent) }} ~ {{ renderPriceNotUnitRound(listing.maxPriceRent) }} triệu/tháng
                            {% endif %}
                        {% endif %}
                    </h3>
                </a>
                <a target="_blank" href="{{ renderLinkProject(listing) }}">
                    <p class="p-info-listing">{{ listing.projectName }}</p>
                </a>
                <p class="p-location">
                    <i class="ic ic-address"></i> {{ listing.address }}, {{ listing.wardName }}, <a href="{{ renderLinkProjectDistrict(listing.districtName) }}">{{ listing.districtName }}</a>, <a href="/du-an/hcm">{{ listing.cityName }}</a>
                </p>
                <a target="_blank" href="{{ renderLinkProject(listing) }}">
                    <p class="p-location p-scale">
                        <i class="ic ic-scale"></i> Quy mô: {{ listing.numberOfBlocks }} Block / {{ listing.numberOfUnits }} căn
                    </p>
                    <p class="p-location p-investor">
                        <i class="ic ic-investor"></i> Chủ đầu tư: {{ listing.investorName }}
                    </p>
                    <div class="bl-status">
                        <span class="span-status finish">{{ listing.statusName }}</span>
                        {% if listing.numberOfListingForSale > 0 %}
                            <span class="span-status sell">Bán</span>
                        {% endif %}
                        {% if listing.numberOfListingForRent > 0 %}
                            <span class="span-status rent">Thuê</span>
                        {% endif %}
                    </div>
                </a>
            </div>
        </div>
    </div>
</div>