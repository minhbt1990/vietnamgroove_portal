<!--NHU CẦU-->
<section class="bl-content">
    <div class="training-page">
        <div class="container-fluid">
        	<div class="bl-training">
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
					<div class="tab-content">
						<div role="tabpanel" class="tab-pane" id="step-1">STEP 1</div>
						<div role="tabpanel" class="tab-pane active" id="step-2">
							<p class="p-text text-center">Tham gia khóa huấn luyện môi giới cùng vietnamgroove để hiểu rõ về những quy định và nghiệp vụ cần thiết. <br> Giúp cho Anh- Chị dễ dàng tiếp cận và tăng doanh số</p>
							<form action="/khoa-hoc-moi-gioi" method="post">
								<div class="row form-horizontal bl-form">
									<div class="col-sm-3">
										<select name="city" class="form-control">
											<option value="1">Hồ Chí Minh</option>
										</select>
									</div>
									<div class="col-sm-3">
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
									<div class="col-sm-3 group-select choose-tc">
										<select name="tc" class="form-control">
											<option value="-1">Chọn trung tâm</option>
											{% for index, tc  in tcList %}
												{% if(dataPost["tcId"] and dataPost["tcId"] == tc.tcId) %}
													<option selected="selected" value="{{tc.tcId}}">{{tc.address}}</option>
												{% else %}
													<option value="{{tc.tcId}}">{{tc.address}}</option>
												{% endif %}
											{% endfor %}
										</select>
									</div>
									<div class="col-sm-2">
										<button type="submit" class="btn btn-filter">Lọc</button>
									</div>
								</div>
							</form>
							<div class="bl-table-training">
								<table class="table">
									<thead>
										<tr>
											<th>Thời gian</th>
											<th>Trung tâm</th>
											<th>Tên khóa học</th>
											<th>Thời gian</th>
											<th>Tài liệu</th>
											<th>Đăng ký</th>
										</tr>
									</thead>
									<tbody>
										{% if(listCourse) %}
											{% for index_1, item in listCourse  %}
												{% for index_2, item_courses in item.courses  %}
													<tr data-item='{{item_courses|json_encode}}'>
														<td>{{ date('d/m/Y H:i:s', item_courses.startedDate/1000) }}</td>
														<td>{{item_courses.address}}</td>
														<td>{{item_courses.courseName}}</td>
														<td>{{item_courses.totalTime}} phút</td>
														<td>
															{% if(item_courses.file!=null) %}
																<a href="{{item_courses.file}}"> Tải về</a>
															{% else %}
																Không tập tin
															{% endif %}
														</td>
														<td>
															<button class="btn btn-register">Ghi danh</button>
														</td>
													</tr>
												{% endfor %}
											{% endfor %}
										{% else %}
											<tr data-item='{{item_courses|json_encode}}'>
												<td colspan="6" class="text-center" style="color:red">Không có dữ liệu</td>
											</tr>
										{% endif %}
									</tbody>
								</table>
							</div>
							<div class="bl-button text-center">
								<button id="next-3" class="btn btn-continue">Tiếp tục</button>
							</div>
							<p class="p-benefit text-center"><a href="javascript:;" id="benefit-agent">Quyền lợi khi làm môi giới vietnamgroove</a></p>
						</div>
						<div role="tabpanel" class="tab-pane" id="step-3">
							<p class="p-thanks">Cảm ơn Anh/ Chị đã đăng ký khóa huấn luyện môi giới cùng vietnamgroove</p>
							<div class="bl-info-training">
								<p><span>Tên khóa huấn luyện:</span><i class="name-register-course">Tên khóa huấn luyện</i></p>
								<p><span>Trung tâm:</span> <i class="address-register-course">182 Lê Đại Hành, P.15, Q.11</i></p>
								<p><span>Thời gian:</span> <i class="time-register-course">09:30 20/9/2018</i></p>
							</div>
							<p class="p-update"><a class="back-2" href="javascript:;">Cập nhật</a></p>
							<p class="p-note">Chọn "Cập nhật" nếu không chính xác. Lịch huấn luyện được gửi đến số điện thoại anh/ chị <br> đã đăng ký tài khoản. Vui lòng kiểm tra</p>
                            <input type="hidden" id="userType" value="{{ user['type_user'] }}"/>
							<div class="bl-button">
								<button class="btn btn-back back-2">Quay lại</button>
								<button class="btn btn-finish">Hoàn tất</button>
							</div>
						</div>
					</div>

        		</div>
        	</div>
        </div>
    </div>
</section>

<div class="modal modal-popup" id="popup-benefit-agent" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="text-center modal-body">
                <img src="/assets/modules/training/images/benefit-desktop.jpg"/>
            </div>
        </div>
    </div>
</div>

<div class="modal modal-popup" id="check-phone" role="dialog">
	<div class="modal-dialog" role="document">
		<div class="modal-content">
			<button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
			<div class="text-center modal-body">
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
			<button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
			<div class="text-center modal-body">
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
