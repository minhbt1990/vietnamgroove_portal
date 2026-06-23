<!-- Popup RE-PASSWORD-->
<div class="modal modal-popup modal-login" id="popup-re-password-mobile" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-body">
                <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
                <div class="bl-logo-title">Đặt Lại Mật Khẩu Mới</div>
                <input type="hidden" id="code_token" value="{{ code }}"/>
                <p class="p-text">Nhập lại mật khẩu mới và xác nhận <br> để thay đổi</p>
                <div class="bl-input form-horizontal">
                    <div class="row">
                        <form class="resetPasswordEmail" id="resetPasswordEmail">
                            <div class="col-sm-12">
                                <div class="form-group">
                                    <div class="bl-div div-password">
                                        <input id="password-email" name="pass_email" type="password" class="form-control" placeholder="Mật khẩu"/>
                                        <span class="span-eyes"></span>
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm-12">
                                <div class="form-group">
                                    <div class="bl-div div-password">
                                        <input id="repassword-email" name="repass_email" type="password" class="form-control" placeholder="Nhập lại mật khẩu"/>
                                        <span class="span-eyes"></span>
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm-12 bl-button text-center">
                                <div class="form-group">
                                    <button id="reset-pass-email" class="btn btn-login">Thay Đổi Mật Khẩu</button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
