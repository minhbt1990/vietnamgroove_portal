<div class="tab-content">
    <div class="active">
        <div class="tab-inner">
            <div class="search-muaban group-range-price">
                <span class="btn-advance-search">Tìm kiếm nâng cao &nbsp; <i class="icon-arrow-2 ib"></i></span>
                <input style="display: none;" type="password" name="disable_auto_suggest" />
                <div class="topfilter input-group">
                    <div class="row center grid-space-0 search-listing">
                        <div class="col-md-3">
                            {% if(listingTypeId == 1 or listingTypeId == 2) %}
                                <select class="select style-0 property_type" id="select-property" name="property_type" multiple="">
                                    {% for index, propertyType in propertyTypes[listingTypeId] if index > 0 %}
                                        <option>1111</option>
                                        <option>2222</option>
                                        <option {{ in_array(strval(propertyType.propertyTypeId), explode(',', options.propertyList)) ? 'selected' : '' }} value="{{ propertyType.propertyTypeId }}">{{ propertyType.propertyTypeName }}</option>
                                    {% endfor %}
                                </select>
                                <select name="selectprice" class="select style-0 price_type" id="select-type-price" style="display: none;">
                                    <option data-min="0" data-max="10" data-step="1" data-text="Tỷ" value="1">Bán</option>
                                    <option data-min="0" data-max="30" data-step="1" data-text="Triệu" value="2">Cho thuê</option>
                                </select>
                            {% else %}
                                <select class="select style-0 property_type" id="select-property" name="property_type" style="display: none;" multiple="">
                                    {% for index, propertyType in propertyTypes[1] if index > 0 %}
                                        <option>1111</option>
                                        <option>2222</option>
                                        <option value="{{ propertyType.propertyTypeId }}">{{ propertyType.propertyTypeName }}</option>
                                    {% endfor %}
                                </select>
                                <select name="selectprice" class="select style-0 price_type" id="select-type-price">
                                    <option data-min="0" data-max="10" data-step="1" data-text="Tỷ" value="1" {{ options.typePrice == 1 ? 'selected' : '' }}>Bán</option>
                                    <option data-min="0" data-max="30" data-step="1" data-text="Triệu" value="2" {{ options.typePrice == 2 ? 'selected' : '' }}>Cho thuê</option>
                                </select>
                            {% endif %}
                        </div>
                        <div class="col-md-9">
                            <input style="display: none;" type="password" name="disable_auto_suggest" />
                            <input type="text" id="search_text" name="search_text" autocomplete="off" class="input search-text" placeholder="Từ khóa" />
                        </div>
                    </div>
                    <span class="input-group-addon none">
                        <span class="btn" id="apply-search">Tìm kiếm &nbsp; <i class="icon-search-2"></i></span>
                    </span>           
                </div>
                <div class="advance-search">
                    <!-- start form -->
                    <form id="form-search-buy">
                        <div class="row list-item">
                            <!--  -->
                            <div class="col-lg-3 col-md-4 col-city">
                                <select class="select style-0" id="select-city" name="select_city" title="Chọn TP">
                                    <option value="1">Tp Hồ Chí Minh</option>
                                </select>
                            </div>
                            <div class="col-lg-3 col-md-4 col-district">
                                <select id="select-district" name="select_district" multiple="" class="select style-0" style="display: none;">
                                    {% for district in s_districts %}
                                        <option {{ in_array(strval(district.districtId), explode(',', options.districtIds)) ? 'selected' : '' }} value="{{ district.districtId }}">{{ district.districtName }}</option>
                                    {% endfor %}
                                </select>
                            </div>
                            <div class="col-lg-3 col-md-4 col-ward">
                                <select class="select style-0" multiple="" {{s_wards|length==0 ? 'disabled="disabled"' : ''}} id="select-ward" name="select_ward" style="display: none;">
                                    {% for district in s_wards %} 
                                        <optgroup class="optionGroup-{{ district.districtId }}" label='{{ district.districtName  }}'>
                                            {% for ward in district.wards %}
                                                <option {{ in_array(strval(ward.wardId), explode(',', options.wardIds)) ? 'selected' : '' }} value="{{ ward.wardId }}">{{ ward.wardName }}</option>
                                            {% endfor %}
                                        </optgroup>
                                    {% endfor %}
                                </select>
                            </div>
                            <div class="col-lg-3 col-md-4 col-price">
                                <div class="box-collapse">
                                    <div class="tab select">
                                        <div class="tab-title" id="title-price">{{ textPriceShow ? textPriceShow : 'Mức giá' }}</div>
                                        <div class="tab-content show-price" style="display: none;">
                                            <div class="div-scope">
                                                <div class="row">
                                                    <div class="col-md-5">
                                                        <input id="price-from" name="price-from" class="price-input-1 input price-from" placeholder="Giá từ" value="" type="text">
                                                    </div>
                                                    <div class="col-md-2"> - </div>
                                                    <div class="col-md-5">
                                                        <input id="price-to" name="price-to" class="price-input-2 input price-to" placeholder="Giá đến" value="" type="text">
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="div-chart">
                                                {% if(listingTypeIdSearch == 1 or (listingTypeIdSearch == 99 and options.typePrice == 1)) %}
                                                    <input id="range-slide-price" class="price-range-input" data-min="0" data-max="10" data-from="0" data-to="10" data-step="1"/>
                                                {% else %}
                                                    <input id="range-slide-price" class="price-range-input" data-min="0" data-max="30" data-from="0" data-to="30" data-step="1"/>
                                                {% endif %}
                                            </div>
                                            <!-- select here -->
                                            <div id="select-price" class="div-price">
                                                {% if(listingTypeIdSearch == 1 or (listingTypeIdSearch == 99 and options.typePrice == 1)) %}
                                                    <ul>
                                                        <li value="0" data-min-price="0" data-max-price="0">Mức giá</li>
                                                        <li value="0" data-min-price="0" data-max-price="2000000000">Dưới 2 tỷ</li>
                                                        <li value="2000000000" data-min-price="2000000000" data-max-price="3000000000">2 tỷ - 3 tỷ</li>
                                                        <li value="3000000000" data-min-price="3000000000" data-max-price="4000000000">3 tỷ - 4 tỷ</li>
                                                        <li value="4000000000" data-min-price="4000000000" data-max-price="5000000000">4 tỷ - 5 tỷ</li>
                                                        <li value="5000000000" data-min-price="5000000000" data-max-price="6000000000">5 tỷ - 6tỷ</li>
                                                        <li value="6000000000" data-min-price="6000000000" data-max-price="7000000000">6 tỷ - 7 tỷ</li>
                                                        <li value="7000000000" data-min-price="7000000000" data-max-price="8000000000">7 tỷ - 8 tỷ</li>
                                                        <li value="8000000000" data-min-price="8000000000" data-max-price="9000000000">8 tỷ - 9 tỷ</li>
                                                        <li value="9000000000" data-min-price="9000000000" data-max-price="10000000000">9 tỷ - 10 tỷ</li>
                                                        <li value="10000000000" data-min-price="10000000000" data-max-price="1000000000000000">Trên 10 tỷ</li>
                                                    </ul>
                                                {% else %}
                                                    <ul>
                                                        <li value="0" data-min-price="0" data-max-price="0">Mức giá</li>
                                                        <li value="0" data-min-price="0" data-max-price="3000000">Dưới 3 triệu</li>
                                                        <li value="3000000" data-min-price="3000000" data-max-price="5000000">3 triệu - 5 triệu</li>
                                                        <li value="5000000" data-min-price="5000000" data-max-price="6000000">5 triệu - 6 triệu</li>
                                                        <li value="6000000" data-min-price="6000000" data-max-price="8000000">6 triệu - 8 triệu</li>
                                                        <li value="8000000" data-min-price="8000000" data-max-price="10000000">8 triệu - 10 triệu</li>
                                                        <li value="10000000" data-min-price="10000000" data-max-price="15000000">10 triệu - 15triệu</li>
                                                        <li value="15000000" data-min-price="15000000" data-max-price="20000000">15 triệu - 20 triệu</li>
                                                        <li value="20000000" data-min-price="20000000" data-max-price="30000000">20 triệu - 30 triệu</li>
                                                        <li value="30000000" data-min-price="30000000" data-max-price="10000000000">Trên 30 triệu</li>
                                                    </ul>
                                                {% endif %}
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-lg-3 col-md-4 col-year-build" style="display: none;">
                                <select class="select style-0" id="select-year" name="select_year">
                                    <option value="" disabled selected hidden>Năm xây dựng</option>
                                    {% for i in date('Y')-10..date('Y') %}
                                        <option value="{{ i }}">{{ i }}</option>
                                    {% endfor %}
                                </select>
                            </div>
                        </div>
                        <div class="row list-item">
                            <div class="col-lg-3 col-md-4 col-size">
                                <select id="select-size" class="select style-0" name="size">
                                    <option value="0" data-min-size="0" data-max-size="0">Diện tích</option>
                                    <option value="0" data-min-size="0" data-max-size="30">Dưới 30 m2</option>
                                    <option value="31" data-min-size="31" data-max-size="40">31 m2 - 40 m2</option>
                                    <option value="41" data-min-size="41" data-max-size="50">41 m2 - 50 m2</option>
                                    <option value="51" data-min-size="51" data-max-size="60">51 m2 - 60 m2</option>
                                    <option value="61" data-min-size="61" data-max-size="70">61 m2 - 70 m2</option>
                                    <option value="71" data-min-size="71" data-max-size="80">71 m2 - 80 m2</option>
                                    <option value="81" data-min-size="81" data-max-size="90">81 m2 - 90 m2</option>
                                    <option value="91" data-min-size="91" data-max-size="100">91 m2 - 100 m2</option>
                                    <option value="100" data-min-size="100" data-max-size="100000">Trên 100 m2</option>
                                </select>
                            </div>
                            <div class="col-lg-3 col-md-4 col-position-search">
                                <select class="select style-0" id="is_front_alley" name="is_front_alley">
                                    <option data-value="0" class="is_front_alley" id="is_road_front" value="0">Mặt tiền</option>
                                    <option data-value="1" class="is_front_alley" id="is_alley" value="1">Hẻm</option>
                                </select>
                            </div>    
                            <div class="col-lg-3 col-md-4 select-direction-container">
                                <select class="select style-0" id="select-direction" name="direction[]">
                                    <option value="" selected>Hướng</option>
                                    {% set options.directionList = ( options.directionList === "1,2,3,4,5,6,7,8" ? [] : options.directionList) %}
                                    {% for direction in directions %}
                                        <option id="label_direction_{{ direction.directionId }}" value="{{ direction.directionId }}">{{ direction.directionName }}</option>
                                    {% endfor %}
                                </select>
                            </div>
                        </div>
                        <div class="row list-item">
                            <div class="col-lg-6 col-md-8 col-rented-ccch">
                                <div class="title-1 cl6">Tình trạng</div>
                                <?php
                                    $arrStatusListing = explode(",",$options->statusListing);
                                ?>
                                <label class="checkbox">
                                    <input type="checkbox" id="status_listing_5" name="status_listing[]" value="5" />
                                    <span></span> Đặc biệt
                                </label>
                                <label class="checkbox ">
                                    <input type="checkbox" id="status_listing_6" name="status_listing[]" value="6" />
                                    <span></span> Đã thẩm định
                                </label>
                                <label class="checkbox">
                                    <input type="checkbox" id="status_listing" class="status_listing" name="status_listing[]" value="1"/>
                                    <span></span>
                                    <div class="status-rented-saled">{{ listingTypeIdSearch == 1 ? 'Đã bán' : 'Đã thuê' }}</div>
                                </label>
                            </div>
                            <div class="col-lg-6 col-md-12 col-floor-bed-bath select-bed-container">
                                <div class="row">
                                    <div class="col-4 select-floor-container" style="display: none;">
                                        <div class="title-2 cl6"> Số tầng: </div>
                                        <div class="qualitys input">
                                            <a class="minus"><i class="icon-minus-2"></i></a> 
                                            <input id="floor-value" readonly placeholder="Số tầng" type="text" name="floor-value" maxvalue="6" value="">
                                            <a class="plus"><i class="icon-plus-2"></i></a>
                                        </div>               
                                    </div>     
                                    <div class="col-4 select-bed-container" style="display: none;">
                                        <div class="title-2 cl6"> Số phòng ngủ: </div>
                                        <div class="qualitys input">
                                            <a class="minus"><i class="icon-minus-2"></i></a> 
                                            <input id="bed-value" readonly placeholder="Phòng ngủ" type="text" name="bed-value" maxvalue="6" value="">
                                            <a class="plus"><i class="icon-plus-2"></i></a>
                                        </div>
                                    </div>     
                                    <div class="col-4 select-bath-container" style="display: none;">
                                        <div class="title-2 cl6"> Số phòng tắm: </div>
                                        <div class="qualitys input"> 
                                            <a class="minus"><i class="icon-minus-2"></i></a> 
                                            <input id="bath-value" readonly placeholder="Phòng tắm" type="text" name="bath-value" maxvalue="6" value="">
                                            <a class="plus"><i class="icon-plus-2"></i></a>
                                        </div>
                                    </div>             
                                </div>
                            </div>
                        </div>
                        <div class="row list-item">
                            <div class="col-lg-6 col-md-12 col-3d-touring">
                                <div class="title-1 cl6">Loại nội dung</div>
                                <label class="checkbox">
                                    <input type="checkbox" id="virtual-touring" name="virtual_touring" value="1" />
                                    <span></span> 3D Tour
                                </label>
                            </div>
                        </div>
                        <div class="row list-item">
                            <div class="col-lg-6 col-md-12">
                                <div class="save-filter input-group">
                                    <input id="name-search" type="text" class="input" placeholder="Lưu bộ search" value="">
                                    <span class="input-group-addon none">
                                        <span class="btn" id="save-apply-search">Lưu</span>
                                    </span>           
                                </div>
                            </div>
                            <!--  -->
                        </div>
                    </form>
                    <!-- end form -->
                    <button class="reset" type="reset"><i class="icon-reset"></i> Xóa</button>
                </div>
            </div>
        </div>
    </div>
</div>