<div id="my-needed" class="bl-btn-need" onclick="myNeeded();return false;"></div>
<div class="modal modal-popup fade" id="popup-need-home" tabindex="-1" role="dialog" aria-labelledby="myModalLabel">
    <div class="modal-dialog modal-content">
        <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
        <div class="modal-body">
            <h2 class="title-find-home">Bạn Chưa Tìm Được Căn Nhà Ưng Ý</h2>
            <p class="p-find-home">Đừng lo! Hãy để lại thông tin, vietnamgroove sẽ tìm giúp bạn căn nhà phù hợp nhất</p>
            <div id="saveCusInfoPopup" class="form-horizontal">
                <div class="form-group">
                    <div class="bl-species option-request">
                        <div is="0" class="btn-group m-b" tabindex="0">
                            <a id="search-buy-request" is="0" class="btn btn-buy active" data-value="0">Mua</a>
                            <a id="search-rent-request" is="1" class="btn btn-rent" data-value="1">Thuê</a>
                        </div>
                    </div>
                </div>
                <div class="form-group">
                    <input class="form-control" type="text" id="info-name" name="name" placeholder="{{ user ? "Tên khách hàng" : "Họ và tên" }}" />
                </div>
                <div class="form-group">
                    <input class="form-control" type="text" id="info-phone" name="phone" placeholder="{{ user ? "Số điện thoại khách hàng" : "Số điện thoại" }}" />
                </div>
                <div class="form-group">
                    <input class="form-control" type="email" id="info-email" name="email" placeholder="{{ user ? "Email khách hàng" : "Email" }}" />
                </div>
                <div class="form-group">
                    <select name="district" id="info-district" class="form-control">
                        <option value="">Quận</option>
                        {% for district in districtspop %}
                            <option value="{{ district.districtId }}">{{ district.districtName }}</option>
                        {% endfor %}
                    </select>
                </div>
                <div class="form-group">
                    <select name="price" id="info-price" class="form-control">
                        <option value="">Giá</option>
                        <option value="1">Dưới 2 tỷ</option>
                        <option value="2">Từ 2 - 3 tỷ</option>
                        <option value="3">Từ 3 - 4,5 tỷ</option>
                        <option value="4">Từ 4,5 - 6 tỷ</option>
                        <option value="5">Trên 6 tỷ</option>
                    </select>
                </div>
                <div class="form-group">
                    <select name="request" id="info-request" class="form-control">
                        <option value="">Loại hình BĐS</option>
                        <option value="11">Nhà riêng</option>
                        <option value="8">Chung cư - căn hộ</option>
                        <option value="13">Đất nền</option>
                    </select>
                </div>
                <div class="form-group">
                    <input class="form-control" type="text" id="employee-id" name="employee_id" placeholder="Mã chương trình" />
                </div>            
                <div class="text-center bl-button">
                    <div class="bl-inline col-50">
                        <button type="button" class="btn btn-submit-info btn-close" data-dismiss="modal" aria-label="Close">Đóng</button>
                    </div>
                    <div class="bl-inline col-50">
                        <button id="send-infos-popup" type="submit" class="btn btn-submit-info">Gửi Thông Tin</button>
                    </div>
                    <p class="">Hotline <a href="tel:*4663" itemprop="telephone">*4663</a></p>
                </div>
            </div>
            <select id="info-request-buy" class="form-control hidden">
                <option value="">Loại hình BĐS</option>
                <option value="11">Nhà riêng</option>
                <option value="8">Chung cư - căn hộ</option>
                <option value="13">Đất nền</option>
            </select>
            <select id="info-request-rent" class="form-control hidden">
                <option value="">Loại hình BĐS</option>
                <option value="2">Nhà riêng</option>
                <option value="1">Chung cư - căn hộ</option>
            </select>

            <select id="info-price-buy" class="form-control hidden">
                <option value="">Giá</option>
                <option value="1">Dưới 2 tỷ</option>
                <option value="2">Từ 2 - 3 tỷ</option>
                <option value="3">Từ 3 - 4,5 tỷ</option>
                <option value="4">Từ 4,5 - 6 tỷ</option>
                <option value="5">Trên 6 tỷ</option>
            </select>
            <select id="info-price-rent" class="form-control hidden">
                <option value="">Giá</option>
                <option value="1">Dưới 3 triệu</option>
                <option value="2">Từ 3 - 5 triệu</option>
                <option value="3">Từ 5 - 6 triệu</option>
                <option value="4">Từ 6 - 8 triệu</option>
                <option value="5">Từ 8 - 10 triệu</option>
                <option value="6">Từ 10 - 15 triệu</option>
                <option value="7">Từ 15 - 20 triệu</option>
                <option value="8">Từ 20 - 30 triệu</option>
                <option value="9">Trên 30 triệu</option>
            </select>
        </div>
    </div>
</div>
