{% if(isIpad) %}
        <section>
            <!-- layout 1 footer -->
            <div class="footer-download-app footer-app-1">
                <div class="bl-app-info">
                    <img class="img-location" src="/assets/images/ver-4/pc/ic-location-2.png" alt="" width="76" />
                    <div class="bl-left">
                        <h3>vietnamgroove - Dịch vụ BĐS</h3>
                        <p class="p-text">Tìm BĐS nhanh hơn - chính xác hơn</p>
                        <p class="p-stars">
                            4,5 <img src="/assets/images/ver-4/pc/stars.png" alt="" width="85"/> (94 lượt đánh giá)
                        </p>
                        <div class="bl-btn">
                            <a href="{{ device_os == 'ios' ? 'https://itunes.apple.com/us/app/vietnamgroove-dịch-vụ-bất-động-sản/id1437366845?ls=1&mt=8' : 'https://play.google.com/store/apps/details?id=vn.vietnamgroove.sam' }}" class="btn btn-download">Tải Về</a>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    {% endif %}
	<section class="sec-cta group-ef lazy-hidden dichvu-hot">
		<div class="container">
			<div class="entry-head text-center">
	            <p class="ht efch-1 ef-tx-t">DỊCH VỤ NỔI BẬT CỦA vietnamgroove</p>
	        </div>
		  	<div class="row">
		  		<div class="col-6 left">
		  			<div class="item">
		  				<div class="img"><i class="ic ic-house-2"></i></div>
		  				<div class="bl-info">
			  				<p class="title">Bán nhanh - Cho thuê dễ - Ký gửi miễn phí</p>
                            <p>Tiếp cận khách hàng đã được xác thực nhu cầu, khả năng tài chính. <br>Miễn phí tư vấn pháp lý & hỗ trợ định giá bán / cho thuê phù hợp.</p>
			  				<a href="/ky-gui-bds" class="btn btn-all">Ký Gửi BĐS Ngay</a>
		  				</div>
		  			</div>
		  		</div>
		  		<div class="col-6 right">
		  			<div class="item">
		  				<div class="img"><i class="ic ic-house-1"></i></div>
		  				<div class="bl-info">
			  				<p class="title">Tìm Mua và Thuê Như Ý</p>
			  				<p>Tìm kiếm theo tiêu chí, đảm bảo an toàn pháp lý. <br>100% BĐS được vietnamgroove đến xác thực thông tin & hình ảnh tận nơi.</p>
			  				<a class="btn btn-all btnModal" data-modal="contactModal">Liên hệ ngay</a>
		  				</div>
		  			</div>
		  		</div>
		  	</div>
	  	</div>
	</section>

	<div id="footer" class=" group-ef lazy-hidden">
		<div class="container">
			<div class="row grid-space-10">
				<div class="col-lg-6 col-md-5 efch-1 ef-img-t">
					<div class="widget widget-info">
						<p>
                            <a href="/" class="logo logo-footer">
                                <img class="lazy-hidden" data-lazy-type="image" data-lazy-src="/assets/images/ver-4/pc/new-logo-footer.png" alt="vietnamgroove">
                                vietnamgroove
                            </a>
                        </p>
						<p>Tầng 5, Tòa Nhà Flemington, Số 182, Lê Đại Hành, Phường 15, Quận 11, Thành phố Hồ Chí Minh</p>
                        <p>Email: <a href="mailto:cskh@vietnamgroove.com?Subject=Liên hệ">cskh@vietnamgroove.com</a></p>
						<div class="w5 bold-call">Hãy gọi cho chúng tôi để được tư vấn 24/7</div>
                        <div class="call"><a href="tel:*4663"></a></div>
					</div>
				</div>
				<div class="col-lg-6 col-md-7">
					<div class="row grid-space-10">
						<div class="col-md-4 efch-2 ef-img-t">
							<div class="widget">
								<h4 class="widget-title">Về vietnamgroove</h4>
								<ul class="menu">
									<li><a href="/ve-vietnamgroove">Giới thiệu</a></li>
									<li><a href="/tin-tuc">Tin tức</a></li>
									<li><a href="/nghe-nghiep">Tuyển dụng</a></li>
									<li><a href="/chinh-sach-bao-mat">Chính sách bảo mật</a></li>
								</ul>
							</div>
						</div>
						<div class="col-md-4 efch-3 ef-img-t">
							<div class="widget">
								<h4 class="widget-title">Dịch vụ BĐS</h4>
								<ul class="menu">
									<li><a href="/mua/bat-dong-san/hcm">Mua bán BĐS</a></li>
									<li><a href="/thue/bat-dong-san/hcm">Cho thuê BĐS</a></li>
									<li><a href="/ky-gui-bds">Ký gửi BĐS miễn phí</a></li>
									<li><a href="/dich-vu#thong-tin-quy-hoach">Tra cứu quy hoạch</a></li>
									<li><a href="/dich-vu#dinh-gia-bat-dong-san">Tư vấn định giá BĐS</a></li>
									<li><a href="/dich-vu#phap-ly-bat-dong-san">Tư vấn pháp lý BĐS</a></li>
									<li><a href="/dich-vu#thu-tuc-va-ho-so-vay-mua-nha">Thủ tục vay mua nhà</a></li>
								</ul>
							</div>
						</div>

						<div class="col-md-4 efch-4 ef-img-t">
							<div class="widget">
								<h4 class="widget-title">Liên hệ</h4>
								<ul class="menu">
									<li><a href="/diem-giao-dich">Trung tâm giao dịch</a></li>
									<li><a href="/moi-gioi">Hợp tác môi giới</a></li>
									<li><a href="/tro-giup">Câu hỏi thường gặp</a></li>
									<li><a href="/lien-he">Liên hệ CSKH</a></li> 
								</ul>
							</div>
						</div>
					</div>
				</div>
			</div>
			<div class="line"></div>
			<div class="row grid-space-10">
				<div class="col-lg-3 col-md-3 efch-5 ef-img-t a-app">
					<div class="stitle">Tải app ngay</div>
					<a rel="noreferrer" target="_blank" href="https://itunes.apple.com/us/app/vietnamgroove-dịch-vụ-bất-động-sản/id1437366845?ls=1&mt=8">
                        <img class="lazy-hidden" data-lazy-type="image" data-lazy-src="/assets/images/app.svg" alt="vietnamgroove app">
                    </a> &nbsp;
					<a rel="noreferrer" target="_blank" href="https://play.google.com/store/apps/details?id=vn.vietnamgroove.sam">
                        <img class="lazy-hidden" data-lazy-type="image" data-lazy-src="/assets/images/g-play.svg" alt="vietnamgroove app">
                    </a>
				</div>
                <div class="col-lg-3 col-md-5 efch-6 ef-img-t bl-bocongthuong">
                    <a rel="noreferrer" target="_blank" href="http://online.gov.vn/Home/WebDetails/26334">
                        <img class="logo-bocongthuong" alt="vietnamgroove" title="" src="/assets/images/img-dathongbao.png" />
                    </a>
                </div>
				<div class="col-lg-4 col-md-5 efch-6 ef-img-t bl-input">
					<div class="stitle">Đăng ký nhận thông tin mới nhất từ vietnamgroove</div>
					<div role="search" id="email-subcribe" class="searchform input" >
						<div class="form-group">
							<input class="textinput" type="text" id="ft-subscribe-email" name="email" placeholder="Nhập email để nhận thông tin" />
						</div>
					    <button type="submit" aria-label="subscribe email" value="Submit" class="searchbutton btnSubscribeEmail"><img src="/assets/images/ver-5/ic-submit-ft.png" alt=""/></button>
					</div>
					<span class="vietnamgroove-newsletter hidden"></span>
				</div>
				<div class="col-lg-2 col-md-4 efch-7 ef-img-t">
					<div class="stitle">Kết nối với chúng tôi</div>
					<ul class="blog-item-social ">
						<li><a rel="noreferrer" class="item" title="" target="_blank" href="https://www.facebook.com/vietnamgroovevietnam"><i class="icon-facebook"></i></a></li>
						<li><a rel="noreferrer" class="item" title="" target="_blank" href="https://zalo.me/310578488608053699"><i class="icon-zalo"></i></a></li>
						<li><a rel="noreferrer" class="item" title="" target="_blank" href="https://www.linkedin.com/company/vietnamgroove"><i class="icon-linkedin"></i></a></li>
						<li><a rel="noreferrer" class="item" title="" target="_blank" href="https://www.youtube.com/channel/UCeIN3NL1ms3rSB6jWYUr19g?view_as=subscriber"><i class="icon-youtube"></i></a></li>
					</ul>
				</div>
			</div>
		</div>
	</div><!--End #footer-->
	<div class="copyright">
		<div class="container">
			2021 © Copyright vietnamgroove. All rights reserved.
		</div>	
	</div>
    
    <!-- Chat Desktop + Ipad -->
    <div class="bl-chat {{ isIpad ? 'is-ipad' : '' }}">
            <div class="bl-a-chat">
                <a class="bl-social phone" onclick="showHideContactModal();"></a>
                <a target="_blank" href="https://www.messenger.com/t/vietnamgroovevietnam" class="bl-social messenger"></a>
            </div>
            <div class="bl-text-contact" style="display: none;">
                <a class="a-close" onclick="showHideTextContactModal();"></a>
                <p class="p-text-1">Liên hệ với chúng tôi theo hotline</p>
                <p class="p-text-2">Hỗ Trợ Khách Hàng</p>
                <p class="p-text-3">*4663</p>
            </div>
            <div class="bl-form-callback" style="display: none;">
                <div class="form-callback">
                    <form id="frmContact-1" style="width: 100%;">
                        <a class="a-close" onclick="showHideContactModal();"></a>
                        <p class="p-text"> vietnamgroove - Gọi Lại Miễn Phí</p>
                        <div class="form-group">
                            <input type="text" name="cname" placeholder="Tên của quý khách" class="form-control cname" />
                        </div>
                        <div class="form-group">
                            <input type="text" name="call_phone" placeholder="Số di động của quý khách" class="form-control call-phone" />
                        </div>
                        <div class="bl-button">
                            <a class="btn btn-send" onclick="callMeFree();">GỬI ĐI</a>
                            <span>hoặc</span>
                            <a class="btn btn-call" {{ isIpad ? 'href="tel:*4663"' : 'onclick="showHideTextContactModal();"' }} >GỌI CHO vietnamgroove NGAY</a>
                        </div>
                        <p class="p-text-send">Khi bạn gửi yêu cầu. Chúng tôi sẽ liên hệ lại để <br/>tư vấn cho bạn hoàn toàn miễn phí.</p>
                    </form>
                </div>
            </div>
        </div>
    
	<div class="link-to-like">
		<a href="/yeu-thich">
			<span class="s1">Đang có <span class="cl1 number-cart" style="display:inline-block;">{{ cartFav|length }}</span> BĐS được yêu thích</span>
			<span class="btn btn-3">
				Chia sẻ lựa chọn của bạn  &nbsp; <i class="icon-reply"></i>
			</span>
		</a>
	</div>
	<a id="btnRequireLogin" class="btn btnModal hidden" href="#" data-modal="requireLogin">Require Popup</a>

