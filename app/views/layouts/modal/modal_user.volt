<!-- POpup Register Success-->
<div class="modal modal-popup" id="popup-confirm-information" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="modal-body">
                <p class="h3-confirm">Xác Nhận Thông Tin</h3>
                <p>Hãy cho chúng tôi biết bạn là ai để vietnamgroove có thể hỗ trợ bạn Ký gửi BĐS hiệu quả nhất!</p>
                <div class="bl-btn-group">
                    <a href="/ky-gui-bds" id="nav-chu-nha"  class="btn btn-blue">Chủ Nhà</a>
                    <a href="/moi-gioi" class="btn btn-gray" id="nav-moi-gioi">Môi Giới</a>
                    <a href="/" class="btn btn-red">Tìm Mua/ Thuê Nhà</a>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- POpup LOGIN-->
<div class="modal modal-popup modal-login" id="popup-login" data-redirect="reload" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="modal-body">
                <div class="bl-logo-title">Đăng nhập tài khoản với vietnamgroove</div>
                <button class="btn btn-login-fb">Đăng nhập qua Facebook</button>
                <p class="p-text">-Hoặc đăng nhập bằng email/ số điện thoại-</p>
                <div class="bl-input form-horizontal">
                    <div class="row">
                        <form id="form-login" class="form-login">
                            <div class="col-sm-12">
                                <div class="form-group">
                                    <div class="bl-div div-phone">
                                        <input type="text" name="acount" class="form-control" value="{{ useracount }}" placeholder="email@example.com / 073023000"/>
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm-12">
                                <div class="form-group">
                                    <div class="bl-div div-password">
                                        <input data-type="password" type="password" name="password" value="{{ password }}" class="form-control" placeholder="Mật khẩu"/>
                                        <span class="span-eyes"></span>
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm-12 bl-remember">
                                <div class="bl-inline bl-brand">
                                    <div class="checkbox bl-checkbox">
                                        <input id="remenber_pass_1" {{remenber_me ? 'checked="checked"':''}} class="requestType" type="checkbox" name="remenber_pass" value="1">
                                        <label for="remenber_pass_1">Ghi nhớ tài khoản</label>
                                    </div>
                                </div>
                                <div class="bl-inline pull-right"><p id="forgot-password">Quên mật khẩu?</p></div>           
                            </div>
                            <div class="col-sm-12 bl-button text-center">
                                <div class="form-group">
                                    <button type="button" class="btn btn-login" id="login-normal">Đăng Nhập</button>
                                </div>
                            </div>
                            <div class="col-sm-12 text-center">
                                <div class="bl-creat-account"><a href="javascript:;" onclick="$('#popup-login').modal('hide');  $('#popup-signup').modal('show');">Tạo tài khoản mới</a></div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- POpup SIGNUP-->
