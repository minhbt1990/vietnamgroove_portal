<script>
    var keysGoogleGeo = "{{ keysGoogleGeo }}";
</script>
<!--NHU CẦU-->
<section class="bl-content">
    <div class="services-page">
        <div class="bl-banner">
            <h1>Giao dịch Bất Động Sản an toàn với vietnamgroove</h1>
        </div>
        <div class="bl-services">
            <div class="container-fluid">
                <div class="bl-services-info">
                    <h2 class="title-services">Dịch vụ của vietnamgroove</h2>
                    <div class="content-index">
                        <p>vietnamgroove ứng dụng công nghệ hiện đại vào việc xây dựng tính năng "Ký gửi BĐS MIỄN PHÍ" và là công ty đầu tiên tại Việt Nam xây dựng nên "QUY TRÌNH GIAO DỊCH BẤT ĐỘNG SẢN KHÉP KÍN", giúp thương vụ mua bán diễn ra an toàn, đạt hiệu quả cao và giảm thiểu thời gian, chi phí trong giao dịch.</p>
                        <p>Với đội ngũ nhân viên & chuyên gia được đào tạo bài bản kết hợ̣p với sự am hiểu sâu sắc về thị trường bất động sản, vietnamgroove cung cấp các dịch vụ trọn gói trong giao dịch bất động sản (BĐS) để hỗ trợ khách hàng.</p>
                    </div>
                    <div class="panel-group" id="accordion1" role="tablist" aria-multiselectable="true">
                        <div class="panel">
                            <div class="panel-heading" role="tab" id="heading-2">
                                <h4 class="panel-title">
                                    <a class="set-hashtag" role="button" data-toggle="collapse" href="#phap-ly-bat-dong-san" data-parent="#accordion1" aria-expanded="false" aria-controls="collapse-2">
                                        <h3>Pháp lý bất động sản</h3>
                                    </a>
                                </h4>
                            </div>
                            <div id="phap-ly-bat-dong-san" class="panel-collapse collapse tab-pane" role="tabpanel" aria-labelledby="heading-2">
                                <div class="panel-body">
                                    <div class="bl-info">
                                        <p>Trong các giao dịch bất động sản, cả người mua và người bán, người chuyển nhượng và người nhận chuyển nhượng nhà đất đều phải trải qua nhiều thủ tục pháp lý, cần đến nhiều loại giấy tờ quan trọng. Bao gồm các bước: chuẩn bị hồ sơ giấy tờ, soạn hợp đồng mua bán, ký kết và công chứng hợp đồng mua bán/ chuyển nhượng, kê khai thuế và nộp thuế nhà đất, và làm thủ tục sang tên mua bán/ chuyển nhượng bất động sản...v.v..  tại cơ quan chức năng có thẩm quyền.</p>
                                        <p class="p-slogan p-want">Bạn cần vietnamgroove hỗ trợ thực hiện các thủ tục giấy tờ pháp lý bất động sản? Vui lòng chọn dịch vụ cần hỗ trợ:</p>
                                        <div class="bl-radio">
                                            {% for legal in legals %}
                                                <div class="i-radio">
                                                    <input type="radio" id="procedureTypeId{{ legal.typeId }}" name="procedureTypeId" class="procedureTypeId" value="{{ legal.typeId }}">
                                                    <label for="procedureTypeId{{ legal.typeId }}">
                                                        {{ legal.name }}
                                                    </label>
                                                </div>
                                            {% endfor %}
                                        </div>
                                        <p class="p-slogan">Vui lòng cung cấp thông tin chính xác để sử dụng dịch vụ</p>
                                        <div class="form-horizontal form-contact" id="form-proceduce">
                                            <input type="hidden" id="serviceTypeId" name="serviceTypeId" value="5">
                                            <div class="row">
                                                <div class="col-sm-4">
                                                    <div class="form-group">
                                                        <div class="col-sm-12">
                                                            <div class="bl-input-new div-fullname">
                                                                <input type="text" class="form-control-new" name="name" placeholder="Họ tên" />
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-sm-4">
                                                    <div class="form-group">
                                                        <div class="col-sm-12">
                                                            <div class="bl-input-new div-phone">
                                                                <input type="text" class="form-control-new phone" name="phone" placeholder="Số điện thoại" />
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-sm-4">
                                                    <div class="form-group">
                                                        <div class="col-sm-12">
                                                        <div class="bl-input-new div-email">
                                                            <input type="text" class="form-control-new" name="email" placeholder="Email" />
                                                        </div>
                                                    </div>
                                                    </div>
                                                </div>
                                                <div class="col-sm-12">
                                                    <div class="form-group">
                                                        <div class="col-sm-4">
                                                            <button class="btn-register">Đăng Ký Dịch Vụ</button>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="panel">
                            <div class="panel-heading" role="tab" id="heading-1">
                                <h4 class="panel-title">
                                    <a class="set-hashtag" role="button" data-toggle="collapse" href="#dinh-gia-bat-dong-san" aria-expanded="false" data-parent="#accordion1" aria-controls="dinh-gia-bat-dong-san">
                                        <h3>Tư vấn định giá bất động sản</h3>
                                    </a>
                                </h4>
                            </div>
                            <div id="dinh-gia-bat-dong-san" class="panel-collapse collapse tab-pane" role="tabpanel" aria-labelledby="heading-1">
                                <div class="panel-body">
                                    <p>Định giá bất động sản là sự đánh giá hoặc đánh giá lại về giá trị của bất động sản phù hợp với thị trường tại một địa điểm, thời điểm nhất định theo tiêu chuẩn Việt Nam hoặc thông lệ quốc tế. Như vậy, định giá bất động sản là sự ước tính giá trị của quyền sử dụng đất, quyền sở hữu nhà và công trình vật kiến trúc gắn liền với đất bằng hình thức tiền tệ. Người ta thường định giá bất động sản khi có nhu cầu bảo toàn, mua bán, chuyển nhượng, bồi thường, thế chấp, tính thuế, thanh lý bất động sản...</p>
                                    <p class="p-slogan">Bạn muốn biết thông tin về giá trị bất động sản bạn đang sở hữu ?</p>
                                    <p>Hãy cho biết các thông tin chi tiết về bất động sản để vietnamgroove hỗ trợ bạn tốt hơn:</p>
                                    <div class="form-horizontal form-new-services" id="formDinhGia" novalidate>
                                        <input type="hidden" id="serviceTypeId" name="serviceTypeId" value="1">
                                        <div class="bl-info-form bl-info-1">
                                            <p class="p-slogan">1. Địa chỉ Bất động sản</p>
                                            <div class="row">
                                                <div class="col-sm-4">
                                                    <div class="form-group">
                                                        <label class="col-sm-12 col-xs-12 control-label">Thành phố:</label>
                                                        <div class="col-sm-12 col-xs-12">
                                                            <select class="form-control" name="cityId" disabled>
                                                                {% for city in cities %}
                                                                    <option value="{{city.cityId}}" >{{city.cityName}}</option>
                                                                {% endfor %}
                                                            </select>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-sm-4">
                                                    <div class="form-group">
                                                        <label class="col-sm-12 col-xs-12 control-label">Quận<span class="required color-red">*</span>:</label>
                                                        <div class="col-sm-12 col-xs-12">
                                                            <select class="form-control" name="districtId" id="district">
                                                                <option value="">Chọn quận</option>
                                                                {% for district in districts %}
                                                                    <option value="{{district.districtId}}" >{{district.districtName}}</option>
                                                                {% endfor %}
                                                            </select>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-sm-4">
                                                    <div class="form-group">
                                                        <label class="col-sm-12 col-xs-12 control-label">Phường<span class="required color-red">*</span>:</label>
                                                        <div class="col-sm-12 col-xs-12">
                                                            <select class="form-control" name="wardId" id="wardId">
                                                                <option value=""></option>
                                                                {% for ward in wards %}
                                                                    <option value="{{ward.wardId}}" >{{ward.wardName}}</option>
                                                                {% endfor %}
                                                            </select>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-sm-8">
                                                    <div class="form-group">
                                                        <div class="col-sm-12 col-xs-12">
                                                            <input type="text" class="form-control-new" name="address" id="address" placeholder="Địa chỉ*">
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-sm-4">
                                                    <label class="col-sm-12 col-xs-12 control-label"></label>
                                                    <div class="col-sm-12 col-xs-12">
                                                        <a id="map-dangtin" class="popup-map-dangtin">Nhập địa chỉ từ bản đồ</a>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="bl-info-form bl-info-2">
                                            <p class="p-slogan">2. Loại hình & vị trí Bất động sản</p>
                                            <div class="form-info">
                                                <div class="row">
                                                    <div class="col-sm-4">
                                                        <div class="form-group">
                                                            <label class="col-sm-12 col-xs-12 control-label">Loại BĐS:</label>
                                                            <div class="col-sm-12 col-xs-12">
                                                                
                                                                <!-- <select class="form-control" name="propertyTypeId" id="propertyTypeId">
                                                                    {% for idx, type in getPropertyTypes if idx > 0 %}
                                                                        <option value="{{ type.propertyTypeId }}">{{ type.propertyTypeName }}</option>
                                                                    {% endfor %}
                                                                </select> -->

                                                                <div class="dropdown dropdown-property">
                                                                    <button class="btn dropdown-toggle" type="button" id="dropdown-property" data-toggle="dropdown" aria-haspopup="true" aria-expanded="true" >
                                                                        Chọn loại BĐS
                                                                    </button>
                                                                    <div class="dropdown-menu dropdown-menu-property" aria-labelledby="dropdown-property">
                                                                        <div class="panel-group" id="" role="tablist" aria-multiselectable="true">
                                                                            {% for cat in propertyTypes[1] %}
                                                                                <div class="panel panel-default">
                                                                                    <div class="panel-heading" role="tab" id="heading{{cat.categoryTypeId}}">
                                                                                        <h4 class="panel-title">
                                                                                            <a role="button" data-toggle="collapse" class="propTypeHead" data-parent="" href="#collapse{{cat.categoryTypeId}}" aria-expanded="false" aria-controls="collapse{{cat.categoryTypeId}}" class="collapsed">{{cat.categoryTypeName}}</a>
                                                                                        </h4>
                                                                                    </div>
                                                                                    <div id="collapse{{cat.categoryTypeId}}" class="panel-collapse collapse" role="tabpanel" aria-labelledby="heading{{cat.categoryTypeId}}">
                                                                                        <div class="panel-body">
                                                                                            <ul class="ul-check-radio i-radio">
                                                                                                {%for propType in cat.propertyTypes%}
                                                                                                    <li class="property-type-radio">
                                                                                                        <input type="radio" name="propertyTypeId" value="{{propType.propertyTypeId}}" class="propTypeVal{{propType.propertyTypeId}}">
                                                                                                        <label for="" class="">{{propType.propertyTypeName}}</label>
                                                                                                    </li>
                                                                                                {%endfor%}
                                                                                            </ul>
                                                                                        </div>
                                                                                    </div>
                                                                                </div>
                                                                            {% endfor %}
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>

                                                        </div>
                                                    </div>
                                                    <div class="col-sm-4">
                                                        <div class="form-group">
                                                            <label class="col-sm-12 col-xs-12 control-label">Vị trí BĐS:</label>
                                                            <div class="col-sm-12 col-xs-12">
                                                                <select class="form-control" name="positionId" id="propertyPosition">
                                                                    <option value="1">Mặt tiền</option>
                                                                    <option value="2">Trong hẻm cấp 1</option>
                                                                    <option value="3">Trong hẻm cấp 2</option>
                                                                </select>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="bl-info-form bl-info-3">
                                            <p class="p-slogan">3. Diện tích đất</p>
                                            <div class="form-info">
                                                <div class="form-group hidden">
                                                    <label class="col-sm-12 col-xs-12 control-label">Địa chỉ thửa đất:</label>
                                                    <div class="col-sm-12 col-xs-12">
                                                        <input type="text" class="form-control" name="addressPlace" id="" placeholder="">
                                                    </div>
                                                </div>

                                                <div class="row">
                                                    <div class="col-sm-4">
                                                        <div class="form-group">
                                                            <label class="col-sm-12 col-xs-12 control-label">Dài<span class="required color-red">*</span>:</label>
                                                            <div class="col-sm-12 col-xs-12 div-m">
                                                                <input type="text" class="form-control" name="length" id="sizeLength" placeholder=""  onchange="">
                                                                <span>m</span>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-4">
                                                        <div class="form-group">
                                                            <label class="col-sm-12 col-xs-12 control-label">Rộng<span class="required color-red">*</span>:</label>
                                                            <div class="col-sm-12 col-xs-12 div-m">
                                                                <input type="text" class="form-control" name="width" id="sizeWidth" placeholder="" onchange="">
                                                                <span>m</span>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-4">
                                                        <div class="form-group">
                                                            <label class="col-sm-12 col-xs-12 control-label">Diện tích<span class="required color-red">*</span>:</label>
                                                            <div class="col-sm-12 col-xs-12 div-m">
                                                                <input type="text" class="form-control" name="lotSize" id="lotSize" placeholder=""  onchange="">
                                                                <span>m<sup>2</sup></span>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="bl-info-form bl-info-4">
                                            <p class="p-slogan">4. Thông tin chung về Bất động sản</p>
                                            <div class="form-info">
                                                <div class="row">
                                                    <div class="col-sm-4">
                                                        <div class="form-group">
                                                            <label class="col-sm-12 col-xs-12 control-label">Diện tích sử dụng<span class="required color-red">*</span>:</label>
                                                            <div class="col-sm-12 col-xs-12 div-m">
                                                                <input type="text" class="form-control" name="buildingArea" id="buildingArea" placeholder="">
                                                                <span>m<sup>2</sup></span>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-4">
                                                        <div class="form-group">
                                                            <label class="col-sm-12 col-xs-12 control-label ">Diện tích sàn xây dựng<span class="required color-red">*</span>:</label>
                                                            <div class="col-sm-12 col-xs-12 div-m">
                                                                <input type="text" class="form-control" name="floorSize" id="floorSize" placeholder="">
                                                                <span>m<sup>2</sup></span>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-4">
                                                        <div class="form-group">
                                                            <label class="col-sm-12 col-xs-12 control-label">Thời hạn sử dụng<span class="required color-red">*</span>:</label>
                                                            <div class="col-sm-12 col-xs-12 div-m">
                                                                <input type="text" class="form-control" name="duration" id="duration" placeholder="">
                                                                <span>năm</span>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="row">
                                                    <div class="col-sm-4">
                                                        <div class="form-group">
                                                            <label class="col-sm-12 col-xs-12 control-label">Năm xây dựng<span class="required color-red">*</span>:</label>
                                                            <div class="col-sm-12 col-xs-12">
                                                                <input type="text" class="form-control" name="yearBuilt" id="yearBuilt" placeholder="">
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-4">
                                                        <div class="form-group">
                                                            <label class="col-sm-12 col-xs-12 control-label">Hướng<span class="required color-red">*</span>:</label>
                                                            <div class="col-sm-12 col-xs-12">
                                                                <select id="directionId" name="directionId" class="form-control" data-size="5">
                                                                    <option value="" data="all">Chọn hướng</option>
                                                                    <option value="1">Đông</option>
                                                                    <option value="2">Tây</option>
                                                                    <option value="3">Nam</option>
                                                                    <option value="4">Bắc</option>
                                                                    <option value="5">Đông Bắc </option>
                                                                    <option value="6">Tây Bắc</option>
                                                                    <option value="7">Đông Nam</option>
                                                                    <option value="8">Tây Nam</option>
                                                                </select>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-4">
                                                        <div class="form-group">
                                                            <label class="col-sm-12 col-xs-12 control-label">Số tầng<span class="required color-red">*</span>:</label>
                                                            <div class="col-sm-12 col-xs-12">
                                                                <input type="text" class="form-control" name="numberOfFloor" id="numberOfFloor" placeholder="">
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="row hem" style ="display: none">
                                                    <div class="col-sm-4">
                                                        <div class="form-group">
                                                            <label class="col-sm-12 col-xs-12 control-label">Hẻm trước nhà:</label>
                                                            <div class="col-sm-12 col-xs-12 div-m">
                                                                <input type="text" class="form-control" name="frontAlley" id="frontAlley" placeholder="">
                                                                <span>m</span>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-4">
                                                        <div class="form-group">
                                                            <label class="col-sm-12 col-xs-12 control-label">Hẻm liền kề:</label>
                                                            <div class="col-sm-12 col-xs-12 div-m">
                                                                <input type="text" class="form-control" name="sideAlley" id="sideAlley" placeholder="">
                                                                <span>m</span>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>

                                                <div class="row">
                                                    <div class="col-sm-4">
                                                        <div class="form-group">
                                                            <label class="col-sm-12 col-xs-12 control-label">Số phòng ngủ<span class="required color-red">*</span>:</label>
                                                            <div class="col-sm-12 col-xs-12">
                                                                <input type="text" class="form-control" name="bedRooms" id="bedRooms" placeholder="">
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-4">
                                                        <div class="form-group">
                                                            <label class="col-sm-12 col-xs-12 control-label">Số nhà vệ sinh<span class="required color-red">*</span>:</label>
                                                            <div class="col-sm-12 col-xs-12">
                                                                <input type="text" class="form-control" name="bathRooms" id="bathRooms" placeholder="">
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-4">
                                                        <div class="form-group">
                                                            <label class="col-sm-12 col-xs-12 control-label">Loại giấy chứng nhận<span class="required color-red">*</span>:</label>
                                                            <div class="col-sm-12 col-xs-12">
                                                                <input type="text" class="form-control" name="certificate" id="certificate" placeholder="">
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="row">
                                                    <div class="col-sm-4">
                                                        <div class="form-group">
                                                            <label class="col-sm-12 col-xs-12 control-label">Năm cấp sổ<span class="required color-red">*</span>:</label>
                                                            <div class="col-sm-12 col-xs-12">
                                                                <input type="text" class="form-control" name="yearCertificate" id="yearCertificate" placeholder="">
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="row">
                                                    <div class="col-sm-12 col-upload">
                                                        <div class="form-group">
                                                            <label class="col-sm-12 control-label">
                                                                <span class="text">Bản vẽ / Sổ</span>
                                                                 (tải lên tối thiểu 4 hình, kéo thả hình ảnh hoặc chọn trực <br>tiếp từ máy tính, Dung lượng từ 600kb - >1Mb kích thước tối thiểu đối với ảnh ngang 1714x968, ảnh đứng 968x1714)
                                                            </label>
                                                            <div class="row">
                                                                <div class="col-sm-12 images-drawing">
                                                                    <div class="ajax-file-upload-container-drawing"></div>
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
                                                <div class="form-group" style="display:none;">
                                                    <label class="col-sm-2 control-label">&nbsp;</label>
                                                    <div class="col-sm-10">
                                                        <button class="btn-continue" id="btn-continue-expand">Đăng ký dịch vụ</button>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="bl-info-form bl-info-5">
                                            <p class="p-slogan">5. Thông tin liên hệ của bạn</p>
                                            <div class="form-info">
                                                <div class="row">
                                                    <div class="col-sm-4">
                                                        <div class="form-group">
                                                            <div class="col-sm-12">
                                                                <div class="bl-input-new div-fullname">
                                                                    <input type="text" class="form-control-new" name="name" value="" placeholder="Họ tên*">
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-4">
                                                        <div class="form-group">
                                                            <div class="col-sm-12">
                                                                <div class="bl-input-new div-phone">
                                                                    <input type="text" class="form-control-new phone" name="phone" value="" placeholder="Điện thoại*">
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-4">
                                                        <div class="form-group">
                                                            <div class="col-sm-12">
                                                                <div class="bl-input-new div-email">
                                                                    <input type="email" class="form-control-new" name="email" value="" placeholder="Email">
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-12">
                                                        <div class="form-group">
                                                            <div class="col-sm-4">
                                                                <button class="btn-continue" id="btn-continue-send"> Đăng Ký Dịch Vụ </button>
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
                        <div class="panel">
                            <div class="panel-heading" role="tab" id="heading-2">
                                <h4 class="panel-title">
                                    <a class="collapsed set-hashtag" role="button" data-toggle="collapse" href="#thong-tin-quy-hoach" aria-expanded="false" data-parent="#accordion1" aria-controls="collapse-2">
                                        <h3>Thông tin quy hoạch</h3>
                                    </a>
                                </h4>
                            </div>
                            <div id="thong-tin-quy-hoach" class="panel-collapse collapse tab-pane" role="tabpanel" aria-labelledby="heading-2">
                                <div class="panel-body">
                                    <div class="bl-info">
                                        <p>
                                            Thông tin quy hoạch và chứng chỉ quy hoạch là một trong những dữ liệu cần thiết để thực hiện các giao dịch mua bán bất động sản và hoạt động sửa chữa, xây mới nhà cửa. Chứng chỉ quy hoạch giúp khách mua biết được chính xác phần đất được công nhận trong giao dịch mua bán nhà. Chủ nhà phải liên hệ Phòng quản lý đô thị trực thuộc UBND các quận huyện để có được những thông tin này.<br><br>
                                            vietnamgroove cung cấp dịch vụ thông tin quy hoạch và chứng chỉ quy hoạch nhằm giảm thiểu thời gian đi lại của khách hàng. Để tìm hiểu kỹ về dịch vụ này, vui lòng liên hệ vietnamgroove qua Hotline *4663.
                                        </p>
                                        <a href="/quy-hoach" target="_blank" class="improve-pricing">Tra cứu thông tin quy hoạch & giá sơ bộ</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="panel">
                            <div class="panel-heading" role="tab" id="heading-2">
                                <h4 class="panel-title">
                                    <a class="collapsed set-hashtag" role="button" data-toggle="collapse" href="#thu-tuc-va-ho-so-vay-mua-nha" aria-expanded="false" data-parent="#accordion1" aria-controls="collapse-2">
                                        <h3>Thủ tục và hồ sơ vay mua nhà</h3>
                                    </a>
                                </h4>
                            </div>
                            <div id="thu-tuc-va-ho-so-vay-mua-nha" class="panel-collapse collapse tab-pane" role="tabpanel" aria-labelledby="heading-2">
                                <div class="panel-body">
                                    <div class="bl-info">
                                        <p>Bạn đã tìm được căn nhà ưng ý nhưng chưa đủ tài chính để thực hiện giao dịch ? <br> Liên hệ ngay với vietnamgroove để được hỗ trợ thủ tục vay mua nhà. Chuyên gia Pháp lý, tài chính vietnamgroove sẽ giúp bạn có những phân tích đánh giá các gói vay mua nhà từ nhiều ngân hàng để cho bạn những lựa chọn phù hợp nhất với nhu cầu.</p>
                                        <p class="p-slogan">Vui lòng cung cấp thông tin chính xác để sử dụng dịch vụ</p>
                                        <div class="form-horizontal form-contact" id="form-proceduce">
                                            <input type="hidden" id="serviceTypeId" name="serviceTypeId" value="3">
                                            <div class="row">
                                                <div class="col-sm-4">
                                                    <div class="form-group">
                                                        <div class="col-sm-12">
                                                            <div class="bl-input-new div-fullname">
                                                                <input type="text" class="form-control-new" name="name" placeholder="Họ tên*" />
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-sm-4">
                                                    <div class="form-group">
                                                        <div class="col-sm-12">
                                                            <div class="bl-input-new div-phone">
                                                                <input type="text" class="form-control-new phone" name="phone" placeholder="Số điện thoại*" />
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-sm-4">
                                                    <div class="form-group">
                                                        <div class="col-sm-12">
                                                            <div class="bl-input-new div-email">
                                                                <input type="text" class="form-control-new" name="email" placeholder="Email" />
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-sm-12">
                                                    <div class="form-group">
                                                        <div class="col-sm-4">
                                                            <button class="btn-register">Đăng Ký Dịch Vụ</button>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="panel">
                            <div class="panel-heading" role="tab" id="heading-2">
                                <h4 class="panel-title">
                                    <a class="collapsed set-hashtag" role="button" data-toggle="collapse" href="#dam-bao-thanh-toan-ngan-hang" aria-expanded="false" data-parent="#accordion1" aria-controls="collapse-2">
                                        <h3>Đảm bảo thanh toán qua ngân hàng</h3>
                                    </a>
                                </h4>
                            </div>
                            <div id="dam-bao-thanh-toan-ngan-hang" class="panel-collapse collapse tab-pane" role="tabpanel" aria-labelledby="heading-2">
                                <div class="panel-body">
                                    <div class="bl-info">
                                        <p>Để đảm bảo khoản tiền đặt cọc và khoản thanh toán mua bán nhà được an toàn và minh bạch, vietnamgroove hỗ trợ khách hàng dịch vụ thanh toán đảm bảo qua ngân hàng Vietcombank hoàn toàn miễn phí.</p>
                                        <p>Hiện nay các ngân hàng đang thu phí khoản bảo vệ giao dịch này là 0.2%, ví dụ căn nhà giá 3 tỷ đồng thì phí sẽ là 6.000.000&nbsp;VNĐ, nhưng hiện nay vietnamgroove đang hỗ trợ miễn phí cho khách hàng.</p>
                                        <p class="p-slogan p-slogan-text">Sử dụng Dịch vụ đảm bảo thanh toán của vietnamgroove bạn được:</p>
                                        <ul class="ul-bank">
                                            <li>Đảm bảo quyền lợi mua bán, giao dịch an toàn: không ai lo sợ mất tiền, hay chậm trễ thanh toán,....</li>
                                            <li>Tài khoản đảm bảo thanh toán của người mua được quản lý bởi vietnamgroove và ngân hàng</li>
                                            <li>Hồ sơ nhà đất liên quan đến điều kiện thanh toán giữa bên bán – bên mua được kiểm soát chặt chẽ trong quá trình thanh toán. Vì vậy, nếu bất động sản bị vướng pháp lý chắc chắn sẽ được thông báo cho bên mua.</li>
                                        </ul>
                                        <p class="p-slogan">Vui lòng cung cấp thông tin chính xác để sử dụng dịch vụ</p>
                                        <div class="form-horizontal form-contact" id="form-proceduce">
                                            <input type="hidden" id="serviceTypeId" name="serviceTypeId" value="4">
                                            <div class="row">
                                                <div class="col-sm-4">
                                                    <div class="form-group">
                                                        <div class="col-sm-12">
                                                            <div class="bl-input-new div-fullname">
                                                                <input type="text" class="form-control-new" name="name" placeholder="Họ và tên*" />
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-sm-4">
                                                    <div class="form-group">
                                                        <div class="col-sm-12">
                                                            <div class="bl-input-new div-phone">
                                                                <input type="text" class="form-control-new phone" name="phone" placeholder="Số điện thoại*" />
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-sm-4">
                                                    <div class="form-group">
                                                        <div class="col-sm-12">
                                                            <div class="bl-input-new div-email">
                                                                <input type="text" class="form-control-new" name="email" placeholder="Email" />
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-sm-12">
                                                    <div class="form-group">
                                                        <div class="col-sm-4">
                                                            <button class="btn-register">Đăng ký dịch vụ</button>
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
                <div class="bl-you-know">
                    <div class="title">Bạn cần biết</div>
                    <div class="row">
                        <div class="col-sm-3">
                            <a href="https://vietnamgroove.vn/tin-tuc/nam-2017-khach-hang-mua-nha-dat-nhu-the-nao/">
                                <img src="/assets/modules/dich-vu/images/img-4.jpg" />
                                <p>Năm 2017 khách hàng mua nhà đất như thế nào?</p>
                            </a>
                        </div>
                        <div class="col-sm-3">
                            <a href="https://vietnamgroove.vn/tin-tuc/12-loai-giay-can-xac-thuc-phap-ly-truoc-khi-quyet-dinh-mua-nha-dat/">
                                <img src="/assets/modules/dich-vu/images/img-2.jpg" />
                                <p>12 loại giấy tờ cần xác thực pháp lý trước khi quyết định mua nhà đất</p>
                            </a>
                        </div>
                        <div class="col-sm-3">
                            <a href="https://vietnamgroove.vn/tin-tuc/4-buoc-mua-nha-toan-cung-vietnamgroove/">
                                <img src="/assets/modules/dich-vu/images/img-1.jpg" />
                                <p>4 bước mua nhà cùng vietnamgroove</p>
                            </a>
                        </div>
                        <div class="col-sm-3">
                            <a href="https://vietnamgroove.vn/tin-tuc/loi-ich-dich-vu-ban-nha-doc-quyen-voi-vietnamgroove/">
                                <img src="/assets/modules/dich-vu/images/img-sale-1.png" />
                                <p>Lợi ích dịch vụ Bán nhà độc quyền với vietnamgroove</p>
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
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
                <script src="https://maps.googleapis.com/maps/api/js?key={{ keysGoogle }}&libraries=places" async defer></script>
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
