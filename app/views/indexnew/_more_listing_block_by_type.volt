<div class="list-layout-0 owl-carousel s-nav nav-2" data-res="4,3,2,1" paramowl="margin=24">
    {% for listing in listings %}
        <div class="item-listing">
            <div class="bl-img">
                {% if(!listing.isOwner and listing.useDefaultPhoto) %}
                    <a href="{{ renderListingLink(listing) }}" class="img">
                        <img src="/assets/images/Property_Default.jpg" alt="{{ listing.title }}" onerror="this.src='/assets/images/Property_Default.jpg'">
                    </a>
                {% else %}
                    <a href="{{ renderListingLink(listing) }}" class="img">
                        {% if(index == 0) %}
                            <img src="{{ listing.photos[0].link }}" alt="{{ listing.title }}" onerror="this.src='/assets/images/Property_Default.jpg'">
                        {% else %}
                            <img class="lazy-hidden" data-lazy-type="image" data-lazy-src="{{ listing.photos[0].link }}" alt="{{ listing.title }}" onerror="this.src='/assets/images/Property_Default.jpg'">
                        {% endif %}
                    </a>
                {% endif %}
                <div class="bl-floating-img">
                    <span
                        link="{{renderListingLink(listing)}}" 
                        listingid="{{listing.listingId}}" 
                        listingTypeId="{{ listing.listingTypeId }}" 
                        propertyTypeName="{{ listing.propertyTypeName }}"
                        price="{{ listing.priceVnd }}" bathroom="{{ listing.bathRooms }}" 
                        bedroom="{{ listing.bedRooms }}" stamptype="{{ listing.stampType }}" 
                        neighborhood="{{ listing.districtName }}"
                        object='{"id":{{listing.listingId}} }' 
                        class="span-liked btnlike 
                        {{ listing.stampType == 1 ? 'hidden' : '' }}
                        {{in_array(listing.listingId, cartFav) ? 'active' : '' }} save-listing save-listing-{{listing.listingId}}">
                        <i class="ic ic-like"></i>
                    </span>
                    <div class="bl-img-effect">
                        {% if(listing.vrLink <> null) %}
                            <span class="span-3d"><i class="ic ic-3d"></i></span>
                        {% endif %}
                        {% if(listing.is360 is defined and listing.is360) %}
                            <span class="span-360"><i class="ic ic-360"></i></span>
                        {% endif %}
                    </div>
                </div>
                {% if (listing.stampType == 5) %}
                    <div class="bl-special-custom">
                        <span>Đặc biệt</span>
                    </div>
                {% elseif (listing.stampType == 1 and listing.listingTypeId == 2) %}
                    <div class="bl-special-custom">
                        <span>Đã thuê</span>
                    </div>
                {% elseif (listing.stampType == 1 and listing.listingTypeId == 1) %}
                    <div class="bl-special-custom">
                        <span>Đã bán</span>
                    </div>
                {% endif %}
            </div>
            <div class="bl-info">
                <div class="bl-status">
                    {% if listing.stampType == 6 or listing.stampType == 5  %}
                        <span class="span-status verified tooltip-stamtype">Đã xác thực
                            <div class="bl-tooltip-status tooltiptext">
                                <span>Đã xác thực</span>
                                Đội ngũ vietnamgroove đã đến tận nơi để xác thực thông tin BĐS, chủ nhà, giấy tờ pháp lý & tư vấn định giá. Đảm bảo BĐS sẵn sàng giao dịch.
                                <a target="_blank" href="https://vietnamgroove.vn/tin-tuc/tai-sao-nen-chon-bat-dong-san-duoc-xac-thuc-tai-vietnamgroove">Xem thêm</a>
                            </div>
                        </span>
                    {% elseif (listing.stampType == 7) %}
                        <span class="span-status verifying tooltip-stamtype">Đang xác thực
                            <div class="bl-tooltip-status tooltiptext">
                                <span>Đang xác thực</span>
                                Đội ngũ vietnamgroove đang đến tận nơi để xác thực thông tin BĐS, chủ nhà, giấy tờ pháp lý & tư vấn định giá.
                                <a target="_blank" href="https://vietnamgroove.vn/tin-tuc/tai-sao-nen-chon-bat-dong-san-duoc-xac-thuc-tai-vietnamgroove">Xem thêm</a>
                            </div>
                        </span>
                    {% endif %}
                </div>
                <div class="bl-info-listing">
                    <a href="{{ renderListingLink(listing) }}">
                        <h2 class="h3-title-price">{{ listing.formatPrice }} <span>{{ listing.formatUnitPrice }}</span> </h2>
                    </a>
                    <a href="{{ renderListingLink(listing) }}">
                        <h3 class="p-info-listing">{{ listing.title|default("--") }}</h3>
                    </a>
                    <p class="p-location"> <i class="ic ic-address"></i> <a href="{{ renderListingLinkLevel(listing, 3) }}">{{ str_replace('Đường','Đ.',listing.streetName) }}</a>, <a href="{{ renderListingLinkLevel(listing, 2) }}">{{ listing.wardName }}</a>, <a href="{{ renderListingLinkLevel(listing, 1) }}">{{ listing.districtName }}</a> </p>
                    <a href="{{ renderListingLink(listing) }}">
                        <div class="bl-tilities">
                            <span><i class="ic ic-bath"></i>{{ listing.bathRooms|default("--") }}</span>
                            <span><i class="ic ic-bed"></i>{{ listing.bedRooms|default("--") }}</span>
                            <span><i class="ic ic-acreage"></i>{{ listing.formatSize|default("--") }}</span>
                            <span><i class="ic ic-compass"></i>{{ listing.directionName == 'Không xác định' ? '--' : listing.directionName|default("--") }}</span>
                        </div>
                    </a>
                    {% if(listing.projectId != null) %}
                        <div class="bl-project">
                            <a href="{{ renderLinkProject(listing) }}">{{ listing.projectName }}</a>
                        </div>
                    {% endif %}
                </div>
            </div>
        </div>
    {% endfor %}
</div>