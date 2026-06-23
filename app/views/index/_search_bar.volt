<link href="/assets/plugins/selectize.js/dist/css/selectize.css" rel="stylesheet" type="text/css" />
<div class="bl-search-filter">
    <div class="content-search-bar">
        <div class="col-sm-12">
            <div class="row">
                <form id="form-search-buy" onsubmit="event.preventDefault(); return false; ">
                    <div class="div-search">
                        <div class="bl-inline bl-species">
                            <div class="group-select">
                                <div class="select-listing">
                                    <select id="search-buy-rent" type="select" class="form-control">
                                        <option value="1" {{ listingTypeId == 1 ? 'selected' : '' }} data-value="1">Mua</option>
                                        <option value="2" {{ listingTypeId == 2 ? 'selected' : '' }} data-value="2">Thuê</option>
                                    </select>
                                </div>
                            </div>
                        </div>
                        <div class="input-search">
                            <div class="inner-show-search">
                                <div class="search-elements" style="">
                                    <div id="locations_name_show" data-target-form="input_locations" class="p-element">
                                        Tùy chỉnh khu vực
                                        <button type="button" class="a-close"></button>
                                    </div>

                                    <div id="keyword_name_show" autocomplete="off" data-target-form="input_keyword" class="p-element">
                                        Từ khóa: <span>Tất cả</span>
                                        <button type="button" class="a-close"></button>
                                    </div>

                                    <div id="district_name_show" data-target-form="select_district" class="p-element">
                                        <span>TP.Hồ Chí Minh</span>
                                        <button type="button" class="a-close"></button>
                                    </div>

                                    <div id="ward_name_show" data-target-form="select_ward" class="p-element">
                                        <span>Phường: tất cả</span>
                                        <button type="button" class="a-close"></button>
                                    </div>

                                    <div id="property_name_show" data-target-form="property_type" class="p-element">
                                        <span>Nhà riêng</span>
                                        <button type="button" class="a-close"></button>
                                    </div>

                                    <div id="monopoly_listing_show" data-target-form="monopoly_listing" class="p-element">
                                        <span>Bất động sản độc quyền</span>
                                        <button type="button" class="a-close"></button>
                                    </div>

                                    <div id="status_listing_show" data-target-form="status_listing" class="p-element">
                                        <span>{{ listingTypeId == 1 ? 'Đã bán' : 'Đã thuê' }}</span>
                                        <button type="button" class="a-close"></button>
                                    </div>

                                    <div id="price_show" data-target-form="price_slider" class="p-element">
                                        <span>5-7 tỷ</span>
                                        <button type="button" class="a-close"></button>
                                    </div>

                                    <div id="size_show" data-target-form="size_slider" class="p-element">
                                        <span>50-150 m2</span>
                                        <button class="a-close"></button>
                                    </div>

                                    <div id="bed_show" data-target-form="bed-value" class="p-element">
                                        <span>2 phòng ngủ</span>
                                        <button type="button" class="a-close"></button>
                                    </div>

                                    <div id="bath_show" data-target-form="bath-value" class="p-element">
                                        <span>2 phòng tắm</span>
                                        <button type="button" class="a-close"></button>
                                    </div>

                                    <div id="floor_show" data-target-form="floor-value" class="p-element">
                                        <span>2 tầng</span>
                                        <button type="button" class="a-close"></button>
                                    </div>

                                    <div id="direction_show" data-target-form="direction[]" class="p-element">
                                        <span>Hướng: Đông, Đông bắc</span>
                                        <button type="button" class="a-close"></button>
                                    </div>
                                    <div id="is_road_front_show" data-target-form="is_road_front" class="p-element">
                                        <div class="bl-inline"><span>Mặt tiền</span></div>
                                        <button class="a-close btn-close"></button>
                                    </div>

                                    <div id="is_alley_show" data-target-form="is_alley" class="p-element">
                                        <div class="bl-inline"><span>Hẻm</span></div>
                                        <button class="a-close btn-close"></button>
                                    </div>
                                </div>
                                <div id="show-more-search"></div>
                                <div style="display:inline-block">
                                    <input type="text" class="search_text" name="search_text" placeholder="Nhập từ khóa tìm kiếm, vd: Quận 1" />
                                </div>
                            </div>
                        </div>
                        <button type="button" class="btn-search">Tìm kiếm</button>
                    </div>
                    <div class="bl-choose">
                        <input type="hidden" name="input_locations" value="{{options.locations|json_encode}}" >
                        <input id="input_keyword" type="hidden" name="input_keyword" value="{{options.keyword}}" >
                        <div class="bl-inline bl-bds">
                            <div class="group-select">
                                <div class="select-bds">
                                    <select name="property_type" type="select" class="form-control property_type" data-placeholder="Loại hình BĐS">
                                        {% for index, propertyType in propertyTypes[listingTypeId] %}
                                            {% if(index > 0) %}
                                                <option {{ intval(options.propertyList) == (propertyType.propertyTypeId) ? "selected" : "" }} value="{{ propertyType.propertyTypeId }}">{{ propertyType.propertyTypeName }}</option>
                                            {% endif %}
                                        {% endfor %}
                                    </select>
                                </div>
                            </div>
                        </div>
                        <div class="bl-inline bl-district">
                            <div class="group-select">
                                <div class="select-district">
                                    <select type="select" name="select_district" id="select-district" class="form-control hidden" data-placeholder="Quận">
                                        <option></option>
                                        <option value="{{s_districtIds|join(",")}}">Tất cả</option>
                                        {% for district in s_districts %}
                                            <option {{ (options.districtIds) == (district.districtId) ? "selected" : "" }} value="{{ district.districtId }}">{{ district.districtName }}</option>
                                        {% endfor %}
                                    </select>
                                </div>
                            </div>
                        </div>
                        <div class="bl-inline bl-ward">
                            <div class="group-select">
                                <div class="select-ward">
                                    <select type="select" name="select_ward" id="select-ward" {{s_wards|length==0 ? 'disabled="disabled"' : ''}} class="form-control hidden" data-placeholder="Phường">
                                        <option></option>
                                        <option value="{{s_wardIds|join(",")}}">Tất cả</option>
                                        {% for ward in s_wards %}
                                            <option  {{ (options.wardIds) == (ward.wardId) ? "selected" : "" }} value="{{ ward.wardId }}">{{ ward.wardName }}</option>
                                        {% endfor %}
                                    </select>
                                </div>
                            </div>
                        </div>
                        <div class="bl-inline bl-utilities">
                            <button class="dropdown-toggle" id="btn-filter" data-toggle="dropdown" aria-controls="myTabDrop1-contents">
                                Thêm tiêu chí
                            </button>
                            <div class="dropdown-menu" aria-labelledby="btn-filter" id="btn-district-dropdown">
                                <button class="btn-close-choose"></button>
                                <!-- Tab panes -->
                                <div class="tab-content">
                                    <div role="tabpanel" class="tab-pane active" id="buy">
                                        <div class="row">
                                            <div class="col-sm-12 col-choose col-direction">
                                                <div class="col-sm-12 p-l-0" style="margin-top: 10px;">
                                                    <div class="col-sm-12">
                                                        {#<div class="col-sm-3">
                                                            <div class="bl-checkbox">
                                                                <input {{options.guaranteed ? 'checked="checked"' : ''}} type="checkbox" id="monopoly_listing" class="monopoly_listing"  name="monopoly_listing" value="1">
                                                                <label for="monopoly_listing">Đã thẩm định</label>
                                                            </div>
                                                        </div>#}
                                                        <?php
                                                            $arrStatusListing = explode(",",$options->statusListing);
                                                        ?>
                                                        <div class="bl-checkbox bl-inline">
                                                            <input {{in_array(5,arrStatusListing) ? 'checked="checked"' : ''}} type="checkbox" value="5" id="status_listing_5" class="status_listing"  name="status_listing[]">
                                                            <label for="status_listing_5">Đặc biệt</label>
                                                        </div>
                                                        <div class="bl-checkbox bl-inline">
                                                            <input {{in_array(6,arrStatusListing) ? 'checked="checked"' : ''}} type="checkbox" value="6" id="status_listing_6" class="status_listing"  name="status_listing[]">
                                                            <label for="status_listing_6">Đã thẩm định</label>
                                                        </div>
                                                        <div class="bl-checkbox bl-inline">
                                                            <input {{in_array(1,arrStatusListing) ? 'checked="checked"' : ''}} type="checkbox" id="status_listing" class="status_listing"  name="status_listing[]" value="1">
                                                            <label for="status_listing" class="lb-sold-rented">{{ listingTypeId == 1 ? 'Đã bán' : 'Đã thuê' }}</label>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-sm-12 col-choose col-chart">
                                                <div class="row">
                                                    <div class="col-sm-6">
                                                        <div class="row">
                                                            <div class="col-sm-12">
                                                                <label class="col-sm-4 control-label">Giá tiền:</label>
                                                                <div class="col-sm-8">
                                                                    <div class="row">
                                                                        <div class="col-sm-7">
                                                                            <div class="bl-inline bl-radio">
                                                                                <input type="radio" {{options.priceKey == 0 ? 'checked="checked"' : ''}} id="slide-price" class="slide-input-price" value="0" data-value="0" name="slide_input_price"/>
                                                                                <label for="slide-price">Kéo chọn</label>
                                                                            </div>
                                                                        </div>
                                                                        <div class="col-sm-5 p-0">
                                                                            <div class="bl-inline bl-radio">
                                                                                <input type="radio" {{options.priceKey == 1 ? 'checked="checked"' : ''}} id="input-price" class="slide-input-price" value="1" data-value="1" name="slide_input_price">
                                                                                <label for="input-price">Nhập</label>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="col-sm-12 slider-container slider-container-price">
                                                                <div class="hidden">
                                                                    <input class="price-from" name="price-from" type="text" id="price-from" value="{{ renderPrice(options.minPrice) }}" placeholder="Từ" data-price="{{ priceValueSlide(options.minPrice, listingTypeId) }}">
                                                                    <input class="price-to" name="price-to" type="text" id="price-to" {{ options.maxPrice!=maxPrice ? 'value="' ~ renderPrice(options.maxPrice) ~ '"' :  "value" }} placeholder="Đến" data-price="{{ priceValueSlide(options.maxPrice, listingTypeId) }}">
                                                                </div>
                                                                <input id="price-slider" type="text" class="span2 slider" data-slider-tooltip="hide" value="{{ options.minPrice }},{{ options.maxPrice }}" data-slider-value="[{{ options.minPrice }},{{ options.maxPrice }}]" data-slider-default-value="[0,{{maxDefaultPrice}}]"/>
                                                            </div>
                                                            <div class="col-sm-12 form-select select-price-option" style="display: none;">
                                                                <select id="select-price" class="form-control"></select>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-6">
                                                        <div class="row">
                                                            <div class="col-sm-12">
                                                                <label class="col-sm-4 control-label">Diện tích:</label>
                                                                <div class="col-sm-8">
                                                                    <div class="row">
                                                                        <div class="col-sm-7">
                                                                            <div class="bl-inline bl-radio">
                                                                                <input class="slide-input-size" {{options.sizeKey == 0 ? 'checked="checked"' : ''}} type="radio" id="slide-size" value="0" data-value="0" name="slide_input_size"/>
                                                                                <label for="slide-size">Kéo chọn</label>
                                                                            </div>
                                                                        </div>
                                                                        <div class="col-sm-5 p-0">
                                                                            <div class="bl-inline bl-radio">
                                                                                <input class="slide-input-size" {{options.sizeKey == 1 ? 'checked="checked"' : ''}} type="radio" id="input-size" value="1" data-value="1" name="slide_input_size">
                                                                                <label for="input-size">Nhập</label>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="col-sm-12 slider-container slider-container-size">
                                                                <div class="hidden">
                                                                    <input name="size-from" type="text" id="size-from"  value="{{ options.minSize ? options.minSize:'' }}" placeholder="Từ" data-size="{{ sizeValueSlide(options.minSize) }}">
                                                                    <input name="size-to" type="text" id="size-to" {{ options.maxSize!=maxSize ?  'value="' ~ options.maxSize ~ '"' : "" }} placeholder="Đến" data-size="{{ sizeValueSlide(options.maxSize) }}">
                                                                </div>
                                                                <input id="size-slider" type="text" class="span2 slider" data-slider-tooltip="hide" value="{{ options.minSize }},{{ options.maxSize }}" data-slider-value="[{{ options.minSize }},{{ options.maxSize }}]" data-slider-default-value="[0,{{maxDefaultSize}}]"/>
                                                            </div>
                                                            <div class="col-sm-12 form-select select-size-option" style="display: none;">
                                                                <select id="select-size" class="form-control"></select>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-sm-12 col-choose col-position-search">
                                                <div class="row">
                                                    <div class="col-sm-6">
                                                        <label class="col-sm-12 control-label p-l-0">Vị trí:</label>
                                                        <div class="col-sm-12 p-l-0">
                                                            <div class="row">
                                                                <div class="col-sm-4 p-0">
                                                                    <div class="bl-inline bl-radio">
                                                                        <input {{options.position == 1 ? 'checked="checked"' : ''}} data-value="0" class="is_front_alley" type="radio" id="is_road_front" value="0" name="is_front_alley"/>
                                                                        <label for="is_road_front">Mặt tiền</label>
                                                                    </div>
                                                                </div>
                                                                <div class="col-sm-3 p-0">
                                                                    <div class="bl-inline bl-radio">
                                                                        <input {{options.position == 2 ? 'checked="checked"' : ''}} data-value="1" class="is_front_alley" type="radio" id="is_alley" value="1" name="is_front_alley">
                                                                        <label for="is_alley">Hẻm</label>
                                                                    </div>
                                                                </div>
                                                                <div class="col-sm-5 col-alley-search">
                                                                    <input type="text" id="alley" class="form-control" name="alley" placeholder="Độ rộng (m)" style="display: none" value="{{options.maxAlley ? options.maxAlley : ''}}"/>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-sm-12 col-choose col-room">
                                                <div class="row">
                                                    <div class="col-sm-4 select-bed-container">
                                                        <label class="col-sm-12 control-label">Phòng ngủ:</label>
                                                        <div class="col-sm-12">
                                                            <div class="btn-group" role="group" aria-label="...">
                                                                <button type="button" class="btn btn-default btn-down"><img src="/assets/images/version-4/icons/ic-minus.png" /></button>
                                                                <input id="bed-value" readonly type="text" name="bed-value" class="btn btn-default" value="{{options.minBedroom ? options.minBedroom: 0 }}">
                                                                <button type="button" class="btn btn-default btn-up"><img src="/assets/images/version-4/icons/ic-plus.png" /></button>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-4 select-bath-container">
                                                        <label class="col-sm-12 control-label">Phòng tắm</label>
                                                        <div class="col-sm-12">
                                                            <div class="btn-group" role="group" aria-label="...">
                                                                <button type="button" class="btn btn-default btn-down"><img src="/assets/images/version-4/icons/ic-minus.png" /></button>
                                                                <input id="bath-value" readonly type="text" name="bath-value" class="btn btn-default" value="{{options.minBathroom ? options.minBathroom: 0 }}">
                                                                <button type="button" class="btn btn-default btn-up"><img src="/assets/images/version-4/icons/ic-plus.png" /></button>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-4 select-floor-container">
                                                        <label class="col-sm-12 control-label">Số tầng</label>
                                                        <div class="col-sm-12">
                                                            <div class="btn-group" role="group" aria-label="...">
                                                                <button type="button" class="btn btn-default btn-down"><img src="/assets/images/version-4/icons/ic-minus.png" /></button>
                                                                <input id="floor-value" readonly type="text" name="floor-value" class="btn btn-default" value="{{options.minNumberFloor ? options.minNumberFloor: 0 }}">
                                                                <button type="button" class="btn btn-default btn-up"><img src="/assets/images/version-4/icons/ic-plus.png" /></button>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-sm-12 col-choose col-direction">
                                                <label class="col-sm-12 control-label">Hướng:</label>
                                                <div class="col-sm-12">
                                                    {% set options.directionList = ( options.directionList === "1,2,3,4,5,7,6,8" ? [] : options.directionList) %}
                                                    {% for direction in directions %}
                                                        <div class="bl-inline bl-checkbox">
                                                            {% if direction.directionId in options.directionList %}
                                                                <input checked="checked" type="checkbox" id="direction_{{ direction.directionId }}" name="direction[]" value="{{ direction.directionId }}">
                                                            {% else %}
                                                                <input type="checkbox" id="direction_{{ direction.directionId }}" name="direction[]" value="{{ direction.directionId }}">
                                                            {% endif %}
                                                            <label id="label_direction_{{ direction.directionId }}" for="direction_{{ direction.directionId }}">{{ direction.directionName }}</label>
                                                        </div>
                                                    {% endfor %}

                                                </div>
                                            </div>
                                            <div class="col-sm-12 text-center bl-button">
                                                <button type="button" id="apply-search" class="btn btn-submit dismiss-dopdown btn-orange">Áp dụng</button>
                                                <button type="button" id="reset-search" class="btn btn-submit" >Làm mới</button>
                                                <button type="button" class="btn btn-submit hide" data-dismiss="dopdown">Lưu Tìm Kiếm</button>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="bl-inline pull-right hidden">
                            <button class="btn-save-search">Lưu tìm kiếm</button>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
<script id="searchValuesTemplate" type="text/template7">
    {{"{{#each values}}"}}
    <a value="{{"{{value}}"}}" type="{{"{{../type}}"}}" class="value-item dropdown-item" >
    {{"{{name}}"}}
    </a>
    {{"{{/each}}"}}
</script>
<script type="text/javascript">
    var selectValuables = {{ propertyTypes|json_encode }};
    var valueFilter = {
    'defaultPriceFrom' :{{ options.minPrice ? options.minPrice: 0 }},
        'defaultPriceTo' :{{ options.maxPrice ? options.maxPrice: maxPrice }},
        'defaultSizeFrom' :{{ options.minSize ? options.minSize: 0 }},
        'defaultSizeTo' :{{ options.maxSize ? options.maxSize: maxSize }},
    };
    var valueDefault = {
    'maxSize' :{{ maxSize }},
        'maxPrice' :{{ maxPrice }},
    };
    var currentPropertyData = selectValuables[{{listingTypeId}}][0];
    var slugListingType = "{{listingTypeId === 1 ? "/mua/" : (listingTypeId === 2 ? '"/thue/"' : '/du-an/') }}";
    var listingTypeId = {{ listingTypeId }};
    var propertyTypeId = {{ options.propertyList ? options.propertyList :  'null' }};
</script>
