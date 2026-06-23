<div class="modal" id="popup-filter" tabindex="-1" role="dialog" aria-labelledby="">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <a href="javascript:;" class="a-back" data-dismiss="modal" aria-label="Close"></a>
                <h4 class="modal-title" id="myModalLabel">Lọc dữ liệu</h4>
                <a href="" class="a-save" style="display: none;">Lưu tìm kiếm</a>
            </div>
            <div class="modal-body">
                <form id="form-search-buy">
                    <div class="row">
                        <input id="input_keyword" type="hidden" autocomplete="off" name="input_keyword" value="{{options.keyword}}" >
                        <div class="bl-table bl-species">
                            <input type="checkbox" hidden="">
                            <div is="0" class="btn-group m-b" tabindex="0">
                                <a id="search-buy" is="0" class="buy-rent btn btn-buy {{ options.listingTypeList }} {{ options.listingTypeList == 1 ? 'active' : '' }}" data-value="1">Mua</a>
                                <a id="search-rent" is="1" class="buy-rent btn btn-rent {{ options.listingTypeList }} {{ options.listingTypeList == 2 ? 'active' : '' }}" data-value="2">Thuê</a>
                            </div>
                        </div>
                        <div class="bl-table col-border col-apartment">
                            <label class="bl-inline col-30 control-label">Loại BĐS</label>
                            <div class="bl-inline col-70">
                                <div class="group-select">
                                    <div class="select-apartment">
                                        <select type="select" id="select-property" name="property_type" class="form-control property_type">
                                            {% for index, propertyType in propertyTypes[listingTypeId] %}
                                                {% if(index > 0) %}
                                                    <option {{ intval(options.propertyList) == propertyType.propertyTypeId ? "selected" : "" }} value="{{ propertyType.propertyTypeId }}">{{ propertyType.propertyTypeName }}</option>
                                                {% endif %}
                                            {% endfor %}
                                        </select>
                                    </div>
                                </div>
                            </div>
                            <div class="bl-table col-bds">
                                <div class="bl-inline col-100">
                                    {#<div class="bl-inline col-60">
                                        <div class="bl-checkbox bl-inline">
                                            <input {{options.guaranteed ? 'checked="checked"' : ''}} type="checkbox" id="monopoly_listing" class="monopoly_listing" name="monopoly_listing" value="1">
                                            <label for="monopoly_listing">Đã thẩm định</label>
                                        </div>
                                    </div>#}
                                    <?php
                                        $arrStatusListing = explode(",",$options->statusListing);
                                    ?>
                                    <div class="bl-inline col-40 col-rented-ccch">
                                        <div class="bl-checkbox bl-inline">
                                            <input {{in_array(5,arrStatusListing) ? 'checked="checked"' : ''}} id="status_listing_5" name="status_listing[]" value="5" type="checkbox">
                                            <label for="status_listing_5" class="lb-sold-rented">Đặc biệt</label>
                                        </div>
                                    </div>
                                    <div class="bl-inline col-40 col-rented-ccch">
                                        <div class="bl-checkbox bl-inline">
                                            <input {{in_array(6,arrStatusListing) ? 'checked="checked"' : ''}} id="status_listing_6" name="status_listing[]" value="6" type="checkbox">
                                            <label for="status_listing_6" class="lb-sold-rented">Đã thẩm định</label>
                                        </div>
                                    </div>
                                    <div class="bl-inline col-40 col-rented-ccch">
                                        <div class="bl-checkbox bl-inline">
                                            <input {{in_array(1,arrStatusListing) ? 'checked="checked"' : ''}} type="checkbox" id="status_listing" class="status_listing" name="status_listing[]" value="1">
                                            <label for="status_listing" class="lb-sold-rented">{{ listingTypeId == 1 ? 'Đã bán' : 'Đã thuê' }}</label>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="bl-table col-border">
                            <label class="bl-inline col-30 control-label">Quận/Huyện</label>
                            <div class="bl-inline col-70">
                                <div class="group-select">
                                    <div class="select-district">
                                        <select type="select" dir="rtl" id="select-district" name="select_district" class="form-control" data-placeholder="Quận">
                                            <option value="{{s_districtIds|join(",")}}">Tất cả</option>
                                            {% for district in s_districts %}
                                                <option {{ (options.districtIds) == (district.districtId) ? "selected" : "" }} value="{{ district.districtId }}">{{ district.districtName }}</option>
                                            {% endfor %}
                                        </select>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="bl-table col-border">
                            <label class="bl-inline col-30 control-label">Phường/Xã</label>
                            <div class="bl-inline col-70">
                                <div class="group-select">
                                    <div class="select-ward">
                                        <select type="select" {{s_wards|length==0 ? 'disabled="disabled"' : ''}} id="select-ward" dir="rtl" name="select_ward" class="form-control" data-placeholder="Phường">
                                            <option value="{{s_wardIds|join(",")}}">Tất cả</option>
                                            {% for ward in s_wards %}
                                                <option  {{ (options.wardIds) == (ward.wardId) ? "selected" : "" }} value="{{ ward.wardId }}">{{ ward.wardName }}</option>
                                            {% endfor %}
                                        </select>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="bl-table col-border">
                            <div class="bl-inline col-100">
                                <label class="bl-inline col-30 control-label">Giá tiền</label>
                                <div class="bl-inline col-70">
                                    <div class="bl-inline col-60">
                                        <div class="bl-inline pull-right bl-radio">
                                            <input type="radio" {{options.priceKey == 0 ? 'checked="checked"' : ''}} id="slide-price" class="slide-input-price" value="0" data-value="0" name="slide_input_price"/>
                                            <label for="slide-price">Kéo chọn</label>
                                        </div>
                                    </div>
                                    <div class="bl-inline col-40">
                                        <div class="bl-inline pull-right bl-radio">
                                            <input type="radio" {{options.priceKey == 1 ? 'checked="checked"' : ''}} id="input-price" class="slide-input-price" value="1" data-value="1" name="slide_input_price">
                                            <label for="input-price">Nhập</label>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="bl-table select-price-option" style="display: none;">
                                <div class="group-select">
                                    <div class="select-border">
                                        <select id="select-price" class="form-control"></select>
                                    </div>
                                </div>
                            </div>
                            <div class="bl-inline col-100 slider-container text-center slider-container-price">
                                <div class="hidden">
                                    <input class="price-from" name="price-from" type="text" id="price-from" value="{{ renderPrice(options.minPrice) }}" placeholder="Từ" data-price="{{ priceValueSlide(options.minPrice, listingTypeId) }}">
                                    <input class="price-to" name="price-to" type="text" id="price-to" {{ options.maxPrice!=maxPrice ? 'value="' ~ renderPrice(options.maxPrice) ~ '"' :  "value" }} placeholder="Đến" data-price="{{ priceValueSlide(options.maxPrice, listingTypeId) }}">
                                </div>
                                <input id="price-slider" type="text" class="span2 slider pull-right" data-slider-tooltip="hide" value="{{ options.minPrice }},{{ options.maxPrice }}" data-slider-value="[{{ options.minPrice }},{{ options.maxPrice }}]" data-slider-default-value="[0,{{maxDefaultPrice}}]"/>
                            </div>
                        </div>
                        <div class="bl-table col-border">
                            <div class="bl-inline col-100">
                                <label class="bl-inline col-30 control-label">Diện tích đất</label>
                                <div class="bl-inline col-70">
                                    <div class="bl-inline col-60">
                                        <div class="bl-inline pull-right bl-radio">
                                            <input type="radio" {{ options.sizeKey == 0 ? 'checked="checked"' : ''}} id="slide-size" class="slide-input-size" value="0" data-value="0" name="slide_input_size"/>
                                            <label for="slide-size">Kéo chọn</label>
                                        </div>
                                    </div>
                                    <div class="bl-inline col-40">
                                        <div class="bl-inline pull-right bl-radio">
                                            <input type="radio" {{options.sizeKey == 1 ? 'checked="checked"' : ''}} id="input-size" class="slide-input-size" value="1" data-value="1" name="slide_input_size">
                                            <label for="input-size">Nhập</label>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="bl-table select-size-option" style="display: none;">
                                <div class="group-select">
                                    <div class="select-border">
                                        <select id="select-size" class="form-control"></select>
                                    </div>
                                </div>
                            </div>
                            <div class="bl-inline col-100 slider-container text-center slider-container-size">
                                <div class="hidden">
                                    <input name="size-from" type="text" id="size-from"  value="{{ options.minSize ? options.minSize:'' }}" placeholder="Từ" data-size="{{ sizeValueSlide(options.minSize) }}">
                                    <input name="size-to" type="text" id="size-to" {{ options.maxSize!=maxSize ?  'value="' ~ options.maxSize ~ '"' : "" }} placeholder="Đến" data-size="{{ sizeValueSlide(options.maxSize) }}">
                                </div>
                                <input id="size-slider" type="text" class="span2 slider pull-right" data-slider-tooltip="hide" value="{{ options.minSize }},{{ options.maxSize }}" data-slider-value="[{{ options.minSize }},{{ options.maxSize }}]" data-slider-default-value="[0,{{maxDefaultSize}}]"/>
                            </div>
                        </div>
                        <div class="bl-table col-border col-bds col-location col-position-search">
                            <label class="bl-inline col-30 control-label">Vị trí</label>
                            <div class="bl-inline col-70" style="padding: 0 0 5px;">
                                <div class="group-select">
                                    <div class="select-location">
                                        <select id="is_front_alley" name="is_front_alley" class="form-control">
                                            <option data-value="-1" value="-1">Chọn vị trí</option>
                                            <option {{options.position == 1 ? 'selected' : ''}} data-value="0" class="is_front_alley" id="is_road_front" value="0">Mặt tiền</option>
                                            <option {{options.position == 2 ? 'selected' : ''}} data-value="1" class="is_front_alley" id="is_alley" value="1">Hẻm</option>
                                        </select>
                                    </div>
                                </div>
                            </div>
                            <div class="col-btn-group select-alley" style="display: none">
                                <label class="bl-inline col-30 control-label">Độ rộng hẻm</label>
                                <div class="bl-inline col-70">
                                    <input type="text" id="alley" class="form-control" name="alley" placeholder="Độ rộng (m)" value="{{options.maxAlley ? options.maxAlley : ''}}"/>
                                </div>
                            </div>
                        </div>
                        <div class="bl-table col-border col-direction">
                            <label class="bl-inline col-30 control-label">Hướng</label>
                            <div class="bl-inline col-70">
                                <div class="group-select">
                                    <div class="select-direction">
                                        <select class="form-control" name="direction[]">
                                            <option value="">Chọn hướng</option>
                                            {% set options.directionList = ( options.directionList === "1,2,3,4,5,7,6,8" ? [] : options.directionList) %}
                                            {% for direction in directions %}
                                                <option id="label_direction_{{ direction.directionId }}" {{ direction.directionId == options.directionList ? "selected" : "" }} value="{{ direction.directionId }}">{{ direction.directionName }}</option>
                                            {% endfor %}
                                        </select>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="bl-table bl-readmore">
                            <a class="a-readmore" href="javascript:;">
                                Thêm tiêu chí lọc
                            </a>
                            <div id="them-tieu-chi" style="display: none">
                                <div class="bl-table col-border col-btn-group select-floor-container">
                                    <label class="bl-inline col-30 control-label">Số tầng</label>
                                    <div class="bl-inline col-70">
                                        <div class="btn-group pull-right" role="group" aria-label="...">
                                            <button type="button" class="btn btn-default btn-down"><img src="/assets/images/version-4/icons/ic-minus.png" /></button>
                                            <input id="floor-value" readonly type="text" name="floor-value" class="btn btn-default" value="{{options.minNumberFloor ? options.minNumberFloor: 0 }}">
                                            <button type="button" class="btn btn-default btn-up"><img src="/assets/images/version-4/icons/ic-plus.png" /></button>
                                        </div>
                                    </div>
                                </div>
                                <div class="bl-table col-border col-btn-group select-bed-container">
                                    <label class="bl-inline col-30 control-label">Phòng ngủ</label>
                                    <div class="bl-inline col-70">
                                        <div class="btn-group pull-right" role="group" aria-label="...">
                                            <button type="button" class="btn btn-default btn-down"><img src="/assets/images/version-4/icons/ic-minus.png" /></button>
                                            <input id="bed-value" readonly type="text" name="bed-value" class="btn btn-default" value="{{options.minBedroom ? options.minBedroom: 0 }}">
                                            <button type="button" class="btn btn-default btn-up"><img src="/assets/images/version-4/icons/ic-plus.png" /></button>
                                        </div>
                                    </div>
                                </div>
                                <div class="bl-table col-border col-btn-group select-bath-container">
                                    <label class="bl-inline col-30 control-label">Phòng tắm</label>
                                    <div class="bl-inline col-70">
                                        <div class="btn-group pull-right" role="group" aria-label="...">
                                            <button type="button" class="btn btn-default btn-down"><img src="/assets/images/version-4/icons/ic-minus.png" /></button>
                                            <input id="bath-value" readonly type="text" name="bath-value" class="btn btn-default" value="{{options.minBathroom ? options.minBathroom: 0 }}">
                                            <button type="button" class="btn btn-default btn-up"><img src="/assets/images/version-4/icons/ic-plus.png" /></button>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>
    
    <div class="bl-table btn-group">
        <button type="button" class="btn btn-apply btn-close" id="reset-search">Lọc lại</button>
        <button class="btn btn-apply btn-orange" type="button" id="apply-search">Áp dụng</button>
    </div>
</div>
<script type="text/javascript">
    var selectValuables = {{ propertyTypes|json_encode }};
    var valueFilter = {
        'defaultPriceFrom' :{{ minPrice ?  minPrice: 0}},
        'defaultPriceTo' :{{ maxPrice }},
        'defaultSizeFrom' :{{ minSize ?  minSize: 0}},
        'defaultSizeTo' :{{ maxSize }},
    };
    var valueDefault={
        'maxSize' : {{ maxSize }},
        'maxPrice' : {{ maxPrice }},
    };
    var currentPropertyData = selectValuables[{{listingTypeId}}][0];
    var slugListingType = "{{listingTypeId === 1 ? "/mua/" : (listingTypeId === 2 ? '"/thue/"' : '/du-an/') }}";
    var listingTypeId = {{ listingTypeId }};
    var propertyTypeId = {{ options.propertyList ? options.propertyList :  'null' }};
</script>