<script type="text/javascript">
    var options = {{ options|json_encode }};
</script>
<div class="search-muaban group-range-price">
    <form id="form-search-buy">
        <div class="container">
            <div class="row">
                <!-- keyword -->
                <div class="col-12">
                    <input type="text" id="search_text" name="search_text" autocomplete="off" placeholder="Nhập địa điểm tìm kiếm"  class="input search-text">
                    <span class="ic ic-search"></span>
                    <!-- value giá, diện tích khi kéo slide -->
                    <input id="price-from" name="price-from" class="price-input-1 input price-from" placeholder="Giá từ" value="{{ renderPriceNotUnit(options.minPrice) }}" type="hidden">
                    <input id="price-to" name="price-to" class="price-input-2 input price-to" placeholder="Giá đến" {{ options.maxPrice!=maxPrice ? 'value="' ~ renderPriceNotUnit(options.maxPrice) ~ '"' :  "value" }} type="hidden">
                    <input id="unit-price-from" name="unit_price_from" class="unit-price-input-1 input unit-price-from" placeholder="Giá từ" value="{{ renderPriceNotUnit(options.minUnitPrice) }}" type="hidden"/>
                    <input id="unit-price-to" name="unit_price_to" class="unit-price-input-2 input unit-price-to" placeholder="Giá đến" {{ options.maxUnitPrice!=maxUnitPrice ? 'value="' ~ renderPriceNotUnit(options.maxUnitPrice) ~ '"' :  "value" }} type="hidden"/>
                    <input id="size-from" name="size-from" class="size-input-1 input size-from" placeholder="Diện tích từ" value="{{ options.minSize > 0 ? options.minSize : '' }}" type="hidden">
                    <input id="size-to" name="size-to" class="size-input-2 input size-to" placeholder="Diện tích đến" {{ options.maxSize != maxSize ? 'value="' ~ options.maxSize ~ '"' :  "value" }} type="hidden">
                </div>
                <!-- propertyType -->
                <div class="col-12 col-listing-type">
                    <div class="f-s-2 input-group">
                        <div class="title">Loại hình BĐS</div>
                        {% if(listingTypeIdSearch == 1 or listingTypeIdSearch == 2) %}

                            <!-- <select class="select style-0 property_type" id="select-property" name="property_type" multiple="">
                                {% for index, propertyType in propertyTypes[listingTypeIdSearch] if index > 0 %}
                                    <option>Rent</option>
                                    <option>Rent 2222</option>
                                    <option {{ in_array(strval(propertyType.propertyTypeId), explode(',', options.propertyList)) ? 'selected' : '' }} value="{{ propertyType.propertyTypeId }}">{{ propertyType.propertyTypeName }}</option>
                                {% endfor %}
                            </select> -->

                            <select class="select style-0 property_type" name="property_type" id="select-property" multiple="multiple">
                                {% for cat in propertyTypes[listingTypeIdSearch] %}

                                    <optgroup label="{{cat.categoryTypeName}}" class="opt-group">
                                        {% for propType in cat.propertyTypes %}
                                            <option value="{{ propType.propertyTypeId }}">{{propType.propertyTypeName}}</option>
                                        {% endfor %}
                                    </optgroup>

                                {% endfor %}
                            </select>


                            <!-- <div class="dropdown dropdown-property">
                                <button class="btn dropdown-toggle" type="button" id="dropdown-popup-purchase" data-toggle="dropdown" aria-haspopup="true" aria-expanded="true">
                                    Loại BĐS
                                    <i class="icon icon-down-arrow"></i>
                                </button>
                                <div class="dropdown-menu dropdown-menu-property-consult" aria-labelledby="dropdown-popup-purchase">
                                    <div class="panel-group" id="popup-property-purchase" role="tablist" aria-multiselectable="true">
                                        {% for cat in propertyTypes[1] %}
                                            <div class="panel panel-default">
                                                <div class="panel-heading" role="tab" id="heading{{cat.categoryTypeId}}consult">
                                                    <h4 class="panel-title">
                                                        

                                                        <a role="button" class="propTypeHead" data-toggle="collapse" data-parent="#popup-property-purchase" href="#collapse{{cat.categoryTypeId}}consult" aria-expanded="false" aria-controls="collapse{{cat.categoryTypeId}}consult">
                                                            <input type="checkbox" class="" name="" value="" />
                                                            {{cat.categoryTypeName}}
                                                        </a>
                                                    </h4>
                                                </div>
                                                <div id="collapse{{cat.categoryTypeId}}consult" class="panel-collapse collapse" role="tabpanel" aria-labelledby="heading{{cat.categoryTypeId}}consult">
                                                    <div class="panel-body">
                                                        <ul class="ul-check-checkbox i-checkbox">
                                                            {%for propType in cat.propertyTypes%}
                                                                <li class="property-type-radio">
                                                                    <input type="checkbox" class="propTypeVal{{propType.propertyTypeId}} property_type" name="property_type" value="{{propType.propertyTypeId}}">
                                                                    <label for="">{{propType.propertyTypeName}}</label>
                                                                </li>
                                                            {%endfor%}
                                                        </ul>
                                                    </div>
                                                </div>
                                            </div>
                                        {% endfor %}
                                    </div>
                                </div>
                            </div> -->

                            <!-- Loại giá : only dự án -->
                            <div class="dropdown dropdown-sort bds" id="select-type-price" style="display: none;">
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
                                {% for index, propertyType in propertyTypes[listingTypeIdSearch] if index > 0 %}
                                    <option {{ in_array(strval(propertyType.propertyTypeId), explode(',', options.propertyList)) ? 'selected' : '' }} value="{{ propertyType.propertyTypeId }}">{{ propertyType.propertyTypeName }}</option>
                                {% endfor %}
                            </select>
                            <!-- Loại giá : only dự án -->
                            <div class="dropdown dropdown-sort bds" id="select-type-price">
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
                </div>
                <!-- khu vực : TP, Quận, Phường, Đường -->
                <div class="col-12 col-area">
                    <div class="title">Khu vực</div>
                    <div class="row">
                        <!-- city -->
                        <div class="col-6 col-city">
                            <select class="select" id="select-city" name="select_city" title="Chọn TP">
                                <option value="1">Tp Hồ Chí Minh</option>
                            </select>
                        </div>
                        <!-- district -->
                        <div class="col-6 col-district col-select-multi">
                            <select id="select-district" name="select_district" multiple="" class="select" style="display: none;">
                                {% for district in s_districts %}
                                    <option {{ in_array(strval(district.districtId), explode(',', options.districtIds)) ? 'selected' : '' }} value="{{ district.districtId }}">{{ district.districtName }}</option>
                                {% endfor %}
                            </select>
                        </div>
                        <!-- ward -->
                        <div class="col-6 col-ward col-select-multi">
                            <select class="select" multiple="" {{s_wards|length==0 ? 'disabled="disabled"' : ''}} id="select-ward" name="select_ward" style="display: none;">
                                {% for district in s_wards %} 
                                    <optgroup class="optionGroup-{{ district.districtId }}" label='{{ district.districtName  }}'>
                                        {% for ward in district.wards %}
                                            <option {{ in_array(strval(ward.wardId), explode(',', options.wardIds)) ? 'selected' : '' }} value="{{ ward.wardId }}">{{ ward.wardName }}</option>
                                        {% endfor %}
                                    </optgroup>
                                {% endfor %}
                            </select>
                        </div>
                        <!-- street -->
                        <div class="col-6 col-street">
                            <div class="div-select">
                                <select class="select" {{ s_streets|length == 0 ? 'disabled="disabled"' : ''}} id="select-street_sb" name="select_street_sb">
                                    <option value="" selected>Đường</option>
                                    {% for street in s_streets %}
                                        <option {{ (options.streetId) == (street.streetId) ? "selected" : "" }} value="{{ street.streetId }}">{{ street.streetName }}</option>
                                    {% endfor %}
                                </select>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- năm xây dựng -->
                <div class="col-12 col-year-build" style="display: none;">
                    <div class="dropdown dropdown-sort year">
                        <button class="btn dropdown-toggle dropdown-searching" type="button" id="dropdown_year" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">{{ options.minYearBuilt ? 'Năm: '~options.minYearBuilt : 'Năm xây dựng' }}</button>
                        <div class="dropdown-menu" aria-labelledby="dropdown_year">
                            <ul class="ul-check-radio i-radio" id="select-year">
                                {% for i in date('Y')..date('Y')-10 %}
                                    <li class="li-year" data-id="year-{{ i }}" data-text="{{ i }}" data-val="{{ i }}">
                                        <input data-text="{{ i }}" class="select-year" type="radio" id="year-{{ i }}" name="select_year" value="{{ i }}" />
                                        <label for="year-{{ i }}">{{ i }}</label>
                                    </li>
                                {% endfor %}
                            </ul>
                        </div>
                    </div>
                </div>
                <!-- khoảng giá -->
                <div class="col-12 col-price">
                    {% if(listingTypeIdSearch == 1 or (listingTypeIdSearch == 99 and options.typePrice == 1)) %}
                        <div class="title title-price-slide">Khoảng giá (tỷ)</div>
                    {% else %}
                        <div class="title title-price-slide">Khoảng giá (triệu)</div>
                    {% endif %}
                    <div class="show-price">
                        <div class="div-chart">
                            {% if(listingTypeIdSearch == 2 or (listingTypeIdSearch == 99 and options.typePrice == 2)) %}
                                <input id="range-slide-price" class="price-range-input" data-min="0" data-max="150" data-from="0" data-to="150" data-step="1"/>
                            {% else %}
                                <input id="range-slide-price" class="price-range-input" data-min="0" data-max="15" data-from="0" data-to="15" data-step="1"/>
                            {% endif %}
                        </div>
                    </div>
                </div>
                <!-- đơn giá -->
                <div class="col-12 col-unit-price">
                    <div class="title title-unit-price-slide">Đơn giá (triệu/m<sup>2</sup>)</div>
                    <div class="show-price">
                        <div class="div-chart">
                            <input id="range-slide-unit-price" class="unit-price-range-input" data-min="0" data-max="500" data-from="0" data-to="500" data-step="1"/>
                        </div>
                    </div>
                </div>
                <!-- diện tích -->
                <div class="col-12 col-size" style="display: none;">
                    <div class="title">Diện tích (m<sup>2</sup>)</div>
                    <div class="show-size">
                        <div class="div-chart">
                            <input id="range-slide-size" class="size-range-input" data-min="0" data-max="500" data-from="0" data-to="500" data-step="20"/>
                        </div>
                    </div>
                </div>
                <!-- vị trí : mặt tiền/hẻm -->
                <div class="col-12 col-position-search" style="display: none;">
                    <div class="title">Vị trí</div>
                    <div class="toggle-radio-btn radio-number">
                        <input class="select-postion" type="radio" id="position_1" name="is_front_alley" value="0" />
                        <label for="position_1">Mặt tiền</label>

                        <input class="select-postion" type="radio" id="position_2" name="is_front_alley" value="1" />
                        <label for="position_2">Hẻm</label>
                    </div>
                </div>
                <!-- phòng ngủ -->
                <div class="col-12 col-bed-container" style="display: none;">
                    <div class="title">Số phòng ngủ</div>
                    <div class="toggle-radio-btn radio-number">
                        <input class="select-bedroom" type="radio" name="bed-value" id="bedroom_all" value="" checked/>
                        <label for="bedroom_all">Tất cả</label>

                        <input class="select-bedroom" type="radio" name="bed-value" id="bedroom_1" value="1"/>
                        <label for="bedroom_1">1</label>

                        <input class="select-bedroom" type="radio" name="bed-value" id="bedroom_2" value="2"/>
                        <label for="bedroom_2">2</label>

                        <input class="select-bedroom" type="radio" name="bed-value" id="bedroom_3" value="3"/>
                        <label for="bedroom_3">3</label>

                        <input class="select-bedroom" type="radio" name="bed-value" id="bedroom_4" value="4"/>
                        <label for="bedroom_4">4</label>

                        <input class="select-bedroom" type="radio" name="bed-value" id="bedroom_5" value="5"/>
                        <label for="bedroom_5">5+</label>
                    </div>
                </div>
                <!-- phòng tắm -->
                <div class="col-12 col-bath-container" style="display: none;">
                    <div class="title">Số phòng tắm</div>
                    <div class="toggle-radio-btn radio-number">
                        <input class="select-bathroom" type="radio" name="bath-value" id="bathroom_all" value="" checked/>
                        <label for="bathroom_all">Tất cả</label>

                        <input class="select-bathroom" type="radio" name="bath-value" id="bathroom_1" value="1"/>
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
                <!-- Số tầng -->
                <div class="col-12 col-floor-container" style="display: none;">
                    <div class="title">Số tầng</div>
                    <div class="toggle-radio-btn radio-number">
                        <input class="select-floor" type="radio" name="floor-value" id="floor_all" value="" checked/>
                        <label for="floor_all">Tất cả</label>

                        <input class="select-floor" type="radio" name="floor-value" id="floor_1" value="1"/>
                        <label for="floor_1">1</label>

                        <input class="select-floor" type="radio" name="floor-value" id="floor_2" value="2">
                        <label for="floor_2">2</label>

                        <input class="select-floor" type="radio" name="floor-value" id="floor_3" value="3">
                        <label for="floor_3">3</label>

                        <input class="select-floor" type="radio" name="floor-value" id="floor_4" value="4">
                        <label for="floor_4">4</label>

                        <input class="select-floor" type="radio" name="floor-value" id="floor_5" value="5">
                        <label for="floor_5">5+</label>
                    </div>
                </div>
                <!-- hướng -->
                <div class="col-12 col-direction">
                    <div class="title">Hướng</div>
                    <div class="toggle-radio-btn">
                        {% set arrDirection = explode(",", options.directionList) %}
                        <input type="checkbox" id="direction-all" value="" {{ arrDirection|length == 8 ? 'checked' : '' }}/>
                        <label for="direction-all">Tất cả</label>
                        {% for index, direction in directions %}
                            {% set selected = in_array(strval(direction.directionId), arrDirection) ? 1 : 2 %}
                            <input type="checkbox" name="direction[]" class="direction-advance" id="direction-{{index}}" value="{{ direction.directionId }}" {{ selected == 1 ? 'checked' : '' }}/>
                            <label for="direction-{{index}}">{{ direction.directionName }}</label>
                        {% endfor %}
                    </div>
                </div>
                <!-- tình trạng : đặc biệt, Đã xác thực, đã bán/thuê -->
                <div class="col-12 col-rented-ccch" style="display: none;">
                    <div class="title">Tình trạng</div>
                    <div class="toggle-radio-btn">
                        {% set arrStatusListing = explode(",", options.statusListing) %}
                        <input type="checkbox" id="status_listing-all" value="" {{ arrStatusListing|length == 4 ? 'checked' : '' }}/>
                        <label for="status_listing-all">Tất cả</label>

                        <input {{in_array(5,arrStatusListing) ? 'checked="checked"' : ''}} class="status_listing" type="checkbox" name="status_listing[]" id="status_listing-5" value="5" />
                        <label for="status_listing-5">Đặc biệt</label>

                        <input {{in_array(6,arrStatusListing) ? 'checked="checked"' : ''}} class="status_listing" type="checkbox" name="status_listing[]" id="status_listing-6" value="6" />
                        <label for="status_listing-6">Đã xác thực</label>

                        <input {{in_array(7,arrStatusListing) ? 'checked="checked"' : ''}} type="checkbox" class="status_listing" name="status_listing[]" id="status_listing-7" value="7" />
                        <label for="status_listing-7">Đang xác thực</label>

                        <input {{in_array(1,arrStatusListing) ? 'checked="checked"' : ''}} class="status_listing" type="checkbox" name="status_listing[]" id="status_listing-1" value="1" />
                        <label for="status_listing-1" class="status-rented-saled">{{ listingTypeIdSearch == 1 ? 'Đã bán' : 'Đã thuê' }}</label>
                    </div>
                </div>
                <!-- tiến độ : only dự án -->
                <div class="col-12 col-progress-project" style="display: none;">
                    {% set arrStatusProgress = explode(",", options.statusIds) %}
                    <div class="title">Tiến độ</div>
                    <div class="toggle-radio-btn">
                        <input type="checkbox" id="select-all-progress" value=""/>
                        <label for="select-all-progress">Tất cả</label>
                        
                        <input {{in_array(43,arrStatusProgress) ? 'checked' : ''}} class="select-progress" type="checkbox" id="progress-43" name="progress[]" value="43"/>
                        <label for="progress-43">Sắp mở bán</label>

                        <input {{in_array(44,arrStatusProgress) ? 'checked' : ''}} class="select-progress" type="checkbox" id="progress-44" name="progress[]" value="44"/>
                        <label for="progress-44">Đã hoàn thành</label>
                    </div>
                </div>
                <!-- Loại nội dung : 3D -->
                <div class="col-12 col-3d-touring">
                    <div class="title">Loại nội dung</div>
                    <div class="toggle-radio-btn">
                        <input type="radio" name="virtual_touring" id="virtual-touring_all" value=""{{options.virtualtouring ? '' : 'checked' }}>
                        <label for="virtual-touring_all">Tất cả</label>

                        <input type="radio" {{ options.virtualtouring ? 'checked="checked"' : '' }} id="virtual-touring" name="virtual_touring" value="1" />
                        <label for="virtual-touring">3D Tour</label>
                    </div>
                </div>
                <!-- Actions -->
                <div class="col-12 col-save">
                    <div class="title">Lưu bộ tìm kiếm</div>
                    <div class="save-filter input-group">
                        <input id="name-search" type="text" class="input" placeholder="Lưu bộ search" value="">
                        <span class="input-group-addon none">
                            <span class="btn" id="save-apply-search">Lưu</span>
                        </span>
                    </div>
                </div>
            </div>
        </div>
    </form>

    <div class="bl-button">
        <button id="apply-search" class="btn btn-search"><span class="ic ic-search-b"></span>Tìm kiếm</button>
    </div>
</div>
