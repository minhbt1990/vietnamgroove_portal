<!--NHU CẦU-->
<div class="bl-content">
    <div class="training-page">
		<h2 class="title-training">Các Bước Trở Thành Đối Tác Môi Giới Với vietnamgroove</h2>
		<div class="bl-step">
			<ul class="nav nav-tabs" role="tablist">
				<li role="presentation" class="li-step-2 active">
					<a href="#step-2" aria-controls="step-2" role="tab" data-toggle="tab">
						<span>1</span> Lịch huấn luyện
					</a>
				</li>
				<li role="presentation" class="li-step-3">
					<a href="#step-3" aria-controls="step-3" role="tab" data-toggle="tab">
						<span>2</span> Xác nhận
					</a>
				</li>
			</ul>

				<!-- Tab panes -->
			<div class="tab-content form-horizontal">
				<div role="tabpanel" class="tab-pane active" id="step-2">
					<p class="p-text text-center">Tham gia khóa huấn luyện môi giới cùng vietnamgroove để hiểu rõ về những quy định và nghiệp vụ cần thiết giúp cho Anh-chị dễ dàng tiếp cận và tăng doanh số</p>
					<form action="/khoa-hoc-moi-gioi" method="post" class="form-filter">
						<div class="btn-text-filter">Bộ lọc</div>
						<div class="div-filter">
							<div class="form-horizontal bl-form">
								<select name="city" class="form-control">
									<option value="1">Hồ Chí Minh</option>
								</select>
								<select name="district_id" class="form-control">
									<option value="-1">Chọn quận / huyện</option>
									{% for index, item_district  in districts %}
										{% if(dataPost["districtIds"] and dataPost["districtIds"][0] == item_district.districtId) %}
											<option selected="selected" value="{{item_district.districtId}}">{{item_district.districtName}}</option>
										{% else %}
											<option value="{{item_district.districtId}}">{{item_district.districtName}}</option>
										{% endif %}
									{% endfor %}
								</select>
								<select name="tc" class="form-control">
									<option value="-1">Chọn trung tâm</option>
								</select>
								<button type="submit" class="btn btn-filter">Lọc</button>
							</div>
						</div>
					</form>
					<div class="bl-table-training">
						{% if(listCourse) %}
						{% for index_1, item in listCourse  %}
							{% for index_2, item_courses in item.courses  %}
								<div data-item='{{item_courses|json_encode}}' class="bl-table bl-content-training">
									<div class="bl-table form-group">
										<label class="bl-inline col-30 control-label">Thời gian</label>
										<label class="bl-inline col-70 label-info"> {{ date('d/m/Y H:i:s', item_courses.startedDate/1000) }} </label>
									</div>
									<div class="bl-table form-group">
										<label class="bl-inline col-30 control-label">Trung tâm</label>
										<label class="bl-inline col-70 label-info">{{item_courses.address}}</label>
									</div>
									<div class="bl-table form-group">
										<label class="bl-inline col-30 control-label">Khóa học</label>
										<label class="bl-inline col-70 label-info">{{item_courses.courseName}}</label>
									</div>
									<div class="bl-table form-group">
										<label class="bl-inline col-30 control-label">Tài liệu</label>
										<label class="bl-inline col-70 label-info">
											{% if(item_courses.file!=null) %}
												<a target="_blank" href="{{item_courses.file}}"> Tải về</a>
											{% else %}
												Không tập tin
											{% endif %}
										</label>
									</div>
									<div class="bl-table form-group">
										<div class="text-center col-button">
											<button class="btn btn-register">Ghi danh</button>
										</div>
									</div>
								</div>
							{% endfor %}
						{% endfor %}
						{% else %}
							<div class="bl-table bl-content-training">
								<div class="text-center" style="color:red">Không có dữ liệu</div>
							</div>
						{% endif %}
					</div>
					<div class="bl-button text-center">
						<button id="next-3" class="btn btn-continue hidden">Tiếp tục</button>
					</div>
					<p class="p-benefit text-center"><a href="javascript:;" id="benefit-agent">Quyền lợi khi làm môi giới vietnamgroove</a></p>
				</div>
				<div role="tabpanel" class="tab-pane" id="step-3">
					<p class="p-thanks">Cảm ơn Anh/ Chị đã đăng ký khóa huấn luyện môi giới cùng vietnamgroove</p>
					<div class="bl-table-training">
						<div class="bl-table bl-content-training">
							<div class="bl-table form-group">
								<label class="bl-inline col-50 control-label">Tên khóa huấn luyện:</label>
								<label class="bl-inline col-50 label-info name-register-course">Tên khóa học</label>
							</div>
							<div class="bl-table form-group">
								<label class="bl-inline col-30 control-label">Trung tâm:</label>
								<label class="bl-inline col-70 label-info address-register-course">Địa chỉ khóa học</label>
							</div>
							<div class="bl-table form-group">
								<label class="bl-inline col-30 control-label">Thời gian</label>
								<label class="bl-inline col-70 label-info time-register-course">Thời gian khóa học</label>
							</div>
						</div>
					</div>
					<p class="p-update"><a class="back-2" href="javascript:;">Cập Nhật</a></p>
					<p class="p-note">Chọn "Cập nhật" nếu không chính xác. Lịch huấn luyện được gửi đến số điện thoại anh/ chị đã đăng ký tài khoản. Vui lòng kiểm tra</p>
                    <input type="hidden" id="userType" value="{{ user['type_user'] }}"/>
					<div class="bl-button text-center">
						<button class="btn btn-back back-2">Quay lại</button>
						<button class="btn btn-finish">Hoàn tất</button>
					</div>
				</div>
			</div>

		</div>
    </div>
