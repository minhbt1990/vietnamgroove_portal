<!-- banner + searchBar -->
<section id="banner-home" class="sec banner-home">
    <div class="owl-carousel s-dots s-auto s-loop">
        {% for index, banner in bannerHomePC %}
            <div class="block-imag-banner">
                <img src="{{ banner.image }}" alt="banner vietnamgroove" />
            </div>
        {% endfor %}
    </div>
    <div class="container clearfix">
        <div class="sec-filter-house">
            <img class="banner-text" src="/assets/modules/homepage/images/nentangbds.svg" alt="vietnamgroove"/>
            <div class="cttab filter-house">
                <div class="type-listing-home">
                    <div class="item search-type search-buy {{ listingTypeIdSearch == 1 ? 'active' : '' }}" data-value="1">
                        <span>Mua</span>
                    </div>
                    <div class="item search-type search-rent {{ listingTypeIdSearch == 2 ? 'active' : '' }}" data-value="2">
                        <span>Thuê</span>
                    </div>
                    <div class="item search-type search-project {{ listingTypeIdSearch == 99 ? 'active' : '' }}" data-value="99">
                        <span>Dự án</span>
                    </div>
                </div>
                <div class="tab-content">
                    <div class="active">
                        <div class="tab-inner">
                            <div class="search-muaban group-range-price">
								<span id="search-advance" class="btn-advance-search">Tìm kiếm nâng cao</span>
								<input style="display: none;" type="password" name="disable_auto_suggest" />
                                <div class="topfilter input-group">
                                    <div class="row center grid-space-0 search-lisiting">
                                        <div class="col-md-5 col-property">

                                            <select class="select style-0 property_type" name="property_type" id="select-property" multiple="multiple">
                                                {% for cat in propertyTypes[1] %}
                                                    <optgroup label="{{cat.categoryTypeName}}" class="opt-group">
                                                        {% for propType in cat.propertyTypes %}
                                                            <option value="{{ propType.propertyTypeId }}">{{propType.propertyTypeName}}</option>
                                                        {% endfor %}
                                                    </optgroup>
                                                {% endfor %}
                                            </select>

                                            <div class="dropdown dropdown-search buy-rent div-select" id="select-type-price" style="display: none;">
                                                <button class="btn-select dropdown-toggle" type="button" id="dropdow_typeprice" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">Cho thuê</button>
                                                <div class="dropdown-menu" aria-labelledby="dropdow_typeprice">
                                                    <ul class="ul-check-radio i-radio">
                                                        <li>
                                                            <input data-text="Cho Thuê" class="typeprice" type="radio" id="typeprice-rent" name="selectprice" data-min="0" data-max="150" data-step="1" data-text="Triệu" value="2" />
                                                            <label for="typeprice-rent">Cho thuê</label>
                                                        </li>
                                                        <li>
                                                            <input data-text="Mua Bán" class="typeprice" type="radio" id="typeprice-buy" name="selectprice" data-min="0" data-max="15" data-step="1" data-text="Tỷ" value="1" />
                                                            <label for="typeprice-buy">Mua Bán</label>
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-7">
                                            <input type="text" id="search_text" name="search_text" autocomplete="off" class="input search-text" placeholder="Nhập địa chỉ cần tìm kiếm" />
                                        </div>
                                        <input id="price-from" name="price-from" class="price-input-1 input price-from" placeholder="Giá từ" value="" type="hidden">
                                        <input id="price-to" name="price-to" class="price-input-2 input price-to" placeholder="Giá đến" value="" type="hidden">
                                        <input id="size-from" name="size-from" class="size-input-1 input size-from" placeholder="Diện tích từ" value="" type="hidden">
                                        <input id="size-to" name="size-to" class="size-input-2 input size-to" placeholder="Diện tích đến" value="" type="hidden">
                                    </div>
                                    <span class="input-group-addon none">
                                        <span class="btn" id="apply-search">Tìm kiếm</span>
                                    </span>
                                </div>
                                <div class="bl-s-filter">
                                    <form id="form-search-buy">
                                        <div class="row">
                                            <!-- -1 .khoảng giá -->
                                            <div class="col-md-3 col-price">
                                                <div class="dropdown dropdown-search price chart">
                                                    <button class="btn-select dropdown-toggle" type="button" id="title-price" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">Khoảng giá</button>
                                                    <div class="dropdown-menu" aria-labelledby="title-price">
                                                        <p class="p-title chart title-price-slide">Khoảng giá (tỷ)</p>
                                                        <div class="div-chart chart">
                                                            <input id="range-slide-price" class="price-range-input" data-min="0" data-max="15" data-from="0" data-to="15" data-step="1"/>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <!-- 0 .phòng tắm -->
                                            <div class="col-md-3 col-bath-container">
                                                <div class="dropdown dropdown-search bathroom">
                                                    <button class="btn-select dropdown-toggle" type="button" id="dropdown_bathroom" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">Phòng tắm</button>
                                                    <div class="dropdown-menu radio-group" aria-labelledby="dropdown_bathroom">
                                                        <p class="p-title">Số phòng tắm</p>
                                                        <div class="toggle-radio">
                                                            <input class="select-bathroom" type="radio" name="bath-value" id="bathroom_all" value="" checked>
                                                            <label for="bathroom_all">Tất cả</label>

                                                            <input class="select-bathroom" type="radio" name="bath-value" id="bathroom_1" value="1">
                                                            <label for="bathroom_1">1</label>

                                                            <input class="select-bathroom" type="radio" name="bath-value" id="bathroom_2" value="2">
                                                            <label for="bathroom_2">2</label>

                                                            <input class="select-bathroom" type="radio" name="bath-value" id="bathroom_3" value="3">
                                                            <label for="bathroom_3">3</label>

                                                            <input class="select-bathroom" type="radio" name="bath-value" id="bathroom_4" value="4">
                                                            <label for="bathroom_4">4</label>

                                                            <input class="select-bathroom" type="radio" name="bath-value" id="bathroom_5" value="5">
                                                            <label for="bathroom_5">5+</label>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <!-- 1. phòng ngủ -->
                                            <div class="col-md-3 col-bed-container">
                                                <div class="dropdown dropdown-search bedroom">
                                                    <button class="btn-select dropdown-toggle" type="button" id="dropdown_bedroom" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">Phòng ngủ</button>
                                                    <div class="dropdown-menu radio-group" aria-labelledby="dropdown_bedroom">
                                                        <p class="p-title">Số phòng ngủ</p>
                                                        <div class="toggle-radio">
                                                            <input class="select-bedroom" type="radio" name="bed-value" id="bedroom_all" value="" checked>
                                                            <label for="bedroom_all">Tất cả</label>

                                                            <input class="select-bedroom" type="radio" name="bed-value" id="bedroom_1" value="1">
                                                            <label for="bedroom_1">1</label>

                                                            <input class="select-bedroom" type="radio" name="bed-value" id="bedroom_2" value="2">
                                                            <label for="bedroom_2">2</label>

                                                            <input class="select-bedroom" type="radio" name="bed-value" id="bedroom_3" value="3">
                                                            <label for="bedroom_3">3</label>

                                                            <input class="select-bedroom" type="radio" name="bed-value" id="bedroom_4" value="4">
                                                            <label for="bedroom_4">4</label>

                                                            <input class="select-bedroom" type="radio" name="bed-value" id="bedroom_5" value="5">
                                                            <label for="bedroom_5">5+</label>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <!-- 2. diện tích -->
                                            <div class="col-md-3 col-size" style="display: none;">
                                                <div class="dropdown dropdown-search acreage chart">
                                                    <button class="btn-select dropdown-toggle" type="button" id="title-size" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">Diện tích</button>
                                                    <div class="dropdown-menu" aria-labelledby="title-size">
                                                        <p class="p-title chart">Diện tích (m<sup>2</sup>)</p>
                                                        <div class="div-chart chart">
                                                            <input id="range-slide-size" class="size-range-input" data-min="0" data-max="500" data-from="0" data-to="500" data-step="20"/>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <!-- tiến độ dự án -->
                                            <div class="col-md-3 col-progress-project" style="display: none;">
                                                <select class="select style-0" id="dropdown_progress" name="progress[]" multiple="">
                                                    <option value="43">Sắp mở bán</option>
                                                    <option value="44">Đã hoàn thành</option>
                                                </select>
                                            </div>
                                            <!-- năm xây dựng dự án -->
                                            <div class="col-md-3 col-year-build" style="display: none;">
                                                <div class="dropdown dropdown-search year">
                                                    <button class="btn-select dropdown-toggle" type="button" id="dropdown_year" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">Năm xây dựng</button>
                                                    <div class="dropdown-menu" aria-labelledby="dropdown_year">
                                                        <ul class="ul-check-radio i-radio" id="select-year">
                                                            {% for i in date('Y')..date('Y')-10 %}
                                                                <li>
                                                                    <input data-text="{{ i }}" class="select-year" type="radio" id="year-{{ i }}" name="select_year" value="{{ i }}" />
                                                                    <label for="year-{{ i }}">{{ i }}</label>
                                                                </li>
                                                            {% endfor %}
                                                        </ul>
                                                    </div>
                                                </div>
                                            </div>

                                            

                                            <!-- vị trí : mặt tiền/hẻm-->
                                            <div class="col-md-3 col-position-search" style="display: none;">
                                                <div class="dropdown dropdown-search location">
                                                    <button class="btn-select dropdown-toggle" type="button" id="dropdown_location" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">Vị trí</button>
                                                    <div class="dropdown-menu" aria-labelledby="dropdown_location">
                                                        <ul class="ul-check-radio i-radio">
                                                            <li>
                                                                <input class="select-position" data-text="Mặt tiền" type="radio" id="position_1" name="is_front_alley" value="0">
                                                                <label for="position_1">Mặt tiền</label>
                                                            </li>
                                                            <li>
                                                                <input class="select-position" data-text="Hẻm" type="radio" id="position_2" name="is_front_alley" value="1">
                                                                <label for="position_2">Hẻm</label>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                </div>
                                            </div>

                                            <!-- hướng -->
                                            <div class="col-md-3 col-direction" style="display: none;">
                                                <select class="select style-0 direction" id="select-direction" name="direction[]" multiple="">
                                                    {% for direction in directions %}
                                                        <option value="{{ direction.directionId }}">{{ direction.directionName }}</option>
                                                    {% endfor %}
                                                </select>
                                            </div>

                                            <!-- tình trạng -->
                                            <div class="col-md-3 col-rented-ccch" style="display: none;">
                                                <select class="select style-0" id="select-status" name="status_listing[]" multiple="">
                                                    <option value="5">Đặc biệt</option>
                                                    <option value="6">Đã xác thực</option>
                                                    <option value="7">Đang xác thực</option>
                                                    <option value="1">Đã bán</option>
                                                </select>
                                            </div>

                                            <!-- loại nội dung : 3D tour -->
                                            <div class="col-md-3 col-virtual" style="display: none;">
                                                <div class="dropdown dropdown-search virtual">
                                                    <button class="btn-select dropdown-toggle" type="button" id="dropdown_virtual" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">Loại nội dung</button>
                                                    <div class="dropdown-menu radio-group" aria-labelledby="dropdown_virtual">
                                                        <p class="p-title">Loại nội dung</p>
                                                        <div class="toggle-radio">
                                                            <input class="select-virtual" type="radio" name="virtual_touring" id="virtual_all" value="">
                                                            <label for="virtual_all">Tất cả</label>

                                                            <input data-text="3D Tour" class="select-virtual" type="radio" name="virtual_touring" id="virtual_1" value="1">
                                                            <label for="virtual_1">3D Tour</label>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>

                                        </div>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