</div> <!--End #wrapper-->
{% include "indexnew/modal-pc/searchBar.volt" %}
{% include "indexnew/modal-pc/modal-contact.volt" %}
{% include "indexnew/modal/_require_login.volt" %}

{% include "layouts/parts/collection.volt" %}
<div id="loadding-ajax" style="display: none;">
    <img src="/assets/images/loading.svg">
    <div class="text">Đang tải...</div>
</div>
{% include "layouts/modal/modal_user.volt" %}
{% include "layouts/_modal.volt" %}


{{ assets.outputJs() }}
<script src="//static.accesstrade.vn/js/trackingtag/tracking.min.js"></script>
<script type="text/javascript">
    AT.init({"campaign_id":1106, "is_reoccur": 1,"is_lastclick": 1} );
    AT.track();
</script>

<!-- wchat -->
<script src="https://snippets.freshchat.com/js/fc-pre-chat-form-v2.min.js"></script>
<script>
    var preChatTemplate = {
        mainbgColor: '#0aa4db',
        maintxColor: '#fff',
        heading: 'Liên Hệ vietnamgroove',
        textBanner: 'Quý khách vui lòng điền thông tin để vietnamgroove có thể chăm sóc Quý khách tốt nhất.',
        SubmitLabel: 'Bắt Đầu Chat',
        fields: {
            field1: {
                type: "name",
                label: "Họ và tên",
                fieldId: "name",
                required: "yes",
                error: "Họ và tên không được bỏ trống hoặc sai định dạng. Vui lòng thử lại."
            },
            field2: {
                type: "email",
                label: "Email",
                fieldId: "email",
                required: "yes",
                error: "Email không được bỏ trống hoặc sai định dạng. Vui lòng thử lại."
            },
            field3: {
                type: "phone",
                label: "Số điện thoại",
                fieldId: "phone",
                required: "yes",
                error: "Số điện thoại không được bỏ trống hoặc sai định dạng. Vui lòng thử lại."
            }
        }
    };
    window.fcSettings = {
        token: "b7be70f0-3c4d-4dce-a0bd-6bc94b3e2093",
        host: "https://wchat.freshchat.com",
        config: {
            cssNames: {
                widget: 'custom_fc_frame',
                expanded: 'custom_fc_expanded'
            },
            content: {
                headers: {
                    chat: "Chọn Yêu Cầu"
                }
            }
        },
        onInit: function () {
            fcPreChatform.fcWidgetInit(preChatTemplate);
        }
    };
</script>
<script src="https://wchat.freshchat.com/js/widget.js" async></script>
<!-- end wchat -->
</body>
</html>