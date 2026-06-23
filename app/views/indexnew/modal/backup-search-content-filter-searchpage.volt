<div class="search-muaban group-range-price">
    <form id="form-search-buy">
        <div class="container pt-15 pb-15">
            <div class="row">
                <div class="col-12">
                    <div class="f-s-1">
                        <input type="text" id="search_text" name="search_text" autocomplete="off" placeholder="Nhập địa điểm tìm kiếm"  class="input search-text">
                        <i class="icon-search-2"> </i>
                    </div>
                </div>
                <div class="col-12 col-listing-type">
                    <div class="f-s-2 input-group">
                        <div class="input-group-addon">Loại hình bất động sản</div>
                        <select class="select style-1 property_type" id="select-property" name="property_type">
                            {% for index, propertyType in propertyTypes[listingTypeIdSearch] if index > 0 %}
                                <option {{ intval(options.propertyList) == propertyType.propertyTypeId ? "selected" : "" }} value="{{ propertyType.propertyTypeId }}">{{ propertyType.propertyTypeName }}</option>
                            {% endfor %}
                        </select>
                    </div>
                </div>  
                
                <div class="col-6 col-city">
                    <select class="select" id="select-city" name="select_city">
                        <option value="1">Tp Hồ Chí Minh</option>
                    </select>
                </div>
                <div class="col-6 col-district">
                    <select class="select" id="select-district" name="select_district">
                        <option value="" disabled selected hidden>Quận/Huyện</option>
                        <option value="{{ s_districtIds|join(",") }}">Tất cả</option>
                        {% for district in s_districts %}
                            <option {{ (options.districtIds) == (district.districtId) ? "selected" : "" }} value="{{ district.districtId }}">{{ district.districtName }}</option>
                        {% endfor %}
                    </select>
                </div>
                <div class="col-6 col-ward">
                    <select class="select" {{s_wards|length==0 ? 'disabled="disabled"' : ''}} id="select-ward-sb" name="select_ward">
                        <option value="" disabled selected hidden>Phường/Xã</option>
                        <option value="{{s_wardIds|join(",")}}">Tất cả</option>
                        {% for ward in s_wards %}
                            <option {{ (options.wardIds) == (ward.wardId) ? "selected" : "" }} value="{{ ward.wardId }}">{{ ward.wardName }}</option>
                        {% endfor %}
                    </select>
                </div>
                
                <div class="col-3 col-year-build col-text-year" style="display: none;">Năm xây dựng</div>
                <div class="col-9 col-year-build" style="display: none;">
                    <select class="select" id="select-year" name="select_year">
                        <option value="" disabled selected hidden>Năm xây dựng</option>
                        {% for i in date('Y')-10..date('Y') %}
                            <option {{ options.minYearBuilt == i ? 'selected' : '' }} value="{{ i }}">{{ i }}</option>
                        {% endfor %}
                    </select>
                </div>
                
                <div class="col-2 col-type-price">Giá:</div>
                <div class="col-5 col-type-price">
                    <label class="radio block">
                        <input class="select-type-price" id="project-price-buy" name="selectprice" value="1" type="radio" {{ options.typePrice == 1 ? 'checked' : '' }}>
                        <span></span>
                        <strong>Bán</strong>
                    </label>                  
                </div>
                <div class="col-5 col-type-price">
                    <label class="radio block">
                        <input class="select-type-price" id="project-price-rent" name="selectprice" value="2" type="radio" {{ options.typePrice == 2 ? 'checked' : '' }}>
                        <span></span>
                        <strong>Cho thuê</strong>
                    </label>                
                </div>
                
                <div class="col-3 col-type-price col-text-year">Mức giá:</div>
                <div class="col-6 col-price">
                    {% if(listingTypeIdSearch == 1 or (listingTypeIdSearch == 99 and options.typePrice == 1)) %}
                        <select id="select-price" class="select" name="price">
                            <option value="0" data-min-price="0" data-max-price="0">Mức giá</option>
                            <option {{ (options.minPrice == 0 and options.maxPrice == 2000000000) ? 'selected' : '' }} value="0" data-min-price="0" data-max-price="2000000000">Dưới 2 tỷ</option>
                            <option {{ (options.minPrice == 2000000000 and options.maxPrice == 3000000000) ? 'selected' : '' }} value="2000000000" data-min-price="2000000000" data-max-price="3000000000">2 tỷ - 3 tỷ</option>
                            <option {{ (options.minPrice == 3000000000 and options.maxPrice == 4000000000) ? 'selected' : '' }} value="3000000000" data-min-price="3000000000" data-max-price="4000000000">3 tỷ - 4 tỷ</option>
                            <option {{ (options.minPrice == 4000000000 and options.maxPrice == 5000000000) ? 'selected' : '' }} value="4000000000" data-min-price="4000000000" data-max-price="5000000000">4 tỷ - 5 tỷ</option>
                            <option {{ (options.minPrice == 5000000000 and options.maxPrice == 6000000000) ? 'selected' : '' }} value="5000000000" data-min-price="5000000000" data-max-price="6000000000">5 tỷ - 6tỷ</option>
                            <option {{ (options.minPrice == 6000000000 and options.maxPrice == 7000000000) ? 'selected' : '' }} value="6000000000" data-min-price="6000000000" data-max-price="7000000000">6 tỷ - 7 tỷ</option>
                            <option {{ (options.minPrice == 7000000000 and options.maxPrice == 8000000000) ? 'selected' : '' }} value="7000000000" data-min-price="7000000000" data-max-price="8000000000">7 tỷ - 8 tỷ</option>
                            <option {{ (options.minPrice == 8000000000 and options.maxPrice == 9000000000) ? 'selected' : '' }} value="8000000000" data-min-price="8000000000" data-max-price="9000000000">8 tỷ - 9 tỷ</option>
                            <option {{ (options.minPrice == 9000000000 and options.maxPrice == 10000000000) ? 'selected' : '' }} value="9000000000" data-min-price="9000000000" data-max-price="10000000000">9 tỷ - 10 tỷ</option>
                            <option {{ (options.minPrice == 10000000000) ? 'selected' : '' }} value="10000000000" data-min-price="10000000000" data-max-price="1000000000000000">Trên 10 tỷ</option>
                        </select>
                    {% else %}
                        <select id="select-price" class="select" name="price">
                            <option value="0" data-min-price="0" data-max-price="0">Mức giá</option>
                            <option {{ (options.minPrice == 0 and options.maxPrice == 3000000) ? 'selected' : '' }} value="0" data-min-price="0" data-max-price="3000000">Dưới 3 triệu</option>
                            <option {{ (options.minPrice == 3000000 and options.maxPrice == 5000000) ? 'selected' : '' }} value="3000000" data-min-price="3000000" data-max-price="5000000">3 triệu - 5 triệu</option>
                            <option {{ (options.minPrice == 5000000 and options.maxPrice == 6000000) ? 'selected' : '' }} value="5000000" data-min-price="5000000" data-max-price="6000000">5 triệu - 6 triệu</option>
                            <option {{ (options.minPrice == 6000000 and options.maxPrice == 8000000) ? 'selected' : '' }} value="6000000" data-min-price="6000000" data-max-price="8000000">6 triệu - 8 triệu</option>
                            <option {{ (options.minPrice == 8000000 and options.maxPrice == 10000000) ? 'selected' : '' }} value="8000000" data-min-price="8000000" data-max-price="10000000">8 triệu - 10 triệu</option>
                            <option {{ (options.minPrice == 10000000 and options.maxPrice == 15000000) ? 'selected' : '' }} value="10000000" data-min-price="10000000" data-max-price="15000000">10 triệu - 15triệu</option>
                            <option {{ (options.minPrice == 15000000 and options.maxPrice == 20000000) ? 'selected' : '' }} value="15000000" data-min-price="15000000" data-max-price="20000000">15 triệu - 20 triệu</option>
                            <option {{ (options.minPrice == 20000000 and options.maxPrice == 30000000) ? 'selected' : '' }} value="20000000" data-min-price="20000000" data-max-price="30000000">20 triệu - 30 triệu</option>
                            <option {{ (options.minPrice == 30000000) ? 'selected' : '' }} value="30000000" data-min-price="30000000" data-max-price="10000000000">Trên 30 triệu</option>
                        </select>
                    {% endif %}
                </div>
                
                <div class="col-6 col-size">
                    <select id="select-size" class="select" name="size">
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
                
                <div class="col-6 col-position-search">
                    <select class="select" id="is_front_alley" name="is_front_alley">
                        <option data-value="" class="is_front_alley" value="" selected>Vị trí</option>
                        <option {{options.position == 1 ? 'selected' : ''}} data-value="0" class="is_front_alley" id="is_road_front" value="0">Mặt tiền</option>
                        <option {{options.position == 2 ? 'selected' : ''}} data-value="1" class="is_front_alley" id="is_alley" value="1">Hẻm</option>
                    </select>
                </div>

                <div class="col-6 select-direction-container">
                    <select class="select" id="select-direction" name="direction[]">
                        <option value="" selected>Hướng</option>
                        {% set options.directionList = ( options.directionList === "1,2,3,4,5,6,7,8" ? [] : options.directionList) %}
                        {% for direction in directions %}
                            <option {{ direction.directionId == options.directionList ? "selected" : "" }} id="label_direction_{{ direction.directionId }}" value="{{ direction.directionId }}">{{ direction.directionName }}</option>
                        {% endfor %}
                    </select>
                </div>
                <div class="col-12 mg-0 col-rented-ccch">
                    <?php
                        $arrStatusListing = explode(",",$options->statusListing);
                    ?>
                    <div class="title">Tình trạng</div>
                    <div class="row grid-space-0">
                        <div class="col-4">
                            <label class="checkbox">
                                <input type="checkbox" {{in_array(5,arrStatusListing) ? 'checked="checked"' : ''}} id="status_listing_5" name="status_listing[]" value="5" />
                                <span></span>Đặc biệt
                            </label>
                        </div>
                        <div class="col-4">
                            <label class="checkbox">
                                <input {{in_array(6,arrStatusListing) ? 'checked="checked"' : ''}} type="checkbox" id="status_listing_6" name="status_listing[]" value="6" />
                                <span></span>Đã thẩm định
                            </label>
                        </div>
                        <div class="col-4">
                            <label class="checkbox">
                                <input {{in_array(1,arrStatusListing) ? 'checked="checked"' : ''}} type="checkbox" id="status_listing" class="status_listing" name="status_listing[]" value="1"/>
                                <span></span>
                                <div class="status-rented-saled">{{ listingTypeIdSearch == 1 ? 'Đã bán' : 'Đã thuê' }}</div>
                            </label>
                        </div>
                    </div>
                </div>
                <div class="col-6 col-sm-4 select-floor-container">
                    <div class="title">Số tầng:</div>
                    <div class="qualitys input"> 
                        <a href="javascript:void(0)" class="minus"><i class="icon-minus-2"></i></a> 
                        <input id="floor-value" readonly type="text" name="floor-value" maxvalue="6" value="{{options.minNumberFloor ? options.minNumberFloor: 0 }}">
                        <a href="javascript:void(0)" class="plus"><i class="icon-plus-2"></i></a>
                    </div> 
                </div>
                <div class="col-6 col-sm-4 select-bed-container">
                    <div class="title">Số phòng ngủ:</div>
                    <div class="qualitys input"> 
                        <a href="javascript:void(0)" class="minus"><i class="icon-minus-2"></i></a> 
                        <input id="bed-value" readonly type="text" name="bed-value" maxvalue="6" value="{{options.minBedroom ? options.minBedroom: 0 }}"/>
                        <a href="javascript:void(0)" class="plus"><i class="icon-plus-2"></i></a>
                    </div> 
                </div>
                <div class="col-6 col-sm-4 select-bath-container">
                    <div class="title">Số phòng tắm:</div>
                    <div class="qualitys input"> 
                        <a href="javascript:void(0)" class="minus"><i class="icon-minus-2"></i></a> 
                        <input id="bath-value" readonly type="text" name="bath-value" maxvalue="6" value="{{options.minBathroom ? options.minBathroom: 0 }}"/>
                        <a href="javascript:void(0)" class="plus"><i class="icon-plus-2"></i></a>
                    </div> 
                </div>
            </div>
        </div>
    </form>

    <div class="container pb-15">
        <div class="f-s-2 input-group mb-10">
            <input id="name-search" required="required" type="text" class="input" placeholder="Tên bộ tìm kiếm" value="">
            <div class="input-group-addon">
                <a id="save-apply-search" class="btn btn-5">Lưu</a>
            </div>
        </div>
        <button id="apply-search" class="btn btn-3">Tìm kiếm</button>
    </div>
</div>
