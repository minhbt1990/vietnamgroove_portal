<div id="thongbaoModal" class="myModal">
    <span class="btnModal overlay"></span>
    <div class="container">
        <div class="contentModal">
            <span class="btnModal btn-close"><i class="icon-close"> </i></span>
            <div class="modal-heading"> Đăng ký BĐS qua email</div>
            <div class="form-thongbao form-subscribe-mail">
                <div class="row center">
                    <div class="col-4">Tỉnh / TP</div>
                    <div class="col-8">
                        <select class="select style-0 city-subscribe">
                            <option value="1">Hồ Chí Minh</option>
                        </select>
                    </div>
                </div>
                <div class="row center">
                    <div class="col-4">Quận / Huyện </div>
                    <div class="col-8">
                        <select class="select style-0 district-subscribe">
                            {% for district in districtspop %}
                                <option value="{{ district.districtId }}">{{ district.districtName }}</option>
                            {% endfor %}
                        </select>
                    </div>
                </div>
                <br>
                <h3 class="mg-0">Nhận email thông báo</h3>
                <div class="form-group">
                    <input class="input style-0 form-control" type="text" id="name-subscribe-form" name="name" placeholder="Nhập họ tên"/>
                </div>
                <div class="form-group">
                    <input class="input style-0 form-control" type="email" id="email-subcribe-form" name="email" placeholder="Nhập địa chỉ email nhận thông báo"/>
                </div>
                <button id="subscribe-mail" class="btn btn170">Đăng ký</button>
            </div>
        </div>
    </div>
</div>