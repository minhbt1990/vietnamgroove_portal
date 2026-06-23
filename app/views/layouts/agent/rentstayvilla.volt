<div class="col-sm-12 col-position">
    <label class="control-label">&nbsp;
        <input class="propertyPosition" type="radio" id="mat_tien" name="propertyPosition" value="1" checked>
            <label class="control-label" for="mat_tien"> Mặt tiền</label>
        <input class="propertyPosition" type="radio" id="trong_hem" name="propertyPosition" value="2">
            <label class="control-label" for="trong_hem"> Trong hẻm</label>
    </label>
</div>
<div class="col-sm-6" id="alleyPart" style="display: none;">
    <input id="alley" name="alley" type="text" class="form-control" placeholder="VD: Hẻm 4m" data-bv-notempty-message="Mô tả vị trí nhà">
</div>
<div class="col-sm-12 col-acreage">
    <div class="row">
        <div class="col-sm-3">
            <div class="form-group">
                <label class="col-sm-12 control-label">
                    <span class="text">Diện tích sử dụng (m²) <strong class="color-red">*</strong></span>
                </label>
                <div class="col-sm-12">
                    <input id="floorSize" name="floorSize" type="text" class="form-control" placeholder="Diện tích sử dụng" value="" />
                </div>
            </div>
        </div>
        <div class="col-sm-3">
            <div class="form-group">
                <label class="col-sm-12 control-label">
                    <b>Diện tích đất <strong class="color-red">*</strong></b>
                </label>
                <div class="col-sm-12">
                    <input id="lotSize" name="lotSize" type="text" class="form-control" placeholder="Diện tích đất" value="" />
                </div>
            </div>
        </div>
        <div class="col-sm-3">
            <div class="form-group">
                <label class="col-sm-12 control-label"><b>Chiều dài (m) <strong class="color-red">*</strong></b></label>
                <div class="col-sm-12">
                    <input id="sizeLength" name="sizeLength" type="text" class="form-control" placeholder="Chiều dài" value="" />
                </div>
            </div>
        </div>
        <div class="col-sm-3">
            <div class="form-group">
                <label class="col-sm-12 control-label"><b>Chiều rộng (m) <strong class="color-red">*</strong></b></label>
                <div class="col-sm-12">
                    <input id="sizeWidth" name="sizeWidth" type="text" class="form-control" placeholder="Chiều dài" value="" />
                </div>
            </div>
        </div>
    </div>
</div>
<div class="col-sm-12 col-acreage">
    <div class="row">
        <div class="col-sm-3">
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
        <div class="col-sm-3">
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
        <div class="col-sm-3">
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
        <div class="col-sm-3">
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
        <div class="col-sm-3">
            <div class="form-group">
                <label class="col-sm-12 control-label"><b>Ngày dọn vào</b></label>
                <div class="col-sm-12">
                    <select class="form-control" id="">
                        <option value="">Chọn ngày dọn vào</option>
                    </select>
                </div>
            </div>
        </div>
        <div class="col-sm-3 dateMoved" style="display: none;">
            <div class="form-group">
                <label class="col-sm-12 control-label"><b>Chọn ngày dọn vào</b></label>
                <div class="col-sm-12">
                    <input type="text" id="dateMoved" name="dateMoved" class="form-control" placeholder="- Chọn ngày -">
                </div>
            </div>
        </div>
        <div class="col-sm-3">
            <div class="form-group">
                <label class="col-sm-12 control-label">
                    <b>Phí quản lý</b>
                    <input type="checkbox" class="mar-no-top" id="chkManagementFee" name="managementFee[include]" value="1">
                    <label class="control-label mar-no-bottom" for="chkManagementFee"><i>Đã trong giá</i></label>
                </label>
                <div class="col-sm-12">
                    <input name="managementFee[value]" id="managementFee" type="text" class="form-control" placeholder="Phí quản lý" value="" />
                </div>
            </div>
        </div>
        <div class="col-sm-3">
            <div class="form-group">
                <label class="col-sm-12 control-label">
                    <b>Các loại phí khác</b>
                </label>
                <div class="col-sm-12">
                    <input name="feesText" id="feesText" type="text" class="form-control" placeholder="Những loại chi phí khác" value="" />
                </div>
            </div>
        </div>
    </div>
</div>

<div class="col-sm-12">
    <div class="row">
        <div class="col-sm-3">
            <div class="form-group">
                <label class="col-sm-12 control-label">
                    <b>Thời gian thuê tối thiểu <strong class="color-red">*</strong></b>
                </label>
                <div class="col-sm-12">
                    <input name="minContractDeadline" id="minContractDeadline" type="text" class="form-control" placeholder="Thời gian thuê" value="" />
                </div>
            </div>
        </div>
    </div>
</div>

<div class="col-sm-12 col-price">
    <div class="row">
        <div class="col-sm-3">
            <div class="form-group">
                <div class="col-sm-12">
                    <div class="row">
                        <label class="col-sm-3 control-label">
                            <span class="text">Giá <strong class="color-red">*</strong></span>
                        </label>
                        <div class="col-sm-9 block-radio-title">
                            <div class="row">
                                <span class="col-sm-3 control-label">VAT:</span>
                                <div class="col-sm-4">
                                    <div class="bl-radio">
                                        <input type="radio" name="userRight1" id="userRight1" value="1" class="userRight">
                                        <label for="userRight1">
                                            Có
                                        </label>
                                    </div>
                                </div>
                                <div class="col-sm-4">
                                    <div class="bl-radio">
                                        <input type="radio" name="userRight1" id="userRight2" value="1" class="userRight">
                                        <label for="userRight2">
                                            Không
                                        </label>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-sm-12">
                    <input type="text" class="form-control" placeholder="Giá" value="" />
                </div>
            </div>
        </div>
        <div class="col-sm-3 col-rate">
            <div class="form-group">
                <label class="col-sm-12 control-label">
                    <b>&nbsp;</b>
                </label>
                <div class="col-sm-12">
                    <div class="row">
                        <div class="col-sm-4">
                            <select class="form-control" id="">
                                <option value="1">VNĐ</option>
                                <option value="2">USD</option>
                            </select>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-sm-3">
            <div class="form-group">
                <label class="col-sm-12 control-label"><b>Giá thương lượng thấp nhất</b></label>
                <div class="col-sm-12">
                    <input type="text" class="form-control minPrice" placeholder="Giá thương lượng thấp nhất" value="" />
                </div>
            </div>
        </div>
        <div class="col-sm-3">
            <div class="form-group">
                <label class="col-sm-12 control-label"><b>Đặt cọc</b></label>
                <div class="col-sm-12">
                    <input type="text" class="form-control depositText" placeholder="Đặt cọc" value="" />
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
                        <label class="col-sm-2 control-label">
                            <span class="text">Thông tin hoa hồng <strong class="color-red">*</strong></span>
                        </label>
                        <div class="col-sm-9 block-radio-title">
                            <div class="row">
                                <div class="col-sm-2">
                                    <div class="bl-radio">
                                        <input type="radio" name="userRight3" id="userRight3" value="1" class="userRight" checked>
                                        <label for="userRight3">
                                            Bằng tiền
                                        </label>
                                    </div>
                                </div>
                                <div class="col-sm-2">
                                    <div class="bl-radio">
                                        <input type="radio" name="userRight4" id="userRight4" value="1" class="userRight">
                                        <label for="userRight4">
                                            Theo %
                                        </label>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-sm-3">
                    <input type="text" class="form-control" placeholder="% hoặc số tiền" value="" />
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
</script>