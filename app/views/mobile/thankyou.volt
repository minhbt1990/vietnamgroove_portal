<div class="thank sec-tb">
	<div class="container">
		<div class="thankyou-box">
			<div class="success">
				<img src="/assets/images/ver-4/success.png" alt="Success">
			</div>
			<div class="notification">
				<h2>Đặt lịch thành công</h2>
				<p>Bạn đã thêm thành công bđs vào danh sách yêu thích</p>
			</div>
			<div class="button">
				<div class="btn btn-home">
					<a href="/" alt="Về Trang Chủ">Về trang chủ</a>
				</div>
				<div class="btn btn-discount btnModal" data-modal="thongbaoModal">
					<a alt="Nhận báo giá">Nhận báo giá</a>
				</div>
			</div>
		</div>
	</div>
</div> 

{% if !closeAppThankYou %}
    <!-- layout 1 -->
    <div class="modal modal-popup modal-download-app app-1" id="modal-download-app" tabindex="-1" role="dialog" onclick="closeAppThankYou();">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-body">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close" onclick="closeAppThankYou();"></button>
                    <img src="/assets/modules/landingpages-mkt/thankyou/images/img-app.png" alt="" />
                    <div class="bl-info">
                        <img src="/assets/modules/landingpages-mkt/thankyou/images/text.png" alt="" width="215" />
                        <ul>
                            <li>Trải Nghiệm Tìm Kiếm Tốt Hơn</li>
                            <li>Nhận Thông Báo Giá</li>
                            <li>Hỗ Trợ Tư Vấn Nhanh Hơn</li>
                        </ul>
                    </div>
                    <div class="bl-download">
                        <p><img src="/assets/modules/landingpages-mkt/thankyou/images/text-app.png" alt="" width="109" /></p>
                        <div class="bl-a">
                            <a href="https://itunes.apple.com/us/app/vietnamgroove-dịch-vụ-bất-động-sản/id1437366845?ls=1&amp;mt=8" class="btn-app ios"></a>
                            <a href="https://play.google.com/store/apps/details?id=vn.vietnamgroove.sam" class="btn-app chplay"></a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
{% endif %}

{% include 'indexnew/modal/_search_mail_mobile.volt' %}