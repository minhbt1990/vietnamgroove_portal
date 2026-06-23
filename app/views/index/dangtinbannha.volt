<script>
    var keysGoogleGeo = "{{ keysGoogleGeo }}";
</script>
<script src="https://maps.googleapis.com/maps/api/js?key={{ keysGoogle }}&libraries=places" async defer></script>
<section class="bl-content">
    <div class="dang-tin">
        <div class="bl-banners">
            <div class="text-center slider-home owl-carousel owl-theme">
                <img class="img-banner" src="/assets/modules/dang-tin/images/buy.jpg"/>
                <img class="img-banner lazy-hidden" data-lazy-type="image" data-lazy-src="/assets/modules/dang-tin/images/rent.jpg"/>
            </div>
        </div>
        <!-- start ko đăng nhập : hiển thị dòng cho chọn bạn là owner/agent, nếu click môi giới, show popup -->
        {% if(!user) %}
            <div class="bl-choose-title">
                <button class="btn active">Chủ Nhà</button>
                <button id="is-agent" class="btn">Môi Giới</button>
            </div>
        {% endif %}
        <!-- end no login  -->
        <div class="container-fluid content-dangtin dang-tin-owner-logged">
            {% if(user["type_user"]==4) %}
                <h2 class="title-dangtin">Thông tin BĐS</h2>
            {% else %}
                <h2 class="title-dangtin">Thông tin BĐS</h2>
            {% endif %}
            <div class="form-horizontal bl-info-credibility form-news">
                <div class="row">
                    {% if(user) %}
                        <div class="col-sm-12">
                            <div class="form-group form-group-new">
                                {% if(user["type_user"] == 4) %}
                                    <div class="col-sm-6">
                                        <div class="row">
                                            <div class="col-sm-12">
                                                <div class="row">
                                                    <div class="col-sm-12">
                                                        <div class="row">
                                                            <div class="col-sm-12">
                                                                <div class="row">
                                                                    <label class="col-sm-4 control-label">
                                                                        <span class="text">Thông tin môi giới</span>
                                                                    </label>
                                                                    <div class="col-sm-8 control-labels">
                                                                        <div class="bl-checkbox">
                                                                            <input type="checkbox" id="isOwner" class="isOwner" name="isOwner" value="1">
                                                                            <label class="label_active" for="isOwner">Chính chủ</label>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-12 hidden-feedback-icon">
                                                        <div class="form-group">
                                                            <div class="col-md-8 col-sm-8">
                                                                <input name="name_agent" id="name_agent" class="form-control" type="text" placeholder="Họ tên" value="{{ user['name'] }}" readonly="readonly"/>
                                                            </div>
                                                            <div class="col-md-4 col-sm-4">
                                                                <input name="phone_agent" id="phone_agent" class="form-control" type="text" placeholder="Số điện thoại" value="{{ user['phone'] }}" readonly="readonly"/>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-12 hidden-feedback-icon">
                                                        <div class="form-group">
                                                            <div class="col-md-12 col-sm-12">
                                                                <input name="email_agent" id="email_agent" class="form-control" type="text" placeholder="Email" value="{{ user['email'] }}" readonly="readonly"/>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-sm-6" id="infos-owner">
                                        <div class="row">
                                            <div class="col-sm-12">
                                                <div class="row">
                                                    <div class="col-sm-12">
                                                        <div class="row">
                                                            <div class="col-sm-4">
                                                                <div class="row">
                                                                    <label class="col-sm-12 control-label">
                                                                        <span class="text">Thông tin chủ nhà <strong class="color-red">*</strong></span>
                                                                    </label>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-12 hidden-feedback-icon">
                                                        <div class="form-group">
                                                            <div class="col-md-8 col-sm-8">
                                                                <input name="name" id="name" class="form-control" type="text" placeholder="Họ tên" />
                                                            </div>
                                                            <div class="col-md-4 col-sm-4">
                                                                <input name="phone" id="phone" class="form-control" type="text" placeholder="Số điện thoại" />
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-12 hidden-feedback-icon">
                                                        <div class="form-group">
                                                            <div class="col-md-12 col-sm-12">
                                                                <input name="email" id="email" class="form-control" type="text" placeholder="Email" />
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                {% else %}
                                    <div class="col-sm-6" id="infos-owner">
                                        <div class="row">
                                            <div class="col-sm-12">
                                                <div class="row">
                                                    <div class="col-sm-12">
                                                        <div class="row">
                                                            <div class="col-sm-4">
                                                                <div class="row">
                                                                    <label class="col-sm-12 control-label">
                                                                        <span class="text">Thông tin chủ nhà</span>
                                                                    </label>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-12 hidden-feedback-icon">
                                                        <div class="form-group">
                                                            <div class="col-md-8 col-sm-8">
                                                                <input name="name" id="name" class="form-control-new" type="text" placeholder="Họ tên" value="{{ user['name'] }}" readonly="readonly"/>
                                                            </div>
                                                            <div class="col-md-4 col-sm-4">
                                                                <input name="phone" id="phone" class="form-control-new" type="text" placeholder="Số điện thoại" value="{{ user['phone'] }}" readonly="readonly"/>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-12 hidden-feedback-icon">
                                                        <div class="form-group">
                                                            <div class="col-md-12 col-sm-12">
                                                                <input name="email" id="email" class="form-control-new" type="text" placeholder="Email" value="{{ user['email'] }}" readonly="readonly"/>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                {% endif %}
                            </div>
                        </div>
                    {% endif %}
                    <div class="col-sm-12">
                        <div class="row">
                            <div class="col-sm-6">
                                <div class="form-group">
                                    <div class="col-sm-12">
                                        <div class="row">
                                            <label class="col-sm-12 control-label">
                                                <span class="text">Loại hình giao dịch <strong class="color-red">*</strong></span>
                                            </label>
                                            <div class="col-sm-12">
                                                <div class="row">
                                                    <div class="col-sm-4">
                                                        <div class="bl-radio">
                                                            <input type="radio" name="listingType" id="listingType-1" value="1" class="listingType" checked>
                                                            <label for="listingType-1">
                                                                Bán
                                                            </label>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-4">
                                                        <div class="bl-radio">
                                                            <input type="radio" name="listingType" id="listingType-2" class="listingType" value="2">
                                                            <label for="listingType-2">
                                                                Cho thuê
                                                            </label>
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
                                    <div class="col-sm-12">
                                        <div class="row">
                                            <label class="col-sm-12 control-label">
                                                <span class="text">Loại bất động sản <strong class="color-red">*</strong></span>
                                            </label>
                                            <div class="col-sm-12 propertyType-buy">
                                                <div class="row">
                                                    <div class="col-sm-4">
                                                        <select class="form-control se-property se-property-purchase" name="propCategory">
                                                                <option value="" disabled selected>Danh mục</option>
                                                                {% for cat in propertyTypes[1] %}
                                                                    <option value="{{cat.categoryTypeId}}">{{cat.categoryTypeName}}</option>
                                                                {% endfor %}
                                                        </select>
                                                    </div>
                                                    <div class="col-sm-4">
                                                        <div class="dropdown dropdown-property">
                                                            <button class="btn dropdown-toggle" type="button" id="dropdown-property-purchase" data-toggle="dropdown" aria-haspopup="true" aria-expanded="true" >
                                                                Chọn loại BĐS
                                                            </button>
                                                            <div class="dropdown-menu dropdown-menu-property" aria-labelledby="dropdown-property-purchase">
                                                                {% for cat in propertyTypes[1] %}
                                                                    <ul class="ul-check-radio i-radio prop-category" data-category-id="{{cat.categoryTypeId}}">
                                                                        {% for propType in cat.propertyTypes %}
                                                                            <li class="property-type-radio">
                                                                                <input type="radio" name="propertyPurchase" class="propTypeVal{{propType.propertyTypeId}}" value="{{propType.propertyTypeId}}">
                                                                                <label for="house-1">{{propType.propertyTypeName}}</label>
                                                                            </li>
                                                                        {% endfor %}
                                                                    </ul>
                                                                {% endfor %}
                                                            </div>
                                                            <input type="text" class="" name="_requestPropTypePurchase" value="" style="visibility: hidden;position: absolute;" />
                                                            
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-sm-12 propertyType-rent" style="display: none">
                                                <div class="row">
                                                    <div class="col-sm-4">
                                                       <select class="form-control se-property se-property-rent" name="propCategory">
                                                            <option value="" disabled selected>Danh mục</option>
                                                            {% for cat in propertyTypes[2] %}
                                                                <option value="{{cat.categoryTypeId}}">{{cat.categoryTypeName}}</option>
                                                            {% endfor %}
                                                        </select>
                                                    </div>
                                                    <div class="col-sm-4">
                                                        <div class="dropdown dropdown-property">

                                                            <button class="btn dropdown-toggle" type="button" id="dropdown-property-rent" data-toggle="dropdown" aria-haspopup="true" aria-expanded="true" >
                                                                Chọn loại BĐS
                                                            </button>

                                                            <div class="dropdown-menu dropdown-menu-property-rent" aria-labelledby="dropdown-property-rent">
                                                                {% for cat in propertyTypes[2] %}
                                                                    <ul class="ul-check-radio i-radio prop-category-rent" data-category-id="{{cat.categoryTypeId}}">
                                                                        {% for propType in cat.propertyTypes %}
                                                                            <li class="property-type-radio">
                                                                                <input type="radio" name="propertyRent" class="propTypeVal{{propType.propertyTypeId}}" value="{{propType.propertyTypeId}}">
                                                                                <label for="">{{propType.propertyTypeName}}</label>
                                                                            </li>
                                                                        {% endfor %}
                                                                    </ul>
                                                                {% endfor %}
                                                            </div>
                                                            <input type="text" class="" name="_requestPropTypeRent" value="" style="visibility: hidden;position: absolute;" />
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
                    <div class="col-sm-12">
                        <div class="form-group form-group-new">
                            <div class="col-sm-6">
                                <div class="form-group">
                                    <div class="col-sm-12">
                                        <div class="row">
                                            <div class="col-sm-12">
                                                <div class="row">
                                                    <label class="col-sm-4 control-label">
                                                        <span class="text text-price">Giá đề nghị <strong class="color-red">*</strong></span>
                                                    </label>
                                                </div>
                                            </div>
                                            <div class="col-md-6 col-sm-4 price-fav price-buy">
                                                <input id="price" type="text" name="price" class="form-control" placeholder="Giá đề nghị" value="" onkeyup="onChangeInput(event);" />
                                            </div>
                                            <div class="col-md-6 col-sm-4 price-fav price-rent" style="display: none">
                                                <input id="price_rent" type="text" name="price_rent"  class="form-control" placeholder="Giá thuê" value="" onkeyup="onChangeInput(event);" />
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
                                <div class="form-group col-deposit" style="display: none">
                                    <div class="col-md-6 col-sm-4 price-fav">
                                        <input id="deposit" type="text" name="deposit" class="form-control" placeholder="Giá đặt cọc" value="" onkeyup="onChangeInput(event);" />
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
                            <div class="col-sm-6">
                                <div class="form-group">
                                    <div class="col-sm-12">
                                        <div class="row">
                                            <label class="col-sm-12 control-label">
                                                <span class="text">Địa chỉ BĐS <strong class="color-red">*</strong></span>
                                            </label>
                                            <div class="col-sm-12">
                                                <div class="form-group">
                                                    <div class="col-md-4 col-sm-4">
                                                        <select class="form-control" id="city">
                                                            <option value="1">Hồ Chí Minh</option>
                                                        </select>
                                                    </div>
                                                    <div class="col-md-4 col-sm-4 select-district-fav">
                                                        <select class="form-control" id="district" name="district">
                                                            <option value="">Quận/Huyện</option>
                                                            {% for district in districtspop %}
                                                                <option value="{{district.districtId}}">{{district.districtName}}</option>
                                                            {% endfor %}
                                                        </select>
                                                    </div>
                                                    <div class="col-md-4 col-sm-4 select-ward-fav">
                                                        <select class="form-control" id="ward" name="ward">
                                                            <option value="">Phường/Xã</option>
                                                        </select>
                                                    </div>
                                                </div>
                                                <div class="form-group hidden-feedback-icon">
                                                    <div class="col-sm-4">
                                                        <input name="houseNumber" id="houseNumber" class="form-control" type="text" placeholder="Số nhà" />
                                                    </div>
                                                    <div class="col-sm-8">
                                                        <input name="fullAddress" id="fullAddress" class="form-control" type="text" placeholder="Tên đường" />
                                                    </div>
                                                </div>
                                                <div class="form-group">
                                                    <div class="col-sm-12">
                                                        <a id="map-dangtin" class="popup-map-dangtin">Nhập địa chỉ từ bản đồ</a>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <div class="col-sm-12 col-upload">
                        <div class="form-group form-group-new">
                            <div class="col-sm-12">
                                <div class="row">
                                    <div class="col-sm-6">
                                        <div class="form-group">
                                            <label class="col-sm-12 control-label">
                                                <span class="text">Hình ảnh nhà</span>
                                                (upload tối thiểu 2 hình, kéo thả file hoặc chọn trực tiếp từ máy tính , Dung lượng từ 600kb - >1Mb kích thước tối thiểu đối với ảnh ngang 1714x968, ảnh đứng 968x1714) <strong class="color-red">*</strong>
                                            </label>
                                            <div class="">
                                                <div class="col-sm-12 images-listing">
                                                    <div class="ajax-file-upload-container"></div>
                                                    <div class="pic-upload">
                                                        <div id="updatepic">
                                                            <div class="ajax-upload-dragdrop col-lg-3 col-md-4 col-sm-6" style="vertical-align:top;">
                                                                <div class="ajax-file-upload image-upload" style="position: relative; overflow: hidden; cursor: default;">
                                                                    <label for="upload-file" class="img-pointer">
                                                                        <img id="image_listing" data-lazy-type="image" data-lazy-src="/assets/images/version-4/img-upload.png" class="lazy-hidden col-upload-img image_listing" alt="submit"/>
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
                                            <label class="col-sm-12 control-label text-photoGcn">
                                                <span class="text">Bản vẽ / Sổ </span>
                                                (upload tối thiểu 4 hình, kéo thả file hoặc chọn trực tiếp từ máy tính, Dung lượng từ 600kb -> 1Mb kích thước tối thiểu đối với ảnh ngang 1714x968, ảnh đứng 968x1714) <strong class="color-red">*</strong>
                                            </label>
                                            <div class="">
                                                <div class="col-sm-12 images-drawing">
                                                    <div class="ajax-file-upload-container-drawing"></div>
                                                    <div class="pic-upload">
                                                        <div id="updatepic">
                                                            <div class="ajax-upload-dragdrop col-lg-3 col-md-4 col-sm-6" style="vertical-align:middle;">
                                                                <div class="ajax-file-upload image-upload" style="position: relative; overflow: hidden; cursor: default;">
                                                                    <label for="upload-file-drawing" class="img-pointer">
                                                                        <img id="image_drawing" data-lazy-type="image" data-lazy-src="/assets/images/version-4/img-upload.png" class="lazy-hidden col-upload-img image_drawing" alt="submit"/>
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
                    <div class="col-sm-12">
                        <div class="form-group">
                            <div class="col-sm-6 col-description">
                                <div class="form-group">
                                    <div class="col-sm-12">
                                        <div class="row">
                                            <label class="col-sm-12 control-label">
                                                <span class="text">Mô tả</span>
                                            </label>
                                            <div class="col-sm-12">
                                                <div class="hidden-feedback-icon">
                                                    <textarea name="description" id="description" class="form-control text-description" placeholder="" rows="4"></textarea>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm-6">
                                <div class="form-group">
                                    <div class="col-sm-12">
                                        <div class="row">
                                            <label class="col-sm-12 control-label">
                                                <span class="text">Nhu cầu khác</span>
                                            </label>
                                            <div class="col-sm-12 col-request-type">
                                                <div class="row">
                                                    {% for index,type in types %}
                                                        <div class="col-sm-12">
                                                            <div class="bl-checkbox">
                                                                <input type="checkbox" id="request-type-{{type.propertyTypeId}}" class="request-type" name="request-type" value="{{type.propertyTypeId}}">
                                                                <label for="request-type-{{type.propertyTypeId}}">
                                                                    {{type.name}}
                                                                </label>
                                                            </div>
                                                        </div>
                                                    {% endfor %}
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-sm-12">
                        <div class="row">
                            <div class="remove-icon-bootstrap-validate">
                                <div class="col-sm-12 padding-request">
                                    <div class="form-group">
                                        <div class="col-sm-12">
                                            <div class="bl-checkbox bl-checkbox-special">
                                                <input type="checkbox" id="require-post" class="require-post" checked="checked" name="requirePost" value="1">
                                                <label class="label_active" for="require-post">&nbsp;</label>
                                                <span id="require-post-text"> Tôi đồng ý với <a href="javascript:;" data-toggle="modal" data-target="#popup-require-post"> điều khoản sử dụng</a> và <span id="price-button"><a href="javasript:;" data-toggle="modal" data-target="#popup-require-price-buy">biểu phí giao dịch</a></span> </span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-sm-12">
                        <div class="form-group form-button">
                            <div class="col-sm-6">
                                {% if(user) %}
                                    {% if(user["type_user"] == 4) %}
                                        <button id="btnSendAgent" class="btn btn-send btn-send-agent">Gửi Thông Tin</button>
                                    {% else %}
                                        <button id="btnSendOwner" class="btn btn-send btn-send-owner">Gửi Thông Tin</button>
                                    {% endif %}
                                {% else %}
                                    <button id="btnSendNoLogin" class="btn btn-send btn-send-no-login">Gửi Thông Tin</button>
                                {% endif %}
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
</section>

