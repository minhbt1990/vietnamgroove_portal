<div id="show-search" class="modal fade" role="dialog">
    <div class="bl-table bl-filter modal-header">
        <div class="bl-col col-50 col-left">
            <a id="clear-search" href="javascript:;">Xóa bộ lọc</a>
        </div>
        <div class="bl-col col-50 col-right close" data-dismiss="modal">
            <a href="javascipt:;"></a>
        </div>
    </div>
    <div class="bl-info-filter">
        <div class="btn-group bl-radio" data-toggle="buttons">
            <label class="btn btn-primary {{listingTypeId==1 ? "active" : ""}}">
                <input value="1" data-listing-type-slug="/mua/"  type="radio" name="listingType" class="listingType" {{listingTypeId==1 ? "checked" : ""}} > Mua
            </label>
            <label class="btn btn-primary {{listingTypeId==2 ? "active" : ""}}" style="display: none">
                <input value="2" data-listing-type-slug="/thue/" type="radio" name="listingType" class="listingType" {{listingTypeId==2 ? "checked" : ""}}> Thuê
            </label>
        </div>
        <div class="group-select group-select-1">
            <div class="select-not-icon select-city">
                <select id="select-city" class="form-control">
                    {% for city in s_cities %}
                        <option  {{ options.cityId === city.cityId ? "selected" : "" }} value="{{ city.cityId }}">{{ city.cityName }}</option>
                    {% endfor %}
                </select>
            </div>
            <div class="select-district">
                <select id="select-district" class="form-control" data-placeholder="Quận/Huyện">
                    <option></option>
                    <option value="{{s_districtIds|join(",")}}">Tất cả Quận/Huyện</option>
                    {% for district in s_districts %}
                        <option {{ (options.districtIds) === (district.districtId) ? "selected" : "" }} value="{{ district.districtId }}">{{ district.districtName }}</option>
                    {% endfor %}
                </select>
            </div>
            <div class="select-ward">
                <select id="select-ward" class="form-control" data-placeholder="Phường">
                    <option></option>
                    <option value="{{s_wardIds|join(",")}}">Tất cả</option>
                    {% for ward in s_wards %}
                        <option  {{ (options.wardIds) === (ward.wardId) ? "selected" : "" }} value="{{ ward.wardId }}">{{ ward.wardName }}</option>
                    {% endfor %}
                </select>
            </div>
            <div class="select-listing">
                <select id="select-property" class="form-control">
                    {% for propertyType in propertyTypes[listingTypeId] %}
                        <option {{ intval(options.propertyList) === propertyType.propertyTypeId ? "selected" : "" }} value="{{ propertyType.propertyTypeId }}">{{ propertyType.propertyTypeName }}</option>
                    {% endfor %}
                </select>
            </div>
            <div class="select-not-icon select-price">
                <div id="price-dropdown" class="dropdown dropdown-button" >
                    <button class="btn dropdown-toggle price-collapse" type="button" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                        {{ renderRangePrice(options.minPrice, options.maxPrice) }}
                    </button>
                    <div class="dropdown-menu slider-container">
                        <div class="dropdown-item-input col-sm-12 price-dropdown">
                            <input class="col-sm-5 box" type="text" id="price-from" readonly data-inputmask="" value="{{ renderPrice(options.minPrice) }}" placeholder="Từ">
                            <input class="col-sm-5 box" type="text" id="price-to" readonly data-inputmask="" {{ options.maxPrice!=maxPrice ? 'value="' ~ renderPrice(options.maxPrice) ~ '"' :  "value" }} placeholder="Đến">
                            <input id="price-slider" type="text" class="span2 slider" data-slider-tooltip="hide" value="{{ options.minPrice }},{{ options.maxPrice }}" data-slider-value="[{{ options.minPrice }},{{ options.maxPrice }}]" data-slider-ticks="" data-slider-ticks-labels="" data-slider-ticks-snap-bounds="30"/>
                            <div class="clearfix"></div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="select-not-icon select-acreage">
                <div id="size-dropdown" class="dropdown dropdown-button" >
                    <button class="btn dropdown-toggle size-collapse" type="button" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                        {{ renderRangeSize(options.minSize, options.maxSize) }}
                    </button>
                    <div class="dropdown-menu">
                        <a class="dropdown-item-input">
                            <input class="col-sm-5 box" type="text" readonly id="size-from" value="{{ renderSize(options.minSize) }}" placeholder="{{ options.minSize!=0 ? renderSize(options.minSize) : 'Từ'  }}">
                            <input class="col-sm-5 box" type="text" readonly id="size-to" {{ options.maxSize!=maxSize ?  'value="' ~ renderSize(options.maxSize) ~ '"' : "" }}  placeholder="{{ options.maxSize!=maxSize ?  renderSize(options.maxSize) : 'Đến' }}">
                            <div class="clearfix"></div>
                        </a>
                        <div id="size-container">

                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="group-select group-select-2">
            <button class="btn btn-search-advanced collapsed" data-toggle="collapse" aria-expanded="false" href="#search-advanced" aria-controls="collapseExample">Mở rộng</button>
            <div class="collapse" id="search-advanced">
                <div class="select-incense select-direction-container">
                    {% set options.directionList = ( options.directionList === "1,2,3,4,5,7,6,8" ? -1 : options.directionList) %}
                    <select id="direction" class="form-control">
                        <option value="1,2,3,4,5,7,6,8" >Hướng</option>
                        {% for direction in directions %}
                            <option {{ intval(options.directionList) === direction.directionId ? "selected" : "" }} value="{{ direction.directionId  }}">{{ direction.directionName }}</option>
                        {% endfor %}

                    </select>
                </div>
                <div class="bl-utilities bedroom select-bed-container">
                    <p>Phòng ngủ:</p>
                    <div class="group-span">
                        {% for bed in beds %}
                            <span class="span-choice bed-choice {{intval(bed) === intval(options.minBedroom) ? 'active' : ''}}">{{bed}}</span>
                        {% endfor %}
                    </div>
                </div>
                <div class="bl-utilities bathroom select-bath-container">
                <p>Phòng tắm:</p>
                <div class="group-span">
                    {% for bath in baths %}
                        <span class="span-choice bath-choice {{intval(bath) === intval(options.minBathroom) ? 'active' : ''}}">{{bath}}</span>
                    {% endfor %}
                </div>
                </div>
                <div class="select-listing-has-remove">
                    <div class="bl-checkbox">
                        <input type="checkbox" id="status_listing" class="require-post" {{ options.statusListing ? 'checked="checked"':'' }} name="status_listing" value="7">
                        <label id="text-type-property"  for="status_listing">Đã {{ listingTypeName }}</label>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="button-group text-center btn-search">
        <button id="btn-search" class="btn btn-blue">Hiển Thị Kết Quả</button>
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
            'defaultPriceFrom' : {{ options.minPrice ? options.minPrice: 0 }},
            'defaultPriceTo' : {{ options.maxPrice ? options.maxPrice: maxPrice }},
            'defaultSizeFrom' : {{ options.minSize ? options.minSize: 0 }},
            'defaultSizeTo' : {{ options.maxSize ? options.maxSize: maxSize }},
        };
        var valueDefault={
            'maxSize' : {{ maxSize }},
            'maxPrice' : {{ maxPrice }},
        };
        var currentPropertyData = selectValuables[{{listingTypeId}}][0];
        var slugListingType = "{{listingTypeId === 1 ? "/mua/" : (listingTypeId === 2 ? '"/thue/"' : '/du-an/') }}";
        var listingTypeId = {{ listingTypeId }};
    </script>
</div>