</div>

<div class="modal modal-popup" id="popup-benefit-agent" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="text-center modal-body">
				<button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
                <img src="/assets/modules/training/images/benefit-mobile.png"/>
            </div>
        </div>
    </div>
</div>

<div class="modal modal-popup" id="check-phone" role="dialog">
	<div class="modal-dialog" role="document">
		<div class="modal-content">
			<div class="text-center modal-body">
				<button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
				<form id="form-check-phone">
					<h3> Xác nhận thông tin</h3>
					<div class="form-group">
						<div class="div-fullname">
							<input type="text" name="name" class="form-control"  placeholder="Nhập tên"/>
						</div>
					</div>
					<div class="form-group">
						<div class="div-phone">
							<input type="text" name="phone" class="form-control"  placeholder="Nhập số điện thoại"/>
						</div>
					</div>
					<button type="button" class="btn send-check-phone">Gửi</button>
				</form>
			</div>
		</div>
	</div>
</div>
<div class="modal modal-popup" id="modal-send-otp" role="dialog">
	<div class="modal-dialog" role="document">
		<div class="modal-content">
			<div class="text-center modal-body">
				<button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
				<form id="form-otp" class="form-otp">
					<h2>Xác Thực Tài Khoản</h2>
					<p class="p-send">Vui lòng nhập mã xác thực được gửi đến số điện thoại đã đăng ký để tiếp tục</p>
					<form method="post" action="/gui-otp">
						<input type="text" class="otp-item" name="otp_1">
						<input type="text" class="otp-item" name="otp_2">
						<input type="text" class="otp-item" name="otp_3">
						<input type="text" class="otp-item" name="otp_4">
						<input type="text" class="otp-item" name="otp_5">
						<input type="text" class="otp-item" name="otp_6">
						<button type="button" class="btn" id="confirm-otp">Xác thực</button>
					</form>
					<p class="p-re-send">Chưa nhận được mã xác minh ?
						<a href="javascipt:;" id="resend-otp"> Yêu cầu gửi lại</a>
					</p>
				</form>
			</div>
		</div>
	</div>
</div>
