<div class="bl-content">
		<div id="form-confirm-phone" class="form modal-login" style="margin: auto; max-width: 350px; padding: 100px 0px">
			<form id="confirm-acount-facebook" class="bl-input">
				<h3 class="text-center">Xác nhận thông tin </h3>
				<div class="bl-radio">
					<div class="row">
						<div class="col-sm-6">
							<div class="i-radio">
								<input type="radio" id="procedureTypeId1" name="procedureTypeId" class="procedureTypeId" value="0">
								<label for="procedureTypeId1">Chủ nhà</label>
							</div>
						</div>
						<div class="col-sm-6">
							<div class="i-radio">
								<input type="radio" id="procedureTypeId2" name="procedureTypeId" class="procedureTypeId" value="1">
								<label for="procedureTypeId2">Môi giới</label>
							</div>
						</div>
					</div>
				</div>
				<div class="form-group">
					<div class="bl-div div-fullname">
						<input type="text" class="form-control" placeholder="Họ và tên *" name="name">
					</div>
				</div>
				<div class="form-group">
					<div class="bl-div div-phone">
						<input type="text" class="form-control" placeholder="Số điện thoại *" name='phone'>
					</div>
				</div>
				<div class="form-group">
					<div class="bl-div div-email">
						<input type="text" class="form-control" placeholder="email" name="email">
					</div>
				</div>
				<div class="form-group">
					<div class="bl-div div-password">
						<input type="password" class="form-control" placeholder="Mật khẩu *" name="password">
					</div>
				</div>
				<div class="form-group">
					<div class="bl-div div-password">
						<input type="password" class="form-control" placeholder="Xác nhận mật khẩu *" name="confirm_password">
					</div>
				</div>
                <button style="margin-top: 20px;" type="button" class="btn btn-login" id="confirm-phone">Xác nhận đăng ký</button>
			</form>
		</div>
	<style type="text/css">
		.modal-login .bl-input input[required]:invalid + label {
			display: inline-block;
		}
	</style>
</div>
