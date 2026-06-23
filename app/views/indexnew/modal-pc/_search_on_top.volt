<script type="text/javascript">
    var advance = '{{ advance }}';
</script>
<!-- #sidebar-wrapper on top -->
<div class="search-bar-on-top">
    <div class="se-filter group-range-price">
        <div class="container">
            <div class="row row-topsearch">
                <div class="col-md-4 col-bds">
                    <div class="row">
                        <!-- listingType -->
                        <div class="col-md-3">
                            <div class="dropdown dropdown-sort bds">
                                <button class="btn dropdown-toggle dropdown-searching" type="button" id="dropdow_listingtype" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">{{ listingTypeIdSearch == 1 ? 'Mua' : (listingTypeIdSearch == 2 ? 'Thuê' : 'Dự án') }}</button>
                                <div class="dropdown-menu" aria-labelledby="dropdow_listingtype">
                                    <ul class="ul-check-radio i-radio">
                                        <li>
                                            <input type="radio" {{ listingTypeIdSearch == 1 ? 'checked' : '' }} id="search-buy" name="search-type" class="item search-type search-buy {{ listingTypeIdSearch == 1 ? 'active' : '' }}" data-value="1">
                                            <label for="search-buy">Mua</label>
                                        </li>
                                        <li>
                                            <input type="radio" {{ listingTypeIdSearch == 2 ? 'checked' : '' }} id="search-rent" name="search-type" class="item search-type search-rent {{ listingTypeIdSearch == 2 ? 'active' : '' }}" data-value="2">
                                            <label for="search-rent">Thuê</label>
                                        </li>
                                        <li>
                                            <input type="radio"{{ listingTypeIdSearch == 99 ? 'checked' : '' }} id="search-project" name="search-type" class="item search-type search-project {{ listingTypeIdSearch == 99 ? 'active' : '' }}" data-value="99">
                                            <label for="search-project">Dự Án</label>
                                        </li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                        <!-- search keyword -->
                        <div class="col-md-9">
                            <input class="form-control search-text" id="search_text" type="text" value="{{ options.keyword ? options.keyword : '' }}" name="search_text" autocomplete="off" placeholder="{{ listingTypeIdSearch == 99 ? 'Nhập từ khóa để tìm kiếm' : 'Nhập địa chỉ cần tìm kiếm' }}" />
                            <i class="ic ic-search"></i>
                        </div>
                        <input id="price-from" name="price-from" class="price-input-1 input price-from" placeholder="Giá từ" value="{{ renderPriceNotUnit(options.minPrice) }}" type="hidden">
                        <input id="price-to" name="price-to" class="price-input-2 input price-to" placeholder="Giá đến" {{ options.maxPrice != maxPrice ? 'value="' ~ renderPriceNotUnit(options.maxPrice) ~ '"' :  "value" }} type="hidden">
                        <input id="unit-price-from" name="unit-price-from" class="unit-price-input-1 input unit-price-from" placeholder="Giá từ" value="{{ renderPriceNotUnit(options.minUnitPrice) }}" type="hidden">
                        <input id="unit-price-to" name="unit-price-to" class="unit-price-input-2 input unit-price-to" placeholder="Giá đến" {{ options.maxUnitPrice != maxUnitPrice ? 'value="' ~ renderPriceNotUnit(options.maxUnitPrice) ~ '"' :  "value" }} type="hidden">
                        <input id="size-from" name="size-from" class="size-input-1 input size-from" placeholder="Diện tích từ" value="{{ options.minSize > 0 ? options.minSize : '' }}" type="hidden">
                        <input id="size-to" name="size-to" class="size-input-2 input size-to" placeholder="Diện tích đến" {{ options.maxSize != maxSize ? 'value="' ~ options.maxSize ~ '"' :  "value" }} type="hidden">
                    </div>
                </div>
                <div class="col-md-8 col-item">
                    <form id="form-search-buy-top">
                        <div class="row">
                            <!-- propertyType -->
                            <div class="col-md-2 col-property">
                                {% if(listingTypeIdSearch == 1 or listingTypeIdSearch == 2) %}

                                    <!-- <select class="select style-0 property_type" id="select-property" name="property_type" multiple="">
                                        {% set options.propertyList = ( options.propertyList === "8,11,13,14" or options.propertyList === "1,2" ? [] : options.propertyList) %}
                                        {% set arrProperty = explode(",", options.propertyList) %}

                                        {% for index, propertyType in propertyTypes[listingTypeIdSearch] if index > 0 %}
                                            <option>aaaaaa</option>
                                            <option>bbbbb</option>
                                            <option {{ in_array(strval(propertyType.propertyTypeId), arrProperty) ? 'selected' : '' }} value="{{ propertyType.propertyTypeId }}">{{ propertyType.propertyTypeName }}</option>
                                        {% endfor %}
                                    </select> -->

                                    <select class="select style-0 property_type" name="property_type" id="select-property" multiple="multiple">
                                        {% set options.propertyList = ( options.propertyList === "8,11,13,14" or options.propertyList === "1,2" ? [] : options.propertyList) %}
                                        {% set arrProperty = explode(",", options.propertyList) %}
                                        {% for cat in propertyTypes[listingTypeIdSearch] %}
                                            <optgroup label="{{cat.categoryTypeName}}" class="opt-group">
                                                {% for propType in cat.propertyTypes %}
                                                    <option value="{{ propType.propertyTypeId }}"  {{ in_array(strval(propType.propertyTypeId), arrProperty) ? 'selected' : '' }} >{{propType.propertyTypeName}}</option>
                                                {% endfor %}
                                            </optgroup>
                                        {% endfor %}
                                    </select>



                                    <div class="dropdown dropdown-sort bds listing" id="select-type-price"  style="display: none;">
                                        <button class="btn dropdown-toggle dropdown-searching" type="button" id="dropdow_typeprice" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">{{ options.typePrice == 1 ? 'Mua Bán' : 'Cho Thuê' }}</button>
                                        <div class="dropdown-menu" aria-labelledby="dropdow_typeprice">
                                            <ul class="ul-check-radio i-radio">
                                                <li>
                                                    <input data-text="Mua Bán" type="radio" {{ options.typePrice == 1 ? 'checked' : '' }} id="typeprice-buy" name="selectprice" class="typeprice item {{ options.typePrice == 1 ? 'active' : '' }}" value="1" data-min="0" data-max="15" data-step="1" data-text="Tỷ"/>
                                                    <label for="typeprice-buy">Mua Bán</label>
                                                </li>
                                                <li>
                                                    <input data-text="Cho Thuê" type="radio" {{ options.typePrice == 2 ? 'checked' : '' }} id="typeprice-rent" name="selectprice" class="typeprice item {{ options.typePrice == 2 ? 'active' : '' }}" value="2" data-min="0" data-max="150" data-step="1" data-text="Triệu"/>
                                                    <label for="typeprice-rent">Cho Thuê</label>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                {% else %}
                                    <select class="select style-0 property_type" id="select-property" name="property_type" style="display: none;" multiple="">
                                        {% set arrProperty = explode(",", options.propertyList) %}
                                        {% for index, propertyType in propertyTypes[listingTypeIdSearch] if index > 0 %}
                                            <option {{ in_array(strval(propertyType.propertyTypeId), arrProperty) ? 'selected' : '' }} value="{{ propertyType.propertyTypeId }}">{{ propertyType.propertyTypeName }}</option>
                                        {% endfor %}
                                    </select>
                                    <div class="dropdown dropdown-sort bds project" id="select-type-price">
                                        <button class="btn dropdown-toggle dropdown-searching" type="button" id="dropdow_typeprice" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">{{ options.typePrice == 1 ? 'Mua Bán' : 'Cho Thuê' }}</button>
                                        <div class="dropdown-menu" aria-labelledby="dropdow_typeprice">
                                            <ul class="ul-check-radio i-radio">
                                                <li>
                                                    <input data-text="Mua Bán" type="radio" {{ options.typePrice == 1 ? 'checked' : '' }} id="typeprice-buy" name="selectprice" class="typeprice item {{ options.typePrice == 1 ? 'active' : '' }}" value="1" data-min="0" data-max="15" data-step="1" data-text="Tỷ"/>
                                                    <label for="typeprice-buy">Mua Bán</label>
                                                </li>
                                                <li>
                                                    <input data-text="Cho Thuê" type="radio" {{ options.typePrice == 2 ? 'checked' : '' }} id="typeprice-rent" name="selectprice" class="typeprice item {{ options.typePrice == 2 ? 'active' : '' }}" value="2" data-min="0" data-max="150" data-step="1" data-text="Triệu"/>
                                                    <label for="typeprice-rent">Cho Thuê</label>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                {% endif %}
                            </div>
                            <!-- -1 .khoảng giá -->
                            <div class="col-md-2 col-price">
                                <div class="dropdown dropdown-sort price dropdown-chart">
                                    <button class="btn dropdown-toggle dropdown-searching" type="button" id="title-price" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">{{ textPriceShow }}</button>
                                    <div class="dropdown-menu" aria-labelledby="title-price">
                                        {% if(listingTypeIdSearch == 1 or (listingTypeIdSearch == 99 and options.typePrice == 1)) %}
                                            <p class="p-title title-price-slide">Khoảng giá (tỷ)</p>
                                        {% else %}
                                            <p class="p-title title-price-slide">Khoảng giá (triệu)</p>
                                        {% endif %}
                                        <div class="div-chart">
                                            <input id="range-slide-price" class="price-range-input" data-min="0" data-max="{{ listingTypeIdSearch == 1 ? 15 : (listingTypeIdSearch == 2 ? 150 : (options.typePrice == 2 ? 150 : 15 )) }}" data-from="{{ renderPriceNotUnit(options.minPrice) }}" {{ options.maxPrice!=maxPrice ? 'data-to="' ~ renderPriceNotUnit(options.maxPrice) ~ '"' :  "" }} data-step="1"/>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!-- -2 .đơn giá -->
                            <div id="unit-price-toggle" class="col-md-2 col-unit-price">
                                <div class="dropdown dropdown-sort unit-price dropdown-chart">
                                    <button class="btn dropdown-toggle dropdown-searching" type="button" id="title-unit-price" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">{{ textUnitPriceShow }}</button>
                                    <div class="dropdown-menu" aria-labelledby="title-unit-price">
                                            <p class="p-title title-unit-price-slide">Đơn giá (triệu/m<sup>2</sup>)</p>
                                        <div class="div-chart">
                                            <input id="range-slide-unit-price" class="unit-price-range-input" data-min="0" data-max="500" data-from="{{ renderPriceNotUnit(options.minUnitPrice) }}" {{ options.maxUnitPrice!=maxUnitPrice ? 'data-to="' ~ renderPriceNotUnit(options.maxUnitPrice) ~ '"' :  "" }} data-step="1"/>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!-- 3. diện tích -->
                            <div class="col-md-2 col-acreage col-size" style="display: none;">
                                <div class="dropdown dropdown-sort acreage dropdown-chart">
                                    <button class="btn dropdown-toggle dropdown-searching" type="button" id="title-size" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">{{ textSizeShow }}</button>
                                    <div class="dropdown-menu" aria-labelledby="title-size">
                                        <p class="p-title">Diện tích (m<sup>2</sup>)</p>
                                        <div class="div-chart">
                                            <input id="range-slide-size" class="size-range-input" data-min="0" data-max="500" data-from="{{ options.minSize }}" {{ options.maxSize != maxSize ? 'data-to="' ~ options.maxSize ~ '"' :  "" }} data-step="20"/>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!-- 4. vị trí : mặt tiền/hẻm-->
                            <div class="col-md-2 col-position-search" style="display: none;">
                                <div class="dropdown dropdown-sort location">
                                    <button class="btn dropdown-toggle dropdown-searching" type="button" id="dropdown_location" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">{{options.position == 1 ? 'Mặt tiền' : (options.position == 2 ? 'Hẻm' : 'Vị trí' )}}</button>
                                    <div class="dropdown-menu" aria-labelledby="dropdown_location">
                                        <ul class="ul-check-radio i-radio">
                                            <li>
                                                <input {{options.position == 1 ? 'checked' : ''}} class="select-position" data-text="Mặt tiền" type="radio" id="position_1" name="is_front_alley" value="0"/>
                                                <label for="position_1">Mặt tiền</label>
                                            </li>
                                            <li>
                                                <input {{options.position == 2 ? 'checked' : ''}} class="select-position" data-text="Hẻm" type="radio" id="position_2" name="is_front_alley" value="1"/>
                                                <label for="position_2">Hẻm</label>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                            <!-- 5. hướng -->
                            <div class="col-md-2 col-direction" style="display: none;">
                                {% set options.directionList = ( options.directionList === "1,2,3,4,5,6,7,8" ? [] : options.directionList) %}
                                {% set arrDirection = explode(",", options.directionList) %}
                                <select class="select style-0 direction" id="select-direction" name="direction[]" multiple="">
                                    {% for direction in directions %}
                                        {% set selected = in_array(strval(direction.directionId), arrDirection) ? 1 : 2 %}
                                        <option value="{{ direction.directionId }}" {{ selected == 1 ? 'selected' : '' }}>{{ direction.directionName }}</option>
                                    {% endfor %}
                                </select>
                            </div>

                            <!-- 5. tinh trang -->
                            <div class="col-md-2 col-status" style="display: none;">

                               
                                {% set arrStatusListing = explode(",", options.statusListing) %}
                                
                                <select class="select style-0 status" id="select-status" name="status_listing[]" multiple="">
                                    
                                    <option value="5" {{in_array(5,arrStatusListing) ? 'selected' : ''}}>Đặc biệt</option>
                                    <option value="6" {{in_array(6,arrStatusListing) ? 'selected' : ''}}>Đã xác thực</option>
                                    <option value="7" {{in_array(7,arrStatusListing) ? 'selected' : ''}}>Đang xác thực</option>
                                    <option value="1" {{in_array(1,arrStatusListing) ? 'selected' : ''}}>{{ listingTypeIdSearch == 1 ? 'Đã bán' : 'Đã thuê' }}</option>

                                </select>
                            </div>

                            <!-- 5. phòng ngủ -->
                            <div class="col-md-2 col-bed-container" style="display: none;">
                                <div class="dropdown dropdown-sort bedroom">
                                    <button class="btn dropdown-toggle dropdown-searching" type="button" id="dropdown_bedroom" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">{{ options.minBedroom ? (options.minBedroom == 5 ? '5+ phòng ngủ' : options.minBedroom ~ ' phòng ngủ') : 'Phòng ngủ' }}</button>
                                    <div class="dropdown-menu radio-group" aria-labelledby="dropdown_bedroom">
                                        <p class="p-title">Số phòng ngủ</p>
                                        <div class="toggle-radio">
                                            <input class="select-bedroom" type="radio" name="bed-value" id="bedroom_all" value="" {{options.minBedroom ? '' : 'checked' }}>
                                            <label for="bedroom_all">Tất cả</label>

                                            <input class="select-bedroom" type="radio" name="bed-value" id="bedroom_1" value="1" {{ options.minBedroom == 1 ? 'checked': '' }}>
                                            <label for="bedroom_1">1</label>

                                            <input class="select-bedroom" type="radio" name="bed-value" id="bedroom_2" value="2" {{ options.minBedroom == 2 ? 'checked': '' }}>
                                            <label for="bedroom_2">2</label>

                                            <input class="select-bedroom" type="radio" name="bed-value" id="bedroom_3" value="3" {{ options.minBedroom == 3 ? 'checked': '' }}>
                                            <label for="bedroom_3">3</label>

                                            <input class="select-bedroom" type="radio" name="bed-value" id="bedroom_4" value="4" {{ options.minBedroom == 4 ? 'checked': '' }}>
                                            <label for="bedroom_4">4</label>

                                            <input class="select-bedroom" type="radio" name="bed-value" id="bedroom_5" value="5" {{ options.minBedroom == 5 ? 'checked': '' }}>
                                            <label for="bedroom_5">5+</label>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!-- 6. tiến độ -->          
                            <div class="col-md-2 col-progress-project" style="display: none;">
                                {% set arrProgress = explode(",", options.statusIds) %}
                                <select class="select style-0 progress" id="select-progress" name="progress[]" multiple="">
                                    <option value="43" {{ in_array(43, arrProgress) == 1 ? 'selected' : '' }}>Sắp mở bán</option>
                                    <option value="44" {{ in_array(44, arrProgress) == 1 ? 'selected' : '' }}>Đã hoàn thành</option>
                                </select>
                                <!-- <div class="dropdown dropdown-sort progress">
                                    <button class="btn dropdown-toggle dropdown-searching" type="button" id="dropdown_progress" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">Tiến độ</button>
                                    <div class="dropdown-menu" aria-labelledby="dropdown_progress">
                                        <ul class="ul-check-radio">
                                            <li><p class="p-title">Tiến độ</p></li>
                                            <li>
                                                <label class="checkbox">
                                                    <input id="select-all-progress" class="select-progress" type="checkbox" name="progress[]" value="" {{ options.statusIds|length == 0 ? 'checked' : '' }}>
                                                    <span></span> Tất cả
                                                </label>
                                            </li>
                                            <li>
                                                <label class="checkbox">
                                                    <input class="select-progress" type="checkbox" name="progress[]" value="43">
                                                    <span></span> Sắp mở bán
                                                </label>
                                            </li>
                                            <li>
                                                <label class="checkbox">
                                                    <input class="select-progress" {{ in_array(44,arrProgress) ? 'checked' : ''}} type="checkbox" name="progress[]" value="44">
                                                    <span></span> Đã hoàn thành
                                                </label>
                                            </li>
                                        </ul>
                                    </div>
                                </div> -->
                            </div>
                            <!-- 7. Năm xây dựng dự án -->
                            <div class="col-md-2 col-year-build" style="display: none;">
                                <div class="dropdown dropdown-sort year">
                                    <button class="btn dropdown-toggle dropdown-searching" type="button" id="dropdown_year" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">{{ options.minYearBuilt ? 'Năm: '~options.minYearBuilt : 'Năm xây dựng' }}</button>
                                    <div class="dropdown-menu" aria-labelledby="dropdown_year">
                                        <ul class="ul-check-radio i-radio" id="select-year">
                                            {% for i in date('Y')..date('Y')-10 %}
                                                <li>
                                                    <input {{ options.minYearBuilt == i ? 'checked' : '' }} data-text="{{ i }}" class="select-year" type="radio" id="year-{{ i }}" name="select_year" value="{{ i }}" />
                                                    <label for="year-{{ i }}">{{ i }}</label>
                                                </li>
                                            {% endfor %}
                                        </ul>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="col-md-2">
                                <button id="advance-searching" class="btn btnShowFilter btn-sort">Lọc thêm</button>
                            </div>
                            <div class="col-md-2">
                                <button class="btn btn-search" id="apply-search">Tìm kiếm</button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
    <div class="filter-house-subpage se-filter-sub bl-advance-searching">
        <div class="container">
            <div class="filter-house">
                {% include "indexnew/modal-pc/_search_content-filter-searchpage.volt" %}
            </div>
        </div>
    </div>
</div>

<!-- end sidebar-wrapper on top -->