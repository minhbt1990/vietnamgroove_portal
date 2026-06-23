<div class="bl-content">
    <div class="training-page">
		<h2 class="title-training">Các Bước Trở Thành Đối Tác Môi Giới Với vietnamgroove</h2>
		<div class="bl-step">
			<ul class="nav nav-tabs" role="tablist">
				<li role="presentation" class="li-step-2 active">
					<a href="#step-2" aria-controls="step-2" role="tab" data-toggle="tab">
						<span>1</span> Đăng ký khóa huấn luyện
					</a>
				</li>
				<li role="presentation" class="li-step-3">
					<a href="#step-3" aria-controls="step-3" role="tab" data-toggle="tab">
						<span>2</span> Xác nhận thông tin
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
							<div class="row form-horizontal bl-form">
								<div class="col-xs-12">
									<select name="city" class="form-control">
										<option value="1">Hồ Chí Minh</option>
									</select>
								</div>
								<div class="col-xs-12">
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
								</div>
								<div class="col-xs-12">
									<select name="tc" class="form-control">
										<option value="-1">Chọn trung tâm</option>
									</select>
								</div>
								<div class="col-xs-12">
									<button type="submit" class="btn btn-filter">Lọc</button>
								</div>
							</div>
						</div>
					</form>
					<div class="bl-table-training">
						{% if(listCourse) %}
						{% for index_1, item in listCourse  %}
							{% for index_2, item_courses in item.courses  %}
								<div data-item='{{item_courses|json_encode}}' class="bl-table bl-content-training">
									<div class="form-group">
										<div class="col-xs-12">
											<label class="col-xs-4 control-label">Thời gian</label>
											<label class="col-xs-8 label-info"> {{ date('d/m/Y H:i:s', item_courses.startedDate/1000) }} </label>
										</div>
									</div>
									<div class="form-group">
										<div class="col-xs-12">
											<label class="col-xs-4 control-label">Trung tâm</label>
											<label class="col-xs-8 label-info">{{item_courses.address}}</label>
										</div>
									</div>
									<div class="form-group">
										<div class="col-xs-12">
											<label class="col-xs-4 control-label">Khóa học</label>
											<label class="col-xs-8 label-info">{{item_courses.courseName}}</label>
										</div>
									</div>
									<div class="form-group">
										<div class="col-xs-12">
											<label class="col-xs-4 control-label">Tài liệu</label>
											<label class="col-xs-8 label-info">
												{% if(item_courses.file!=null) %}
													<a target="_blank" href="{{item_courses.file}}"> Tải về</a>
												{% else %}
													Không tập tin
												{% endif %}
											</label>
										</div>
									</div>
									<div class="form-group">
										<div class="col-xs-12 text-center col-button">
											<button class="btn btn-register">Đăng Ký</button>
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
						<button id="next-3" class="btn btn-continue">Tiếp Tục</button>
					</div>
					<p class="p-benefit text-center"><a href="javascript:;" id="benefit-agent">Quyền lợi khi làm môi giới vietnamgroove</a></p>
				</div>
				<div role="tabpanel" class="tab-pane" id="step-3">
					<p class="p-thanks">Cảm ơn Anh/ Chị đã đăng ký khóa huấn luyện môi giới cùng vietnamgroove</p>
					<div class="bl-table-training">
						<div class="bl-table bl-content-training">
							<div class="form-group">
								<div class="col-xs-12">
									<label class="col-xs-6 control-label">Tên khóa huấn luyện:</label>
									<label class="col-xs-6 label-info name-register-course">Tên khóa học</label>
								</div>
							</div>
							<div class="form-group">
								<div class="col-xs-12">
									<label class="col-xs-4 control-label">Trung tâm:</label>
									<label class="col-xs-8 label-info address-register-course">Địa chỉ khóa học</label>
								</div>
							</div>
							<div class="form-group">
								<div class="col-xs-12">
									<label class="col-xs-4 control-label">Thời gian</label>
									<label class="col-xs-8 label-info time-register-course">Thời gian khóa học</label>
								</div>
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
            <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="text-center modal-body">
                <img src="/assets/modules/training/images/benefit-mobile.png"/>
            </div>
        </div>
    </div>
</div>