<div class="modal modal-popup modal-login" id="popup-signup" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="modal-body">
                <div class="bl-logo-title">Đăng ký tài khoản với vietnamgroove</div>
                <div class="bl-user">
                    <div class="bl-radio">
                        <div class="row">
                            <div class="col-sm-3">
                                <p>Bạn là?</p>
                            </div>
                            <div class="col-sm-4">
                                <div class="i-radio">
                                    <input type="radio" {{ is_page == 'dangtinbannha' ? '' : 'checked' }} id="procedureTypeId1" name="procedureTypeId" class="procedureTypeId" value="0" data-id="3"/>
                                    <label for="procedureTypeId1">Chủ nhà</label>
                                </div>
                            </div>
                            <div class="col-sm-4">
                                <div class="i-radio">
                                    <input type="radio" {{ is_page == 'dangtinbannha' ? 'checked' : '' }} id="procedureTypeId2" name="procedureTypeId" class="procedureTypeId" value="1" data-id="4"/>
                                    <label for="procedureTypeId2">Môi giới</label>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <button class="btn btn-register-fb"  id="register-facebook">Đăng ký qua Facebook</button>
                <p class="p-text">-Hoặc đăng ký mới-</p>
                <div class="bl-input form-horizontal">
                    <div class="row">
                        <form id="form-register" class="form-register">
                            <div class="col-sm-12">
                                <div class="form-group">
                                    <div class="bl-div div-fullname">
                                        <input type="text" name="fullname" id="fullname_register" class="form-control" placeholder="" required="required" value="{{ infosOwnerFromSellerReport ? infosOwnerFromSellerReport.name : '' }}" />
                                        <label for="fullname_register">Họ và tên</label>
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm-12">
                                <div class="form-group">
                                    <div class="bl-div div-phone">
                                        <input type="text" name="phone" id="phone_register" class="form-control" placeholder="" required="required" value="{{ infosOwnerFromSellerReport ? infosOwnerFromSellerReport.phone : '' }}" />
                                        <label for="phone_register">Số điện thoại</label>
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm-12">
                                <div class="form-group">
                                    <div class="bl-div div-email">
                                        <input type="email" name="email" class="form-control" placeholder="Email" value="{{ infosOwnerFromSellerReport ? infosOwnerFromSellerReport.email : '' }}" />
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm-12">
                                <div class="form-group">
                                    <div class="bl-div div-password">
                                        <input type="password" name="password" id="password_register" class="form-control" placeholder="" required="required"/>
                                        <label for="password_register">Mật khẩu</label>
                                        <span class="span-eyes"></span>
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm-12 bl-button text-center">
                                <div class="form-group">
                                    <button id="register-normal" class="btn btn-login">Đăng ký</button>
                                </div>
                            </div>
                            <div class="bl-remember">
                                <div class="bl-inline bl-creat-account pull-right"><a href="javascript:;" onclick="$('#popup-signup').modal('hide'); $('#popup-login').modal('show');">Đã có tài khoản</a></div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Popup FORGOTPASSWORD-->
<div class="modal fade modal-popup modal-login forgot" id="popup-forgot-password" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="modal-body">
                <div class="bl-logo-title">Quên mật khẩu</div>
                <p class="p-text">Nhập Email/ Sđt để nhận lại mật khẩu mới</p>
                <div class="bl-input form-horizontal">
                    <div class="row">
                        <form class="forgotPassword" id="forgotPassword">
                            <div class="col-sm-12">
                                <div id="form-input" class="form-group">
                                    <div class="bl-div div-email">
                                        <input id="forgot_input" name="forgot_input" title="Vui lòng nhập giá trị" type="text" class="form-control" placeholder="email@example.com/ 0312948712"/>
                                        <div class="errors_input"></div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm-12 bl-button text-center">
                                <div class="form-group">
                                    <button id="continue-forgot-password" class="btn btn-login">Tiếp tục</button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Popup RE-PASSWORD Phone -->
<div class="modal fade modal-popup modal-login" id="popup-re-password-phone" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="modal-body">
                <div class="bl-logo-title">Đặt Lại Mật Khẩu Mới</div>
                <p class="p-remind">Vui lòng kiểm tra tin nhắn để nhận mã kích hoạt!</p>
                <p class="p-text">Nhập lại mật khẩu mới và xác nhận <br> để thay đổi</p>
                <div class="bl-input form-horizontal">
                    <div class="rows">
                        <div class="resetPassword" id="resetPassword">
                            <div class="col-sm-12">
                                <div class="form-group">
                                    <div class="bl-div div-password">
                                        <input id="password" name="password" type="password" data-type="password" class="form-control" placeholder="Mật khẩu"/>
                                        <span class="span-eyes"></span>
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm-12">
                                <div class="form-group">
                                    <div class="bl-div div-confirm-code">
                                        <input id="code" name="code" type="text" class="form-control" placeholder="Mã xác nhận"/>
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm-12 bl-button text-center">
                                <div class="form-group">
                                    <button id="reset-pass-phone" class="btn btn-login">Thay Đổi Mật Khẩu</button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<!-- end -->

