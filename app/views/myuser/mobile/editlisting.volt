<script src="https://maps.googleapis.com/maps/api/js?key={{ keysGoogle }}&libraries=places" async defer></script>
<div class="bl-content">
    {% if (listing == 404) %}
        <div class="container-fluid form-group no-access">
            <p class="p-no-access">Đây không phải là BĐS của bạn, bạn không có quyền chỉnh sửa</p>
            <a href="/tin-dang" class="btn-no-access">Quay lại</a>
        </div>
    {% else %}
        <div id="bl-child-header-mobile" class="header-mobile bl-header-page" style="display: none">
            <div class="bl-inline col-10 text-left">
                <a href="javascript:;" class="a-back back-step-1"></a>
            </div>
            <div class="bl-inline col-80 text-center">
                <p class="p-title">Chọn hình ảnh BĐS</p>
            </div>
        </div>
        <div id="bl-child-header-mobile-step-2" class="header-mobile bl-header-page" style="display: none">
            <div class="bl-inline col-10 text-left">
                <a href="javascript:;" class="a-back back-step-2"></a>
            </div>
            <div class="bl-inline col-80 text-center">
                <p class="p-title">Chọn hình ảnh Bản vẽ/Sổ</p>
            </div>
        </div>
        <div class="dang-tin">
            <div class="container-fluid content-dangtin dangtin-agent">
                <!-- content agent mobile -->
                <div id="form-infos" class="form-horizontal bl-info-credibility form-infos">
                    <h2 class="title-dangtin">Chỉnh sửa BĐS</h2>
                    <input type="hidden" id="socialUid" value="{{ user['socialUid'] }}"/>
                    <input type="hidden" id="listingId" value="{{ listing.listingId }}"/>
                    <div class="row">
                        <div class="col-sm-12 col-title">
                            <div class="form-group">
                                <label class="col-xs-6 control-label">
                                    <span class="text">Loại hình giao dịch</span>
                                    <input type="hidden" name="listingType" id="listingType" value="1">
                                    <input type="hidden" name="listingTypeName" id="listingTypeName" value="bán">
                                </label>
                                <div class="col-xs-6">
                                    <div class="row">
                                        <div class="col-sm-2">
                                            <div class="bl-radio">
                                                <input type="radio" class="listingType" name="listingType" data-tab="to-sell" id="sell" data-val="1" value="1" checked>
                                                <label for="sell">
                                                    Bán
                                                </label>
                                            </div>
                                        </div>
                                        <div class="col-sm-2" style="display: none">
                                            <div class="bl-radio">
                                                <input class="listingType" type="radio" name="listingType" data-tab="to-rent" id="rent" data-val="2" value="2">
                                                <label for="rent">
                                                    Cho thuê
                                                </label>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-sm-12">
                            <div class="form-group">
                                <label class="col-xs-6 control-label">
                                    <span class="text">Loại bất động sản</span>
                                </label>
                                <div class="col-xs-6">
                                    <select id="propertyTypeSell" dir="rtl" class="form-control">
                                        <option {{ listing.propertyTypeId == 8 ? 'selected' : '' }} value="8">Chung cư / căn hộ</option>
                                        <option {{ listing.propertyTypeId == 11 ? 'selected' : '' }} value="11">Nhà riêng</option>
                                        <option {{ listing.propertyTypeId == 13 ? 'selected' : '' }} value="13">Đất nền</option>
                                    </select>
                                </div> 
                            </div>
                        </div>
                        <div class="col-sm-12 col-title">
                            <div class="form-group">
                                <label class="col-xs-12 control-label">
                                    <span class="text">Địa chỉ BĐS <strong class="color-red">*</strong></span>
                                </label>
                            </div>
                        </div>
                        <div class="col-sm-12 col-border col-address">
                            <div class="form-group">
                                <label class="col-xs-4 control-label">
                                    <span class="text">Tỉnh/ thành</span>
                                </label>
                                <div class="col-xs-8">
                                    <select class="form-control" dir="rtl" id="city">
                                        {% for city in cities %}
                                            <option value="{{city.cityId}}">{{city.cityName}}</option>
                                        {% endfor %}
                                    </select>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-4 control-label">
                                    <span class="text">Quận/ huyện</span>
                                </label>
                                <div class="col-xs-8 select-district-fav">
                                    <select class="form-control" dir="rtl" id="district" name="district">
                                        <option value="">Quận/Huyện</option>
                                        {% for district in districts %}
                                            {% set selected = '' %}
                                            {% if(district.districtId == listing.districtId) %}
                                                {% set selected = "selected" %}
                                            {% endif %}
                                            <option {{selected}} value="{{district.districtId}}">{{district.districtName}}</option>
                                        {% endfor %}
                                    </select>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-xs-4 control-label">
                                    <span class="text">Phường/ xã</span>
                                </label>
                                <div class="col-xs-8">
                                    <select class="form-control" dir="rtl" id="select-ward" name="ward">
                                        {% for ward in wards %}
                                            {% set selected = '' %}
                                            {% if(ward.wardId == listing.wardId) %}
                                                {% set selected = "selected" %}
                                            {% endif %}
                                            <option {{selected}} value="{{ward.wardId}}">{{ward.wardName}}</option>
                                        {% endfor %}
                                    </select>
                                </div>
                            </div>
                            <div class="form-group hidden-feedback-icon">
                                <label class="col-xs-4 control-label">
                                    <span class="text">Số nhà</span>
                                </label>
                                <div class="col-xs-8">
                                    <input name="houseNumber" id="houseNumber" class="form-control" type="text" placeholder="Nhập số nhà" value="{{ listing.houseNumber }}"/>
                                </div>
                            </div>
                            <div class="form-group hidden-feedback-icon">
                                <label class="col-xs-2 control-label">
                                    <span class="text">Địa chỉ</span>
                                </label>
                                <div class="col-xs-10">
                                    <input name="fullAddress" id="fullAddress" class="form-control" type="text" placeholder="Nhập địa chỉ" value="{{ listing.houseNumberRoad }}"/>
                                </div>
                            </div>
                            <div class="form-group map-label">
                                <a id="map-dangtin" class="popup-map-dangtin">Nhập địa chỉ từ bản đồ</a>
                            </div>
                        </div>
                        <!-- content different -->
                        <div class="content-different" id="content-different">
                            {% if(listing.propertyTypeId == 8) %}
                                <div class="apartment-block">
                                    <!-- thông tin bất động sản chung cư căn hộ -->
                                    <div class="col-sm-12 col-title">
                                        <div class="form-group">
                                            <label class="col-xs-12 control-label">
                                                <span class="text">Thông tin bất động sản</span>
                                            </label>
                                        </div>
                                    </div>
                                    <div class="col-sm-12 col-border col-host">
                                        <div class="form-group">
                                            <label class="col-xs-6 control-label">
                                                <span class="text">Diện tích sử dụng (m²) <strong class="color-red">*</strong></span>
                                            </label>
                                            <div class="col-xs-6">
                                                <input id="floorSize" name="floorSize" type="text" class="form-control" placeholder="Diện tích sử dụng" value="{{ listing.floorSize }}" />
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label class="col-xs-6 control-label">
                                                <span class="text">Số tầng của Building</span>
                                            </label>
                                            <div class="col-xs-6">
                                                <input id="numberFloor" name="numberFloor" type="text" class="form-control" placeholder="Số tầng của Building" value="{{ listing.numberFloor }}" />
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label class="col-xs-4 control-label">
                                                <span class="text">Phòng ngủ <strong class="color-red">*</strong></span>
                                            </label>
                                            <div class="col-xs-8">
                                                <select class="form-control" id="bedRooms" name="bedRooms" data-size="5">
                                                    <option value="">- Phòng ngủ</option>
                                                    <option {{ listing.bedRooms == 1 ? 'selected' : '' }} value="1">1</option>
                                                    <option {{ listing.bedRooms == 2 ? 'selected' : '' }} value="2">2</option>
                                                    <option {{ listing.bedRooms == 3 ? 'selected' : '' }} value="3">3</option>
                                                    <option {{ listing.bedRooms == 4 ? 'selected' : '' }} value="4">4</option>
                                                    <option {{ listing.bedRooms == 5 ? 'selected' : '' }} value="5">5+</option>
                                                </select>
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label class="col-xs-4 control-label">
                                                <span class="text">Phòng tắm <strong class="color-red">*</strong></span>
                                            </label>
                                            <div class="col-xs-8">
                                                <select class="form-control" id="bathRooms" name="bathRooms" data-size="5">
                                                    <option value="">- Phòng tắm/WC</option>
                                                    <option {{ listing.bathRooms == 1 ? 'selected' : '' }} value="1">1</option>
                                                    <option {{ listing.bathRooms == 2 ? 'selected' : '' }} value="2">2</option>
                                                    <option {{ listing.bathRooms == 3 ? 'selected' : '' }} value="3">3</option>
                                                    <option {{ listing.bathRooms == 4 ? 'selected' : '' }} value="4">4</option>
                                                    <option {{ listing.bathRooms == 5 ? 'selected' : '' }} value="5">5+</option>
                                                </select>
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label class="col-xs-4 control-label">
                                                <span class="text">Hướng nhà</span>
                                            </label>
                                            <div class="col-xs-8">
                                                <select class="form-control" name="direction" id="direction" data-size="5">
                                                    <option value="">- Chọn hướng -</option>
                                                    <option {{ listing.directionId == 1 ? 'selected' : '' }} value="1">Đông</option>
                                                    <option {{ listing.directionId == 2 ? 'selected' : '' }} value="2">Tây</option>
                                                    <option {{ listing.directionId == 3 ? 'selected' : '' }} value="3">Nam</option>
                                                    <option {{ listing.directionId == 4 ? 'selected' : '' }} value="4">Bắc</option>
                                                    <option {{ listing.directionId == 5 ? 'selected' : '' }} value="5">Đông Bắc</option>
                                                    <option {{ listing.directionId == 6 ? 'selected' : '' }} value="6">Tây Bắc</option>
                                                    <option {{ listing.directionId == 7 ? 'selected' : '' }} value="7">Đông Nam</option>
                                                    <option {{ listing.directionId == 8 ? 'selected' : '' }} value="8">Tây Nam</option>
                                                </select>
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label class="col-xs-6 control-label">
                                                <span class="text">Vị trí tầng</span>
                                            </label>
                                            <div class="col-xs-6">
                                                <input name="floors" id="floors" type="text" class="form-control" placeholder="Vị trí tầng" value="{{ listing.floors }}" />
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label class="col-xs-4 control-label">
                                                <span class="text">Ngày dọn vào</span>
                                            </label>
                                            <div class="col-xs-8">
                                                <select name="moveInDate" id="moveInDate" data-size="5" class="selectpicker form-control">
                                                    <option value="0">- Chọn ngày dọn vào -</option>
                                                    <option {% if(listing.rlMoveInDate.moveInNow) %} selected {% endif %} value="1">Dọn vào ngay</option>
                                                    <option {% if(listing.rlMoveInDate.afterSigningContract) %} selected {% endif %} value="2">Dọn vào ngay khi ký hợp đồng</option>
                                                    <option {% if(listing.rlMoveInDate.moveInDate) %} selected {% endif %} value="3">Dọn vào ngày [x]</option>
                                                </select>
                                            </div>
                                        </div>
                                        {% if(listing.rlMoveInDate.moveInDate) %}
                                            {% set displayDateMove = '' %}
                                        {% else %}
                                            {% set displayDateMove = 'style="display: none;"' %}
                                        {% endif %}
                                        <div class="form-group dateMoved" {{ displayDateMove }}>
                                            <label class="col-xs-5 control-label">
                                                <span class="text">Chọn ngày dọn vào</span>
                                            </label>
                                            <div class="col-xs-7">
                                                <input type="text" id="dateMoved" name="dateMoved" class="form-control" placeholder="- Chọn ngày -" value="{{ date('d/m/Y', listing.rlMoveInDate.moveInDate/1000) }}">
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label class="col-xs-4 control-label">
                                                <span class="text">Giấy chủ quyền<strong class="color-red">*</strong></span>
                                            </label>
                                            <div class="col-xs-8">
                                                <select class="form-control" id="useRightType" name="useRightType" data-size="5">
                                                    <option value="">- Chọn loại chủ quyền -</option>
                                                    <option {{ listing.useRightTypeId == 1 ? 'selected' : '' }} value="1">Sổ đỏ</option>
                                                    <option {{ listing.useRightTypeId == 2 ? 'selected' : '' }} value="2">Sổ hồng</option>
                                                    <option {{ listing.useRightTypeId == 5 ? 'selected' : '' }} value="5">Giấy chứng nhận phường quận</option>
                                                    <option {{ listing.useRightTypeId == 3 ? 'selected' : '' }} value="3">Khác</option>
                                                </select>
                                            </div>
                                        </div>
                                    </div>
                                    <!-- giá -->
                                    <div class="col-sm-12 col-title">
                                        <div class="form-group">
                                            <label class="col-xs-4 control-label">
                                                <span class="text">Giá <strong class="color-red">*</strong></span>
                                            </label>
                                            <div class="col-xs-8">
                                                <div class="col-xs-6">
                                                    <div class="bl-radio">
                                                        <input type="radio" name="isVAT" id="include_vat" value="1" class="isVAT" {% if(listing.isVAT) %} checked {% endif %}>
                                                        <label for="include_vat">Có VAT</label>
                                                    </div>
                                                </div>
                                                <div class="col-xs-6">
                                                    <div class="bl-radio">
                                                        <input type="radio" name="isVAT" id="not_include_vat" value="0" class="isVAT" {% if(listing.isVAT == 0 or listing.isVAT == '') %} checked {% endif %}>
                                                        <label for="not_include_vat">Không</label>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-sm-12 col-border col-host">
                                        <div class="form-group">
                                            <label class="col-xs-6 control-label">
                                                <span class="text">Giá</span>
                                            </label>
                                            <div class="col-xs-6">
                                                <input id="price" type="text" name="price" class="form-control" placeholder="Nhập Giá" value="{{ listing.price }}" />
                                            </div>
                                        </div>
                                    </div>
                                    <!-- hoa hồng -->
                                    <div class="col-sm-12 col-title col-commission">
                                        <div class="form-group">
                                            <label class="col-xs-4 control-label">
                                                <span class="text">Hoa hồng<strong class="color-red">*</strong></span>
                                            </label>
                                            <div class="col-xs-8">
                                                <div class="col-xs-6">
                                                    <div class="bl-radio">
                                                        <input type="radio" name="commissionType" id="commissionTypePrice" value="0" class="commissionType" {% if(listing.commissionList[0].isPercentage == 0 or listing.commissionList[0].isPercentage == '') %} checked {% endif %}>
                                                        <label for="commissionTypePrice">Tiền mặt</label>
                                                    </div>
                                                </div>
                                                <div class="col-xs-6">
                                                    <div class="bl-radio">
                                                        <input type="radio" name="commissionType" id="commissionTypePercent" value="1" class="commissionType" {% if(listing.commissionList[0].isPercentage == 1) %} checked {% endif %}>
                                                        <label for="commissionTypePercent">Theo %</label>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-sm-12 col-border col-host">
                                        <div class="form-group">
                                            <label class="col-xs-6 control-label">
                                                <span class="text">Hoa hồng</span>
                                            </label>
                                            <div class="col-xs-6">
                                                <input id="commissionText" name="commissionText" data-bv-field="commissionText" type="text" class="form-control" placeholder="% hoặc số tiền" value="{{ listing.commissionList[0].commision }}" />
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            {% elseif (listing.propertyTypeId == 11) %}
                                <div class="home-block">
                                    <!-- thông tin bất động sản : nhà riêng -->
                                    <div class="col-sm-12 col-title">
                                        <div class="form-group">
                                            <label class="col-xs-12 control-label">
                                                <span class="text">Thông tin bất động sản</span>
                                            </label>
                                        </div>
                                    </div>
                                    <div class="col-sm-12 col-border col-host">
                                        <div class="form-group">
                                            <label class="col-xs-6 control-label">
                                                <span class="text">Diện tích sử dụng (m²) <strong class="color-red">*</strong></span>
                                            </label>
                                            <div class="col-xs-6">
                                                <input id="floorSize" name="floorSize" type="text" class="form-control" placeholder="Diện tích sử dụng" value="{{ listing.floorSize }}" />
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label class="col-xs-6 control-label">
                                                <span class="text">Diện tích đất <strong class="color-red">*</strong></span>
                                            </label>
                                            <div class="col-xs-6">
                                                <input id="lotSize" name="lotSize" type="text" class="form-control" placeholder="Diện tích đất" value="{{ listing.lotSize }}" />
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label class="col-xs-6 control-label">
                                                <span class="text">Chiều dài (m) <strong class="color-red">*</strong></span>
                                            </label>
                                            <div class="col-xs-6">
                                                <input id="sizeLength" name="sizeLength" type="text" class="form-control" placeholder="Chiều dài" value="{{ listing.sizeLength }}" />
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label class="col-xs-6 control-label">
                                                <span class="text">Chiều rộng (m) <strong class="color-red">*</strong></span>
                                            </label>
                                            <div class="col-xs-6">
                                                <input id="sizeWidth" name="sizeWidth" type="text" class="form-control" placeholder="Chiều rộng" value="{{ listing.sizeWidth }}" />
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label class="col-xs-4 control-label">
                                                <span class="text">Phòng ngủ <strong class="color-red">*</strong></span>
                                            </label>
                                            <div class="col-xs-8">
                                                <select class="form-control" id="bedRooms" name="bedRooms" data-size="5">
                                                    <option value="">- Phòng ngủ</option>
                                                    <option {{ listing.bedRooms == 1 ? 'selected' : '' }} value="1">1</option>
                                                    <option {{ listing.bedRooms == 2 ? 'selected' : '' }} value="2">2</option>
                                                    <option {{ listing.bedRooms == 3 ? 'selected' : '' }} value="3">3</option>
                                                    <option {{ listing.bedRooms == 4 ? 'selected' : '' }} value="4">4</option>
                                                    <option {{ listing.bedRooms == 5 ? 'selected' : '' }} value="5">5+</option>
                                                </select>
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label class="col-xs-4 control-label">
                                                <span class="text">Phòng tắm <strong class="color-red">*</strong></span>
                                            </label>
                                            <div class="col-xs-8">
                                                <select class="form-control" id="bathRooms" name="bathRooms" data-size="5">
                                                    <option value="">- Phòng tắm/WC</option>
                                                    <option {{ listing.bathRooms == 1 ? 'selected' : '' }} value="1">1</option>
                                                    <option {{ listing.bathRooms == 2 ? 'selected' : '' }} value="2">2</option>
                                                    <option {{ listing.bathRooms == 3 ? 'selected' : '' }} value="3">3</option>
                                                    <option {{ listing.bathRooms == 4 ? 'selected' : '' }} value="4">4</option>
                                                    <option {{ listing.bathRooms == 5 ? 'selected' : '' }} value="5">5+</option>
                                                </select>
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label class="col-xs-4 control-label">
                                                <span class="text">Hướng nhà</span>
                                            </label>
                                            <div class="col-xs-8">
                                                <select class="form-control" name="direction" id="direction" data-size="5">
                                                    <option value="">- Chọn hướng -</option>
                                                    <option {{ listing.directionId == 1 ? 'selected' : '' }} value="1">Đông</option>
                                                    <option {{ listing.directionId == 2 ? 'selected' : '' }} value="2">Tây</option>
                                                    <option {{ listing.directionId == 3 ? 'selected' : '' }} value="3">Nam</option>
                                                    <option {{ listing.directionId == 4 ? 'selected' : '' }} value="4">Bắc</option>
                                                    <option {{ listing.directionId == 5 ? 'selected' : '' }} value="5">Đông Bắc</option>
                                                    <option {{ listing.directionId == 6 ? 'selected' : '' }} value="6">Tây Bắc</option>
                                                    <option {{ listing.directionId == 7 ? 'selected' : '' }} value="7">Đông Nam</option>
                                                    <option {{ listing.directionId == 8 ? 'selected' : '' }} value="8">Tây Nam</option>
                                                </select>
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label class="col-xs-6 control-label">
                                                <span class="text">Số tầng</span>
                                            </label>
                                            <div class="col-xs-6">
                                                <input name="numberFloor" id="numberFloor" type="text" class="form-control" placeholder="Số tầng" value="{{ listing.numberFloor }}" />
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label class="col-xs-4 control-label">
                                                <span class="text">Ngày dọn vào</span>
                                            </label>
                                            <div class="col-xs-8">
                                                <select name="moveInDate" id="moveInDate" data-size="5" class="selectpicker form-control">
                                                    <option value="0">- Chọn ngày dọn vào -</option>
                                                    <option {% if(listing.rlMoveInDate.moveInNow) %} selected {% endif %} value="1">Dọn vào ngay</option>
                                                    <option {% if(listing.rlMoveInDate.afterSigningContract) %} selected {% endif %} value="2">Dọn vào ngay khi ký hợp đồng</option>
                                                    <option {% if(listing.rlMoveInDate.moveInDate) %} selected {% endif %} value="3">Dọn vào ngày [x]</option>
                                                </select>
                                            </div>
                                        </div>
                                        {% if(listing.rlMoveInDate.moveInDate) %}
                                            {% set displayDateMove = '' %}
                                        {% else %}
                                            {% set displayDateMove = 'style="display: none;"' %}
                                        {% endif %}
                                        <div class="form-group dateMoved" {{ displayDateMove }}>
                                            <label class="col-xs-5 control-label">
                                                <span class="text">Chọn ngày dọn vào</span>
                                            </label>
                                            <div class="col-xs-7">
                                                <input type="text" id="dateMoved" name="dateMoved" class="form-control" placeholder="- Chọn ngày -" value="{{ date('d/m/Y', listing.rlMoveInDate.moveInDate/1000) }}">
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label class="col-xs-4 control-label">
                                                <span class="text">Giấy chủ quyền<strong class="color-red">*</strong></span>
                                            </label>
                                            <div class="col-xs-8">
                                                <select class="form-control" id="useRightType" name="useRightType" data-size="5">
                                                    <option value="">- Chọn loại chủ quyền -</option>
                                                    <option {{ listing.useRightTypeId == 1 ? 'selected' : '' }} value="1">Sổ đỏ</option>
                                                    <option {{ listing.useRightTypeId == 2 ? 'selected' : '' }} value="2">Sổ hồng</option>
                                                    <option {{ listing.useRightTypeId == 5 ? 'selected' : '' }} value="5">Giấy chứng nhận phường quận</option>
                                                    <option {{ listing.useRightTypeId == 3 ? 'selected' : '' }} value="3">Khác</option>
                                                </select>
                                            </div>
                                        </div>
                                    </div>
                                    <!-- giá -->
                                    <div class="col-sm-12 col-title">
                                        <div class="form-group">
                                            <label class="col-xs-4 control-label">
                                                <span class="text">Giá <strong class="color-red">*</strong></span>
                                            </label>
                                            <div class="col-xs-8">
                                                <div class="col-xs-6">
                                                    <div class="bl-radio">
                                                        <input type="radio" name="isVAT" id="include_vat" value="1" class="isVAT" {% if(listing.isVAT) %} checked {% endif %}>
                                                        <label for="include_vat">Có VAT</label>
                                                    </div>
                                                </div>
                                                <div class="col-xs-6">
                                                    <div class="bl-radio">
                                                        <input type="radio" name="isVAT" id="not_include_vat" value="0" class="isVAT" {% if(listing.isVAT == 0 or listing.isVAT == '') %} checked {% endif %}>
                                                        <label for="not_include_vat">Không</label>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-sm-12 col-border col-host">
                                        <div class="form-group">
                                            <label class="col-xs-6 control-label">
                                                <span class="text">Giá</span>
                                            </label>
                                            <div class="col-xs-6">
                                                <input id="price" type="text" name="price" class="form-control" placeholder="Nhập Giá" value="{{ listing.price }}" />
                                            </div>
                                        </div>
                                    </div>
                                    <!-- hoa hồng -->
                                    <div class="col-sm-12 col-title col-commission">
                                        <div class="form-group">
                                            <label class="col-xs-4 control-label">
                                                <span class="text">Hoa hồng<strong class="color-red">*</strong></span>
                                            </label>
                                            <div class="col-xs-8">
                                                <div class="col-xs-6">
                                                    <div class="bl-radio">
                                                        <input type="radio" name="commissionType" id="commissionTypePrice" value="0" class="commissionType" {% if(listing.commissionList[0].isPercentage == 0 or listing.commissionList[0].isPercentage == '') %} checked {% endif %}>
                                                        <label for="commissionTypePrice">Tiền mặt</label>
                                                    </div>
                                                </div>
                                                <div class="col-xs-6">
                                                    <div class="bl-radio">
                                                        <input type="radio" name="commissionType" id="commissionTypePercent" value="1" class="commissionType" {% if(listing.commissionList[0].isPercentage == 1) %} checked {% endif %}>
                                                        <label for="commissionTypePercent">Theo %</label>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-sm-12 col-border col-host">
                                        <div class="form-group">
                                            <label class="col-xs-6 control-label">
                                                <span class="text">Hoa hồng</span>
                                            </label>
                                            <div class="col-xs-6">
                                                <input id="commissionText" name="commissionText" data-bv-field="commissionText" type="text" class="form-control" placeholder="% hoặc số tiền" value="{{ listing.commissionList[0].commision }}" />
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            {% elseif (listing.propertyTypeId == 13) %}
                                <div class="ground-block">
                                    <!-- thông tin bất động sản : đất nền -->
                                    <div class="col-sm-12 col-title">
                                        <div class="form-group">
                                            <label class="col-xs-12 control-label">
                                                <span class="text">Thông tin bất động sản</span>
                                            </label>
                                        </div>
                                    </div>
                                    <div class="col-sm-12 col-border col-host">
                                        <div class="form-group">
                                            <label class="col-xs-6 control-label">
                                                <span class="text">Diện tích đất <strong class="color-red">*</strong></span>
                                            </label>
                                            <div class="col-xs-6">
                                                <input id="lotSize" name="lotSize" type="text" class="form-control" placeholder="Diện tích đất" value="{{ listing.lotSize }}" />
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label class="col-xs-6 control-label">
                                                <span class="text">Chiều dài (m) <strong class="color-red">*</strong></span>
                                            </label>
                                            <div class="col-xs-6">
                                                <input id="sizeLength" name="sizeLength" type="text" class="form-control" placeholder="Chiều dài" value="{{ listing.sizeLength }}" />
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label class="col-xs-6 control-label">
                                                <span class="text">Chiều rộng (m) <strong class="color-red">*</strong></span>
                                            </label>
                                            <div class="col-xs-6">
                                                <input id="sizeWidth" name="sizeWidth" type="text" class="form-control" placeholder="Chiều rộng" value="{{ listing.sizeWidth }}" />
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label class="col-xs-4 control-label">
                                                <span class="text">Hướng nhà</span>
                                            </label>
                                            <div class="col-xs-8">
                                                <select class="form-control" name="direction" id="direction" data-size="5">
                                                    <option value="">- Chọn hướng -</option>
                                                    <option {{ listing.directionId == 1 ? 'selected' : '' }} value="1">Đông</option>
                                                    <option {{ listing.directionId == 2 ? 'selected' : '' }} value="2">Tây</option>
                                                    <option {{ listing.directionId == 3 ? 'selected' : '' }} value="3">Nam</option>
                                                    <option {{ listing.directionId == 4 ? 'selected' : '' }} value="4">Bắc</option>
                                                    <option {{ listing.directionId == 5 ? 'selected' : '' }} value="5">Đông Bắc</option>
                                                    <option {{ listing.directionId == 6 ? 'selected' : '' }} value="6">Tây Bắc</option>
                                                    <option {{ listing.directionId == 7 ? 'selected' : '' }} value="7">Đông Nam</option>
                                                    <option {{ listing.directionId == 8 ? 'selected' : '' }} value="8">Tây Nam</option>
                                                </select>
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label class="col-xs-4 control-label">
                                                <span class="text">Giấy chủ quyền<strong class="color-red">*</strong></span>
                                            </label>
                                            <div class="col-xs-8">
                                                <select class="form-control" id="useRightType" name="useRightType" data-size="5">
                                                    <option value="">- Chọn loại chủ quyền -</option>
                                                    <option {{ listing.useRightTypeId == 1 ? 'selected' : '' }} value="1">Sổ đỏ</option>
                                                    <option {{ listing.useRightTypeId == 2 ? 'selected' : '' }} value="2">Sổ hồng</option>
                                                    <option {{ listing.useRightTypeId == 5 ? 'selected' : '' }} value="5">Giấy chứng nhận phường quận</option>
                                                    <option {{ listing.useRightTypeId == 3 ? 'selected' : '' }} value="3">Khác</option>
                                                </select>
                                            </div>
                                        </div>
                                    </div>
                                    <!-- giá -->
                                    <div class="col-sm-12 col-title">
                                        <div class="form-group">
                                            <label class="col-xs-4 control-label">
                                                <span class="text">Giá <strong class="color-red">*</strong></span>
                                            </label>
                                            <div class="col-xs-8">
                                                <div class="col-xs-6">
                                                    <div class="bl-radio">
                                                        <input type="radio" name="isVAT" id="include_vat" value="1" class="isVAT" {% if(listing.isVAT) %} checked {% endif %}>
                                                        <label for="include_vat">Có VAT</label>
                                                    </div>
                                                </div>
                                                <div class="col-xs-6">
                                                    <div class="bl-radio">
                                                        <input type="radio" name="isVAT" id="not_include_vat" value="0" class="isVAT" {% if(listing.isVAT == 0 or listing.isVAT == '') %} checked {% endif %}>
                                                        <label for="not_include_vat">Không</label>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-sm-12 col-border col-host">
                                        <div class="form-group">
                                            <label class="col-xs-6 control-label">
                                                <span class="text">Giá</span>
                                            </label>
                                            <div class="col-xs-6">
                                                <input id="price" type="text" name="price" class="form-control" placeholder="Nhập Giá" value="{{ listing.price }}" />
                                            </div>
                                        </div>
                                    </div>
                                    <!-- hoa hồng -->
                                    <div class="col-sm-12 col-title col-commission">
                                        <div class="form-group">
                                            <label class="col-xs-4 control-label">
                                                <span class="text">Hoa hồng<strong class="color-red">*</strong></span>
                                            </label>
                                            <div class="col-xs-8">
                                                <div class="col-xs-6">
                                                    <div class="bl-radio">
                                                        <input type="radio" name="commissionType" id="commissionTypePrice" value="0" class="commissionType" {% if(listing.commissionList[0].isPercentage == 0 or listing.commissionList[0].isPercentage == '') %} checked {% endif %}>
                                                        <label for="commissionTypePrice">Tiền mặt</label>
                                                    </div>
                                                </div>
                                                <div class="col-xs-6">
                                                    <div class="bl-radio">
                                                        <input type="radio" name="commissionType" id="commissionTypePercent" value="1" class="commissionType" {% if(listing.commissionList[0].isPercentage == 1) %} checked {% endif %}>
                                                        <label for="commissionTypePercent">Theo %</label>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-sm-12 col-border col-host">
                                        <div class="form-group">
                                            <label class="col-xs-6 control-label">
                                                <span class="text">Hoa hồng</span>
                                            </label>
                                            <div class="col-xs-6">
                                                <input id="commissionText" name="commissionText" data-bv-field="commissionText" type="text" class="form-control" placeholder="% hoặc số tiền" value="{{ listing.commissionList[0].commision }}" />
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            {% endif %}
                        </div>
                        <!-- end content different -->
                        <div class="col-sm-12 col-title">
                            <div class="form-group">
                                <label class="col-xs-12 control-label">
                                    <span class="text">Mô tả và tiện ích
                            </div>
                        </div>
                        <div class="col-sm-12 col-description">
                            <div class="form-group hidden-feedback-icon">
                                <textarea name="description" id="description" class="form-control text-description" placeholder="Nhập mô tả" rows="3">{{ listing.description }}</textarea>
                            </div>
                        </div>
                        {% if(user['type_user'] == 4) %}
                            {% if(listing.isOwner == 0 or listing.isOwner == '') %}
                                {% set hidden = '' %}
                            {% elseif (listing.isOwner) %}
                                {% set hidden = 'style="display: none"' %}
                            {% endif %}
                            <div class="col-sm-12 col-title">
                                <div class="form-group">
                                    <label class="col-xs-6 control-label">
                                        <span class="text">Thông tin chủ nhà</span>
                                    </label>
                                    <div class="col-xs-6">
                                        <div class="bl-radio">
                                            <input type="checkbox" id="isOwner" class="isOwner" name="isOwner" value="1" {{ listing.isOwner ? 'checked' : '' }}>
                                            <label class="label_active label-isOwner" for="isOwner">Chính chủ</label>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div id="infos-owner" class="col-sm-12 col-border col-host" {{ hidden }}>
                                <div class="form-group">
                                    <label class="col-xs-5 control-label">
                                        <span class="text">Họ tên</span>
                                    </label>
                                    <div class="col-xs-7">
                                        <input name="name" id="name" type="text" class="form-control input-infos-dang-tin" placeholder="Nhập họ tên" value="{{ listing.socialCommunications[0].name }}"/>
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label class="col-xs-4 control-label">
                                        <span class="text">Số điện thoại</span>
                                    </label>
                                    <div class="col-xs-8">
                                        <input name="phone" id="phone"  type="text" class="form-control input-infos-dang-tin" placeholder="Nhập số điện thoại" value="{{ listing.socialCommunications[0].phone }}"/>
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label class="col-xs-4 control-label">
                                        <span class="text">Email</span>
                                    </label>
                                    <div class="col-xs-8">
                                        <input name="email" id="email"  type="text" class="form-control input-infos-dang-tin" placeholder="Nhập email" value="{{ listing.socialCommunications[0].email }}"/>
                                    </div>
                                </div>
                            </div>
                        {% endif %}
                        <div class="col-sm-12 col-need">
                            <div class="form-group form-button">
                                <div class="col-sm-4">
                                    <button id="btnContinue2" class="btn btn-send">Tiếp Tục</button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- step 2: upload image -->
                <div id="form-image" class="form-horizontal bl-info-credibility step-upload" style="display:none">
                    <div class="row">
                        <div class="col-sm-12 col-title">
                            <div class="form-group">
                                <label class="col-sm-12 control-label">
                                    <span class="text">Hình ảnh BĐS</span>
                                     (tải lên tối thiểu 4 hình)
                                     <strong class="color-red">*</strong>
                                </label>
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="ajax-file-upload-container">
                            {% for item in listing.photos %}
                                <div class="col-xs-4 div-col">
                                    <img class="file-upload-preview-listing" src="{{ item.link }}">
                                    <div class="div-close" onclick="removeImg(this);"></div>
                                </div>
                            {% endfor %}
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-upload">
                            <div class="images-listing">
                                <div class="pic-upload">
                                    <div id="updatepic">
                                        <div class="ajax-upload-dragdrop" style="vertical-align:top;">
                                            <div class="ajax-file-upload image-upload" style="position: relative; overflow: hidden; cursor: default;">
                                                <label for="upload-file">
                                                    <img src="/assets/images/version-4/img-upload-2.png" width="103" class="col-upload-img image_listing" alt="submit"/>
                                                </label>
                                                <input class="upload-image" type="file" id="upload-file" data-target="#image_listing" name="image_file[]" accept="image/*" multiple>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <button id="continue-choose-img" class="btn btn-continue">Tiếp Tục</button>
                    <div class="row">
                        <div class="col-sm-12">
                            <div class="col-text-upload">
                                <p>Quy định ảnh:</p>
                                <ul>
                                    <li>Hình chụp thể hiện nhiều không gian của bất động sản : đường hẻm , mặt tiền, phòng khách, nhà bếp, ...</li>
                                    <li>Chất lượng hình rõ , đẹp ...</li>
                                    <li>Không chèn thêm số điện thoại, logo, email vào hình ảnh</li>
                                    <li>Không dùng hình ảnh trùng lắp hoặc hình lấy từ internet</li>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- step 3: choose img cho Pháp lý từ những img đã tải lên-->
                <div id="tootip-step-3" class="row choose-img-from-step-2 step-upload" style="display: none">
                    <div class="col-sm-12 col-title">
                        <div class="form-group">
                            <label class="control-label">
                                <span class="text">Bản vẽ/sổ</span>
                                (tải lên tối thiểu 4 hình)
                                <strong class="color-red">*</strong>
                            </label>
                        </div>
                    </div>
                    <div class="row">
                        <div class="ajax-file-upload-container-drawing">
                            {% for item in listing.photoGcns %}
                                <div class="col-xs-4 div-col"><img class="file-upload-preview-drawing" src="{{ item.link }}">
                                    <div class="div-close" onclick="removeImg(this);"></div>
                                </div>
                            {% endfor %}
                        </div>
                    </div>
                    <!-- step : finish -->
                    <div id="choose-img" class="form-horizontal bl-info-credibility step-upload step-upload-3" style="display:none">
                        <div class="row">
                            <div class="col-upload">
                                <div class="images-listing">
                                    <div class="pic-upload">
                                        <div id="updatepic">
                                            <div class="ajax-upload-dragdrop" style="vertical-align:top;">
                                                <div class="ajax-file-upload image-upload" style="position: relative; overflow: hidden; cursor: default;">
                                                    <label for="upload-file-drawing">
                                                        <img src="/assets/images/version-4/img-upload-2.png" width="103" class="col-upload-img image_listing" alt="submit"/>
                                                    </label>
                                                    <input class="upload-image-drawing" type="file" id="upload-file-drawing" data-target="#image_drawing" name="image_file[]" accept="image/*" multiple>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="text-center">
                            <button id="btnFinish" class="btn btn-finish">Hoàn Tất</button>
                        </div>
                        <div class="row">
                            <div class="col-sm-12">
                                <div class="col-text-upload">
                                    <p>Quy định ảnh:</p>
                                    <ul>
                                        <li>Hình chụp thể hiện nhiều không gian của bất động sản : đường hẻm , mặt tiền, phòng khách, nhà bếp, ...</li>
                                        <li>Chất lượng hình rõ , đẹp ...</li>
                                        <li>Không chèn thêm số điện thoại, logo, email vào hình ảnh</li>
                                        <li>Không dùng hình ảnh trùng lắp hoặc hình lấy từ internet</li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- end content agent mobile -->
            </div>
            <!-- diy -->
            <div class="bl-diy" style="display:none">
                <img class="logo-diy" src="/assets/modules/dang-tin/images/logo-dangtin.png" alt="Mua bán nhà đất, mua bán bất động sản vietnamgroove">
                <div class="content-diy">
                    <h2 class="text-vietnamgroove">Tải Ứng Dụng vietnamgroove<span class="text-diy">Dịch vụ bất động sản</span></h2>
                </div>
                <input type="hidden" id="is-owner" value="0"/>
                <div class="bl-input">
                    <div class="div-input">
                        <input type="text" class="form-control" id="phone-app" placeholder="Nhập số điện thoại"/>
                        <button class="btn btn-submit" id="submit-phone-app">Nhận link tải app</button>
                    </div>
                </div>
                <div class="group-app text-center">
                    <a rel="nofollow" target="_blank" href="https://itunes.apple.com/us/app/apple-store/id1437366845?mt=8">
                        <div class="div-app app-ios"></div>
                    </a>
                    <a rel="nofollow" target="_blank" href="https://play.google.com/store/apps/details?id=vn.vietnamgroove.sam&hl=vi">
                        <div class="div-app app-android"></div>
                    </a>
                </div>
                <div class="img-mobile">
                    <img alt="Tải ứng dụng Bất Động Sản vietnamgroove cho điện thoại thông minh" src="/assets/images/version-4/diy-app/app-pictures.png" class="center-block"/>
                </div>
            </div>
            <!-- end diy -->
        </div>
    {% endif %}
</div>

<!-- popup -->
<div class="modal fade modal-popup popup-map-dangtin" id="popup-map-dangtin" role="dialog">
    <div class="modal-dialog modal-lg" role="document">
        <div class="modal-content content-modal-tuyendung">
            <div class="modal-body" style="padding:0px;">
                <button type="button" id="close-popup" class="close" data-dismiss="modal" aria-label="Close"></button>
                <div class="your-card" id="your-card">
                    <input id="myaddress" type="text" class="your-address form-control" placeholder="Nhập địa chỉ của bạn"/>
                    <button class="remove-text pull-right"></button>
                </div>
                <input type="hidden" id="long" value=""/>
                <input type="hidden" id="lat" value=""/>
                <input type="hidden" id="address-done-popup" value=""/>
                <div id="map"></div>
                <div class="modal-footer map-footer-mobile">
                    <div class="text-find">
                        <p class="">Tìm và di chuyển đến vị trí mong muốn</p>
                    </div>
                    <div class="col-btn">
                        <button type="button" class="btn btn-primary btn-confirm-longlat" data-dismiss="modal" aria-label="Close">Xác nhận</button>
                        <button type="button" class="btn btn-danger btn-cancel-longlat">Hủy</button>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<!-- end popup -->