<!-- quick action-->
<section class="sec-tb sec-h-1 bg-white group-ef lazy-hidden bds-quickaction">
    <div class="container">
        <div class="bl-icon">
            <a href="/mua/nha/hcm">
                <i class="ic ic-house-1"></i>Mua nhà
            </a>
        </div>
        <div class="bl-icon">
            <a href="/thue/nha/hcm">
                <i class="ic ic-house-2"></i>Thuê nhà
            </a>
        </div>
        <div class="bl-icon">
            <a href="/mua/can-ho/hcm">
                <i class="ic ic-house-3"></i>Mua <br> căn hộ
            </a>
        </div>
        <div class="bl-icon">
            <a href="/thue/can-ho/hcm">
                <i class="ic ic-house-4"></i>Thuê <br> căn hộ
            </a>
        </div>
        <div class="bl-icon">
            <a href="/mua/dat-nen/hcm">
                <i class="ic ic-house-5"></i>Mua đất <br> nền
            </a>
        </div>
        <div class="bl-icon">
            <a href="/mua/dat-nen-du-an/hcm">
                <i class="ic ic-house-6"></i>Mua đất <br> nền dự án
            </a>
        </div>
        <div class="bl-icon btnModal" data-modal="contactModal">
            <i class="ic ic-house-7"></i>Yêu cầu <br> BĐS
        </div>
        <div class="bl-icon">
            <a href="tel:*4663">
                <i class="ic ic-house-8"></i>Liên hệ <br> Hotline
            </a>
        </div>
    </div>
