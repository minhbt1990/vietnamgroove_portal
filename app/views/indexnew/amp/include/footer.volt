<a href="{{ device_os == 'ios' ? 'https://itunes.apple.com/us/app/vietnamgroove-dịch-vụ-bất-động-sản/id1437366845?ls=1&mt=8' : 'https://play.google.com/store/apps/details?id=vn.vietnamgroove.sam' }}" class="sec-download">
	<amp-img class="img" src="/assets/images/ver-4/amp/download2.svg" width="188" height="55" alt=""></amp-img>
	<span class="btn">Tải ngay</span>
</a>
<div id="before-footer">

	<div class="wlogo">
		<a href="/" class="logo">
			<amp-img src="/assets/images/ver-4/amp/logo.png" width="98" height="30" alt=""></amp-img>
		</a>
		<ul class="list-social">
			<li>
				<a class="item" title="" target="_blank" href="https://www.facebook.com/vietnamgroovevietnam">
					<i class="icon-facebook"></i>
				</a>
			</li>
			<li>
				<a class="item" title="" target="_blank" href="https://www.youtube.com/channel/UCeIN3NL1ms3rSB6jWYUr19g?view_as=subscriber">
					<i class="icon-youtube"></i>
				</a>
			</li>
			<li>
				<a class="item" title="" target="_blank" href="https://www.linkedin.com/company/vietnamgroove">
					<i class="icon-linkedin"></i>
				</a>
			</li>
			<li>
				<a class="item" title="" target="_blank" href="https://zalo.me/310578488608053699">
					<i class="icon-zalo"></i>
				</a>
			</li>
		</ul>
	</div>

	{% if (locations|length > 0) %}
		<amp-carousel height="260" layout="fixed-height" autoplay type="slides">
			<div>
				<div class="row grid-space-0">
					<div class="col-3">
						<div class="item">
							<div class="tinh">Tp.HCM</div>
							<ul>
								{% for index, district in locations if index < 9 and index > 0  %}
									<li>
										<a href="/{{ district.buySlug }}">{{district.name}}</a>
									</li>
								{% endfor %}
							</ul>
						</div>
					</div>
					<div class="col-5">
						<div class="item">
							<div class="tinh">&nbsp;</div>
							<ul>
								{% for index, district in locations if index < 17 and index > 8 %}
									<li>
										<a href="/{{ district.buySlug }}">{{district.name}}</a>
									</li>
								{% endfor %}
							</ul>
						</div>
					</div>
					<div class="col-4">
						<div class="item">
							<div class="tinh">&nbsp;</div>
							<ul>
								{% for index, district in locations if index < 27 and index > 16 %}
									<li>
										<a href="/{{ district.buySlug }}">{{district.name}}</a>
									</li>
								{% endfor %}
							</ul>
						</div>
					</div>

				</div>
			</div>

		</amp-carousel>
	{% endif %}

	<div class="wmenu">
		<div class="row grid-space-10">
			<div class="col-4">
				<a href="/lien-he" class="">Liên hệ</a>
			</div>
			<div class="col-3">
				<a href="/tro-giup" class="">Hỏi đáp</a>
			</div>
			<div class="col-5 text-right">
				<a href="/nghe-nghiep" class="btn">Tuyển dụng</a>
			</div>
		</div>

	</div>
</div>
<div class="wmenu-ft">
	<a href="/dieu-khoan">Điều khoản sử dụng</a> | <a href="/chinh-sach-bao-mat">Bảo mật thông tin khách hàng</a>
</div>
<div class="link-to-like">
	<a href="/yeu-thich">Chia sẻ lựa chọn của bạn
		<i class="icon-reply"></i>
	</a>
</div>
<div id="footer">
	<div class="row">
		<div class="col-3">
			<a href="/tac-vu-nguoi-dung" class="item btnModal">
				<span class="img">
					<i class="icon-user2"></i>
				</span>
				<span class="name">Tài khoản</span>
			</a>
		</div>
		<div class="col-3">
			<a class="item" href="/tin-tuc">
				<span class="img">
					<i class="icon-news"></i>
				</span>
				<span class="name">Tin tức</span>
			</a>
		</div>
		<div class="col-3">
			<a class="item item-like" href="/yeu-thich">
				<span class="img">
					<i class="icon-like-3"></i>
					<span class="count"></span>
				</span>
				<span class="name">Yêu thích</span>
			</a>
		</div>
		<div class="col-3">
			<a class="item item-chat" href="/">
				<span class="img">
					<i class="icon-live-chat"></i>
				</span>
				<span class="name">Live chat</span>
			</a>
		</div>
		<div class="col-3">
			<a class="item menu-btn-2" role="button" tabindex="0" on="tap:sidebar.toggle">
				<span class="img">
					<i class="icon-menu2"></i>
				</span>
				<span class="name">Menu</span>
			</a>
		</div>

	</div>

</div></div><!--End #footer-->
