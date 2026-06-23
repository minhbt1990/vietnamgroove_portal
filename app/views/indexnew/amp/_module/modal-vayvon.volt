<amp-lightbox id="vayvon-lightbox" layout="nodisplay">
	<div class="lightbox" role="button" tabindex="0" tabindex="0">
		<div class="lightbox-content">
			<span class="btn-close" role="button" tabindex="0" on="tap:vayvon-lightbox.close">
				<i class="icon-close"></i>
			</span>
			<div class="modal-heading">
				Khoản vay</div>
			<form class="row form-vayvon" method="post" action-xhr="https://example.com/subscribe" target="_top">
				<div class="col-6">
					<label class="rowlabel">
						<span class="title">Tuổi của bạn:</span>
						<select id="ages" class="select">
							{% for index, age in bankInfo.bankAgeRange %}
								<option value="{{ age.id }}">{{ age.name }}</option>
							{% endfor %}
						</select>
					</label>
				</div>
				<div class="col-6">
					<label class="rowlabel">
						<span class="title">Công việc hiện tại</span>
						<select class="select">
							{% for index, job in bankInfo.bankCurrentPosition %}
								<option value="{{ job.id }}">{{ job.name }}</option>
							{% endfor %}
						</select>
					</label>
				</div>

				<div class="col-6">
					<label class="rowlabel">
						<span class="title">Tổng thu nhập</span>
						<select class="select">
							{% for index, money in bankInfo.bankMonthlyIncome %}
								<option value="{{ money.id }}">{{ money.name }}</option>
							{% endfor %}
						</label>
					</div>
					<div class="col-6">
						<label class="rowlabel">
							<span class="title">Nhận lương qua</span>
							<select class="select">
								{% for index, payment in bankInfo.bankPaymentMethod %}
									<option value="{{ payment.id }}">{{ payment.name }}</option>
								{% endfor %}
							</select>
						</label>
					</div>


					<div class="col-12">
						<span class="title">Tổng thu nhập</span>
						<input class="input" placeholder="Họ tên"/>
						<input class="input" placeholder="Số điện thoại"/>
						<input class="input" placeholder="Email"/>
					</div>

					<div class="col-12">
						<button class="btn btn170">Đăng ký tư vấn</button>
					</div>
				</form>
			</div>

		</div>
	</amp-lightbox>