<!-- Popup user-change-pass -->
<div class="modal fade modal-popup modal-login" id="popup-user-change-pass" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="modal-body">
                <div class="bl-logo-title">Thay Đổi Mật Khẩu</div>
                <p class="p-text">Nhập mật khẩu mới và xác nhận <br> để thay đổi</p>
                <div class="bl-input form-horizontal">
                    <div class="row">
                        <form class="form-user-change-pass" id="form-user-change-pass">
                            <div class="col-sm-12">
                                <div class="form-group">
                                    <div class="bl-div div-password">
                                        <input id="user_pass_old" name="user_pass_old" type="password" class="form-control" placeholder="Mật khẩu cũ"/>
                                        <span class="span-eyes"></span>
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm-12">
                                <div class="form-group">
                                    <div class="bl-div div-password">
                                        <input id="user_pass" name="user_pass" type="password" class="form-control" placeholder="Mật khẩu mới"/>
                                        <span class="span-eyes"></span>
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm-12">
                                <div class="form-group">
                                    <div class="bl-div div-password">
                                        <input id="user_repass" name="user_repass" type="password" class="form-control" placeholder="Nhập lại mật khẩu mới"/>
                                        <span class="span-eyes"></span>
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm-12 bl-button text-center">
                                <div class="form-group">
                                    <button id="save-user-change-pass" class="btn btn-login">Lưu</button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<!-- end user change pass -->

<!-- popup confirm hủy hợp tác -->
<div class="modal modal-popup" id="modal-confirm-stop-contact" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="text-center modal-content">
            <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="modal-body">
                <p>Tạm ngưng hợp tác?</p>
                <button class="btn btn-confirm-stop">Đồng ý</button>
            </div>
        </div>
    </div>
</div>

<!-- popup confirm hợp tác lại -->
<div class="modal modal-popup" id="modal-confirm-request-contact" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="text-center modal-content">
            <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="modal-body">
                <p>Đăng ký hợp tác?</p>
                <button class="btn btn-confirm-contact">Đồng ý</button>
            </div>
        </div>
    </div>
</div>

<!-- popup otp when đlx, request find house -->
<div class="modal modal-popup" id="modal-confirm-otp" role="dialog" style="display: none;">
	<div class="modal-dialog" role="document">
		<div class="text-center modal-content">
			<button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
			<div class="modal-body">
				<div id="form-confirm-phone" class="form-otp">
                    <p class="h2-otp">Xác thực mã OTP</p>
					<p class="p-sent">
						Mã OTP đã được gửi đến SĐT <span id="receive_phone_number"></span>. Quý khách vui lòng nhập mã OTP để xác thực.
					</p>
					
					<input type="text" class="otp-item" name="otp_1" maxlength="1">
					<input type="text" class="otp-item" name="otp_2" maxlength="1">
					<input type="text" class="otp-item" name="otp_3" maxlength="1">
					<input type="text" class="otp-item" name="otp_4" maxlength="1">
					<input type="text" class="otp-item" name="otp_5" maxlength="1">
					<input type="text" class="otp-item" name="otp_6" maxlength="1">
					<p class="p-re-send">
						Chưa nhận được mã? Nhấn 
						<a><button id="resend-otp">Gửi lại OTP</button></a>&nbsp;
						<span id="timeout" style="display: none;">sau 01:00</span>
					</p>
                    <button type="button" class="btn" id="confirm-otp">Xác nhận</button>
				</div>
			</div>
		</div>
	</div>
</div>

