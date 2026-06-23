<div class="tab-content">
    <div class="active">
        <div class="tab-inner">
            <div class="search-muaban">
                <div class="advance-search">
                    <!-- start form -->
                    <form id="form-search-buy">
                        <div class="row row-area">
                            <div class="col-md-12">
                                <div class="title-1">Khu vực</div>
                            </div>
                            <!-- city -->
                            <div class="col-lg-3 col-md-3 col-city">
                                <div class="form-group">
                                    <div class="div-select btn-select">
                                        <select class="select style-0" id="select-city" name="select_city" title="Chọn TP">
                                            <option value="1">Tp Hồ Chí Minh</option>
                                        </select>
                                    </div>
                                </div>
                            </div>
                            <!-- district -->
                            <div class="col-lg-3 col-md-3 col-district col-select-multi">
                                <div class="form-group">
                                    <select id="select-district" name="select_district" multiple="" class="select style-0" style="display: none;">
                                        {% for district in s_districts %}
                                            <option {{ in_array(strval(district.districtId), explode(',', options.districtIds)) ? 'selected' : '' }} value="{{ district.districtId }}">{{ district.districtName }}</option>
                                        {% endfor %}
                                    </select>
                                </div>
                            </div>
                            <!-- 6. Loại nội dung 3D tour on Top -->
                            <div class="col-lg-3 col-md-3 col-3d-touring-top">
                                <div class="title-1">Loại nội dung</div>
                                <div class="form-group">
                                    <div class="toggle-radio-btn">
                                        <input type="radio" name="virtual_touring_top" id="virtual-touring_all_top" value="" {{options.virtualtouring ? '' : 'checked' }}/>
                                        <label for="virtual-touring_all_top">Tất cả</label>

                                        <input type="radio" {{ options.virtualtouring ? 'checked="checked"' : '' }} id="virtual-touring-top" name="virtual_touring_top" value="1" />
                                        <label for="virtual-touring-top">3D Tour</label>
                                    </div>
                                </div>
                            </div>
                            <!-- ward -->
                            <div class="col-lg-3 col-md-3 col-ward col-select-multi">
                                <div class="form-group">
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
                            </div>
                            <!-- street -->
                            <div class="col-lg-3 col-md-3 col-street">
                                <div class="form-group">
                                    <div class="div-select btn-select">
                                        <select class="select style-0" {{ s_streets|length == 0 ? 'disabled="disabled"' : ''}} id="select-street_sb" name="select_street_sb">
                                            <option value="" disabled selected hidden>Đường</option>
                                            <option value="">Tất cả</option>
                                            {% for street in s_streets %}
                                                <option {{ (options.streetId) == (street.streetId) ? "selected" : "" }} value="{{ street.streetId }}">{{ street.streetName }}</option>
                                            {% endfor %}
                                        </select>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <!-- 1. Phòng ngủ advance -->
                            <div class="col-lg-6 col-md-6 radio-number bebroom col-bed-container-advance" style="display: none;">
                                <div class="title-1">Số phòng ngủ</div>
                                <div class="form-group">
                                    <div class="toggle-radio-btn">
                                        <input class="select-bebroom-advance" type="radio" name="bed_value_advance" id="bedroom_all_advance" value="" {{options.minBedroom ? '' : 'checked' }}/>
                                        <label for="bedroom_all_advance">Tất cả</label>

                                        <input class="select-bebroom-advance" type="radio" name="bed_value_advance" id="bedroom_1_advance" value="1" {{ options.minBedroom == 1 ? 'checked': '' }}/>
                                        <label for="bedroom_1_advance">1</label>

                                        <input class="select-bebroom-advance" type="radio" name="bed_value_advance" id="bedroom_2_advance" value="2" {{ options.minBedroom == 2 ? 'checked': '' }}>
                                        <label for="bedroom_2_advance">2</label>

                                        <input class="select-bebroom-advance" type="radio" name="bed_value_advance" id="bedroom_3_advance" value="3" {{ options.minBedroom == 3 ? 'checked': '' }}>
                                        <label for="bedroom_3_advance">3</label>

                                        <input class="select-bebroom-advance" type="radio" name="bed_value_advance" id="bedroom_4_advance" value="4" {{ options.minBedroom == 4 ? 'checked': '' }}>
                                        <label for="bedroom_4_advance">4</label>

                                        <input class="select-bebroom-advance" type="radio" name="bed_value_advance" id="bedroom_5_advance" value="5" {{ options.minBedroom == 5 ? 'checked': '' }}>
                                        <label for="bedroom_5_advance">5+</label>
                                    </div>
                                </div>
                            </div>
                            <!-- 2. Phòng tắm -->
                            <div class="col-lg-6 col-md-6 radio-number bathroom col-bath-container" style="display: none;">
                                <div class="title-1">Số phòng tắm</div>
                                <div class="form-group">
                                    <div class="toggle-radio-btn">
                                        <input class="select-bathroom" type="radio" name="bath-value" id="bathroom_all" value="" {{options.minBathroom ? '' : 'checked' }}/>
                                        <label for="bathroom_all">Tất cả</label>
                                        
                                        <input class="select-bathroom" type="radio" name="bath-value" id="bathroom_1" value="1" {{ options.minBathroom == 1 ? 'checked': '' }}/>
                                        <label for="bathroom_1">1</label>
                                        
                                        <input class="select-bathroom" type="radio" name="bath-value" id="bathroom_2" value="2" {{ options.minBathroom == 2 ? 'checked': '' }}>
                                        <label for="bathroom_2">2</label>

                                        <input class="select-bathroom" type="radio" name="bath-value" id="bathroom_3" value="3" {{ options.minBathroom == 3 ? 'checked': '' }}>
                                        <label for="bathroom_3">3</label>

                                        <input class="select-bathroom" type="radio" name="bath-value" id="bathroom_4" value="4" {{ options.minBathroom == 4 ? 'checked': '' }}>
                                        <label for="bathroom_4">4</label>

                                        <input class="select-bathroom" type="radio" name="bath-value" id="bathroom_5" value="5" {{ options.minBathroom == 5 ? 'checked': '' }}>
                                        <label for="bathroom_5">5+</label>
                                    </div>
                                </div>
                            </div>
                            <!-- 3. Hướng advance -->
                            <div class="col-lg-6 col-md-6 radio-number direction col-direction-advance" style="display: none;">
                                <div class="title-1">Hướng</div>
                                <div class="form-group">
                                    <div class="toggle-radio-btn checkbox">
                                        {% set arrDirection = explode(",", options.directionList) %}
                                        <input type="checkbox" class="direction-advance" id="direction-all" value="" {{ arrDirection|length == 8 ? 'checked' : '' }}/>
                                        <label for="direction-all">Tất cả</label>
                                        {% for index, direction in directions %}
                                            {% set selected = in_array(strval(direction.directionId), arrDirection) ? 1 : 2 %}
                                            <input type="checkbox" name="direction_advance[]" class="direction-advance" id="direction-{{index}}" value="{{ direction.directionId }}" {{ selected == 1 ? 'checked' : '' }}/>
                                            <label for="direction-{{index}}">{{ direction.directionName }}</label>
                                        {% endfor %}
                                    </div>
                                </div>
                            </div>
                            <!-- 4. Vị trí -->
                            <div class="col-lg-6 col-md-6 radio-number position col-position-advance" style="display: none;">
                                <div class="title-1">Vị trí</div>
                                <div class="form-group">
                                    <div class="toggle-radio-btn">
                                        <input class="select-position-advance" type="radio" name="position_value_advance" id="position_all_advance" value="" {{options.position ? '' : 'checked' }}/>
                                        <label for="position_all_advance">Tất cả</label>
                                        
                                        <input class="select-position-advance" type="radio" name="position_value_advance" id="position_1_advance" value="1"}} {{options.position == 1 ? 'checked' : '' }}/>
                                        <label for="position_1_advance">Mặt tiền</label>
                                        
                                        <input class="select-position-advance" type="radio" name="position_value_advance" id="position_2_advance" value="2" {{ options.position == 2 ? 'checked': '' }}>
                                        <label for="position_2_advance">Hẻm</label>
                                    </div>
                                </div>
                            </div>
                            <!-- 5. Số tầng -->
                            <div class="col-lg-6 col-md-6 radio-number floor col-floor-container" style="display: none;">
                                <div class="title-1">Số tầng</div>
                                <div class="form-group">
                                    <div class="toggle-radio-btn">
                                        <input class="select-floor" type="radio" name="floor-value" id="floor_all" value="" {{options.minNumberFloor ? '' : 'checked' }}/>
                                        <label for="floor_all">Tất cả</label>
                                        
                                        <input class="select-floor" type="radio" name="floor-value" id="floor_1" value="1" {{ options.minNumberFloor == 1 ? 'checked': '' }}/>
                                        <label for="floor_1">1</label>
                                        
                                        <input class="select-floor" type="radio" name="floor-value" id="floor_2" value="2" {{ options.minNumberFloor == 2 ? 'checked': '' }}>
                                        <label for="floor_2">2</label>

                                        <input class="select-floor" type="radio" name="floor-value" id="floor_3" value="3" {{ options.minNumberFloor == 3 ? 'checked': '' }}>
                                        <label for="floor_3">3</label>

                                        <input class="select-floor" type="radio" name="floor-value" id="floor_4" value="4" {{ options.minNumberFloor == 4 ? 'checked': '' }}>
                                        <label for="floor_4">4</label>

                                        <input class="select-floor" type="radio" name="floor-value" id="floor_5" value="5" {{ options.minNumberFloor == 5 ? 'checked': '' }}>
                                        <label for="floor_5">5+</label>
                                    </div>
                                </div>
                            </div>
                            <!-- 6. Tình trạng -->
                            <div class="col-lg-6 col-md-6 col-rented-ccch">
                                <div class="title-1">Tình trạng</div>
                                <div class="form-group">
                                    <div class="toggle-radio-btn checkbox">
                                        {% set arrStatusListing = explode(",", options.statusListing) %}
                                        <input type="checkbox" id="status_listing-all" class="status_listing" value="" {{ arrStatusListing|length == 4 ? 'checked' : '' }} />
                                        <label for="status_listing-all">Tất cả</label>
                                        
                                        <input {{in_array(5,arrStatusListing) ? 'checked="checked"' : ''}} type="checkbox" class="status_listing" name="status_listing[]" id="status_listing-5" value="5" />
                                        <label for="status_listing-5">Đặc biệt</label>
                                        
                                        <input {{in_array(6,arrStatusListing) ? 'checked="checked"' : ''}} type="checkbox" class="status_listing" name="status_listing[]" id="status_listing-6" value="6" />
                                        <label for="status_listing-6">Đã xác thực</label>

                                        <input {{in_array(7,arrStatusListing) ? 'checked="checked"' : ''}} type="checkbox" class="status_listing" name="status_listing[]" id="status_listing-7" value="7" />
                                        <label for="status_listing-7">Đang xác thực</label>
                                        
                                        <input {{in_array(1,arrStatusListing) ? 'checked="checked"' : ''}} type="checkbox" class="status_listing" name="status_listing[]" id="status_listing-1" value="1" />
                                        <label for="status_listing-1" class="status-rented-saled">{{ listingTypeIdSearch == 1 ? 'Đã bán' : 'Đã thuê' }}</label>
                                    </div>
                                </div>
                            </div>
                            <!-- 7. Loại nội dung 3D tour advance -->
                            <div class="col-lg-6 col-md-6 col-3d-touring">
                                <div class="title-1">Loại nội dung</div>
                                <div class="form-group">
                                    <div class="toggle-radio-btn">
                                        <input type="radio" name="virtual_touring" id="virtual-touring_all" value="" {{options.virtualtouring ? '' : 'checked' }}>
                                        <label for="virtual-touring_all">Tất cả</label>

                                        <input type="radio" {{ options.virtualtouring ? 'checked="checked"' : '' }} id="virtual-touring" name="virtual_touring" value="1" />
                                        <label for="virtual-touring">3D Tour</label>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="row row-footer">
                            <div class="col-lg-5 col-md-5">
                                <div class="save-filter input-group">
                                    <input id="name-search" type="text" class="input" placeholder="Lưu bộ search" value="">
                                    <span class="input-group-addon none">
                                        <span class="btn" id="save-apply-search">Lưu</span>
                                    </span>           
                                </div>
                            </div>
                            <div class="col-md-7 col-button">
                                <button class="btn btn-reset" type="reset"><i class="ic ic-reset"></i> Chọn lại</button>
                                <button class="btn btn-search" id="apply-search-bottom"><i class="ic ic-search"></i> Áp dụng</button>
                            </div>
                        </div>
                    </form>
                    <!-- end form -->
                </div>
            </div>
        </div>
    </div>
</div>