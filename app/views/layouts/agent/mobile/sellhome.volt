<!-- thông tin bất động sản -->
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
            <input id="floorSize" name="floorSize" type="text" class="form-control" placeholder="Diện tích sử dụng" value="" />
        </div>
    </div>
    <div class="form-group">
        <label class="col-xs-6 control-label">
            <span class="text">Diện tích đất <strong class="color-red">*</strong></span>
        </label>
        <div class="col-xs-6">
            <input id="lotSize" name="lotSize" type="text" class="form-control" placeholder="Diện tích đất" value="" />
        </div>
    </div>
    <div class="form-group">
        <label class="col-xs-6 control-label">
            <span class="text">Chiều dài (m) <strong class="color-red">*</strong></span>
        </label>
        <div class="col-xs-6">
            <input id="sizeLength" name="sizeLength" type="text" class="form-control" placeholder="Chiều dài" value="" />
        </div>
    </div>
    <div class="form-group">
        <label class="col-xs-6 control-label">
            <span class="text">Chiều rộng (m) <strong class="color-red">*</strong></span>
        </label>
        <div class="col-xs-6">
            <input id="sizeWidth" name="sizeWidth" type="text" class="form-control" placeholder="Chiều rộng" value="" />
        </div>
    </div>
    <div class="form-group">
        <label class="col-xs-4 control-label">
            <span class="text">Phòng ngủ <strong class="color-red">*</strong></span>
        </label>
        <div class="col-xs-8">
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
    <div class="form-group">
        <label class="col-xs-4 control-label">
            <span class="text">Phòng tắm <strong class="color-red">*</strong></span>
        </label>
        <div class="col-xs-8">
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
    <div class="form-group">
        <label class="col-xs-4 control-label">
            <span class="text">Hướng nhà</span>
        </label>
        <div class="col-xs-8">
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
    <div class="form-group">
        <label class="col-xs-6 control-label">
            <span class="text">Số tầng</span>
        </label>
        <div class="col-xs-6">
            <input name="numberFloor" id="numberFloor" type="text" class="form-control" placeholder="Số tầng" value="" />
        </div>
    </div>
    <div class="form-group">
        <label class="col-xs-4 control-label">
            <span class="text">Ngày dọn vào</span>
        </label>
        <div class="col-xs-8">
            <select name="moveInDate" id="moveInDate" data-size="5" class="selectpicker form-control">
                <option value="0">- Chọn ngày dọn vào -</option>
                <option value="1">Dọn vào ngay</option>
                <option value="2">Dọn vào ngay khi ký hợp đồng</option>
                <option value="3">Dọn vào ngày [x]</option>
            </select>
        </div>
    </div>
    <div class="form-group dateMoved" style="display: none;">
        <label class="col-xs-5 control-label">
            <span class="text">Chọn ngày dọn vào</span>
        </label>
        <div class="col-xs-7">
            <input type="text" id="dateMoved" name="dateMoved" class="form-control" placeholder="- Chọn ngày -">
        </div>
    </div>
    <div class="form-group">
        <label class="col-xs-4 control-label">
            <span class="text">Giấy chủ quyền<strong class="color-red">*</strong></span>
        </label>
        <div class="col-xs-8">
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
<!-- giá -->
<div class="col-sm-12 col-title">
    <div class="form-group">
        <label class="col-xs-4 control-label">
            <span class="text">Giá <strong class="color-red">*</strong></span>
        </label>
        <div class="col-xs-8">
            <div class="col-xs-6">
                <div class="bl-radio">
                    <input type="radio" name="isVAT" id="include_vat" value="1" class="isVAT" checked>
                    <label for="include_vat">Có VAT</label>
                </div>
            </div>
            <div class="col-xs-6">
                <div class="bl-radio">
                    <input type="radio" name="isVAT" id="not_include_vat" value="0" class="isVAT">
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
            <input id="price" type="text" name="price" class="form-control" placeholder="Nhập Giá" value="" onkeyup="onChangeInput(event)" />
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
                    <input type="radio" name="commissionType" id="commissionTypePrice" value="0" class="commissionType" checked>
                    <label for="commissionTypePrice">Tiền mặt</label>
                </div>
            </div>
            <div class="col-xs-6">
                <div class="bl-radio">
                    <input type="radio" name="commissionType" id="commissionTypePercent" value="1" class="commissionType">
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
            <input id="commissionText" name="commissionText" data-bv-field="commissionText" type="text" class="form-control" placeholder="% hoặc số tiền" value="" onkeyup="onChangeInput(event)" />
        </div>
    </div>
</div>
<!-- custom -->
<script type='text/javascript'>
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
    
    App.UI.inputAllowNumber(["#floorSize","#lotSize","#sizeLength","#sizeWidth","#numberFloor","#price","#commissionText", "#phone"],false);
    $('#price').mask("#.##0", {reverse: true});
    $('#commissionText').mask("#.##0", {reverse: true});
    $('#commissionText').addClass("disable-float");
</script>