</section>
<section class="sec-tb sec-h-1 bg-white group-ef lazy-hidden bds-noibat">
    <div class="container">
        <div class="entry-head head-1">
            <h2 class="ht efch-1 ef-tx-t h2-title-new">Dịch vụ bất động sản</h2>
            <a href="/dich-vu" class="btn btn-all btn-viewall">Xem tất cả</a>
        </div>
        <div class="div-special-offers owl-carousel s-nav nav-2" data-res="4,3,2,1" paramowl="margin=24">
            {% for slider in sliderHome %}
                <div class="slider-home">
                    {% if(slider.areas[0].link == '/quy-hoach') %}
                        <a href="/quy-hoach" target="_blank" class="improve-pricing"><img src="{{ slider.image }}" alt="{{ slider.alt|default('vietnamgroove') }}" /></a>
                    {% else %}
                        <a href="{{ slider.areas[0].link }}"><img src="{{ slider.image }}" alt="{{ slider.alt|default('vietnamgroove') }}" /></a>
                    {% endif %}
                </div>
            {% endfor %}
        </div>
    </div>
</section>
<!-- mua bán bđs -->
<section class="sec-tb sec-h-1 sec-listing bg-white group-ef lazy-hidden bds-muaban">
    <div class="container">
        <div class="entry-head head-2">
            <h2 class="ht efch-1 ef-tx-t h2-title-new">MUA BÁN BẤT ĐỘNG SẢN</h2>
            <a class="btn btn-all btn-viewall view-all-buy-items">Xem tất cả</a>
        </div>
        <div class="cttab">
            <div class="owl-carousel s-width s-drag  s-nav  nav-p-1 type-listing" paramowl="margin=25">
                <div class="item-district-buy item i-m-tab active" data-index="0" data-href="/mua/nha/hcm">Tất cả</div>
                {% for index, district in locations if index > 0 %}
                    <div class="item-district-buy item i-m-tab" data-index="{{ index }}" data-district_id="{{ district.id }}" data-href="/{{ district.buySlug }}">{{ district.name }}</div>
                {% endfor %}
            </div>
            <div class="tab-content">
                <div class="active">
                    <div class="tab-inner">
                        <div id="bds-buysell">
                            <div class="list-layout-0 owl-carousel s-nav nav-2" data-res="4,3,2,1" paramowl="margin=24">
                                <!-- listing block buy district -->
                                {% for index, listing in buyListings %}
                                    {% include 'indexnew/_listing_block_hot' with ["listing" : listing, "index" : index, "isLast": loop.last, 'type':'listing_by_type', 'isHome': isHome] %}
                                {% endfor %}
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div> 
    </div>
