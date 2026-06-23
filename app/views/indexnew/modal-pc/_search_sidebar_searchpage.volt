<div class="widget widget-filter">
    <h2 class="widget-title">Tìm nhanh</h2>
    <div class="cttab">
        <div class="row grid-space-0 tab-menu type-listing_sb">
            <div class="col-4 item search-type_sb search-buy {{ listingTypeIdSearch == 1 ? 'active' : '' }}" data-value="1"><span>Mua</span></div>
            <div class="col-4 item search-type_sb search-rent {{ listingTypeIdSearch == 2 ? 'active' : '' }}" data-value="2"><span>Thuê</span></div>
            <div class="col-4 item search-type_sb search-project {{ listingTypeIdSearch == 99 ? 'active' : '' }}" data-value="99"><span>Dự án</span></div>
        </div>
        <div class="content-filter-search filter-house-sidebar">
            <div class="active">
                <div class="tab-inner">
                    <div class="search-muaban group-range-price_sb">
                        <form id="form-search-buy-sidebar">
                            <div class="widget-content">
                                <div class="f-s-2 input-group col-listing-type_sb">
                                    <div class="input-group-addon none">Loại hình BĐS</div>
                                    <select class="select property_type_sb" id="select-property_sb" name="property_type_sb" multiple="">
                                        {% for index, propertyType in propertyTypes[listingTypeIdSearch] if index > 0 %}
                                            <option {{ in_array(strval(propertyType.propertyTypeId), explode(',', options.propertyList)) ? 'selected' : '' }} value="{{ propertyType.propertyTypeId }}">{{ propertyType.propertyTypeName }}</option>
                                        {% endfor %}
                                    </select>
                                </div>
                                <div class="col-city_sb">
                                    <select class="select" id="select-city_sb" name="select_city_sb">
                                        <option value="1">Tp Hồ Chí Minh</option>
                                    </select>
                                </div>
                                <div class="col-district_sb">
                                    <select id="select-district_sb" name="select_district_sb" multiple="" class="" style="display: none;">
                                        {% for district in s_districts %}
                                            <option {{ in_array(strval(district.districtId), explode(',', options.districtIds)) ? 'selected' : '' }} value="{{ district.districtId }}">{{ district.districtName }}</option>
                                        {% endfor %}
                                    </select>
                                </div>
                                <div class="col-ward_sb">
                                    <select class="select" multiple="" {{s_wards|length==0 ? 'disabled="disabled"' : ''}} id="select-ward_sb" name="select_ward_sb" style="display: none;">
                                        {% for district in s_wards %} 
                                            <optgroup class="optionGroup-{{ district.districtId }}" label='{{ district.districtName  }}'>
                                                {% for ward in district.wards %}
                                                    <option {{ in_array(strval(ward.wardId), explode(',', options.wardIds)) ? 'selected' : '' }} value="{{ ward.wardId }}">{{ ward.wardName }}</option>
                                                {% endfor %}
                                            </optgroup>
                                        {% endfor %}
                                    </select>
                                </div>
                                <div class="col-street_sb">
                                    <select class="select" {{ s_streets|length == 0 ? 'disabled="disabled"' : ''}} id="select-street_sb" name="select_street_sb">
                                        <option value="" disabled selected hidden>Đường</option>
                                        <option value="">Tất cả</option>
                                        {% for street in s_streets %}
                                            <option {{ (options.streetId) == (street.streetId) ? "selected" : "" }} value="{{ street.streetId }}">{{ street.streetName }}</option>
                                        {% endfor %}
                                    </select>
                                </div>
                                
                                <div class="acordion-search box-collapse">
                                    <div class="tab">
                                        <div class="tab-content" style="display: none;">
                                            <!-- start price mới -->
                                            <div class="col-price_sb">
                                                <div class="box-collapse">
                                                    <div class="tab select">
                                                        <div class="tab-title title-price" id="title-price_sb">{{ textPriceShow ? textPriceShow : 'Mức giá' }}</div>
                                                        <div class="tab-content show-price_sb" style="display: none;">
                                                            <div class="div-scope">
                                                                <div class="row">
                                                                    <div class="col-md-5">
                                                                        <input id="price-from_sb" name="price-from_sb" class="price-input-1_sb input price-from" placeholder="Giá từ" value="{{ renderPriceNotUnit(options.minPrice) }}" type="text">
                                                                    </div>
                                                                    <div class="col-md-2">-</div>
                                                                    <div class="col-md-5">
                                                                        <input id="price-to_sb" name="price-to_sb" class="price-input-2_sb input price-to" placeholder="Giá đến" {{ options.maxPrice!=maxPrice ? 'value="' ~ renderPriceNotUnit(options.maxPrice) ~ '"' :  "value" }} type="text">
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="div-chart">
                                                                <input id="range-slide-price_sb" class="price-range-input_sb" data-min="0" data-max="10" data-from="{{ renderPriceNotUnit(options.minPrice) }}" {{ options.maxPrice!=maxPrice ? 'data-to="' ~ renderPriceNotUnit(options.maxPrice) ~ '"' :  "" }} data-step="1"/>
                                                            </div>
                                                            <!-- select here -->
                                                            <div id="select-price_sb" class="div-price">
                                                                {% if(listingTypeIdSearch == 1 or (listingTypeIdSearch == 99 and options.typePrice == 1)) %}
                                                                    <ul>
                                                                        <li {{ (options.minPrice == 0 and options.maxPrice == 0) ? 'class="selected"' : '' }} value="0" data-min-price="0" data-max-price="0">Mức giá</li>
                                                                        <li {{ (options.minPrice == 0 and options.maxPrice == 2000000000) ? 'class="selected"' : '' }} value="0" data-min-price="0" data-max-price="2000000000">Dưới 2 tỷ</li>
                                                                        <li {{ (options.minPrice == 2000000000 and options.maxPrice == 3000000000) ? 'class="selected"' : '' }} value="2000000000" data-min-price="2000000000" data-max-price="3000000000">2 tỷ - 3 tỷ</li>
                                                                        <li {{ (options.minPrice == 3000000000 and options.maxPrice == 4000000000) ? 'class="selected"' : '' }} value="3000000000" data-min-price="3000000000" data-max-price="4000000000">3 tỷ - 4 tỷ</li>
                                                                        <li {{ (options.minPrice == 4000000000 and options.maxPrice == 5000000000) ? 'class="selected"' : '' }} value="4000000000" data-min-price="4000000000" data-max-price="5000000000">4 tỷ - 5 tỷ</li>
                                                                        <li {{ (options.minPrice == 5000000000 and options.maxPrice == 6000000000) ? 'class="selected"' : '' }} value="5000000000" data-min-price="5000000000" data-max-price="6000000000">5 tỷ - 6tỷ</li>
                                                                        <li {{ (options.minPrice == 6000000000 and options.maxPrice == 7000000000) ? 'class="selected"' : '' }} value="6000000000" data-min-price="6000000000" data-max-price="7000000000">6 tỷ - 7 tỷ</li>
                                                                        <li {{ (options.minPrice == 7000000000 and options.maxPrice == 8000000000) ? 'class="selected"' : '' }} value="7000000000" data-min-price="7000000000" data-max-price="8000000000">7 tỷ - 8 tỷ</li>
                                                                        <li {{ (options.minPrice == 8000000000 and options.maxPrice == 9000000000) ? 'class="selected"' : '' }} value="8000000000" data-min-price="8000000000" data-max-price="9000000000">8 tỷ - 9 tỷ</li>
                                                                        <li {{ (options.minPrice == 9000000000 and options.maxPrice == 10000000000) ? 'class="selected"' : '' }} value="9000000000" data-min-price="9000000000" data-max-price="10000000000">9 tỷ - 10 tỷ</li>
                                                                        <li {{ (options.minPrice == 10000000000) ? 'selected' : '' }} value="10000000000" data-min-price="10000000000" data-max-price="1000000000000000">Trên 10 tỷ</li>
                                                                    </ul>
                                                                {% else %}
                                                                    <ul>
                                                                        <li {{ (options.minPrice == 0 and options.maxPrice == 0) ? 'class="selected"' : '' }} value="0" data-min-price="0" data-max-price="0">Mức giá</li>
                                                                        <li {{ (options.minPrice == 0 and options.maxPrice == 3000000) ? 'selected' : '' }} value="0" data-min-price="0" data-max-price="3000000">Dưới 3 triệu</li>
                                                                        <li {{ (options.minPrice == 3000000 and options.maxPrice == 5000000) ? 'selected' : '' }} value="3000000" data-min-price="3000000" data-max-price="5000000">3 triệu - 5 triệu</li>
                                                                        <li {{ (options.minPrice == 5000000 and options.maxPrice == 6000000) ? 'selected' : '' }} value="5000000" data-min-price="5000000" data-max-price="6000000">5 triệu - 6 triệu</li>
                                                                        <li {{ (options.minPrice == 6000000 and options.maxPrice == 8000000) ? 'selected' : '' }} value="6000000" data-min-price="6000000" data-max-price="8000000">6 triệu - 8 triệu</li>
                                                                        <li {{ (options.minPrice == 8000000 and options.maxPrice == 10000000) ? 'selected' : '' }} value="8000000" data-min-price="8000000" data-max-price="10000000">8 triệu - 10 triệu</li>
                                                                        <li {{ (options.minPrice == 10000000 and options.maxPrice == 15000000) ? 'selected' : '' }} value="10000000" data-min-price="10000000" data-max-price="15000000">10 triệu - 15triệu</li>
                                                                        <li {{ (options.minPrice == 15000000 and options.maxPrice == 20000000) ? 'selected' : '' }} value="15000000" data-min-price="15000000" data-max-price="20000000">15 triệu - 20 triệu</li>
                                                                        <li {{ (options.minPrice == 20000000 and options.maxPrice == 30000000) ? 'selected' : '' }} value="20000000" data-min-price="20000000" data-max-price="30000000">20 triệu - 30 triệu</li>
                                                                        <li {{ (options.minPrice == 30000000) ? 'selected' : '' }} value="30000000" data-min-price="30000000" data-max-price="10000000000">Trên 30 triệu</li>
                                                                    </ul>
                                                                {% endif %}
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <!-- end mới -->
                                            <div class="row grid-space-0 mb-10 col-type-price_sb">
                                                <div class="col-6">
                                                    <label class="radio">
                                                        <input class="select_type_price_sb" id="project-price-buy_sb" name="selectprice_sb" value="1" data-min="0" data-max="10" data-step="1" data-text="Tỷ" type="radio" {{ options.typePrice == 1 ? 'checked' : '' }}/>
                                                        <span></span>
                                                        <strong class="w5">Bán</strong>
                                                    </label>
                                                </div>
                                                <div class="col-6">
                                                    <label class="radio">
                                                        <input class="select_type_price_sb" id="project-price-rent_sb" name="selectprice_sb" value="2" data-min="0" data-max="30" data-step="1" data-text="Triệu" type="radio" {{ options.typePrice == 2 ? 'checked' : '' }}/>
                                                        <span></span>
                                                        <strong class="w5">Cho thuê</strong>
                                                    </label>
                                                </div>
                                            </div>
                                            <div class="col-year-build_sb">
                                                <select class="select" id="select-year_sb" name="select_year_sb">
                                                    <option value="" disabled selected hidden>Năm xây dựng</option>
                                                    {% for i in date('Y')-10..date('Y') %}
                                                        <option {{ options.minYearBuilt == i ? 'selected' : '' }} value="{{ i }}">{{ i }}</option>
                                                    {% endfor %}
                                                </select>
                                            </div>
                                            <div class="box-collapse col-rented-ccch_sb">
                                                <div class="tab">
                                                    <div class="tab-title cl6" >
                                                        Tình trạng
                                                        <span class="triangle"> <i class="icon-arrow-2"></i>  </span>
                                                    </div>
                                                    <?php
                                                        $arrStatusListing = explode(",",$options->statusListing);
                                                    ?>
                                                    <div class="tab-content" style="display: none;">
                                                        <label class="checkbox">
                                                            <input {{in_array(5,arrStatusListing) ? 'checked="checked"' : ''}} type="checkbox" id="status_listing_5_sb" name="status_listing_sb[]" value="5" />
                                                            <span></span>
                                                            Đặc biệt
                                                        </label>
                                                        <label class="checkbox ">
                                                            <input {{in_array(6,arrStatusListing) ? 'checked="checked"' : ''}} type="checkbox" id="status_listing_6_sb" name="status_listing_sb[]" value="6" />
                                                            <span></span>
                                                            Đã thẩm định
                                                        </label>
                                                        <label class="checkbox">
                                                            <input {{in_array(1,arrStatusListing) ? 'checked="checked"' : ''}} type="checkbox" id="status_listing_1_sb" class="status_listing_sb" name="status_listing_sb[]" value="1"/>
                                                            <span></span>
                                                            <div class="status-rented-saled">{{ listingTypeIdSearch == 1 ? 'Đã bán' : 'Đã thuê' }}</div>
                                                        </label>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-size_sb">
                                                <select class="select" id="select-size_sb" name="select-size_sb">
                                                    <option value="0" data-min-size="0" data-max-size="0">Diện tích</option>
                                                    <option {{ (options.minSize == 0 and options.maxSize == 30) ? 'selected' : '' }} value="0" data-min-size="0" data-max-size="30">Dưới 30 m2</option>
                                                    <option {{ (options.minSize == 31 and options.maxSize == 40) ? 'selected' : '' }} value="31" data-min-size="31" data-max-size="40">31 m2 - 40 m2</option>
                                                    <option {{ (options.minSize == 41 and options.maxSize == 50) ? 'selected' : '' }} value="41" data-min-size="41" data-max-size="50">41 m2 - 50 m2</option>
                                                    <option {{ (options.minSize == 51 and options.maxSize == 60) ? 'selected' : '' }} value="51" data-min-size="51" data-max-size="60">51 m2 - 60 m2</option>
                                                    <option {{ (options.minSize == 61 and options.maxSize == 70) ? 'selected' : '' }} value="61" data-min-size="61" data-max-size="70">61 m2 - 70 m2</option>
                                                    <option {{ (options.minSize == 71 and options.maxSize == 80) ? 'selected' : '' }} value="71" data-min-size="71" data-max-size="80">71 m2 - 80 m2</option>
                                                    <option {{ (options.minSize == 81 and options.maxSize == 90) ? 'selected' : '' }} value="81" data-min-size="81" data-max-size="90">81 m2 - 90 m2</option>
                                                    <option {{ (options.minSize == 91 and options.maxSize == 100) ? 'selected' : '' }} value="91" data-min-size="91" data-max-size="100">91 m2 - 100 m2</option>
                                                    <option {{ (options.minSize == 100 and options.maxSize == 100000) ? 'selected' : '' }} value="100" data-min-size="100" data-max-size="100000">Trên 100 m2</option>
                                                </select>
                                            </div>
                                            <div class="col-position-search_sb">
                                                <select class="select style-0" id="is_front_alley_sb" name="is_front_alley_sb">
                                                    <option data-value="" class="is_front_alley" value="" selected>Vị trí</option>
                                                    <option {{options.position == 1 ? 'selected' : ''}} data-value="0" class="is_front_alley_sb" id="is_road_front_sb" value="0">Mặt tiền</option>
                                                    <option {{options.position == 2 ? 'selected' : ''}} data-value="1" class="is_front_alley_sb" id="is_alley_sb" value="1">Hẻm</option>
                                                </select>
                                            </div>
                                            <div class="select-direction-container_sb">
                                                <select class="select style-0" id="select-direction_sb" name="direction_sb[]">
                                                    <option value="" selected>Hướng</option>
                                                    {% set options.directionList = ( options.directionList === "1,2,3,4,5,6,7,8" ? [] : options.directionList) %}
                                                    {% for direction in directions %}
                                                        <option {{ direction.directionId == options.directionList ? "selected" : "" }} id="label_direction_sb_{{ direction.directionId }}" value="{{ direction.directionId }}">{{ direction.directionName }}</option>
                                                    {% endfor %}
                                                </select>
                                            </div>
                                            <div class="select-floor-container_sb">
                                                <div class="cl6">Số tầng:</div>
                                                <div class="qualitys input">
                                                    <a class="minus"><i class="icon-minus-2"></i></a> 
                                                    <input id="floor-value_sb" readonly type="text" name="floor-value_sb" minvalue="0" maxvalue="6" placeholder="0" value="{{options.minNumberFloor ? options.minNumberFloor: 0 }}"/>
                                                    <a class="plus"><i class="icon-plus-2"></i></a>
                                                </div>
                                            </div>
                                            <div class="select-bed-container_sb">
                                                <div class="cl6">Số phòng ngủ: </div>
                                                <div class="qualitys input">
                                                    <a class="minus"><i class="icon-minus-2"></i></a> 
                                                    <input id="bed-value_sb" readonly type="text" name="bed-value_sb" minvalue="0" maxvalue="6" placeholder="0" value="{{options.minBedroom ? options.minBedroom: 0 }}"/>
                                                    <a class="plus"><i class="icon-plus-2"></i></a>
                                                </div>
                                            </div>
                                            <div class="select-bath-container_sb">
                                                <div class="cl6">Số phòng tắm: </div>
                                                <div class="qualitys input">
                                                    <a class="minus"><i class="icon-minus-2"></i></a> 
                                                    <input id="bath-value_sb" readonly type="text" name="bath-value_sb" minvalue="0" maxvalue="6" placeholder="0" value="{{options.minBathroom ? options.minBathroom: 0 }}"/>
                                                    <a class="plus"><i class="icon-plus-2"></i></a>
                                                </div>
                                            </div>
                                            <div class="box-collapse col-3d-touring">
                                                <div class="tab">
                                                    <div class="tab-title cl6" >
                                                        Loại nội dung
                                                        <span class="triangle"> <i class="icon-arrow-2"></i>  </span>
                                                    </div>
                                                    <div class="tab-content" style="display: none;">
                                                        <label class="checkbox">
                                                            <input type="checkbox" {{ options.virtualtouring ? 'checked="checked"' : '' }} id="virtual-touring_sb" name="virtual_touring_sb" value="1" />
                                                            <span></span>
                                                            3D Tour
                                                        </label>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="tab-title tab-title-nc">
                                            Lọc nâng cao
                                            <span class="triangle"> <i class="icon-plus-2"></i>  </span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </form>
                        <div class="widget-content btn-search-sidebar">
                            <button id="apply-search_sb" class="btn full">Tìm ngay!</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>