<!-- popup -->
<div class="modal fade modal-popup" id="popup-register-success" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="modal-body">
                <h4>Đăng Ký Thành Công</h4>
                <p>vietnamgroove đã nhận được thông tin và sẽ liên hệ với bạn trong thời gian sớm nhất</p>
            </div>
        </div>
    </div>
</div>

{% if(!user) %}
    <div class="modal fade modal-popup modal-login" id="popup-info-quickly" role="dialog">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
                <div class="modal-body">
                    <p class="title-popup">Gửi thông tin</p>
                    <div class="tab-content">
                        <div id="stage_infos" class="form-horizontal row tab-pane fade in active">
                            <div class="bl-div div-fullname form-group">
                                <input name="name" id="name" value="" type="text" class="form-control-new input-infos-dang-tin-quick" placeholder="Họ và tên"/>
                            </div>
                            <div class="bl-div div-phone form-group">
                                <input name="phone" id="phone"  value="" type="text" class="form-control-new input-infos-dang-tin-quick" placeholder="Số điện thoại">
                            </div>
                            <div class="bl-div div-email form-group">
                                <input name="email" id="email"  value="" type="text" class="form-control-new input-infos-dang-tin-quick" placeholder="Email" />
                            </div>
                            <div class="div-button form-group">
                                <button id="btnFinishNoLogin" class="btn btn-finish">Hoàn Thành</button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
{% endif %}