</section>
<!-- mua bán bđs -->
<section class="sec-tb sec-h-1 sec-listing bg-white group-ef lazy-hidden bds-chothue">
    <div class="container">
        <div class="entry-head head-2">
            <h2 class="ht efch-1 ef-tx-t h2-title-new">CHO THUÊ BẤT ĐỘNG SẢN</h2>
            <a class="btn btn-all btn-viewall view-all-rent-items">Xem tất cả</a>
        </div>
        <div class="cttab">
            <div class="owl-carousel s-width s-drag s-nav nav-p-1 type-listing" paramowl="margin=25">
                <div class="item-district-rent item i-m-tab active" data-index="0" data-href="/thue/can-ho/hcm">Tất cả</div>
                {% for index, district in locations if index > 0 %}
                    <div class="item-district-rent item i-m-tab" data-index="{{ index }}" data-district_id="{{ district.id }}" data-href="/{{ district.rentSlug }}">{{ district.name }}</div>
                {% endfor %}
            </div>
            <div class="tab-content">
                <div class="active">
                    <div class="tab-inner">
                        <div id="bds-rentsell">
                            <div class="list-layout-0 owl-carousel s-nav nav-2" data-res="4,3,2,1" paramowl="margin=24">
                                <!-- listing block rent district -->
                                {% for index, listing in rentListings %}
                                    {% include 'indexnew/_listing_block_hot' with ["listing" : listing, "index" : index, "isLast": loop.last, 'type':'listing_by_type', 'isHome': isHome] %}
                                {% endfor %}
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div> 
    </div>
