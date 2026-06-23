<div class="modal" id="popup-filter" tabindex="-1" role="dialog" aria-labelledby="">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title" id="myModalLabel">Tìm kiếm</h4>
            </div>
            <div class="modal-body">
                <form id="form-search-buy">
                    <div class="row">
                    <input type="hidden" autocomplete="off" name="input_keyword" value="{{options.keyword}}" >
                    <div class="bl-table bl-species">
                        <input type="checkbox" hidden="">
                        <div is="0" class="btn-group m-b" tabindex="0">
                            <a id="search-buy" is="0" class="buy-rent btn btn-buy {{ options.listingTypeList }} {{ options.listingTypeList == 1 ? 'active' : '' }}" data-value="1">Mua</a>
                            <a id="search-rent" is="1" class="buy-rent btn btn-rent {{ options.listingTypeList }} {{ options.listingTypeList == 2 ? 'active' : '' }}" data-value="2">Thuê</a>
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
                                            <option {{ (options.districtIds) === (district.districtId) ? "selected" : "" }} value="{{ district.districtId }}">{{ district.districtName }}</option>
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
                                            <option  {{ (options.wardIds) === (ward.wardId) ? "selected" : "" }} value="{{ ward.wardId }}">{{ ward.wardName }}</option>
                                        {% endfor %}
                                    </select>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="bl-table col-border">
                        <label class="bl-inline col-30 control-label">Loại BĐS</label>
                        <div class="bl-inline col-70">
                            <div class="group-select">
                                <div class="select-apartment">
                                    <select dir="rtl" type="select" id="select-property" name="property_type" class="form-control">
                                        {% for propertyType in propertyTypes[listingTypeId] %}
                                            <option {{ intval(options.propertyList) === propertyType.propertyTypeId ? "selected" : "" }} value="{{ propertyType.propertyTypeId }}">{{ propertyType.propertyTypeName }}</option>
                                        {% endfor %}
                                    </select>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="bl-table col-border col-bds">
                        <label class="bl-inline col-30 control-label">BĐS</label>
                        <div class="bl-inline col-70" style="padding: 10px 0 5px;">
                            <div class="bl-inline col-60">
                                <div class="bl-checkbox bl-inline">
                                    <input {{options.guaranteed ? 'checked="checked"' : ''}} type="checkbox" id="monopoly_listing" class="monopoly_listing" name="monopoly_listing" value="1">
                                    <label for="monopoly_listing">Đã thẩm định</label>
                                </div>
                            </div>
                            <div class="bl-inline col-40 col-rented-ccch">
                                <div class="bl-checkbox bl-inline">
                                    <input {{options.statusListing ? 'checked="checked"' : ''}} type="checkbox" id="status_listing" class="status_listing" name="status_listing" value="7">
                                    <label for="status_listing" class="lb-sold-rented">{{ listingTypeId == 1 ? 'Đã bán' : 'Đã thuê' }}</label>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="bl-table col-border col-bds col-location col-position-search">
                        <label class="bl-inline col-30 control-label">Vị trí</label>
                        <div class="bl-inline col-70" style="padding: 0 0 5px;">
                            <div class="bl-inline col-60">
                                <div class="bl-inline bl-radio">
                                    <input {{options.isRoadFront ? 'checked="checked"' : ''}} data-value="0" class="is_road_front" type="radio" id="is_road_front" value="0" name="is_front_alley">
                                    <label for="is_road_front">Mặt tiền</label>
                                </div>
                            </div>
                            <div class="bl-inline col-40 col-alley">
                                <div class="bl-inline bl-radio">
                                    <input {{options.isAlley ? 'checked="checked"' : ''}} data-value="1" class="is_alley" type="radio" id="is_alley" value="1" name="is_front_alley">
                                    <label for="is_alley">Hẻm</label>
                                </div>
                                <div class="bl-inline">
                                    <input type="text" id="alley" class="form-control" name="alley" placeholder="Độ rộng (m)" style="display: none" value="{{options.alley ? options.alley : ''}}"/>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="bl-table col-border">
                        <label class="bl-inline col-100 control-label">Giá tiền: <span id="show-price-lable">kéo chọn giá</label>
                        <div class="bl-inline col-100 slider-container text-center">
                            <div class="hidden">
                                <input name="price-from" type="text" id="price-from" value="{{ renderPrice(options.minPrice) }}" placeholder="Từ">
                                <input name="price-to" type="text" id="price-to" {{ options.maxPrice!=maxPrice ? 'value="' ~ renderPrice(options.maxPrice) ~ '"' :  "value" }} placeholder="Đến">
                            </div>
                            <input id="price-slider" type="text" class="span2 slider pull-right" data-slider-tooltip="hide" value="{{ options.minPrice }},{{ options.maxPrice }}" data-slider-value="[{{ options.minPrice }},{{ options.maxPrice }}]" data-slider-default-value="[0,{{maxDefaultPrice}}]"/>
                        </div>
                    </div>
                    <div class="bl-table col-border">
                        <label class="bl-inline col-100 control-label">Diện tích: <span id="show-size-lable">kéo chọn diện tích</label></label>
                        <div class="bl-inline col-100 slider-container text-center">
                            <div class="hidden">
                                <input name="size-from" type="text" id="size-from"  value="{{ options.minSize ? options.minSize:'' }}" placeholder="Từ">
                                <input name="size-to" type="text" id="size-to" {{ options.maxSize!=maxSize ?  'value="' ~ options.maxSize ~ '"' : "" }} placeholder="Đến">
                            </div>
                            <input id="size-slider" type="text" class="span2 slider pull-right" data-slider-tooltip="hide" value="{{ options.minSize }},{{ options.maxSize }}" data-slider-value="[{{ options.minSize }},{{ options.maxSize }}]" data-slider-default-value="[0,{{maxDefaultSize}}]"/>
                        </div>
                    </div>
                    <div class="bl-table col-border col-btn-group select-bed-container">
                        <label class="bl-inline col-30 control-label">Phòng ngủ</label>
                        <div class="bl-inline col-70">
                            <div class="btn-group pull-right" role="group" aria-label="...">
                                <button type="button" class="btn btn-default btn-down"><img src="/assets/images/version-4/icons/ic-minus.png" /></button>
                                <input readonly type="text" name="bed-value" class="btn btn-default" value="{{options.minBedroom ? options.minBedroom: 0 }}">
                                <button type="button" class="btn btn-default btn-up"><img src="/assets/images/version-4/icons/ic-plus.png" /></button>
                            </div>
                        </div>
                    </div>
                    <div class="bl-table col-border col-btn-group select-bath-container">
                        <label class="bl-inline col-30 control-label">Phòng tắm</label>
                        <div class="bl-inline col-70">
                            <div class="btn-group pull-right" role="group" aria-label="...">
                                <button type="button" class="btn btn-default btn-down"><img src="/assets/images/version-4/icons/ic-minus.png" /></button>
                                <input readonly type="text" name="bath-value" class="btn btn-default" value="{{options.minBathroom ? options.minBathroom: 0 }}">
                                <button type="button" class="btn btn-default btn-up"><img src="/assets/images/version-4/icons/ic-plus.png" /></button>
                            </div>
                        </div>
                    </div>
                    <div class="bl-table col-border col-btn-group select-floor-container">
                        <label class="bl-inline col-30 control-label">Số tầng</label>
                        <div class="bl-inline col-70">
                            <div class="btn-group pull-right" role="group" aria-label="...">
                                <button type="button" class="btn btn-default btn-down"><img src="/assets/images/version-4/icons/ic-minus.png" /></button>
                                <input readonly type="text" name="floor-value" class="btn btn-default" value="{{options.numberFloor ? options.numberFloor: 0 }}">
                                <button type="button" class="btn btn-default btn-up"><img src="/assets/images/version-4/icons/ic-plus.png" /></button>
                            </div>
                        </div>
                    </div>
                    <div class="bl-table col-direction">
                        <label class="bl-inline col-30 control-label">Hướng</label>
                        <div class="bl-inline col-70">
                            {% set options.directionList = ( options.directionList === "1,2,3,4,5,7,6,8" ? [] : options.directionList) %}
                            {% for direction in directions %}
                                <div class="bl-inline col-50">
                                    <div class="bl-checkbox">
                                        {% if direction.directionId in options.directionList %}
                                        <input checked="checked" type="checkbox" id="direction_{{ direction.directionId }}" name="direction[]" value="{{ direction.directionId }}">
                                        {% else %}
                                        <input type="checkbox" id="direction_{{ direction.directionId }}" name="direction[]" value="{{ direction.directionId }}">
                                        {% endif %}
                                        <label id="label_direction_{{ direction.directionId }}" for="direction_{{ direction.directionId }}">{{ direction.directionName }}</label>
                                    </div>
                                </div>
                            {% endfor %}
                        </div>
                    </div>
                    <div class="bl-table btn-group">
                        <button type="button" class="btn btn-apply btn-close" data-dismiss="modal" aria-label="Close">Đóng</button>
                        <button class="btn btn-apply btn-orange" type="button" id="apply-search">Áp dụng</button>
                    </div>
                </div>
                </form>
            </div>
        </div>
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
    var propertyTypeId = {{ options.propertyList }};
</script>