<div class="modal fade modal-popup popup-require-post" id="popup-require-post" role="dialog">
    <div class="modal-dialog modal-lg" role="document">
        <div class="modal-content content-modal-tuyendung">
            <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="modal-body">
                <h3 class="title-popup">ĐIỀU KHOẢN VÀ ĐIỀU KIỆN CỦA vietnamgroove</h3>
                <hr/>
                <div style="padding: 15px;">
                <h4>Chào mừng bạn đến với vietnamgroove</h4>
                    <p>Trang web này của vietnamgroove (“Trang Web”) do vietnamgroove Việt Nam (“vietnamgroove”) sở hữu, hoạt động và duy trì. Vui lòng đọc các điều khoản và điều kiện sử dụng này (“Điều Khoản và Điều Kiện”); việc sử dụng Trang Web của vietnamgroove thể hiện việc bạn chấp nhận và đồng ý với các Điều Khoản và Điều Kiện.
                    Cảm ơn bạn đã quan tâm đến các dịch vụ rao bán/ cho thuê Bất động sản và các dịch vụ pháp lý liên quan của chúng tôi (sau đây gọi tắt là “Các Dịch Vụ”).
                    Khi sử dụng Các Dịch Vụ của chúng tôi, bạn đồng ý với các điều khoản này (sau đây gọi tắt là “Các Điều Khoản vietnamgroove”)
                        vietnamgroove có thể thay đổi các Điều Khoản và Điều Kiện mà không cần thông báo trước. Bạn có trách nhiệm tìm hiểu các Điều Khoản và Điều Kiện phiên bản mới nhất trên trang này bất kỳ khi nào sử dụng Trang Web. Trang Web bao gồm các liên kết tới các trang web khác của vietnamgroove, công ty liên kết và các bên thứ ba. Lưu ý rằng việc bạn sử dụng bất kỳ trang web nào trong số này thể hiện việc bạn chấp nhận và đồng ý với các Điều Khoản và Điều Kiện của các trang web tương ứng.</p>
                    <h4>1. ĐỊNH NGHĨA:</h4>
                    <p><b>1.1.</b>	<b>“vietnamgroove”</b> nghĩa là vietnamgroove Việt Nam, và/hoặc bất kỳ công ty liên kết, công ty con, tổ chức liên kết của vietnamgroove Việt Nam và các chi nhánh và văn phòng đại diện của vietnamgroove Việt Nam, và “bất kỳ thành viên nào thuộc vietnamgroove Việt Nam” có nghĩa tương tự.</p>
                    <p><b>1.2.</b>	<b>“Khách hàng”</b> là người sử dụng Các Dịch Vụ của vietnamgroove.</p>
                    <p><b>1.3.</b> 	<b>“Ký gửi BĐS”</b> là hoạt động của Khách hàng khi đưa thông tin cá nhân và thông tin liên quan đến Bất động sản lên Tài khoản Ký gửi BĐS nhằm mục đích đưa Bất động sản tiếp cận tới cá nhân, tổ chức có nhu cầu. Bao gồm nhưng không giới hạn, bắt đầu từ giai đoạn tạo lập Tài khoản Ký gửi BĐS, tải lên các thông tin bằng bản text, hình ảnh hoặc các trường thông tin có sẵn được định dạng theo dạng 	danh sách hoặc lựa chọn.</p>
                    <p><b>1.4.</b>	<b>"Bất động sản"</b> bao gồm:</p>
                <p> - Đất đai;</p>
                <p>- Nhà, công trình xây dựng gắn liền với đất đai;</p>
                <p> - Tài sản khác gắn liền với đất đai, nhà, công trình xây dựng;</p>
                <p> - Tài sản khác theo quy định của pháp luật.</p>
                    <p><b>  1.5.</b>	<b>“Các Dịch Vụ”</b> nghĩa là tất cả các dịch vụ hiện tại hay tương lai được vietnamgroove cung cấp trực tiếp hay gián tiếp thông qua bất kì thiết bị truy nhập hoặc các hệ thống thông tin, liên lạc, giao dịch bao gồm internet hoặc ứng dụng qua điện thoại hoặc các dịch vụ tự động điện tử khác, có nghĩa là, bao gồm nhưng không giới hạn bởi:</p>
                <p><b>(a)</b>	Việc mở, duy trì và đóng các tài khoản đăng ký tại trang Web (https://vietnamgroove.vn) của Khách hàng;</p>
                <p><b>(b)</b>	cấp quyền truy cập Tài khoản Ký gửi BĐS và yêu cầu Các Dịch Vụ cho Khách hàng, xử lý hồ sơ và đánh giá tính khả thi của Bất động sản, xúc tiến các dịch vụ tài chính hoặc các Bất động sản liên quan cho Khách hàng.</p>
                    <p><b> 1.6.</b>	<b>"Giao dịch thành công"</b> là Giao dịch Bất động sản giữa cá nhân, tổ chức mua và chủ sở hữu Bất động sản khi có một trong các trường hợp sau:</p>
            <p><b>(i)  </b>  	Cá nhân, tổ chức mua và chủ sở hữu Bất động sản ký kết hợp đồng hoặc văn bản thỏa thuận về việc thuê hoặc chuyển nhượng Bất động sản; hoặc</p>
            <p><b> (ii)</b>   	Cá nhân, tổ chức mua thanh toán tiền đặt cọc cho chủ sở hữu Bất động sản để thuê;</p>
            <p><b>(iii)  </b>	Cá nhân, tổ chức mua và chủ sở hữu Bất động sản đạt được bất kỳ thỏa thuận, cam kết nào bằng văn bản biểu thị cho việc thuê hoặc chuyển nhượng Bất động sản.</p>
                    <p><b>1.7.</b>	<b>"Phí môi giới"</b> là khoản phí mà Khách hàng phải thanh toán cho vietnamgroove khi Giao dịch thành công. Mức Phí môi giới đã được Khách hàng lựa chọn và trách nhiệm thanh toán Phí môi giới thuộc về thỏa thuận của cá nhân, tổ chức mua và chủ sở hữu Bất động sản.</p>
            <h4>2. ĐIỀU KIỆN HÀNH VI</h4>
                    <p><b> 2.1.</b>	<b>Hành vi bị cấm</b></p>
            <p>Khi sử dụng trang Web và các hoạt động liên quan đến vietnamgroove, bạn đồng ý không:</p>
            <p>• Cam kết hoặc hỗ trợ hành vi phạm tội;</p>
            <p> • Tham gia vào các hành động có thể gây ra bất kỳ bất lợi, tổn thất hay thiệt hại nào cho vietnamgroove hay bất kỳ bên thứ ba nào;</p>
            <p> • Vi phạm các quyền hợp pháp, như bản quyền hay quyền riêng tư hoặc làm mất uy tín của vietnamgroove hoặc bất kỳ bên thứ ba nào;</p>
            <p>   • Tải lên, sử dụng, phân phát hoặc cung cấp theo bất kỳ cách nào chương trình phần mềm hay dữ liệu, chẳng hạn virút máy tính, với ý định làm hại trang Web, máy chủ, máy tính hay bất kỳ tài sản nào khác của vietnamgroove và bất kỳ bên thứ ba nào;</p>
            <p>  • Sử dụng địa chỉ email hoặc/và các thông tin cá nhân của một người khác với ý định gây hiểu lầm cho vietnamgroove hay bất kỳ bên thứ ba nào;</p>
            <p>     • Bất kỳ hoạt động nào mà vietnamgroove cho là không phù hợp</p>
                    <p><b>  2.2.</b>	<b>Trách nhiệm hành vi</b></p>
                    <p>Khi Khách hàng chấp nhận các Điều khoản và Điều kiện này đồng nghĩa các thông tin, hành vi hợp pháp trên Trang Web đều có giá trị ghi nhận như thỏa 	thuận bằng văn bản có sự thống nhất của vietnamgroove và Khách hàng. Bao gồm nhưng không giới hạn, việc đồng ý thanh toán Phí môi giới ngay khi Giao dịch thành công.
                        Khách hàng đồng ý sử dụng Tài khoản Ký gửi BĐS và Các Dịch Vụ theo quy định tại Điều Khoản và Điều Kiện này, theo bất kỳ thỏa thuận hay điều khoản và điều kiện bổ sung nào hoặc các hướng dẫn sử dụng dịch vụ phát hành bởi vietnamgroove và chỉ cho các mục đích hợp pháp. vietnamgroove có toàn quyền kiểm tra việc sử dụng bất hợp pháp hay bất hợp lệ đối với bất kì Tài khoản Ký gửi BĐS và Các Dịch Vụ nào và có thể, mà không cần thông báo, đóng Tài khoản Ký gửi BĐS, đình chỉ hoạt động Tài khoản Ký gửi BĐS hoặc hạn chế, hủy bỏ dịch vụ nhằm đảm bảo việc tuân thủ Điều Khoản và Điều Kiện, thỏa thuận hay điều khoản và điều kiện bổ sung hoặc các hướng dẫn sử dụng dịch vụ đó và bất kì quy định pháp luật có liên quan nào.</p>
                    <p><b>2.3.</b>	<b>Chính sách bảo mật</b></p>
            <p>Bằng cách gửi bất kỳ nhận xét, câu hỏi, thông tin, đề xuất, ý kiến, yêu cầu sử dụng Các dịch vụ, v.v... (“Nhận Xét”) nào tới vietnamgroove, Nhận Xét đó sẽ được xử lý với cách hiểu là bạn đã đồng ý với các điều khoản sau:</p>
            <p>• vietnamgroove sẽ không coi Nhận Xét là thông tin bí mật hoặc độc quyền.</p>
            <p>  • vietnamgroove sẽ không có bất kỳ trách nhiệm nào trong việc xem xét, đánh giá hay thông qua các Nhận Xét.</p>
            <p>    • Ngay cả khi vietnamgroove thông qua bất kỳ nhận xét nào giống hệt hoặc tương tự một phần hoặc toàn bộ Nhận Xét, vietnamgroove cũng không chịu trách nhiệm và trách nhiệm pháp lý cho bất kỳ khoản bồi thường nào.</p>
            <p>       Trong một số trường hợp, Trang Web yêu cầu người dùng phải nhập thông tin cá nhân như tên, địa chỉ, địa chỉ gửi thư và số điện thoại theo mẫu quy định hoặc yêu cầu lựa chọn các thông tin đó.</p>
            <p>       Các thông tin cá nhân có thể được chia sẻ hoặc cung cấp cho các hoạt động liên quan đến Bất động sản và/hoặc Các Dịch Vụ tại vietnamgroove hoặc bất kỳ công ty liên kết nào của vietnamgroove tham gia.</p>
            <p>     vietnamgroove có thể tiết lộ thông tin cá nhân cho các bên thứ ba theo tùy theo yêu cầu sử dụng dịch vụ của Khách hàng, cụ thể:</p>
            <p>     • Các dịch vụ và Bất động sản được cung cấp trên trang Web được bên thứ ba ký hợp đồng phụ hoặc đại diện.</p>
            <p>     • Khi phù hợp cho bất kỳ công ty liên kết của chúng tôi để đáp ứng các yêu cầu dịch vụ của Khách hàng.</p>
            <p>  • Khi được tòa án hoặc luật và quy định yêu cầu.</p>
                    <p> <b>2.4.</b>	<b>Phản hồi</b></p>
                    <p>Nếu dịch vụ của vietnamgroove chưa thỏa mãn yêu cầu của Khách hàng, hoặc Khách hàng cho rằng có sự sai sót, Khách hàng vui lòng thông báo cho vietnamgroove. vietnamgroove sẽ tiến hành kiểm tra và sẽ giải quyết vấn đề, nếu xét thấy cần thiết. Tùy theo từng trường hợp, vietnamgroove cũng sẽ thực hiện các biện pháp phù hợp để ngăn chặn sự việc tương tự lặp lại.
                        Khách Hàng có thể liên lạc với vietnamgroove theo một trong những cách sau để phản hồi hay than phiền:</p>
            <p>Phản hồi hay than phiền trực tiếp với vietnamgroove tại:</p>
            <p><b>Trung tâm Dịch Vụ Khách Hàng:</b> *4663</p>
            <p><b>Email:</b> "mailto:services@vietnamgroove.com"  hoặc</p>
            <p>Nếu Khách hàng cho rằng phản hồi hay than phiền của mình chưa được giải quyết thỏa đáng và muốn đề đạt đến cấp quản lý cao hơn của vietnamgroove để xem xét, vui lòng gửi thư về:</p>
            <p>Bộ phận chuyên trách Phản hồi Khách Hàng</p>
            <p>Công ty TNHH Dịch Vụ vietnamgroove</p>
            <p>Tầng 5, Tòa Nhà Flemington, Số 182, Lê Đại Hành, Phường 15, Quận 11, Thành phố Hồ Chí Minh</p>
            <p>Nếu Khách Hàng vẫn chưa hài lòng với cách giải quyết của vietnamgroove, Khách hàng có quyền yêu cầu Tòa án có thẩm quyền giải quyết theo quy định của pháp luật.</p>
            <p><b> 2.5. </b>	<b>Luật và phạm vi áp dụng quyền hạn pháp lý</b><p>
            <p> Việc sử dụng trang Web và các Điều Khoản và Điều Kiện phải được điều 	chỉnh bởi và được hiểu theo theo Pháp Luật Việt Nam, trừ khi được quy định khác.<p>
            <h4>3. CAM KẾT</h4>
            <p>Khách hàng xác nhận rằng Khách hàng đã đọc, hiểu và đồng ý chịu sự ràng buộc bởi Điều Khoản và Điều Kiện. Khách hàng cũng đồng ý rằng Điều Khoản và Điều Kiện này cùng với các mẫu khác nhằm mở Tài khoản Ký gửi BĐS và các điều khoản và điều kiện khác do vietnamgroove quy định được cung cấp cho Khách hàng liên quan đến Các Dịch Vụ sẽ có hiệu lực, ràng buộc như một hợp đồng giữa Khách hàng và vietnamgroove.</p>
            </div>
            </div>
            </div>
        </div>
    </div>

<div class="modal fade modal-popup popup-require-price" id="popup-require-price-buy" role="dialog">
    <div class="modal-dialog modal-lg" role="document">
        <div class="modal-content content-modal-tuyendung">
            <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="modal-body" style="padding:0px;">
                <h3 class="title-popup text-center">TỈ LỆ PHÍ MÔI GIỚI </h3>
                <table class="table table-bordered">
                    <thead class="header">
                        <tr>
                            <th>Mức giao dịch</th>
                            <th>Mức phí</th>
                        </tr>
                    </thead>
                    <tbody>
                    <tr>
                        <td>Dưới 1 tỷ</td>
                        <td>2%</td>
                    </tr>
                    <tr>
                        <td>Từ 1 tỷ đến dưới 1,5 tỷ</td>
                        <td>15 triệu</td>

                    </tr>
                    <tr>
                        <td>Từ 1,5 tỷ đến dưới 2 tỷ </td>
                        <td>20 triệu</td>
                    </tr>
                    <tr>
                        <td>Từ 2 tỷ trở lên</td>
                        <td>1%</td>
                    </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<div class="modal fade modal-popup popup-require-price" id="popup-require-price-rent" role="dialog">
    <div class="modal-dialog modal-lg" role="document">
        <div class="modal-content content-modal-tuyendung">
            <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="modal-body" style="padding:0px;">
                <h3 class="title-popup text-center">TỈ LỆ PHÍ MÔI GIỚI </h3>
                <table class="table table-bordered">
                    <thead class="header">
                    <tr>
                        <th>Mức giao dịch</th>
                        <th>Mức phí</th>
                    </tr>
                    </thead>
                    <tbody>
                    <tr>
                        <td>˂ 03 tháng </td>
                        <td>Tùy thoản thuận </td>

                    </tr>
                    <tr>
                        <td>03 tháng → 06 tháng </td>
                        <td>1/2 tháng tiền thuê</td>

                    </tr>
                    <tr>
                        <td> 06 tháng → 01 năm </td>
                        <td>01 tháng tiền thuê</td>
                    </tr>
                    <tr>
                        <td>> 01 năm </td>
                        <td>Số năm + 01 tháng tiền thuê</td>
                    </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<div class="modal fade modal-popup popup-map-dangtin" id="popup-map-dangtin" role="dialog">
    <div class="modal-dialog modal-lg" role="document">
        <div class="modal-content content-modal-tuyendung">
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