</section>

<!-- ds dự án -->
<section class="bl-padding-rewrite sec-tb sec-h-1 sec-listing bg-white group-ef lazy-hidden ds-duan">
    <div class="container">
        <div class="entry-head head-2">
            <h2 class="ht efch-1 ef-tx-t h2-title-new">DỰ ÁN BẤT ĐỘNG SẢN</h2>
            <a href="/du-an/hcm" class="btn btn-all btn-viewall">Xem tất cả</a>
        </div>
        <div class="tab-content listing-duan owl-carousel s-nav nav-2" data-res="3,2,1" paramowl="margin=20">
            {% for listing in projectKeys %}
                <div class="col-md-4">
                    <div class="item-listing item-popular">
                        <div class="bl-img">
                            <a href="{{ renderLinkProject(listing) }}" class="img">
                                <img class="lazy-hidden" data-lazy-type="image" data-lazy-src="{{ listing.photo.link }}" alt="{{ listing.projectName }}" onerror="this.src='/assets/images/Property_Default.jpg'">
                            </a>
                        </div>
                        <div class="bl-info">
                            <div class="bl-info-listing">
                                <a href="{{ renderLinkProject(listing) }}" title="{{ listing.projectName }}">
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
        <div class="s-filter">
            <div class="row">
                <div class="col-md-10">
                    <div class="row">
                        <div class="col-md-4">
                            <h5 class="title">Tìm dự án Theo khu vực</h5>
                        </div>
                        <div class="col-md-4">
                            <select class="select typescholl" name="typescholl" id="sel-city-search">
                                <option value="1" selected>Thành Phố Hồ Chí Minh</option>
                            </select>
                        </div>
                        <div class="col-md-4">
                            <select class="select" id="sel-district-search">
                                <option value="" selected>Quận / Huyện</option>
                                {% for index, location in locations if index > 0 %}
                                    <option value="{{ renderLinkProjectDistrict(location.name) }}">{{ location.name }}</option>
                                {% endfor %}
                            </select> 
                        </div>
                    </div>
                </div>
                <div class="col-md-2">
                    <div class="wbtn">
                        <button class="btn btn-all search-projects">Tìm kiếm</button>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
