<link rel="stylesheet" href="/assets/css/search-filter.css?v={{version}}">
<div class="bl-search-filter container-fluid">
    <div class="content-search-bar">
        <div class="row">
            <div class="col-sm-1">
                <div class="group-select">
                    <div class="select-city">
                        <select class="form-control">
                            {% for city in s_cities %}
                                <option  {{ options.cityId === city.cityId ? "selected" : "" }} value="{{ city.cityId }}">{{ city.cityName }}</option>
                            {% endfor %}
                        </select>
                    </div>
                </div>
            </div>
            <div class="col-sm-2">
                <div class="group-select">
                    <div class="select-district">
                        <select class="form-control" data-placeholder="Quận/Huyện">
                            <option></option>
                            <option value="{{s_districtIds|join(",")}}">Tất cả</option>
                            {% for district in s_districts %}
                                <option {{ (options.districtIds) === (district.districtId) ? "selected" : "" }} value="{{ district.districtId }}">{{ district.districtName }}</option>
                            {% endfor %}
                        </select>
                    </div>
                </div>
            </div>
            <div class="col-sm-3 ward-select-item">
                <div class="group-select">
                    <div class="select-ward">
                        <select class="form-control" data-placeholder="Phường" disabled="disabled">
                            <option></option>
                            <option value="{{s_wardIds|join(",")}}">Tất cả</option>
                            {% for ward in s_wards %}
                                <option  {{ (options.wardIds) === (ward.wardId) ? "selected" : "" }} value="{{ ward.wardId }}">{{ ward.wardName }}</option>
                            {% endfor %}
                        </select>
                    </div>
                </div>
            </div>
            <div class="col-sm-2">
                <div class="group-select">
                    <div class="select-apartment">
                        <select class="form-control">
                            {% for propertyType in propertyTypes[listingTypeId] %}
                                <option {{ intval(options.propertyList) === propertyType.propertyTypeId ? "selected" : "" }} value="{{ propertyType.propertyTypeId }}">{{ propertyType.propertyTypeName }}</option>
                            {% endfor %}
                        </select>
                    </div>
                </div>
            </div>
            <div class="col-sm-1">
                <div class="dropdown dropdown-button">
                    <button class="btn dropdown-toggle" type="button" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                        {{ renderRangePrice(options.minPrice, options.maxPrice) }}{{ intval(options.propertyList) === 4 ? "/m²" : "" }}
                    </button>

                    <div class="dropdown-menu slider-container">
                        <div class="dropdown-item-input col-sm-12 price-dropdown">
                            <input class="col-sm-5 box" type="text" readonly data-inputmask="" value="{{ renderPrice(options.minPrice) }}" placeholder="Từ">
                            <span class="col-sm-1">-</span>
                            <input class="col-sm-5 box" type="text" readonly data-inputmask="" {{ options.maxPrice!=maxPrice ? 'value="' ~ renderPrice(options.maxPrice) ~ '"' :  "value" }} placeholder="Đến">
                            <input type="text" class="span2 slider" data-slider-tooltip="hide" value="{{ options.minPrice }},{{ options.maxPrice }}" data-slider-value="[{{ options.minPrice }},{{ options.maxPrice }}]" data-slider-ticks="" data-slider-ticks-labels="" data-slider-ticks-snap-bounds="30"/>
                        </div>
                        <p class="price-done pull-right">Hoàn tất</p>
                        <p class="price-reset pull-right">Hủy</p>
                    </div>
                </div>
            </div>
            <div class="col-sm-1">
                <div class="dropdown dropdown-button" >
                    <button class="btn dropdown-toggle" type="button" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                        {{ renderRangeSize(options.minSize, options.maxSize) }}
                    </button>
                    <div class="dropdown-menu">
                        <a class="dropdown-item-input col-sm-12">
                            <input class="col-sm-5 box" type="text" readonly value="{{ renderSize(options.minSize) }}" placeholder="{{ options.minSize!=0 ? renderSize(options.minSize) : 'Từ'  }}">
                            <span class="col-sm-1">-</span>
                            <input class="col-sm-5 box" type="text" readonly {{ options.maxSize!=maxSize ?  'value="' ~ renderSize(options.maxSize) ~ '"' : "" }}  placeholder="{{ options.maxSize!=maxSize ?  renderSize(options.maxSize) : 'Đến' }}">
                        </a>
                    </div>
                </div>
            </div>
            <div class="col-sm-1 col-button-2">
                <button class="btn btn-search">Tìm kiếm</button>
            </div>
            <div class="col-sm-1 dropdown col-button-1 btn-search-container">
                <button class="btn btn-search-advanced">Mở rộng</button>
            </div>
        </div>
        <div class="div-search-advanced" style="display: none;">
            <div class="row">
                <div class="col-sm-1 select-floor-container">
                    <div class="group-select">
                        <div class="select-floor">

                            {% set options.numberFloor = ( options.numberFloor is numeric ? options.numberFloor : -1 ) %}

                            <select class="form-control">
                                <option value="-1">Tầng</option>
                                {% for floor in floors %}
                                    <option {{ intval(options.numberFloor) === floor.floorId ? "selected" : "" }} value="{{ floor.floorId  }}">{{ floor.floorName }}</option>
                                {% endfor %}
                            </select>
                        </div>
                    </div>
                </div>
                <div class="col-sm-1 select-direction-container">
                    <div class="group-select">
                        <div class="select-direction">
                            {% set options.directionList = ( options.directionList === "1,2,3,4,5,7,6,8" ? -1 : options.directionList) %}
                            <select class="form-control">
                                <option value="1,2,3,4,5,7,6,8" >Hướng</option>
                                {% for direction in directions %}
                                    <option {{ intval(options.directionList) === direction.directionId ? "selected" : "" }} value="{{ direction.directionId  }}">{{ direction.directionName }}</option>
                                {% endfor %}

                            </select>
                        </div>
                    </div>
                </div>
                <div class="col-sm-3 select-bed-container">
                    <span class="title-room">Phòng ngủ:</span>
                    <div class="group-span">
                        {% for bed in beds %}
                            <span class="span-choice bed-choice {{intval(bed) === intval(options.minBedroom) ? 'active' : ''}}">{{bed}}</span>
                        {% endfor %}
                    </div>
                </div>
                <div class="col-sm-3 select-bath-container">
                    <span class="title-room">Phòng tắm:</span>
                    <div class="group-span">
                        {% for bath in baths %}
                            <span class="span-choice bath-choice {{intval(bath) === intval(options.minBathroom) ? 'active' : ''}}">{{bath}}</span>
                        {% endfor %}
                    </div>
                </div>

                <div class="col-sm-3 select-listing-has-remove">
                    <div class="bl-checkbox">
                        <input type="checkbox" class="require-post" {{ options.statusListing ? 'checked="checked"':'' }} name="status_listing" value="7">
                        <label for="status_listing">Đã {{ listingTypeName }}</label>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<script type="text/template7">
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
</script>
