<div class="col-sm-12 col-position">
    <label class="control-label">&nbsp;
        <input class="propertyPosition" type="radio" id="mat_tien" name="propertyPosition" value="1" checked>
            <label class="control-label" for="mat_tien"> Mặt tiền</label>
        <input class="propertyPosition" type="radio" id="trong_hem" name="propertyPosition" value="2">
            <label class="control-label" for="trong_hem"> Trong hẻm</label>
    </label>
</div>
<div class="col-sm-6" id="alleyPart" style="display: none;">
    <input id="alley" name="alley" type="text" class="form-control" placeholder="m" data-bv-notempty-message="Mô tả vị trí nhà" value="">
</div>
<div class="col-sm-12 col-acreage">
    <div class="row">
        <div class="col-md-3 col-sm-4">
            <div class="form-group">
                <label class="col-sm-12 control-label">
                    <span class="text">Diện tích sử dụng (m²) <strong class="color-red">*</strong></span>
                </label>
                <div class="col-sm-12">
                    <input id="floorSize" name="floorSize" type="text" class="form-control" placeholder="Diện tích sử dụng" value="" />
                </div>
            </div>
        </div>
        <div class="col-md-3 col-sm-4">
            <div class="form-group">
                <label class="col-sm-12 control-label">
                    <b>Diện tích đất <strong class="color-red">*</strong></b>
                </label>
                <div class="col-sm-12">
                    <input id="lotSize" name="lotSize" type="text" class="form-control" placeholder="Diện tích đất" value="" />
                </div>
            </div>
        </div>
        <div class="col-md-3 col-sm-4">
            <div class="form-group">
                <label class="col-sm-12 control-label"><b>Chiều dài (m) <strong class="color-red">*</strong></b></label>
                <div class="col-sm-12">
                    <input id="sizeLength" name="sizeLength" type="text" class="form-control" placeholder="Chiều dài" value="" />
                </div>
            </div>
        </div>
        <div class="col-md-3 col-sm-4">
            <div class="form-group">
                <label class="col-sm-12 control-label"><b>Chiều rộng (m) <strong class="color-red">*</strong></b></label>
                <div class="col-sm-12">
                    <input id="sizeWidth" name="sizeWidth" type="text" class="form-control" placeholder="Chiều rộng" value="" />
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
                        <option value="1">1</option>
                        <option value="2">2</option>
                        <option value="3">3</option>
                        <option value="4">4</option>
                        <option value="5">5+</option>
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
                        <option value="1">1</option>
                        <option value="2">2</option>
                        <option value="3">3</option>
                        <option value="4">4</option>
                        <option value="5">5+</option>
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
                        <option value="1">Đông</option>
                        <option value="2">Tây</option>
                        <option value="3">Nam</option>
                        <option value="4">Bắc</option>
                        <option value="5">Đông Bắc</option>
                        <option value="6">Tây Bắc</option>
                        <option value="7">Đông Nam</option>
                        <option value="8">Tây Nam</option>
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
                    <input name="numberFloor" id="numberFloor" type="text" class="form-control" placeholder="Số tầng" value="" />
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
                        <option value="1">Sổ đỏ</option>
                        <option value="2">Sổ hồng</option>
                        <option value="5">Giấy chứng nhận phường quận</option>
                        <option value="3">Khác</option>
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
                        <option value="1">Dọn vào ngay</option>
                        <option value="2">Dọn vào ngay khi ký hợp đồng</option>
                        <option value="3">Dọn vào ngày [x]</option>
                    </select>
                </div>
            </div>
        </div>
        <div class="col-md-3 col-sm-4 dateMoved" style="display: none;">
            <div class="form-group">
                <label class="col-sm-12 control-label"><b>Chọn ngày dọn vào</b></label>
                <div class="col-sm-12">
                    <input type="text" id="dateMoved" name="dateMoved" class="form-control" placeholder="- Chọn ngày -">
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
                                                <input type="radio" name="isVAT" id="include_vat" value="1" class="isVAT" checked>
                                                <label for="include_vat">
                                                    Có
                                                </label>
                                            </div>
                                        </div>
                                        <div class="col-lg-5 col-md-5 col-sm-4">
                                            <div class="bl-radio">
                                                <input type="radio" name="isVAT" id="not_include_vat" value="0" class="isVAT">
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
                            <input id="price" type="text" name="price" class="form-control" placeholder="Giá" value="" onkeyup="onChangeInput(event)" />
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
                    <input id="minPrice" name="minPrice" type="text" class="form-control minPrice" placeholder="Giá thương lượng thấp nhất" value="" onkeyup="onChangeInput(event)" />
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
                                        <input type="radio" name="commissionType" id="commissionTypePrice" value="0" class="commissionType" checked>
                                        <label for="commissionTypePrice">
                                            Bằng tiền
                                        </label>
                                    </div>
                                </div>
                                <div class="col-md-2 col-sm-3">
                                    <div class="bl-radio">
                                        <input type="radio" name="commissionType" id="commissionTypePercent" value="1" class="commissionType">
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
                    <input id="commissionText" name="commissionText" data-bv-field="commissionText" type="text" class="form-control" placeholder="% hoặc số tiền" value="" onkeyup="onChangeInput(event)" />
                </div>
            </div>
        </div>
    </div>
</div>

<script type='text/javascript'>
    $('.propertyPosition').change(function(){
        if ($('.propertyPosition:checked').val() == "1") {
            $('#alleyPart').hide();
        } else {
            $('#alleyPart').show();
        }
    });
    
    $('#moveInDate').change(function(){
        if ($(this).val() == 3) {
            $('.dateMoved').show();
        } else {
            $('.dateMoved').hide();
        }
    });
    
    $('#dateMoved').datepicker({
        format: 'dd/mm/yyyy',
        autoclose: true
    });
    
    $('.commissionType').change(function(){
        $('#commissionText').val('');
        if ($(this).val() == 0) {
            $('#commissionText').mask("#.##0", {reverse: true});
            $('#commissionText').addClass("disable-float");
        } else {
            $('#commissionText').unmask();
            $('#commissionText').removeClass("disable-float");
            let element = $('#commissionText').parent("div").find(".lblTextNumber");
            if (element.length > 0) {
                element.remove();
            }
        }
    });
    
    App.UI.inputAllowNumber(["#floorSize","#lotSize","#sizeLength","#sizeWidth","#numberFloor","#price","#minPrice","#commissionText", "#phone", "#alley"],false);
    $('#price').mask("#.##0", {reverse: true});
    $('#minPrice').mask("#.##0", {reverse: true});
    $('#commissionText').mask("#.##0", {reverse: true});
    $('#commissionText').addClass("disable-float");
</script>