<div class="mobile-home-v4">
    <div class="banner-home">
        <div class="owl-carousel s-dots s-auto s-loop">
            {% for index, banner in bannerHomeMobile %}
                <div class="block-imag-banner">
                    <img src="{{ banner.image }}" alt="banner vietnamgroove" />
                </div>
            {% endfor %}
        </div>
        <div class="div-search">
            <div class="row wmenu dataListingType">
                <a data-type="1" class="dataType active">Mua</a>
                <a data-type="2" class="dataType">Thuê</a>	
                <a data-type="99" class="dataType">Dự án</a>
            </div>
            <div class="bl-search">
                <div class="btn-search btn-search-common btnModal" data-modal="searchModal">
                    <input style="display: none;" type="password" name="disable_auto_suggest" />
                    <input class="find-prop" type="text" placeholder="Tìm kiếm bất động sản"/>
                    <i class="ic ic-search"></i>
                </div>
            </div>
        </div>
    </div>
    <main id="main">
        <!--quick action-->
        <div class="bds-quickaction">
            <div class="container">
                <div class="row">
                    <div class="col-3">
                        <div class="bl-icon">
                            <a href="/mua/nha/hcm">
                                <i class="ic ic-house-1"></i>Mua nhà
                            </a>
                        </div>
                    </div>
                    <div class="col-3">
                        <div class="bl-icon">
                            <a href="/thue/nha/hcm">
                                <i class="ic ic-house-2"></i>Thuê nhà
                            </a>
                        </div>
                    </div>
                    <div class="col-3">
                        <div class="bl-icon">
                            <a href="/mua/can-ho/hcm">
                                <i class="ic ic-house-3"></i>Mua <br> căn hộ
                            </a>
                        </div>
                    </div>
                    <div class="col-3">
                        <div class="bl-icon">
                            <a href="/thue/can-ho/hcm">
                                <i class="ic ic-house-4"></i>Thuê <br> căn hộ
                            </a>
                        </div>
                    </div>
                    <div class="col-3">
                        <div class="bl-icon">
                            <a href="/mua/dat-nen/hcm">
                                <i class="ic ic-house-5"></i>Mua đất <br> nền
                            </a>
                        </div>
                    </div>
                    <div class="col-3">
                        <div class="bl-icon">
                            <a href="/mua/dat-nen-du-an/hcm">
                                <i class="ic ic-house-6"></i>Mua đất <br> nền dự án
                            </a>
                        </div>
                    </div>
                    <div class="col-3">
                        <div class="bl-icon btnModal" data-modal="tuvanModal">
                            <i class="ic ic-house-7"></i>Yêu cầu <br> BĐS
                        </div>
                    </div>
                    <div class="col-3">
                        <div class="bl-icon">
                            <a href="tel:*4663">
                                <i class="ic ic-house-8"></i>Liên hệ <br> Hotline
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- promo special -->
        <div class="bl-special-offers">
            <div class="container">
                <h4 class="h4-title">Dịch vụ bất động sản</h4>
                <div class="div-special-offers">
                    {% for slider in sliderHome %}
                        <div class="item-promo">
                            {% if(slider.areas[0].link == '/quy-hoach') %}
                                <a href="/quy-hoach" target="_blank" class="improve-pricing"><img class="img-promo" src="{{ slider.image }}" alt="{{ slider.alt|default('vietnamgroove') }}" /></a>
                            {% else %}
                                <a href="{{ slider.areas[0].link }}"><img class="img-promo" src="{{ slider.image }}" alt="{{ slider.alt|default('vietnamgroove') }}" /></a>
                            {% endif %}
                        </div>
                    {% endfor %}
                </div>
            </div>
        </div>
        <!-- bđs mua / thuê -->
        <div class="bds-noibat">
            <div class="container">
                <h4 class="h4-title">Bất động sản nổi bật</h4>
                <div class="a-tab-type">
                    <a class="a-tab tab-block-hot block-buy active" data-type="1" data-href="/mua/nha/hcm">Mua bán</a>
                    <a class="a-tab tab-block-hot block-rent" data-type="2" data-href="/thue/can-ho/hcm">Cho thuê</a>
                </div>
                <div id="content-block-hot" class="row">
                    {% for index, listing in listings %}
                        <div class="col-6">
                            <div class="item-listing">
                                <div class="bl-img">
                                    {% if(!listing.isOwner and listing.useDefaultPhoto) %}
                                        <a href="{{ renderListingLink(listing) }}" class="img">
                                            <img src="/assets/images/Property_Default.jpg" alt="{{ listing.title }}" onerror="this.src='/assets/images/Property_Default.jpg'">
                                        </a>
                                    {% else %}
                                        <a href="{{ renderListingLink(listing) }}" class="img">
                                            <img src="{{ listing.photos[0].link }}" alt="{{ listing.title }}" onerror="this.src='/assets/images/Property_Default.jpg'">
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
                                            class="span-liked div-like 
                                            {{ listing.stampType == 1 ? 'hidden' : ''  }}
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
                                        {% if (listing.stampType == 1 and listing.listingTypeId == 2) %}
                                            <span class="span-status">Đã thuê</span>
                                        {% elseif (listing.stampType == 1 and listing.listingTypeId == 1) %}
                                            <span class="span-status">Đã bán</span>
                                        {% elseif listing.stampType == 6 or listing.stampType == 5  %}
                                            <span class="span-status verified">Đã xác thực</span>
                                            <div class="bl-tooltip-status">
                                                <span>Đã xác thực</span>
                                                Đội ngũ vietnamgroove đã đến tận nơi để xác thực thông tin BĐS, chủ nhà, giấy tờ pháp lý & tư vấn định giá. Đảm bảo BĐS sẵn sàng giao dịch.
                                                <a target="_blank" href="https://vietnamgroove.vn/tin-tuc/tai-sao-nen-chon-bat-dong-san-duoc-xac-thuc-tai-vietnamgroove">Xem thêm</a>
                                            </div>
                                        {% elseif (listing.stampType == 7) %}
                                            <span class="span-status verifying">Đang xác thực</span>
                                            <div class="bl-tooltip-status">
                                                <span>Đang xác thực</span>
                                                Đội ngũ vietnamgroove đang đến tận nơi để xác thực thông tin BĐS, chủ nhà, giấy tờ pháp lý & tư vấn định giá.
                                                <a target="_blank" href="https://vietnamgroove.vn/tin-tuc/tai-sao-nen-chon-bat-dong-san-duoc-xac-thuc-tai-vietnamgroove">Xem thêm</a>
                                            </div>
                                        {% endif %}
                                    </div>
                                    <div class="bl-info-listing">
                                        <a href="{{ renderListingLink(listing) }}">
                                            <h2 class="h3-title-price">{{ listing.formatPrice }} <span>{{ listing.formatUnitPrice }}</span> </h2>
                                        </a>
                                        <a href="{{ renderListingLink(listing) }}">
                                            <h3 class="p-info-listing">{{ listing.title|default("--") }}</h3>
                                        </a>
                                        <p class="p-location"> <i class="ic ic-address"></i><a href="{{ renderListingLinkLevel(listing, 3) }}">{{ str_replace('Đường','Đ.',listing.streetName) }}</a>, <a href="{{ renderListingLinkLevel(listing, 2) }}">{{ listing.wardName }}</a>, <a href="{{ renderListingLinkLevel(listing, 1) }}">{{ listing.districtName }}</a> </p>
                                        <a href="{{ renderListingLink(listing) }}">
                                            <div class="bl-tilities">
                                                <span><i class="ic ic-bath"></i>{{ listing.bathRooms|default("--") }}</span>
                                                <span><i class="ic ic-bed"></i>{{ listing.bedRooms|default("--") }}</span>
                                                <span><i class="ic ic-acreage"></i>{{ listing.formatSize|default("--") }}</span>
                                            </div>
                                        </a>
                                        {% if(listing.projectId != null) %}
                                            <div class="bl-project"><a href="{{ renderLinkProject(listing) }}">{{ listing.projectName }}</a></div>
                                        {% endif %}
                                    </div>
                                </div>
                            </div>
                        </div>
                    {% endfor %}
                </div>
                <div class="row">
                    <div class="col-12">
                        <button id="btn-view-all-hot" class="btn btn-readmore-full">Xem tất cả</button>
                    </div>
                </div>
            </div>
        </div>
        <!-- dự án nổi bật -->
        <div class="duan-noibat">
            <div class="container">
                <h4 class="h4-title">Dự án bất động sản</h4>
                <div class="div-project-hot">
                    {% for listing in projectKeys %}
                        <div class="item-project-hot">
                            <div class="item-listing item-popular">
                                <div class="bl-img">
                                    <a href="{{ renderLinkProject(listing) }}" class="img">
                                        <img class="lazy-hidden" data-lazy-type="image" data-lazy-src="{{ listing.photo.link }}" alt="{{ listing.projectName }}" onerror="this.src='/assets/images/Property_Default.jpg'"/>
                                    </a>
                                </div>
                                <div class="bl-info">
                                    <div class="bl-info-listing">
                                        <a href="{{ renderLinkProject(listing) }}">
                                            <h3 class="h3-title-price">
                                                {% if(listing.minPriceSale == listing.maxPriceSale ) %}
                                                    {% if listing.minPriceSale == 0 %}
                                                        Giá đang cập nhật
                                                    {% else %}
                                                        Giá từ {{ renderPriceNotUnitRound(listing.minPriceSale) }} tỷ/căn
                                                    {% endif %}
                                                {% else %}
                                                    Giá từ {{ renderPriceNotUnitRound(listing.minPriceSale) }} ~ {{ renderPriceNotUnitRound(listing.maxPriceSale) }} tỷ/căn
                                                {% endif %}
                                            </h3>
                                            <p class="p-info-listing">{{ listing.projectName }}</p>
                                            <p class="p-location"> <i class="ic ic-address"></i>{{ listing.address }}</p>
                                            <p class="p-location p-scale"> <i class="ic ic-scale"></i>Quy mô: {{ listing.numberOfBlocks }} Block / {{ listing.numberOfUnits }} căn</p>
                                            <p class="p-location p-investor"> <i class="ic ic-investor"></i> Chủ đầu tư: {{ listing.investorName|default("Đang cập nhật") }}</p>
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
                    {% endfor %}
                </div>
                <div class="row">
                    <div class="col-12 col-btn">
                        <a href="/du-an/hcm"><button class="btn btn-readmore-full">Xem tất cả</button></a>
                    </div>
                </div>
            </div>
        </div>
        <!-- thông tin neighborhood -->
        <div class="tienich-khuvuc">
            <div class="container">
                <h4 class="h4-title">Thông tin tiện ích trong khu vực</h4>
                <div class="bl-tienich">
                    {% for districtNeighboor in districtNeighboors %}
                        <div class="item-tienich bl-large">
                            {% for idx, item in districtNeighboor if idx == 0 %}
                                <a href="{{ item.linkPortal }}" class="bl-img">
                                    <div class="districts">
                                        <img class="lazy-hidden" data-lazy-type="image" data-lazy-src="{{ item.bannerImageShared }}" alt="{{ item.title }}">
                                        <div class="info-district">
                                            <p class="name-district">{{ item.districtName }}</p>
                                            <p class="total-district">Tổng điểm: {{ item.coverage }}</p>
                                        </div>
                                        <p class="btn-discover">Khám phá <i class="ic-discover"></i></p>
                                    </div>
                                </a>
                            {% endfor %}
                        </div>
                        <div class="item-tienich bl-small">
                            {% for idx, item in districtNeighboor if idx == 1 %}
                                <a href="{{ item.linkPortal }}" class="bl-img">
                                    <div class="districts">
                                        <img class="lazy-hidden" data-lazy-type="image" data-lazy-src="{{ item.bannerImageShared }}" alt="{{ item.title }}">
                                        <div class="info-district">
                                            <p class="name-district">{{ item.districtName }}</p>
                                            <p class="total-district">Tổng điểm: {{ item.coverage }}</p>
                                        </div>
                                        <p class="btn-discover">Khám phá <i class="ic-discover"></i></p>
                                    </div>
                                </a>
                            {% endfor %}
                            {% for idx, item in districtNeighboor if idx == 2 %}
                                <a href="{{ item.linkPortal }}" class="bl-img">
                                    <div class="districts">
                                        <img class="lazy-hidden" data-lazy-type="image" data-lazy-src="{{ item.bannerImageShared }}" alt="{{ item.title }}">
                                        <div class="info-district">
                                            <p class="name-district">{{ item.districtName }}</p>
                                            <p class="total-district">Tổng điểm: {{ item.coverage }}</p>
                                        </div>
                                        <p class="btn-discover">Khám phá <i class="ic-discover"></i></p>
                                    </div>
                                </a>
                            {% endfor %}
                        </div>
                    {% endfor %}
                </div>
            </div>
        </div>
        <!-- seo district -->
        <div class="seo-district">
            <div class="container">
                <h4 class="h4-title">Tìm kiếm bất động sản trong khu vực</h4>
                <div class="bl-seo">
                    <div class="panel-group panel-seo" id="panel-seo-district" role="tablist" aria-multiselectable="true">
                        <div class="panel panel-default">
                            <div class="panel-heading" role="tab" id="headingPurchase">
                                <h4 class="panel-title">
                                    <a class="collapsed" role="button" data-toggle="collapse" href="#collapsePurchase" aria-expanded="false" aria-controls="collapsePurchase">
                                        BĐS Mua Bán <i class="ic-dropdown"></i>
                                    </a>
                                </h4>
                            </div>
                            <div id="collapsePurchase" class="panel-collapse collapse" role="tabpanel" aria-labelledby="headingPurchase">
                                <div class="panel-body">
                                    <ul class="ul-district">
                                        <li><a href="/mua/nha/hcm/quan-1">Mua bán nhà Quận 1</a></li>
                                        <li><a href="/mua/nha/hcm/quan-2">Mua bán nhà Quận 2</a></li>
                                        <li><a href="/mua/nha/hcm/quan-3">Mua bán nhà Quận 3</a></li>
                                        <li><a href="/mua/nha/hcm/quan-4">Mua bán nhà Quận 4</a></li>
                                        <li><a href="/mua/nha/hcm/quan-5">Mua bán nhà Quận 5</a></li>
                                        <li><a href="/mua/nha/hcm/quan-6">Mua bán nhà Quận 6</a></li>
                                        <li><a href="/mua/nha/hcm/quan-7">Mua bán nhà Quận 7</a></li>
                                        <li><a href="/mua/nha/hcm/quan-8">Mua bán nhà Quận 8</a></li>
                                        <li><a href="/mua/nha/hcm/quan-9">Mua bán nhà Quận 9</a></li>
                                        <li><a href="/mua/nha/hcm/quan-10">Mua bán nhà Quận 10</a></li>
                                        <li><a href="/mua/nha/hcm/quan-11">Mua bán nhà Quận 11</a></li>
                                        <li><a href="/mua/nha/hcm/quan-12">Mua bán nhà Quận 12</a></li>
                                        <li><a href="/mua/nha/hcm/quan-binh-thanh">Mua bán nhà Bình Thạnh</a></li>
                                        <li><a href="/mua/nha/hcm/quan-binh-tan">Mua bán nhà Bình Tân</a></li>
                                        <li><a href="/mua/nha/hcm/quan-go-vap">Mua bán nhà Gò Vấp</a></li>
                                        <li><a href="/mua/nha/hcm/quan-phu-nhuan">Mua bán nhà Phú Nhuận</a></li>
                                        <li><a href="/mua/nha/hcm/quan-tan-binh">Mua bán nhà Tân Bình</a></li>
                                        <li><a href="/mua/nha/hcm/quan-tan-phu">Mua bán nhà Tân Phú</a></li>
                                        <li><a href="/mua/nha/hcm/quan-thu-duc">Mua bán nhà Thủ Đức</a></li>
                                        <li><a href="/mua/nha/hcm/quan-binh-chanh">Mua bán nhà Bình Chánh</a></li>
                                        <li><a href="/mua/nha/hcm/quan-hoc-mon">Mua bán nhà Hóc Môn</a></li>
                                        <li><a href="/mua/nha/hcm/quan-nha-be">Mua bán nhà Nhà Bè</a></li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                        <div class="panel panel-default">
                            <div class="panel-heading" role="tab" id="headingRent">
                                <h4 class="panel-title">
                                    <a class="collapsed" role="button" data-toggle="collapse" href="#collapseRent" aria-expanded="false" aria-controls="collapseRent">
                                        BĐS Cho Thuê <i class="ic-dropdown"></i>
                                    </a>
                                </h4>
                            </div>
                            <div id="collapseRent" class="panel-collapse collapse" role="tabpanel" aria-labelledby="headingRent">
                                <div class="panel-body">
                                    <ul class="ul-district">
                                        <li><a href="/thue/nha/hcm/quan-1">Cho thuê nhà Quận 1</a></li>
                                        <li><a href="/thue/nha/hcm/quan-2">Cho thuê nhà Quận 2</a></li>
                                        <li><a href="/thue/nha/hcm/quan-3">Cho thuê nhà Quận 3</a></li>
                                        <li><a href="/thue/nha/hcm/quan-4">Cho thuê nhà Quận 4</a></li>
                                        <li><a href="/thue/nha/hcm/quan-5">Cho thuê nhà Quận 5</a></li>
                                        <li><a href="/thue/nha/hcm/quan-6">Cho thuê nhà Quận 6</a></li>
                                        <li><a href="/thue/nha/hcm/quan-7">Cho thuê nhà Quận 7</a></li>
                                        <li><a href="/thue/nha/hcm/quan-8">Cho thuê nhà Quận 8</a></li>
                                        <li><a href="/thue/nha/hcm/quan-9">Cho thuê nhà Quận 9</a></li>
                                        <li><a href="/thue/nha/hcm/quan-10">Cho thuê nhà Quận 10</a></li>
                                        <li><a href="/thue/nha/hcm/quan-11">Cho thuê nhà Quận 11</a></li>
                                        <li><a href="/thue/nha/hcm/quan-12">Cho thuê nhà Quận 12</a></li>
                                        <li><a href="/thue/nha/hcm/quan-binh-thanh">Cho thuê nhà Bình Thạnh</a></li>
                                        <li><a href="/thue/nha/hcm/quan-binh-tan">Cho thuê nhà Bình Tân</a></li>
                                        <li><a href="/thue/nha/hcm/quan-go-vap">Cho thuê nhà Gò Vấp</a></li>
                                        <li><a href="/thue/nha/hcm/quan-phu-nhuan">Cho thuê nhà Phú Nhuận</a></li>
                                        <li><a href="/thue/nha/hcm/quan-tan-binh">Cho thuê nhà Tân Bình</a></li>
                                        <li><a href="/thue/nha/hcm/quan-tan-phu">Cho thuê nhà Tân Phú</a></li>
                                        <li><a href="/thue/nha/hcm/quan-thu-duc">Cho thuê nhà Thủ Đức</a></li>
                                        <li><a href="/thue/nha/hcm/quan-binh-chanh">Cho thuê nhà Bình Chánh</a></li>
                                        <li><a href="/thue/nha/hcm/quan-hoc-mon">Cho thuê nhà Hóc Môn</a></li>
                                        <li><a href="/thue/nha/hcm/quan-nha-be">Cho thuê nhà Nhà Bè</a></li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                        <div class="panel panel-default">
                            <div class="panel-heading" role="tab" id="headingProject">
                                <h4 class="panel-title">
                                    <a class="collapsed" role="button" data-toggle="collapse" href="#collapseProject" aria-expanded="false" aria-controls="collapseProject">
                                        Danh sách Dự Án <i class="ic-dropdown"></i>
                                    </a>
                                </h4>
                            </div>
                            <div id="collapseProject" class="panel-collapse collapse" role="tabpanel" aria-labelledby="headingProject">
                                <div class="panel-body">
                                    <ul class="ul-district">
                                        <li><a href="/du-an/hcm/quan-7/an-gia-riverside-id103">An Gia Riverside</a></li>
                                        <li><a href="/du-an/hcm/quan-7/an-gia-skyline---phu-thuan-id412">An Gia Skyline</a></li>
                                        <li><a href="/du-an/hcm/quan-8/carina-plaza-id376">Carina Plaza</a></li>
                                        <li><a href="/du-an/hcm/quan-tan-phu/celadon-city-tan-phu-id319">Celadon City</a></li>
                                        <li><a href="/du-an/hcm/quan-8/city-gate-tower-id627">City Gate Tower</a></li>
                                        <li><a href="/du-an/hcm/quan-go-vap/cityland-park-hills-id427">Cityland Park Hills</a></li>
                                        <li><a href="/du-an/hcm/quan-phu-nhuan/golden-mansion-apartment-id630">Golden Mansion</a></li>
                                        <li><a href="/du-an/hcm/quan-10/ha-do-centrosa-garden-id253">Hà Đô Centrosa</a></li>
                                        <li><a href="/du-an/hcm/quan-6/him-lam-cho-lon-id298">Him Lam Chợ Lớn</a></li>
                                        <li><a href="/du-an/hcm/quan-7/chung-cu-lacasa-id764">La Casa</a></li>
                                        <li><a href="/du-an/hcm/quan-2/masteri-an-phu-id163">Masteri An Phú</a></li>
                                        <li><a href="/du-an/hcm/quan-2/masteri-thao-dien-id115">Masteri Thảo Điền</a></li>
                                        <li><a href="/du-an/hcm/quan-12/prosper-plaza-id148">Prosper Plaza</a></li>
                                        <li><a href="/du-an/hcm/quan-9/safira-khang-dien-id379">Safira Khang Điền</a></li>
                                        <li><a href="/du-an/hcm/huyen-binh-chanh/sai-gon-mia-id596">Sài Gòn Mia</a></li>
                                        <li><a href="/du-an/hcm/quan-binh-thanh/can-ho-saigon-pearl-id145">Saigon Pearl</a></li>
                                        <li><a href="/du-an/hcm/quan-7/sunrise-city-id672">Sunrise City</a></li>
                                        <li><a href="/du-an/hcm/huyen-nha-be/sunrise-riverside-id31">Sunrise Riverside</a></li>
                                        <li><a href="/du-an/hcm/quan-2/the-sun-avenue-apartment-id151">The Sun Avenue</a></li>
                                        <li><a href="/du-an/hcm/quan-12/topaz-home-plaza-id160">Topaz Home</a></li>
                                        <li><a href="/du-an/hcm/quan-binh-thanh/vinhomes-central-park-id97">Vinhomes Central Park</a></li>
                                        <li><a href="/du-an/hcm/quan-1/vinhomes-golden-river-ba-son-id208">Vinhomes Golden River</a></li>
                                        <li><a href="/du-an/hcm/quan-6/viva-riverside-id65">Viva Riverside</a></li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>
</div>
<!-- dream house mobile -->
{% include "indexnew/modal/_dream_house.volt" %}
<!--  -->