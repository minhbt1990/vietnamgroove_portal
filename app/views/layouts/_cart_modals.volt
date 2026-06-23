{% if(isTransferDashboard) %}
    {% set disable_submit = 'disabled-rented' %}
{% else %}
    {% set disable_submit = '' %}
{% endif %}
<!--POPUP-->
<div class="modal fade modal-popup" id="popup-cart-save" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="text-center modal-content">
            <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="modal-body">
                <p>Bạn muốn lưu lại BĐS này?</p>
                <div id="saveCusInfoForm" class="form-horizontal {{ disable_submit }}">
                    <div class="form-group">
                        <input id="cinfo-name" name="name" type="text" class="form-control" placeholder="Tên" />
                    </div>
                    <div class="form-group">
                        <input id="cinfo-phone" name="phone" type="text" class="form-control" placeholder="Số điện thoại" />
                    </div>
                    <div class="form-group">
                        <input id="cinfo-email" name="email" type="text" class="form-control" placeholder="Email" />
                    </div>
                    <div class="form-group text-center">
                        <button id="save-cinfo" class="btn btn-popup" data-dismiss="modal" aria-label="Close">Lưu</button>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="modal fade modal-popup" id="popup-notify-save" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="text-center modal-body">
                <p>Bạn có muốn đặt lịch xem những BĐS đã lưu?</p>
                <div class="button-group text-center">
                    <a class="btn btn-popup" data-dismiss="modal" aria-label="Close">Không</a>
                    <a href="/luu-tin-dang" class="btn btn-popup">Có</a>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="modal fade modal-popup" id="popup-cart-notify-save" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="text-center modal-content">
            <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="modal-body">
                <p>Đặt lịch xem để vietnamgroove tư vấn và hỗ trợ bạn xem nhà miễn phí</p>
                <div class="form-horizontal">
                    <div class="button-group text-center">
                        <a href="/yeu-thich" class="btn btn-red btn-popup">Đồng ý</a>
                        <p>
                            Khi bạn đặt lịch xem, chuyên viên vietnamgroove sẽ tư vấn và hỗ trợ bạn xem nhà miễn phí
                        </p>
                    </div>
                </div>
                </div>
            </div>
        </div>
</div>

<div class="modal fade modal-popup" id="popup-cart-notify-save-moblie" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="text-center modal-content">
            <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="modal-body">
                <p>Đặt lịch xem để vietnamgroove tư vấn và hỗ trợ bạn xem nhà miễn phí</p>
                <div class="form-horizontal">
                    <div class="button-group text-center">
                        <a href="/yeu-thich" class="btn btn-red btn-popup">Đồng ý</a>
                        <p>
                            Khi bạn đặt lịch xem, chuyên viên vietnamgroove sẽ tư vấn và hỗ trợ bạn xem nhà miễn phí
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>