<script src="https://maps.googleapis.com/maps/api/js?key={{ keysGoogle }}&libraries=places" async defer></script>
<section class="bl-content">
    {% if (listing == 404) %}
        <div class="container-fluid form-group no-access">
            <p class="p-no-access">Đây không phải là BĐS của bạn, bạn không có quyền chỉnh sửa</p>
            <a href="/tin-dang" class="btn-no-access">Quay lại</a>
        </div>
    {% else %}
        <div class="dang-tin">
            <div class="container-fluid content-dangtin">
                <h2 class="title-dangtin">Chỉnh sửa BĐS</h2>
                <input type="hidden" id="socialUid" value="{{ user['socialUid'] }}"/>
                <input type="hidden" id="listingId" value="{{ listing.listingId }}"/>
                <div class="form-horizontal bl-info-credibility form-news">
                    <div class="row">
                        <div class="col-sm-12">
                            <div class="form-group">
                                <label class="col-sm-12 control-label">
                                    <span class="text">Gửi BĐS ở chế độ:</span>
                                </label>
                                <div class="col-sm-12">
                                    <div class="row">
                                        <div class="col-lg-4 col-md-6 col-sm-12">
                                            <div class="bl-radio">
                                                <input type="radio" name="listingType1" id="public" value="0" data-val="0" class="listingType1" {% if(listing.isPrivate == '' or listing.isPrivate == false) %} checked {% endif %}>
                                                <label for="public">
                                                    Công khai (mọi người đều thấy BĐS của bạn)
                                                </label>
                                            </div>
                                        </div>
                                        <div class="col-lg-4 col-md-6 col-sm-12">
                                            <div class="bl-radio">
                                                <input type="radio" name="listingType1" id="private" value="1" data-val="1" class="listingType1" {% if(listing.isPrivate == 1) %} checked {% endif %}>
                                                <label for="private">
                                                    Riêng tư (chỉ bạn hoặc những người được chia sẻ thấy)
                                                </label>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-sm-12">
                            <div class="form-group">
                                <label class="col-sm-12 control-label">
                                    <span class="text">Loại hình giao dịch:</span>
                                    <input type="hidden" name="listingType" id="listingType" value="1">
                                    <input type="hidden" name="listingTypeName" id="listingTypeName" value="bán">
                                </label>
                                <div class="col-sm-12">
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
                        <div class="col-sm-12" id="purpose" style="display: none">
                            <div class="form-group">
                                <label class="col-sm-12 control-label">
                                    <span class="text">Mục đích:</span>
                                </label>
                                <div class="col-sm-12">
                                    <div class="row">
                                        <div class="col-sm-2">
                                            <div class="bl-radio">
                                                <input class="purposeTypeTab" type="radio" id="purposeTypeTab-1" name="purposeTypeTab" value="1" checked>
                                                <label for="purposeTypeTab-1">
                                                    Để ở
                                                </label>
                                            </div>
                                        </div>
                                        <div class="col-sm-2">
                                            <div class="bl-radio">
                                                <input class="purposeTypeTab" type="radio" id="purposeTypeTab-2" name="purposeTypeTab" value="2">
                                                <label for="purposeTypeTab-2">
                                                    Thương mại
                                                </label>
                                            </div>
                                        </div>
                                    </div>
                                </div> 
                            </div>
                        </div>
                        <div class="col-sm-12">
                            <div class="form-group">
                                <label class="col-sm-12 control-label">
                                    <span class="text">Loại bất động sản:</span>
                                </label>
                                <div class="col-sm-12" id="propertyTypeSell">
                                    <div class="row">
                                        <div class="col-lg-2 col-md-3 col-sm-4">
                                            <div class="bl-radio">
                                                <input class="propertyTypeSell" type="radio" name="propertyTypeSell" id="propertyTypeSell-1" value="8" {% if(listing.propertyTypeId == 8) %} checked {% endif %}>
                                                <label for="propertyTypeSell-1">
                                                    Chung cư / căn hộ
                                                </label>
                                            </div>
                                        </div>
                                        <div class="col-lg-2 col-md-3 col-sm-4">
                                            <div class="bl-radio">
                                                <input class="propertyTypeSell" type="radio" name="propertyTypeSell" id="propertyTypeSell-2" value="11" {% if(listing.propertyTypeId == 11) %} checked {% endif %}>
                                                <label for="propertyTypeSell-2">
                                                    Nhà riêng
                                                </label>
                                            </div>
                                        </div>
                                        <div class="col-lg-2 col-md-3 col-sm-4">
                                            <div class="bl-radio">
                                                <input class="propertyTypeSell" type="radio" name="propertyTypeSell" id="propertyTypeSell-3" value="13" {% if(listing.propertyTypeId == 13) %} checked {% endif %}>
                                                <label for="propertyTypeSell-3">
                                                    Đất nền
                                                </label>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-sm-12" id="propertyTypeLive" style="display: none">
                                    <div class="row">
                                        <div class="col-sm-2">
                                            <div class="bl-radio">
                                                <input class="propertyTypeLive" type="radio" name="propertyTypeLive" id="propertyTypeLive-1" value="1" checked>
                                                <label for="propertyTypeLive-1">
                                                    Chung cư / căn hộ
                                                </label>
                                            </div>
                                        </div>
                                        <div class="col-sm-2">
                                            <div class="bl-radio">
                                                <input class="propertyTypeLive" type="radio" name="propertyTypeLive" id="propertyTypeLive-2" value="2">
                                                <label for="propertyTypeLive-2">
                                                    Nhà riêng
                                                </label>
                                            </div>
                                        </div>
                                        <div class="col-sm-2">
                                            <div class="bl-radio">
                                                <input class="propertyTypeLive" type="radio" name="propertyTypeLive" id="propertyTypeLive-3" value="3">
                                                <label for="propertyTypeLive-3">
                                                    Biệt thự
                                                </label>
                                            </div>
                                        </div>
                                        <div class="col-sm-2">
                                            <div class="bl-radio">
                                                <input class="propertyTypeLive" type="radio" name="propertyTypeLive" id="propertyTypeLive-4" value="10">
                                                <label for="propertyTypeLive-4">
                                                    Phòng cho thuê
                                                </label>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-sm-12" id="propertyTypeBuss" style="display: none">
                                    <div class="row">
                                        <div class="col-sm-2">
                                            <div class="bl-radio">
                                                <input class="propertyTypeBuss" type="radio" name="propertyTypeBuss" id="propertyTypeBuss-1" value="4" checked>
                                                <label for="propertyTypeBuss-1">
                                                    Văn Phòng
                                                </label>
                                            </div>
                                        </div>
                                        <div class="col-sm-2">
                                            <div class="bl-radio">
                                                <input class="propertyTypeBuss" type="radio" name="propertyTypeBuss" id="propertyTypeBuss-2" value="7">
                                                <label for="propertyTypeBuss-2">
                                                    Mặt bằng
                                                </label>
                                            </div>
                                        </div>
                                        <div class="col-sm-2">
                                            <div class="bl-radio">
                                                <input class="propertyTypeBuss" type="radio" name="propertyTypeBuss" id="propertyTypeBuss-3" value="5">
                                                <label for="propertyTypeBuss-3">
                                                    Biệt thự
                                                </label>
                                            </div>
                                        </div>
                                        <div class="col-sm-2">
                                            <div class="bl-radio">
                                                <input class="propertyTypeBuss" type="radio" name="propertyTypeBuss" id="propertyTypeBuss-4" value="6">
                                                <label for="propertyTypeBuss-4">
                                                    Nhà riêng
                                                </label>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-sm-12 col-address">
                            <div class="form-group">
                                <label class="col-sm-12 control-label">
                                    <span class="text">Địa chỉ BĐS <strong class="color-red">*</strong></span>
                                </label>
                                <div class="col-sm-12">
                                    <div class="form-group">
                                        <div class="col-md-3 col-sm-4">
                                            <select class="form-control" id="city">
                                                {% for city in cities %}
                                                    <option value="{{city.cityId}}">{{city.cityName}}</option>
                                                {% endfor %}
                                            </select>
                                        </div>
                                        <div class="col-md-3 col-sm-4 select-district-fav">
                                            <select class="form-control" id="district" name="district">
                                                {% for district in districts %}
                                                    {% set selected = '' %}
                                                    {% if(district.districtId == listing.districtId) %}
                                                        {% set selected = "selected" %}
                                                    {% endif %}
                                                    <option {{selected}} value="{{district.districtId}}">{{district.districtName}}</option>
                                                {% endfor %}
                                            </select>
                                        </div>
                                        <div class="col-md-3 col-sm-4 select-ward-fav">
                                            <select class="form-control" id="select-ward" name="ward">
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
                                        <div class="col-md-3 col-sm-4">
                                            <input name="houseNumber" id="houseNumber" class="form-control-new" type="text" placeholder="Số nhà" value="{{ listing.houseNumber }}"/>
                                        </div>
                                        <div class="col-md-6 col-sm-8">
                                            <input name="fullAddress" id="fullAddress" class="form-control-new" type="text" placeholder="Địa chỉ" value="{{ listing.houseNumberRoad }}"/>
                                        </div>
                                    </div>
                                    <div>
                                        <a id="map-dangtin" class="popup-map-dangtin">Nhập địa chỉ từ bản đồ</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="content-different" id="content-different">
                            {% if(listing.propertyTypeId == 8) %}
                                <div class="col-sm-12 col-acreage">
                                    <div class="row">
                                        <div class="col-md-3 col-sm-4">
                                            <div class="form-group">
                                                <label class="col-sm-12 control-label">
                                                    <span class="text">Diện tích sử dụng (m²) <strong class="color-red">*</strong></span>
                                                </label>
                                                <div class="col-sm-12">
                                                    <input id="floorSize" name="floorSize" type="text" class="form-control" placeholder="Diện tích sử dụng" value="{{ listing.floorSize }}" />
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-3 col-sm-4">
                                            <div class="form-group">
                                                <label class="col-sm-12 control-label">
                                                    <b>Số tầng của Building</b>
                                                </label>
                                                <div class="col-sm-12">
                                                    <input id="numberFloor" name="numberFloor" type="text" class="form-control" placeholder="Số tầng của Building" value="{{ listing.numberFloor }}" />
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-3 col-sm-4">
                                            <div class="form-group">
                                                <label class="col-sm-12 control-label"><b>Phòng ngủ <strong class="color-red">*</strong></b></label>
                                                <div class="col-sm-12">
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
                                        </div>
                                    </div>
                                </div>
                                <div class="col-sm-12 col-acreage">
                                    <div class="row">
                                        <div class="col-md-3 col-sm-4">
                                            <div class="form-group">
                                                <label class="col-sm-12 control-label"><b>Phòng tắm/WC <strong class="color-red">*</strong></b></label>
                                                <div class="col-sm-12">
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
                                        </div>
                                        <div class="col-md-3 col-sm-4">
                                            <div class="form-group">
                                                <label class="col-sm-12 control-label">
                                                    <span class="text">Hướng nhà</span>
                                                </label>
                                                <div class="col-sm-12">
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
                                        </div>
                                        <div class="col-md-3 col-sm-4">
                                            <div class="form-group">
                                                <label class="col-sm-12 control-label">
                                                    <b>Vị trí tầng</b>
                                                </label>
                                                <div class="col-sm-12">
                                                    <input name="floors" id="floors" type="text" class="form-control" placeholder="Vị trí tầng" value="{{ listing.floors }}" />
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-sm-12 col-management">
                                    <div class="row">
                                        <div class="col-md-3 col-sm-4">
                                            <div class="form-group">
                                                <label class="col-sm-12 control-label"><b>Ngày dọn vào</b></label>
                                                <div class="col-sm-12 moveInDate-fav">
                                                    <select name="moveInDate" id="moveInDate" data-size="5" class="selectpicker form-control">
                                                        <option value="0">- Chọn ngày dọn vào -</option>
                                                        <option {% if(listing.rlMoveInDate.moveInNow) %} selected {% endif %} value="1">Dọn vào ngay</option>
                                                        <option {% if(listing.rlMoveInDate.afterSigningContract) %} selected {% endif %} value="2">Dọn vào ngay khi ký hợp đồng</option>
                                                        <option {% if(listing.rlMoveInDate.moveInDate) %} selected {% endif %} value="3">Dọn vào ngày [x]</option>
                                                    </select>
                                                </div>
                                            </div>
                                        </div>
                                        {% if(listing.rlMoveInDate.moveInDate) %}
                                            {% set displayDateMove = '' %}
                                        {% else %}
                                            {% set displayDateMove = 'style="display: none;"' %}
                                        {% endif %}
                                        <div class="col-md-3 col-sm-4 dateMoved" {{ displayDateMove }}>
                                            <div class="form-group">
                                                <label class="col-sm-12 control-label"><b>Chọn ngày dọn vào</b></label>
                                                <div class="col-sm-12">
                                                    <input type="text" id="dateMoved" name="dateMoved" class="form-control" placeholder="- Chọn ngày -" value="{{ date('d/m/Y', listing.rlMoveInDate.moveInDate/1000) }}">
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-3 col-sm-4">
                                            <div class="form-group">
                                                <label class="col-sm-12 control-label"><b>Giấy chủ quyền <strong class="color-red">*</strong></b></label>
                                                <div class="col-sm-12 useRightType-fav">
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
                                    </div>
                                </div>
                                <div class="col-sm-12 col-price">
                                    <div class="row">
                                        <div class="col-md-6 col-sm-12">
                                            <div class="row">
                                                <div class="col-sm-12">
                                                    <div class="form-group">
                                                        <div class="col-sm-12">
                                                            <div class="row">
                                                                <label class="col-sm-2 control-label">
                                                                    <span class="text">Giá <strong class="color-red">*</strong></span>
                                                                </label>
                                                                <div class="col-sm-9 block-radio-title">
                                                                    <div class="row">
                                                                        <span class="col-md-2 col-sm-1 control-label">VAT:</span>
                                                                        <div class="col-lg-3 col-md-3 col-sm-3">
                                                                            <div class="bl-radio">
                                                                                <input type="radio" name="isVAT" id="include_vat" value="1" class="isVAT" {% if(listing.isVAT) %} checked {% endif %}>
                                                                                <label for="include_vat">
                                                                                    Có
                                                                                </label>
                                                                            </div>
                                                                        </div>
                                                                        <div class="col-lg-5 col-md-5 col-sm-4">
                                                                            <div class="bl-radio">
                                                                                <input type="radio" name="isVAT" id="not_include_vat" value="0" class="isVAT" {% if(listing.isVAT == 0 or listing.isVAT == '') %} checked {% endif %}>
                                                                                <label for="not_include_vat">
                                                                                    Không
                                                                                </label>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="col-md-6 col-sm-4">
                                                            <input id="price" type="text" name="price" class="form-control" placeholder="Giá" value="{{ listing.price }}" />
                                                        </div>
                                                        <div class="col-sm-6 col-rate">
                                                            <div class="row">
                                                                <div class="col-md-6 col-sm-5">
                                                                    <select class="form-control" id="currency" name="currency">
                                                                        <option value="VND">VND</option>
                                                                    </select>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-3 col-sm-4">
                                            <div class="form-group">
                                                <label class="col-sm-12 control-label"><b>Giá thương lượng thấp nhất</b></label>
                                                <div class="col-sm-12">
                                                    <input id="minPrice" type="text" class="form-control minPrice" placeholder="Giá thương lượng thấp nhất" value="{{ listing.minPrice }}" />
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-sm-12 col-rose">
                                    <div class="row">
                                        <div class="col-sm-12">
                                            <div class="form-group">
                                                <div class="col-sm-12">
                                                    <div class="row">
                                                        <label class="col-lg-2 col-md-3 col-sm-4 control-label">
                                                            <span class="text">Thông tin hoa hồng <strong class="color-red">*</strong></span>
                                                        </label>
                                                        <div class="col-lg-9 col-md-9 col-sm-8 block-radio-title">
                                                            <div class="row">
                                                                <div class="col-md-2 col-sm-3">
                                                                    <div class="bl-radio">
                                                                        <input type="radio" name="commissionType" id="commissionTypePrice" value="0" class="commissionType" {% if(listing.commissionList[0].isPercentage == 0 or listing.commissionList[0].isPercentage == '') %} checked {% endif %}>
                                                                        <label for="commissionTypePrice">
                                                                            Bằng tiền
                                                                        </label>
                                                                    </div>
                                                                </div>
                                                                <div class="col-md-2 col-sm-3">
                                                                    <div class="bl-radio">
                                                                        <input type="radio" name="commissionType" id="commissionTypePercent" value="1" class="commissionType" {% if(listing.commissionList[0].isPercentage == 1) %} checked {% endif %}>
                                                                        <label for="commissionTypePercent">
                                                                            Theo %
                                                                        </label>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-md-3 col-sm-4">
                                                    <input id="commissionText" name="commissionText" data-bv-field="commissionText" type="text" class="form-control" placeholder="% hoặc số tiền" value="{{ listing.commissionList[0].commision }}" />
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            {% elseif (listing.propertyTypeId == 11) %}
                                <div class="col-sm-12 col-position">
                                    <label class="control-label">&nbsp;
                                        <input class="propertyPosition" type="radio" id="mat_tien" name="propertyPosition" value="1" {% if(listing.position.position == 1) %} checked {% endif %}>
                                        <label class="control-label" for="mat_tien"> Mặt tiền</label>
                                        <input class="propertyPosition" type="radio" id="trong_hem" name="propertyPosition" value="2" {% if(listing.position.position == 2) %} checked {% endif %}>
                                        <label class="control-label" for="trong_hem"> Trong hẻm</label>
                                    </label>
                                </div>
                                {% if(listing.position.position == 2) %}
                                    {% set display = '' %}
                                {% else %}
                                    {% set display = 'style="display: none;"' %}
                                {% endif %}
                                <div class="col-sm-6" id="alleyPart" {{ display }}>
                                    <input id="alley" name="alley" type="text" class="form-control" placeholder="m" data-bv-notempty-message="Mô tả vị trí nhà" value="{{ listing.position.alleyWidth }}">
                                </div>
                                <div class="col-sm-12 col-acreage">
                                    <div class="row">
                                        <div class="col-md-3 col-sm-4">
                                            <div class="form-group">
                                                <label class="col-sm-12 control-label">
                                                    <span class="text">Diện tích sử dụng (m²) <strong class="color-red">*</strong></span>
                                                </label>
                                                <div class="col-sm-12">
                                                    <input id="floorSize" name="floorSize" type="text" class="form-control" placeholder="Diện tích sử dụng" value="{{ listing.floorSize }}" />
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-3 col-sm-4">
                                            <div class="form-group">
                                                <label class="col-sm-12 control-label">
                                                    <b>Diện tích đất <strong class="color-red">*</strong></b>
                                                </label>
                                                <div class="col-sm-12">
                                                    <input id="lotSize" name="lotSize" type="text" class="form-control" placeholder="Diện tích đất" value="{{ listing.lotSize }}" />
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-3 col-sm-4">
                                            <div class="form-group">
                                                <label class="col-sm-12 control-label"><b>Chiều dài (m) <strong class="color-red">*</strong></b></label>
                                                <div class="col-sm-12">
                                                    <input id="sizeLength" name="sizeLength" type="text" class="form-control" placeholder="Chiều dài" value="{{ listing.sizeLength }}" />
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-3 col-sm-4">
                                            <div class="form-group">
                                                <label class="col-sm-12 control-label"><b>Chiều rộng (m) <strong class="color-red">*</strong></b></label>
                                                <div class="col-sm-12">
                                                    <input id="sizeWidth" name="sizeWidth" type="text" class="form-control" placeholder="Chiều rộng" value="{{ listing.sizeWidth }}" />
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-sm-12 col-acreage">
                                    <div class="row">
                                        <div class="col-md-3 col-sm-4">
                                            <div class="form-group">
                                                <label class="col-sm-12 control-label"><b>Phòng ngủ <strong class="color-red">*</strong></b></label>
                                                <div class="col-sm-12">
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
                                        </div>
                                        <div class="col-md-3 col-sm-4">
                                            <div class="form-group">
                                                <label class="col-sm-12 control-label"><b>Phòng tắm/WC <strong class="color-red">*</strong></b></label>
                                                <div class="col-sm-12">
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
                                        </div>
                                        <div class="col-md-3 col-sm-4">
                                            <div class="form-group">
                                                <label class="col-sm-12 control-label">
                                                    <span class="text">Hướng nhà</span>
                                                </label>
                                                <div class="col-sm-12">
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
                                        </div>
                                        <div class="col-md-3 col-sm-4">
                                            <div class="form-group">
                                                <label class="col-sm-12 control-label">
                                                    <b>Số tầng</b>
                                                </label>
                                                <div class="col-sm-12">
                                                    <input name="numberFloor" id="numberFloor" type="text" class="form-control" placeholder="Số tầng" value="{{ listing.numberFloor }}" />
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-sm-12">
                                    <div class="row">
                                        <div class="col-md-3 col-sm-4">
                                            <div class="form-group">
                                                <label class="col-sm-12 control-label"><b>Giấy chủ quyền <strong class="color-red">*</strong></b></label>
                                                <div class="col-sm-12 useRightType-fav">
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
                                        <div class="col-md-3 col-sm-4">
                                            <div class="form-group">
                                                <label class="col-sm-12 control-label"><b>Ngày dọn vào</b></label>
                                                <div class="col-sm-12 moveInDate-fav">
                                                    <select name="moveInDate" id="moveInDate" data-size="5" class="selectpicker form-control">
                                                        <option value="0">- Chọn ngày dọn vào -</option>
                                                        <option {% if(listing.rlMoveInDate.moveInNow) %} selected {% endif %} value="1">Dọn vào ngay</option>
                                                        <option {% if(listing.rlMoveInDate.afterSigningContract) %} selected {% endif %} value="2">Dọn vào ngay khi ký hợp đồng</option>
                                                        <option {% if(listing.rlMoveInDate.moveInDate) %} selected {% endif %} value="3">Dọn vào ngày [x]</option>
                                                    </select>
                                                </div>
                                            </div>
                                        </div>
                                        {% if(listing.rlMoveInDate.moveInDate) %}
                                            {% set displayDateMove = '' %}
                                        {% else %}
                                            {% set displayDateMove = 'style="display: none;"' %}
                                        {% endif %}
                                        <div class="col-md-3 col-sm-4 dateMoved" {{ displayDateMove }}>
                                            <div class="form-group">
                                                <label class="col-sm-12 control-label"><b>Chọn ngày dọn vào</b></label>
                                                <div class="col-sm-12">
                                                    <input type="text" id="dateMoved" name="dateMoved" class="form-control" placeholder="- Chọn ngày -" value="{{ date('d/m/Y', listing.rlMoveInDate.moveInDate/1000) }}">
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-sm-12 col-price">
                                    <div class="row">
                                        <div class="col-md-6 col-sm-12">
                                            <div class="row">
                                                <div class="col-sm-12">
                                                    <div class="form-group">
                                                        <div class="col-sm-12">
                                                            <div class="row">
                                                                <label class="col-sm-2 control-label">
                                                                    <span class="text">Giá <strong class="color-red">*</strong></span>
                                                                </label>
                                                                <div class="col-sm-9 block-radio-title">
                                                                    <div class="row">
                                                                        <span class="col-md-2 col-sm-1 control-label">VAT:</span>
                                                                        <div class="col-lg-3 col-md-3 col-sm-3">
                                                                            <div class="bl-radio">
                                                                                <input type="radio" name="isVAT" id="include_vat" value="1" class="isVAT" {% if(listing.isVAT) %} checked {% endif %}>
                                                                                <label for="include_vat">
                                                                                    Có
                                                                                </label>
                                                                            </div>
                                                                        </div>
                                                                        <div class="col-lg-5 col-md-5 col-sm-4">
                                                                            <div class="bl-radio">
                                                                                <input type="radio" name="isVAT" id="not_include_vat" value="0" class="isVAT" {% if(listing.isVAT == 0 or listing.isVAT == '') %} checked {% endif %}>
                                                                                <label for="not_include_vat">
                                                                                    Không
                                                                                </label>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="col-md-6 col-sm-4">
                                                            <input id="price" type="text" name="price" class="form-control" placeholder="Giá" value="{{ listing.price }}" />
                                                        </div>
                                                        <div class="col-sm-6 col-rate">
                                                            <div class="row">
                                                                <div class="col-md-6 col-sm-5">
                                                                    <select class="form-control" id="currency" name="currency">
                                                                        <option value="VND">VND</option>
                                                                    </select>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-3 col-sm-4">
                                            <div class="form-group">
                                                <label class="col-sm-12 control-label"><b>Giá thương lượng thấp nhất</b></label>
                                                <div class="col-sm-12">
                                                    <input id="minPrice" type="text" class="form-control minPrice" placeholder="Giá thương lượng thấp nhất" value="{{ listing.minPrice }}" />
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-sm-12 col-rose">
                                    <div class="row">
                                        <div class="col-sm-12">
                                            <div class="form-group">
                                                <div class="col-sm-12">
                                                    <div class="row">
                                                        <label class="col-lg-2 col-md-3 col-sm-4 control-label">
                                                            <span class="text">Thông tin hoa hồng <strong class="color-red">*</strong></span>
                                                        </label>
                                                        <div class="col-lg-9 col-md-9 col-sm-8 block-radio-title">
                                                            <div class="row">
                                                                <div class="col-md-2 col-sm-3">
                                                                    <div class="bl-radio">
                                                                        <input type="radio" name="commissionType" id="commissionTypePrice" value="0" class="commissionType" {% if(listing.commissionList[0].isPercentage == 0 or listing.commissionList[0].isPercentage == '') %} checked {% endif %}>
                                                                        <label for="commissionTypePrice">
                                                                            Bằng tiền
                                                                        </label>
                                                                    </div>
                                                                </div>
                                                                <div class="col-md-2 col-sm-3">
                                                                    <div class="bl-radio">
                                                                        <input type="radio" name="commissionType" id="commissionTypePercent" value="1" class="commissionType" {% if(listing.commissionList[0].isPercentage == 1) %} checked {% endif %}>
                                                                        <label for="commissionTypePercent">
                                                                            Theo %
                                                                        </label>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-md-3 col-sm-4">
                                                    <input id="commissionText" name="commissionText" data-bv-field="commissionText" type="text" class="form-control" placeholder="% hoặc số tiền" value="{{ listing.commissionList[0].commision }}" />
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            {% elseif (listing.propertyTypeId == 13) %}
                                <div class="col-sm-12 col-position">
                                    <label class="control-label">&nbsp;
                                        <input class="propertyPosition" type="radio" id="mat_tien" name="propertyPosition" value="1" {% if(listing.position.position == 1) %} checked {% endif %}>
                                            <label class="control-label" for="mat_tien"> Mặt tiền</label>
                                        <input class="propertyPosition" type="radio" id="trong_hem" name="propertyPosition" value="2" {% if(listing.position.position == 2) %} checked {% endif %}>
                                            <label class="control-label" for="trong_hem"> Trong hẻm</label>
                                    </label>
                                </div>
                                {% if(listing.position.position == 2) %}
                                    {% set display = '' %}
                                {% else %}
                                    {% set display = 'style="display: none;"' %}
                                {% endif %}
                                <div class="col-sm-6" id="alleyPart" {{ display }}>
                                    <input id="alley" name="alley" type="text" class="form-control" placeholder="m" data-bv-notempty-message="Mô tả vị trí nhà" value="{{ listing.position.alleyWidth }}">
                                </div>
                                <div class="col-sm-12 col-acreage">
                                    <div class="row">
                                        <div class="col-md-3 col-sm-4">
                                            <div class="form-group">
                                                <label class="col-sm-12 control-label">
                                                    <b>Diện tích đất <strong class="color-red">*</strong></b>
                                                </label>
                                                <div class="col-sm-12">
                                                    <input id="lotSize" name="lotSize" type="text" class="form-control" placeholder="Diện tích đất" value="{{ listing.lotSize }}" />
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-3 col-sm-4">
                                            <div class="form-group">
                                                <label class="col-sm-12 control-label"><b>Chiều dài (m) <strong class="color-red">*</strong></b></label>
                                                <div class="col-sm-12">
                                                    <input id="sizeLength" name="sizeLength" type="text" class="form-control" placeholder="Chiều dài" value="{{ listing.sizeLength }}" />
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-3 col-sm-4">
                                            <div class="form-group">
                                                <label class="col-sm-12 control-label"><b>Chiều rộng (m) <strong class="color-red">*</strong></b></label>
                                                <div class="col-sm-12">
                                                    <input id="sizeWidth" name="sizeWidth" type="text" class="form-control" placeholder="Chiều rộng" value="{{ listing.sizeWidth }}" />
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-3 col-sm-4">
                                            <div class="form-group">
                                                <label class="col-sm-12 control-label">
                                                    <span class="text">Hướng nhà</span>
                                                </label>
                                                <div class="col-sm-12">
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
                                        </div>
                                    </div>
                                </div>
                                <div class="col-sm-12">
                                    <div class="row">
                                        <div class="col-md-3 col-sm-4">
                                            <div class="form-group">
                                                <label class="col-sm-12 control-label"><b>Giấy chủ quyền <strong class="color-red">*</strong></b></label>
                                                <div class="col-sm-12 useRightType-fav">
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
                                    </div>
                                </div>
                                <div class="col-sm-12 col-price">
                                    <div class="row">
                                        <div class="col-md-6 col-sm-12">
                                            <div class="row">
                                                <div class="col-sm-12">
                                                    <div class="form-group">
                                                        <div class="col-sm-12">
                                                            <div class="row">
                                                                <label class="col-sm-2 control-label">
                                                                    <span class="text">Giá <strong class="color-red">*</strong></span>
                                                                </label>
                                                                <div class="col-sm-9 block-radio-title">
                                                                    <div class="row">
                                                                        <span class="col-md-2 col-sm-1 control-label">VAT:</span>
                                                                        <div class="col-lg-3 col-md-3 col-sm-3">
                                                                            <div class="bl-radio">
                                                                                <input type="radio" name="isVAT" id="include_vat" value="1" class="isVAT" {% if(listing.isVAT) %} checked {% endif %}>
                                                                                <label for="include_vat">
                                                                                    Có
                                                                                </label>
                                                                            </div>
                                                                        </div>
                                                                        <div class="col-lg-5 col-md-5 col-sm-4">
                                                                            <div class="bl-radio">
                                                                                <input type="radio" name="isVAT" id="not_include_vat" value="0" class="isVAT" {% if(listing.isVAT == 0 or listing.isVAT == '') %} checked {% endif %}>
                                                                                <label for="not_include_vat">
                                                                                    Không
                                                                                </label>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="col-md-6 col-sm-4">
                                                            <input id="price" type="text" name="price" class="form-control" placeholder="Giá" value="{{ listing.price }}" />
                                                        </div>
                                                        <div class="col-sm-6 col-rate">
                                                            <div class="row">
                                                                <div class="col-md-6 col-sm-5">
                                                                    <select class="form-control" id="currency" name="currency">
                                                                <option value="VND">VND</option>
                                                            </select>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-3 col-sm-4">
                                            <div class="form-group">
                                                <label class="col-sm-12 control-label"><b>Giá thương lượng thấp nhất</b></label>
                                                <div class="col-sm-12">
                                                    <input id="minPrice" type="text" class="form-control minPrice" placeholder="Giá thương lượng thấp nhất" value="{{ listing.minPrice }}" />
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-sm-12 col-rose">
                                    <div class="row">
                                        <div class="col-sm-12">
                                            <div class="form-group">
                                                <div class="col-sm-12">
                                                    <div class="row">
                                                        <label class="col-lg-2 col-md-3 col-sm-4 control-label">
                                                            <span class="text">Thông tin hoa hồng <strong class="color-red">*</strong></span>
                                                        </label>
                                                        <div class="col-lg-9 col-md-9 col-sm-8 block-radio-title">
                                                            <div class="row">
                                                                <div class="col-md-2 col-sm-3">
                                                                    <div class="bl-radio">
                                                                        <input type="radio" name="commissionType" id="commissionTypePrice" value="0" class="commissionType" {% if(listing.commissionList[0].isPercentage == 0 or listing.commissionList[0].isPercentage == '') %} checked {% endif %}>
                                                                        <label for="commissionTypePrice">
                                                                            Bằng tiền
                                                                        </label>
                                                                    </div>
                                                                </div>
                                                                <div class="col-md-2 col-sm-3">
                                                                    <div class="bl-radio">
                                                                        <input type="radio" name="commissionType" id="commissionTypePercent" value="1" class="commissionType" {% if(listing.commissionList[0].isPercentage == 1) %} checked {% endif %}>
                                                                        <label for="commissionTypePercent">
                                                                            Theo %
                                                                        </label>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-md-3 col-sm-4">
                                                    <input id="commissionText" name="commissionText" data-bv-field="commissionText" type="text" class="form-control" placeholder="% hoặc số tiền" value="{{ listing.commissionList[0].commision }}" />
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            {% endif %}
                        </div>
                        <div class="col-sm-12 col-description">
                            <div class="form-group">
                                <label class="col-sm-12 control-label">
                                    <span class="text">Mô tả và tiện ích <strong class="color-red">*</strong>:</span>
                                </label>
                                <div class="col-sm-12">
                                    <div class="form-group hidden-feedback-icon">
                                        <div class="col-sm-6">
                                            <textarea name="description" id="description" class="form-control text-description" placeholder="Mô tả và tiện ích" rows="4">{{ listing.description }}</textarea>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-sm-12 col-upload">
                            <div class="form-group">
                                <div class="col-sm-12">
                                    <div class="row">
                                        <div class="col-sm-6">
                                            <div class="form-group">
                                                <label class="col-sm-12 control-label">
                                                    <span class="text">Hình ảnh BĐS</span>
                                                    (tải lên tối thiểu 4 hình, kéo thả hình ảnh hoặc chọn trực <br>tiếp từ máy tính , Dung lượng từ 600kb - >1Mb kích thước tối thiểu đối <br> với ảnh ngang 1714x968, ảnh đứng 968x1714) <strong class="color-red">*</strong>
                                                </label>
                                                <div class="row">
                                                    <div class="col-sm-12 images-listing">
                                                        <div class="ajax-file-upload-container">
                                                            {% for item in listing.photos %}
                                                                <div class="ajax-file-upload-statusbar">
                                                                    <img class="file-upload-preview-listing" src="{{ item.link }}"/>
                                                                    <div class="ajax-file-upload-red" onclick="removeInput(this);" style=""><i class="fa fa-trash-o"></i></div>
                                                                </div>
                                                            {% endfor %}
                                                        </div>
                                                        <div class="pic-upload">
                                                            <div id="updatepic">
                                                                <div class="ajax-upload-dragdrop col-lg-3 col-md-4 col-sm-6" style="vertical-align:top;">
                                                                    <div class="ajax-file-upload image-upload" style="position: relative; overflow: hidden; cursor: default;">
                                                                        <label for="upload-file" class="img-pointer">
                                                                            <img id="image_listing" src="/assets/images/version-4/img-upload.png" class="col-upload-img image_listing" alt="submit"/>
                                                                        </label>
                                                                        <input class="upload-image" type="file" id="upload-file" data-target="#image_listing" name="image_file[]" accept="image/*" multiple="">
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-sm-6">
                                            <div class="form-group">
                                                <label class="col-sm-12 control-label">
                                                    <span class="text">Bản vẽ / Sổ</span>
                                                     (tải lên tối thiểu 4 hình, kéo thả hình ảnh hoặc chọn trực <br>tiếp từ máy tính, Dung lượng từ 600kb - >1Mb kích thước tối thiểu đối với ảnh ngang <br> 1714x968, ảnh đứng 968x1714) <strong class="color-red">*</strong>
                                                </label>
                                                <div class="row">
                                                    <div class="col-sm-12 images-drawing">
                                                        <div class="ajax-file-upload-container-drawing">
                                                            {% for item in listing.photoGcns %}
                                                                <div class="ajax-file-upload-statusbar">
                                                                    <img class="file-upload-preview-drawing" src="{{ item.link }}"/>
                                                                    <div class="ajax-file-upload-red" onclick="removeInput(this);" style=""><i class="fa fa-trash-o"></i></div>
                                                                </div>
                                                            {% endfor %}
                                                        </div>
                                                        <div class="pic-upload">
                                                            <div id="updatepic">
                                                                <div class="ajax-upload-dragdrop col-lg-3 col-md-4 col-sm-6" style="vertical-align:middle;">
                                                                    <div class="ajax-file-upload image-upload" style="position: relative; overflow: hidden; cursor: default;">
                                                                        <label for="upload-file-drawing" class="img-pointer">
                                                                            <img id="image_drawing" src="/assets/images/version-4/img-upload.png" class="col-upload-img image_drawing" alt="submit"/>
                                                                        </label>
                                                                        <input class="upload-image-drawing" type="file" id="upload-file-drawing" data-target="#image_drawing" name="image_file[]" accept="image/*" multiple="">
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        {% if(user['type_user'] == 4) %}
                            {% if(listing.isOwner == 0 or listing.isOwner == '') %}
                                {% set hidden = '' %}
                            {% elseif (listing.isOwner) %}
                                {% set hidden = 'style="display: none"' %}
                            {% endif %}
                            <div class="col-sm-12 col-agent">
                                <div class="form-group">
                                    <label class="col-sm-12 control-label">
                                        <span class="text">Thông tin người môi giới</span>
                                        <input type="checkbox" id="isOwner" class="isOwner" name="isOwner" value="1" {{ listing.isOwner ? 'checked' : '' }}>
                                        <label class="label_active" for="isOwner">Chính chủ</label>
                                    </label>
                                    <div class="col-sm-12">
                                        <div class="row">
                                            <div class="col-sm-4">
                                                <div class="bl-input-new div-fullname margin-error">
                                                    <input name="name_agent" id="name_agent" value="{{ user['name'] }}" readonly="readonly" type="text" class="form-control-new input-infos-dang-tin" placeholder="Họ và tên" />
                                                </div>
                                            </div>
                                            <div class="col-sm-4">
                                                <div class="bl-input-new div-email margin-error">
                                                    <input name="email_agent" id="email_agent" value="{{ user['email'] }}" readonly="readonly" type="text" class="form-control-new input-infos-dang-tin" placeholder="email@example.com" />
                                                </div>
                                            </div>
                                            <div class="col-sm-4">
                                                <div class="bl-input-new div-phone">
                                                    <input name="phone_agent" id="phone_agent" value="{{ user['phone'] }}" readonly="readonly" type="text" class="form-control-new input-infos-dang-tin" placeholder="Số điện thoại"/>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div id="infos-owner" class="col-sm-12 col-host" {{ hidden }}>
                                <div class="form-group">
                                    <label class="col-sm-12 control-label">
                                        <span class="text">Thông tin chủ nhà <strong class="color-red">*</strong></span>
                                    </label>
                                    <div class="col-sm-12 infos-owner">
                                        <div class="row">
                                            <div class="col-sm-4">
                                                <div class="bl-input-new div-fullname margin-error">
                                                    <input name="name" id="name" type="text" value="{{ listing.socialCommunications[0].name }}" class="form-control-new input-infos-dang-tin" placeholder="Họ và tên" />
                                                </div>
                                            </div>
                                            <div class="col-sm-4">
                                                <div class="bl-input-new div-email margin-error">
                                                    <input name="email" id="email" value="{{ listing.socialCommunications[0].email }}" type="text" class="form-control-new input-infos-dang-tin" placeholder="email@example.com" />
                                                </div>
                                            </div>
                                            <div class="col-sm-4">
                                                <div class="bl-input-new div-phone">
                                                    <input name="phone" id="phone" value="{{ listing.socialCommunications[0].phone }}" type="text" class="form-control-new input-infos-dang-tin" placeholder="Số điện thoại"/>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        {% endif %}
                        <div class="col-sm-12 col-need">
                            <div class="form-group form-button">
                                <div class="col-sm-4">
                                    <button id="btnSendAgent" class="btn btn-send">Cập nhật</button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="container-fluid">
                <div class="bl-diy">
                    <form class="form-send-phone-app">
                        <img class="logo-diy" class="lazy" src="/assets/modules/dang-tin/images/logo-dangtin.png" alt="Mua bán nhà đất, mua bán bất động sản vietnamgroove">
                        <div class="content-diy">
                            <h2 class="text-vietnamgroove">Tải Ứng Dụng vietnamgroove<span class="text-diy">Dịch vụ bất động sản</span></h2>
                            <input type="hidden" id="is-owner" value="0"/>
                            <div class="bl-input">
                                <div class="div-input">
                                    <input type="text" class="form-control" id="phone-app" placeholder="Nhập số điện thoại"/>
                                    <button class="btn btn-submit" id="submit-phone-app">Nhận link tải app</button>
                                </div>
                            </div>

                            <div class="bl-input bl-input-captcha" style="display: none;margin-top: 0px;">
                                <div class="div-input">
                                    <div class="g-recaptcha" data-sitekey="6LfsanoUAAAAAM2F7eCS_Iel90HT5KIVElw3nChI" data-callback="verifyCaptchaSendPhoneApp" ></div>
                                </div>
                            </div>

                            <div class="group-app">
                                <a rel="nofollow" target="_blank" href="https://itunes.apple.com/us/app/apple-store/id1437366845?mt=8">
                                    <div class="div-app app-ios"></div>
                                </a>
                                <a rel="nofollow" target="_blank" href="https://play.google.com/store/apps/details?id=vn.vietnamgroove.sam&hl=vi">
                                    <div class="div-app app-android"></div>
                                </a>
                            </div>
                        </div>
                        <div class="img-mobile">
                            <img alt="Tải ứng dụng Bất Động Sản vietnamgroove cho điện thoại thông minh" class="lazy" data-src="/assets/images/version-4/diy-app/app-pictures.png"/>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    {% endif %}
</section>

<div class="modal fade modal-popup popup-map-dangtin" id="popup-map-dangtin" role="dialog">
    <div class="modal-dialog modal-lg" role="document">
        <div class="modal-content content-modal-tuyendung">
            <button type="button" id="close-popup" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="modal-body" style="padding:0px;">
                <div class="your-card" id="your-card">
                    <input id="myaddress" type="text" class="your-address form-control" placeholder="Nhập địa chỉ của bạn"/>
                    <button class="remove-text pull-right"></button>
                </div>
                <input type="hidden" id="long" value=""/>
                <input type="hidden" id="lat" value=""/>
                <input type="hidden" id="address-done-popup" value=""/>
                <div id="map"></div>
                <div class="modal-footer">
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