<!--tiện ích khu vực-->
<section class="bl-padding-rewrite sec-tb sec-h-1 sec-listing bg-white group-ef lazy-hidden tienich-khuvuc">
    <div class="container">
        <div class="entry-head head-2">
            <h2 class="ht efch-1 ef-tx-t h2-title-new">THÔNG TIN TIỆN ÍCH TRONG KHU VỰC</h2>
        </div>
        <div class="list-layout-0 owl-carousel s-nav nav-2" data-res="1" stagepadding="50" paramowl="margin=25">
            {% for districtNeighboor in districtNeighboors %}
                <div class="item-district-neighborhood row">
                    {% for index, itemArray in array_chunk(districtNeighboor,3) %}
                        {% if(index == 0) %}
                            <div class="col-md-6">
                                <div class="bl-tienich">
                                    <div class="row">
                                        <div class="col-md-6 bl-large">
                                            {% for idx, item in itemArray if idx == 0 %}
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
                                        <div class="col-md-6 bl-small">
                                            {% for idx, item in itemArray if idx == 1 %}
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
                                            {% for idx, item in itemArray if idx == 2 %}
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
                                    </div>
                                </div>
                            </div>
                        {% endif %}
                        {% if(index == 1) %}
                            <div class="col-md-6">
                                <div class="bl-tienich">
                                    <div class="row">
                                        <div class="col-md-6 bl-large">
                                            {% for idx, item in itemArray if idx == 0 %}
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
                                        <div class="col-md-6 bl-small">
                                            {% for idx, item in itemArray if idx == 1 %}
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
                                            {% for idx, item in itemArray if idx == 2 %}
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
                                    </div>
                                </div>
                            </div>
                        {% endif %}
                    {% endfor %}
                </div>
            {% endfor %}
        </div>
    </div>
</section>
<!-- seo district -->
<section class=" sec-tb sec-h-1 bg-white group-ef lazy-hidden seo-district">
    <div class="container">
        <div class="bl-seo bl-2">
            <div class="entry-head head-2">
                <h2 class="ht efch-1 ef-tx-t h2-title-new">Tìm kiếm bất động sản trong khu vực</h2>
            </div>
            <div class="row">
                <div class="col-md-4">
                    <div class="dropdown dropdown-seo-district">
                        <button class="btn btn-default dropdown-toggle" type="button" id="dropdown-seo-purchase-2" data-toggle="dropdown" aria-haspopup="true" aria-expanded="true">
                            BĐS Mua Bán <i class="ic-dropdown"></i>
                        </button>
                        <div class="dropdown-menu" aria-labelledby="dropdown-seo-purchase-2">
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
                <div class="col-md-4">
                    <div class="dropdown dropdown-seo-district">
                        <button class="btn btn-default dropdown-toggle" type="button" id="dropdown-seo-sell-2" data-toggle="dropdown" aria-haspopup="true" aria-expanded="true">
                            BĐS Cho Thuê <i class="ic-dropdown"></i>
                        </button>
                        <div class="dropdown-menu" aria-labelledby="dropdown-seo-sell-2">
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
                <div class="col-md-4">
                    <div class="dropdown dropdown-seo-district">
                        <button class="btn btn-default dropdown-toggle" type="button" id="dropdown-seo-project-2" data-toggle="dropdown" aria-haspopup="true" aria-expanded="true">
                            Danh sách Dự Án <i class="ic-dropdown"></i>
                        </button>
                        <div class="dropdown-menu" aria-labelledby="dropdown-seo-project-2">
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
</section>

<!-- why vietnamgroove -->
<section class=" sec-tb sec-h-7 bg-white group-ef lazy-hidden why-vietnamgroove">
    <div class="container"  >
        <div class="entry-head">
            <h2 class="ht efch-1 ef-tx-t  h2-title-new">Vì sao chọn vietnamgroove</h2>
        </div>  
        <div class="row">
            <div class="col-3">
                <div class="bl-item">
                    <div class="bl-img"><i class="ic ic-why-1"></i></div>
                    <h4 class="title">Hàng nghìn bất động <br/> sản đăng bán mỗi ngày</h4>
                </div>
            </div>
            <div class="col-6">
                <div class="bl-item">
                    <div class="bl-img"><i class="ic ic-why-2"></i></div>
                    <h4 class="title">Mua bán đảm bảo với <br/> dịch vụ pháp lý miễn phí</h4>
                </div>
            </div>
            <div class="col-3">
                <div class="bl-item">
                    <div class="bl-img"><i class="ic ic-why-3"></i></div>
                    <h4 class="title">Giao dịch đảm bảo và <br/> tiện lợi tại các TC</h4>
                </div>
            </div>
        </div>
    </div>
</section>
