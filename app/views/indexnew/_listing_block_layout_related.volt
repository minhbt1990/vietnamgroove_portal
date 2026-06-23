<a class="btn btn-allview btn-all-same-project" href="{{ urlDetailProject }}">Xem tất cả</a>
<div class="bl-same-project-list">
    <div class="row row-listing owl-carousel owl-theme s-dots s-nav" data-res="4,3,2,1" paramowl="margin=20">
        {% for index, listing in listings %}
            <div class="col-md-3 col-padding">
                <div class="item-listing listing-card">
                    <div class="bl-img">
                        <a href="{{ renderListingLink(listing) }}" class="img" title="{{ listing.title }}">
                            <img itemprop="image" class="owl-item {{ idx == 0 ? 'active' : '' }}" src="{{ listing.photos[0].link }}" alt="{{ listing.title }}" onerror="this.src='/assets/images/Property_Default.jpg'">
                        </a>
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
                                    save-listing save-listing-{{ listing.listingId }}">
                                </i>
                            </span>
                            <div class="bl-img-effect">
                                {% if img360 %}<span class="span-360"><i class="ic ic-360"></i></span>{% endif %}
                                {% if listing.vrLink %}<span class="span-3d"><i class="ic ic-3d"></i></span>{% endif %}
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
                            <a href="{{ renderListingLink(listing) }}" title="{{ listing.title }}">
                                {% if listing.listingTypeId === 2 %}
                                    <h3 class="h3-title-price">{{ listing.formatPrice }} / tháng</h3>
                                {% else %}
                                    <h3 class="h3-title-price">{{ listing.formatPrice }} <span class="average-price">{{ listing.formatUnitPrice }}</span></h3>
                                {% endif %}
                            </a>
                            <a href="{{ renderListingLink(listing) }}" title="{{ listing.title }}">
                                <h3 class="p-info-listing">{{ listing.title }}</h3>
                            </a>
                            <p class="p-location">
                                <i class="ic ic-address"></i> <a href="{{ renderListingLinkLevel(listing, 3) }}">{{ str_replace('Đường','Đ.',listing.streetName) }}</a>, <a href="{{ renderListingLinkLevel(listing, 2) }}">{{ listing.wardShortName }}</a>, <a href="{{ renderListingLinkLevel(listing, 1) }}">{{ listing.districtShortName }}</a>
                            </p>
                            <a href="{{ renderListingLink(listing) }}" title="{{ listing.title }}">
                                <div class="bl-tilities">
                                    <span><i class="ic ic-bath"></i>{{ listing.bathRooms|default("--") }}</span>
                                    <span><i class="ic ic-bed"></i>{{ listing.bedRooms|default("--") }}</span>
                                    <span><i class="ic ic-acreage"></i>{{ listing.formatSize|default("--") }}</span>
                                    <span><i class="ic ic-compass"></i>{{ listing.directionName|default("--") }}</span>
                                </div>
                            </a>
                        </div>
                        <div class="bl-project">
                            {% if listing.projectId %}
                                <a class="link-project" href="{{ renderLinkProject(listing) }}" title="{{ listing.projectName }}">{{ listing.projectName }}</a>
                            {% endif %}
                        </div>
                    </div>
                </div>
            </div>
        {% endfor %}
    </div>
</div>