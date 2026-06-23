<div id="saveCusInfoPopup" class="form-contact">
    <a class="phone-number" href="tel:*4663"> <i class="icon-phone"></i> </a>
    <div class="form-title">Hãy để chúng tôi liên hệ với bạn!</div>
    <div class="cl6 mb-10">Giúp bạn tìm kiếm BĐS theo mong muốn</div>
    <div class="mb-10">
        <label class="radio min100">
            <input type="radio" name="type_listing" checked id="search-buy-request" is="0" class="btn-buy type_listing" data-value="0" value="1">
            <span></span>Mua
        </label>
        <label class="radio">
            <input type="radio" name="type_listing" id="search-rent-request" is="1" class="btn btn-rent type_listing" data-value="1" value="2">
            <span></span>Thuê
        </label>
    </div>  
    <div class="form-group">
        <input class="input form-control" type="text" id="info-name" name="name" placeholder="{{ user ? "Tên khách hàng" : "Họ và tên" }}" value="{{ currentCustomer and currentCustomer.name ? currentCustomer.name : '' }}"/>
    </div>
    <div class="form-group">
        <input class="input form-control" type="text" id="info-phone" name="phone" placeholder="{{ user ? "Số điện thoại khách hàng" : "Số điện thoại" }}" value="{{ currentCustomer and currentCustomer.phone ? currentCustomer.phone : '' }}"/>
    </div>
    <div class="form-group">
        <input class="input form-control" type="email" id="info-email" name="email" placeholder="{{ user ? "Email khách hàng" : "Email" }}" value="{{ currentCustomer and currentCustomer.email ? currentCustomer.email : '' }}"/>
    </div>
    <div class="row grid-space-10">
        <div class="col-6 form-group">
            <select class="select form-control" name="district" id="info-district">
                <option value="">Quận/Huyện</option>
                {% for district in districtspop %}
                    <option value="{{ district.districtId }}">{{ district.districtName }}</option>
                {% endfor %}
            </select>
        </div>
        <div class="col-6 form-group">
            <select class="select form-control" name="request" id="info-request">
                <option value="11">Nhà riêng</option>
                <option value="8">Chung cư - căn hộ</option>
                <option value="13">Đất nền</option>
            </select>
        </div> 
    </div>        
    <div id="dream-house-captcha" class="g-recaptcha-contact captcha-space" data-sitekey="6Lcq5NoUAAAAADcUj48sbw6ssQbsjBwrw5gllRpO"></div>
    <input type="hidden" class="hiddenRecaptcha" name="ct_hiddenRecaptcha" id="dream_house_hiddenRecaptcha">
    <small id="err-message-dream-house"></small>
    <button id="send-infos-popup" class="btn full btn-submit-info">Đăng ký</button>
</div>
<!--  -->
<select id="info-request-buy" class="form-control hidden">
    <option value="11">Nhà riêng</option>
    <option value="8">Chung cư - căn hộ</option>
    <option value="13">Đất nền</option>
</select>
<select id="info-request-rent" class="form-control hidden">
    <option value="2">Nhà riêng</option>
    <option value="1">Chung cư - căn hộ</option>
</select>