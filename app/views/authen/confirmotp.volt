<script type="text/javascript">
	var info_active = {{info_active}};
</script>
<div class="bl-content">
	<div class="bl-otp">
		<div class="container">
			<div id="form-confirm-phone" class="form-otp">
				<h2>Xác Thực Tài Khoản</h2>
				<p class="p-send">Mã xác thực đã được gửi đến số điện thoại của bạn , vui lòng nhập mã để kích hoạt tài khoản
				</p>
				<p class="p-import">Nhập Mã</p>

				<form method="post" action="/gui-otp">
                    <input type="text" class="otp-item" name="otp_1">
                    <input type="text" class="otp-item" name="otp_2">
                    <input type="text" class="otp-item" name="otp_3">
                    <input type="text" class="otp-item" name="otp_4">
                    <input type="text" class="otp-item" name="otp_5">
                    <input type="text" class="otp-item" name="otp_6">
					<button type="button" class="btn register" id="confirm-otp">Gửi</button>
				</form>
				<p class="p-re-send">Chưa nhận được mã xác minh ?
					<a id="resend-otp-account"> Yêu cầu gửi lại</a>
				</p>
			</div>
		</div>
	</div>
</div>
