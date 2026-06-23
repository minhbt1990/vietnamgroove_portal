<div class="col-md-6 col-padding">
    <div class="item-listing listing-card view-as-list item-compare {{ in_array(listing.listingId, compareIds) ? 'actived' : '' }}" 
        data-listingtypeid="{{ listing.listingTypeId }}" data-id="{{listing.listingId}}" 
        data-img="{{ listing.photo.link|default("/assets/images/Property_Default.jpg") }}" data-price="{{ listing.formatPrice }}" 
        data-address="{{ str_replace('Đường','Đ.',listing.streetName) }}, {{ listing.wardShortName }}, {{ listing.districtShortName }}"
        data-bathroom="{{ listing.bathRooms|default("--") }}" data-bedroom="{{ listing.bedRooms|default("--") }}"
        data-size="{{ listing.formatSize }}"
        data-projectname="{{ listing.projectName }}" data-projectlink="{{ listing.projectName <> '' ? renderLinkProject(listing) : '' }}" >
        <div class="bl-img">
            {% if(!listing.isOwner and listing.useDefaultPhoto) %}
                <a target="_blank" href="{{ renderListingLink(listing) }}" class="img testing-minh">
                    <img itemprop="image" class="owl-item active" src="/assets/images/Property_Default.jpg" alt="{{ listing.title }}"/>
                </a>
            {% else %}
                <div class="owl-carousel owl-theme s-dots">
                    {% if(listing.photos|length > 0) %}
                        {% for idx, img in listing.photos if idx < 5 %}
                            <a target="_blank" href="{{ renderListingLink(listing) }}" class="img">
                                <img itemprop="image" class="owl-item {{ idx == 0 ? 'active' : '' }}" src="{{ img.link }}" alt="{{ listing.title }}"  onerror="this.src='/assets/images/Property_Default.jpg'"/>
                            </a>
                        {% endfor %}
                    {% else %}
                        <a target="_blank" href="{{ renderListingLink(listing) }}" class="img">
                            <img itemprop="image" class="owl-item active" src="/assets/images/Property_Default.jpg" alt="{{ listing.title }}"/>
                        </a>
                    {% endif %}
                </div>
            {% endif %}
            <div class="bl-floating-img">
                <span class="span-liked">
                    <i link="{{ renderListingLink(listing) }}"
                       listingid="{{ listing.listingId }}"
                       listingTypeId="{{ listing.listingTypeId }}" 
                       propertyTypeName="{{ listing.propertyTypeName }}"
                       price="{{ listing.priceVnd }}" bathroom="{{ listing.bathRooms }}" 
                       bedroom="{{ listing.bedRooms }}" stamptype="{{ listing.stampType }}" 
                       neighborhood="{{ listing.districtName }}"
                       object='{"id":{{ listing.listingId }} }' 
                       class="ic ic-like
                       {{ listing.stampType == 1 ? 'hidden' : '' }}
                       {{ in_array(listing.listingId, cartFav) ? 'active' : '' }} 
                       save-listing save-listing-{{ listing.listingId }}"></i>
                </span>
                <div class="bl-img-effect">
                    {% if (listing.is360 is defined and listing.is360) %}
                        <span class="span-360"><i class="ic ic-360"></i></span>
                    {% endif %}

                    {% if(listing.vrLink <> null) %}
                        <span class="span-3d"><i class="ic ic-3d"></i></span>
                    {% endif %}
                </div>
            </div>
            {% if (listing.stampType == 5 or (listing.stampType == 1 and (listing.listingTypeId == 2 or listing.listingTypeId == 1))) %}
                <div class="bl-special-custom">
                    {% if (listing.stampType == 5) %}
                        <span>Đặc biệt</span>
                    {% elseif (listing.stampType == 1 and listing.listingTypeId == 2) %}
                        <span>Đã thuê</span>
                    {% elseif (listing.stampType == 1 and listing.listingTypeId == 1) %}
                        <span>Đã bán</span>
                    {% endif %}
                </div>
            {% endif %}
        </div>
        <div class="bl-info">
            <div class="bl-info-listing">
                <a target="_blank" href="{{ renderListingLink(listing) }}">
                    <p class="h3-title-price">{{ listing.formatPrice }}{{ listing.listingTypeId == 2 ? '/tháng' : '' }}
                        {% if (listing.listingTypeId == 1) %}
                        <span>{{ listing.formatUnitPrice }}</span>
                        {% endif %}
                    </p>
                </a>
                <a target="_blank" href="{{ renderListingLink(listing) }}">
                    <h3 class="p-info-listing">{{ listing.title|default("--") }}</h3>
                </a>
                <p class="p-location">
                    <i class="ic ic-address"></i> <a href="{{ renderListingLinkLevel(listing, 3) }}">{{ str_replace('Đường','Đ.',listing.streetName) }}</a>, <a href="{{ renderListingLinkLevel(listing, 2) }}">{{ listing.wardShortName }}</a>, <a href="{{ renderListingLinkLevel(listing, 1) }}">{{ listing.districtShortName }}</a>
                </p>
                <a target="_blank" href="{{ renderListingLink(listing) }}">
                    <div class="bl-tilities">
                        <span><i class="ic ic-bath"></i>{{ listing.bathRooms|default("--") }}&nbsp;</span>
                        <span><i class="ic ic-bed"></i>{{ listing.bedRooms|default("--") }}&nbsp;</span>
                        <span><i class="ic ic-acreage"></i>{{ listing.formatSize|default("--") }}</span>
                        <span><i class="ic ic-compass"></i>{{ listing.directionName|default("--") }}</span>
                    </div>
                </a>
			    {% if(listing.projectId != null) %}
                    <div class="bl-project">
                        <a href="{{ renderLinkProject(listing) }}">{{ listing.projectName }}</a>
                    </div>
                {% endif %}
                <div class="bl-status list">
                    {% if listing.stampType == 6 or listing.stampType == 5  %}
                        <span class="span-status verified tooltip-stamtype">Đã xác thực
                            {% if(is_page == 'detail' or is_page == 'searchListingCity' or is_page == 'searchListingCitySlug') %}
                                <div class="bl-tooltip-status tooltiptext">
                                    <span>Đã xác thực</span>
                                    Đội ngũ vietnamgroove đã đến tận nơi để xác thực thông tin BĐS, chủ nhà, giấy tờ pháp lý & tư vấn định giá. Đảm bảo BĐS sẵn sàng giao dịch.
                                    <a target="_blank" href="https://vietnamgroove.vn/tin-tuc/tai-sao-nen-chon-bat-dong-san-duoc-xac-thuc-tai-vietnamgroove">Xem thêm</a>
                                </div>
                            {% endif %}
                        </span>
                    {% elseif (listing.stampType == 7) %}
                        <span class="span-status verifying tooltip-stamtype">Đang xác thực
                            {% if(is_page == 'detail' or is_page == 'searchListingCity' or is_page == 'searchListingCitySlug') %}
                                <div class="bl-tooltip-status tooltiptext">
                                    <span>Đang xác thực</span>
                                    Đội ngũ vietnamgroove đang đến tận nơi để xác thực thông tin BĐS, chủ nhà, giấy tờ pháp lý & tư vấn định giá.
                                    <a target="_blank" href="https://vietnamgroove.vn/tin-tuc/tai-sao-nen-chon-bat-dong-san-duoc-xac-thuc-tai-vietnamgroove">Xem thêm</a>
                                </div>
                            {% endif %}
                        </span>
                    {% endif %}
	            </div>
            </div>
        </div>
    </div>
</div>