<!-- Popup confirm register / login by facebook : new form 1 -->
<div class="modal modal-popup modal-login confirm-facebook" id="popup-confirm-facebook" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="modal-body">
                <div class="bl-logo-title">Xác nhận thông tin</div>
                <div class="bl-user">
                    <div class="bl-radio">
                        <div class="row">
                            <div class="col-sm-3">
                                <p>Bạn là?</p>
                            </div>
                            <div class="col-sm-4">
                                <div class="i-radio">
                                    <input type="radio" {{ is_page == 'dangtinbannha' ? '' : 'checked' }} id="fb-procedureTypeId1" name="fb-procedureTypeId" class="procedureTypeId" value="0" data-id="3"/>
                                    <label for="fb-procedureTypeId1">Chủ nhà</label>
                                </div>
                            </div>
                            <div class="col-sm-4">
                                <div class="i-radio">
                                    <input type="radio" {{ is_page == 'dangtinbannha' ? 'checked' : '' }} id="fb-procedureTypeId2" name="fb-procedureTypeId" class="procedureTypeId" value="1" data-id="4"/>
                                    <label for="fb-procedureTypeId2">Môi giới</label>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="bl-input form-horizontal">
                    <p class="p-text"><b>Thông tin tài khoản</b></p>
                    <div class="row">
                        <form id="fb-form-confirm" class="form-register">
                            <div class="col-sm-12">
                                <div class="form-group">
                                    <div class="bl-div div-fullname">
                                        <input type="text" name="fb_fullname" id="fb-fullname_register" class="form-control" placeholder="Họ và tên" value="" />
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm-12">
                                <div class="form-group">
                                    <div class="bl-div div-phone">
                                        <input type="text" name="fb_phone" id="fb-phone_register" class="form-control" placeholder="" required="required" value="" />
                                        <label for="fb-phone_register">Số điện thoại</label>
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm-12">
                                <div class="form-group">
                                    <div class="bl-div div-email">
                                        <input type="email" name="fb_email" id="fb_email" class="form-control" placeholder="Email" value="" />
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm-12">
                                <div class="form-group">
                                    <div class="bl-div div-password">
                                        <input type="password" name="fb_password" id="fb-password_register" class="form-control" placeholder="" required="required"/>
                                        <label for="fb-password_register">Mật khẩu</label>
                                        <span class="span-eyes"></span>
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm-12 bl-button text-center">
                                <div class="form-group">
                                    <button id="fb-confirm" class="btn btn-login">Xác nhận</button>
                                </div>
                            </div>
                            <div class="bl-remember">
                                <div class="bl-inline bl-creat-account pull-right"><a onclick="$('#popup-confirm-facebook').modal('hide'); $('#popup-login').modal('show'); return false;">Đã có tài khoản</a></div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
                                    
<!-- Popup wrong password when register / login by facebook : new form 3 -->
<div class="modal modal-popup modal-login wrong-pass-facebook" id="popup-wrong-pass-facebook" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="modal-body">
                <div class="bl-logo-title">Vui lòng nhập lại Mật khẩu</div>
                <div class="bl-input form-horizontal">
                    <div class="row">
                        <form id="fb-form-wrong-pass" class="form-register">
                            <div class="col-sm-12">
                                <div class="form-group">
                                    <div class="bl-div div-fullname">
                                        <input type="hidden" name="acount" value="" id="account-fb"/>
                                        <input type="text" name="fb_account" id="wp-account" class="form-control" placeholder="Họ và tên" value="" />
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm-12">
                                <div class="form-group">
                                    <div class="bl-div div-password">
                                        <input autofocus data-type="password" type="password" name="password" value="" class="form-control" placeholder="Mật khẩu"/>
                                        <span class="span-eyes"></span>
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm-12 bl-remember">
                                <div class="bl-inline bl-brand">
                                    <div class="checkbox bl-checkbox">
                                        <input id="wp-remenber_pass" class="requestType" type="checkbox" name="remenber_pass" value="1"/>
                                        <label for="wp-remenber_pass">Ghi nhớ tài khoản</label>
                                    </div>
                                </div>
                                <div class="bl-inline pull-right"><p id="wp-forgot-password">Quên mật khẩu?</p></div>
                            </div>
                            <div class="col-sm-12 bl-button text-center">
                                <div class="form-group">
                                    <button type="button" class="btn btn-login" id="wrong-pass-login">Đăng nhập</button>
                                </div>
                            </div>
                            <div class="col-sm-12 bl-remember">
                                <div class="bl-inline bl-creat-account pull-right"><a onclick="$('#popup-wrong-pass-facebook').modal('hide'); $('#popup-login').modal('show');">Đã có tài khoản</a></div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>