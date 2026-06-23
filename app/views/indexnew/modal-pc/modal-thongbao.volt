<div id="thongbaoModal" class="myModal form-subscribe-mail">
	<span class="btnModal overlay"></span>
	<div class="container ">
		<div class="contentModal ">
			<span class="btnModal btn-close"><i class="icon-close"> </i></span>
			<div class="text-center mb-30">
				<div><img src="/assets/images/ver-4/pc/thong-bao.svg" alt=""></div>
				<p>Đăng ký để nhận được tin rao bất động sản mới và nhanh nhất</p>
				<em class="note cl1">*Vui lòng nhập các tiêu chí tìm kiếm để nhận các bất động sản phù hợp</em>
			</div>
			<div class="form-thongbao">
				<div class="line"></div>
				<div class="row center">
					<div class="col-4">Tỉnh / TP</div>
					<div class="col-8">
						<div class="form-group">
							<select class="select subscribeCity">
								<option value="1">Hồ Chí Minh</option>
							</select>
						</div>
					</div>
				</div>
				<div class="row center">
					<div class="col-4">Quận / Huyện</div>
					<div class="col-8">
						<div class="form-group">
							<select class="select subscribeDistrict">
								{% for index, district in locations if index > 0 %}
								<option value="{{ district.id }}">{{ district.name }}</option>
								{% endfor %}
							</select>
						</div>
					</div>
				</div>
				<div class="line"></div>
                <p class="h5-info-mail">Nhận email thông báo</p>
				<div class="row center">
					<div class="col-4">Họ tên</div>
					<div class="col-8">
						<div class="form-group">
							<input class="input form-control" placeholder="Nhập họ tên" id="subscribeName" name="name"/>
						</div>
					</div>
				</div>
				<div class="row center">
					<div class="col-4">Email nhận thông báo:</div>
					<div class="col-8">
						<div class="form-group">
							<input type="email form-control" class="input" placeholder="Địa chỉ email" id="subscribeEmail" name="email" />
						</div>
					</div>
				</div>
				<button id="subscribe-mail" class="btn btn170">Đăng ký</button>
			</div>
		</div>
	</div>
</div>