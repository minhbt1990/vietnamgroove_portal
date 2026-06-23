<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">

<head>
	<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
	<meta name="viewport" content="width=device-width,initial-scale=1">
	<title>{{pageInfo.title|default('vietnamgroove - Thuê nhà siêu tốc')}}</title>
	<link rel="shortcut icon" type="image/x-icon" href="/assets/images/icons/favicon.ico?v=2.1">
	<link rel="canonical" href="https://vietnamgroove.vn/thue-nha-sieu-toc" />
	<link rel="stylesheet" type="text/css" href="/assets/landing-pages/fast/css/magnific-popup.css">
	<link rel="stylesheet" type="text/css" href="/assets/css/modal-popup.css">
	<link href="/assets/css/google-font.css" rel="stylesheet">
	<link rel="stylesheet" type="text/css" href="/assets/css/font-awesome.min.css">
	<link href="/assets/modules/landingpages-mkt/fast/fast-mango.css?ver={{version}}" rel="stylesheet" />
	<link href="/assets/modules/landingpages-mkt/fast/fast-pc.css?ver={{version}}" rel="stylesheet" />
    <link href="/assets/css/modal-popup-mobile.css?ver={{version}}" rel="stylesheet" />
    <link href="/assets/css/modal-popup-mango.css?ver={{version}}" rel="stylesheet" />
	<link rel="stylesheet" href="/assets/landing-pages/fast/js/datetimepicker/bootstrap-datetimepicker.css">
	<meta name="description" content="{{pageInfo.description|default('vietnamgroove - Cổng thông tin, giao dịch nhà đất uy tín, sở hữu nguồn bất động sản chất lượng, đa dạng với thông tin minh bạch, được thẩm định đầy đủ rõ ràng và có thể giao dịch ngay.')}}">
	<meta name="author" content="vietnamgroove">
	<meta property="og:title" content="{{pageInfo.title|default('vietnamgroove - Thuê nhà siêu tốc')}}" />
	<meta property="og:site_name" content="vietnamgroove" />
	<meta property="og:description" content="{{pageInfo.description}}" />
	<meta property="og:image" content="{{pageInfo.photo|default('https://vietnamgroove.vn/assets/images/fb-logo.png')}}" />
	<meta property="og:image:width" content="960" />
	<meta property="og:image:height" content="540" />
	<meta name="p:domain_verify" content="ad34dd0d88384df8beaa07b3af73f2d9" />
	<meta name="google-site-verification" content="4_HKqfoIddKoaxdo5dk_6Svc92neQb2auTysijdy6Ok" />

	<script src="https://ajax.googleapis.com/ajax/libs/jquery/1.12.4/jquery.min.js"></script>
	<script type="text/javascript" src="/assets/plugins/bootstrapValidator/bootstrapValidator.js"></script>
	<script type="text/javascript" src="/assets/js/common/App.UI.js"></script>
	<script src="/assets/landing-pages/fast/js/datetimepicker/moment-with-locales.js"></script>
	<script src="/assets/landing-pages/fast/js/datetimepicker/bootstrap-datetimepicker.js"></script>
    <script>
        var version = "{{ version }}";
        var keysGoogle = "{{ keysGoogle }}";
        var isLogin = false, userInfo = null;
        {% if(user) %}
            isLogin = true;
            userInfo = {{user}};
        {% endif %}
    </script>
</head>

<body class="fast-mb">
	<script type="text/javascript">
        window.fbAsyncInit = function() {
            FB.init({
                appId: '535618670209689',
                cookie: true,
                xfbml: true,
                version: 'v3.1'
            });
        };
        if(typeof FB === 'undefined') {
            (function(d, s, id) {
                var js, fjs = d.getElementsByTagName(s)[0];
                if (d.getElementById(id)) return;
                js = d.createElement(s); js.id = id;
                js.src = "//connect.facebook.net/vi_VN/sdk.js";
                fjs.parentNode.insertBefore(js, fjs);
            }(document, 'script', 'facebook-jssdk'));
        }
        var url_active  = "{{ url_active }}";
    </script>
	<div id="wrapper">
		<section class="l-visual l-visual--type" id="section0">
			<div class="c-banner1">
				<div class="container">
					<div class="c-banner1__box1">
						<h1 class="title1">THUÊ NHÀ SIÊU TỐC</h1>
						<p class="text1" style="text-align: justify;">
							Hơn 16.000 nhà riêng, chung cư, căn hộ đang cho thuê.<br />
							Cam kết luôn có 10 nhà trong 48 giờ.
						</p>
						<div class="">
							<a class="c-btn1 btn1" href="#section2">
								<img class="icon1" src="/assets/landing-pages/fast/images/property.png" alt="property">
								TÌM HIỂU THÊM
							</a>
						</div>
					</div>
				</div>
			</div>

			<div class="c-quality1 group-ef lazy-hidden">
				<div class="container">
					<div class="row">
						<div class="col-md-4 efch-2 ef-img-t c-quality1__card1">
							<div class="c-quality1__item1">
								<div class="icon1">
									<img src="/assets/landing-pages/fast/images/fast.png" alt="fast">
								</div>
								<h5 class="title">Tận tâm</h5>
							</div>
							<div class="c-quality1__text1">vietnamgroove luôn đồng hành, hỗ trợ mọi vấn đề mọi lúc trong thời
								gian ngắn nhất.</div>
						</div>
						<div class="col-md-4 efch-2 ef-img-t c-quality1__card1">
							<div class="c-quality1__item1">
								<div class="icon1">
									<img src="/assets/landing-pages/fast/images/guard.png" alt="fast">
								</div>
								<h5 class="title">Đáng tin cậy</h5>
							</div>
							<div class="c-quality1__text1">Tất cả nhà thuê chính chủ, không trung gian, cam kết an tâm
								khi thuê.</div>
						</div>
						<div class="col-md-4 efch-2 ef-img-t c-quality1__card1">
							<div class="c-quality1__item1">
								<div class="icon1">
									<img src="/assets/landing-pages/fast/images/like.png" alt="fast">
								</div>
								<h5 class="title">Dịch vụ miễn phí</h5>
							</div>
							<div class="c-quality1__text1">Dịch vụ tìm nhà và dẫn đi xem hoàn toàn miễn phí.</div>
						</div>
					</div>
				</div>
			</div>
		</section>

		<main class="l-main l-visual--type1">
			<!-- p-top2 -->
			<section id="section2" class="p-top2 group-ef lazy-hidden section-onepage">
				<div class="container">
					<div class="c-main-title1">
						<h3 class="efch-2 ef-img-r">GIỚI THIỆU</h3>
						<h2 class="efch-2 ef-img-r">Vì sao chọn vietnamgroove ?</h2>
					</div>

					<section class="p-top2__list1">
						<div class="row group-ef lazy-hidden c-row-list1 c-row-list1--type1">
							<div class="col-sm-6 col-md-6 col-lg-4 c-row-list1__card1 efch ef-img-b">
								<div class="content1 no-shadow">
									<div class="c-row-list1__img1 tRes_65">
										<img src="/assets/landing-pages/fast/images/img-s-1.jpg" alt="img">
									</div>
									<div class="info2">
										<div class="info2__inner">
											<h4 class="info2__title1">Nhanh chóng</h4>
											<article class="info2__list1">
												<ul>
													<li><span>Rút ngắn thời gian tìm kiếm</span></li>
													<li><span>Đi xem nhà trựa tiếp bằng ôtô</span></li>
													<li><span>Nhà luôn trống, dọn vào ở ngay</span></li>
												</ul>
											</article>
											<a class="info2__btn1">
												<div class="info2__btn1__inner">
													<i class="icon icon-arrow-6"></i>
												</div>
											</a>
										</div>
									</div>
								</div>
							</div>
							<div class="col-sm-6 col-md-6 col-lg-4 c-row-list1__card1 efch ef-img-b">
								<div class="content1 no-shadow">
									<div class="c-row-list1__img1 tRes_65">
										<img src="/assets/landing-pages/fast/images/img-s-2.jpg" alt="img">
									</div>
									<div class="info2">
										<div class="info2__inner">
											<h4 class="info2__title1">Nguồn nhà dồi dào</h4>
											<article class="info2__list1">
												<ul>
													<li><span>Hơn 16.000 căn nhà tại 24 quận huyện đã được thẩm định</span></li>
													<li><span>Nhiều khung giá, vị trí, diện tích nhà</span></li>
													<li><span>Đa dạng thiết kế, nhiều tiện ích</span></li>
												</ul>
											</article>
											<a class="info2__btn1">
												<div class="info2__btn1__inner">
													<i class="icon icon-arrow-6"></i>
												</div>
											</a>
										</div>
									</div>
								</div>
							</div>
							<div class="col-sm-6 col-md-6 col-lg-4 c-row-list1__card1 efch ef-img-b">
								<div class="content1 no-shadow">
									<div class="c-row-list1__img1 tRes_65">
										<img src="/assets/landing-pages/fast/images/img-s-3.jpg" alt="img">
									</div>
									<div class="info2">
										<div class="info2__inner">
											<h4 class="info2__title1">Giao dịch dễ dàng</h4>
											<article class="info2__list1">
												<ul>
													<li><span>Hơn 30 Trung tâm giao dịch tại TP.HCM</span></li>
													<li><span>Quy trình thanh toán khép kín</span></li>
													<li><span>Giao dịch an toàn, tiện lợi</span></li>
												</ul>
											</article>
											<a class="info2__btn1">
												<div class="info2__btn1__inner">
													<i class="icon icon-arrow-6"></i>
												</div>
											</a>
										</div>
									</div>
								</div>
							</div>
						</div>
					</section>
				</div>
			</section>

			<!-- p-top3 -->
			<section id="section3" class="p-top3 group-ef lazy-hidden section-onepage">
				<div class="container">
					<div class="c-main-title1 p-top3__title1">
						<h3 class="efch-2 ef-img-r">LÀM SAO</h3>
						<h2 class="efch-2 ef-img-r">Thuê nhà với vietnamgroove ?</h2>
					</div>

					<section class="p-top3__list1">
						<div class="row group-ef lazy-hidden">
							<?php 
                                $arr_title = [
                                'Điền form đăng ký',
                                'vietnamgroove tìm nhà giúp',
                                'Xem nhà trong vòng 48h'
                                ];
                                $arr_img = ['sale.png', 'address.png', 'clock.png'];
                                $arr_content = [
                                'Để lại SĐT, email để vietnamgroove liên hệ tư vấn',
                                'vietnamgroove tìm kiếm nhà thuê theo khu vực và nhu cầu của bạn',
                                'Dẫn bạn đi xem nhà trong vòng 48h'
                                ];

                                for($i = 0; $i < 3; $i++):
                            ?>
							<div class="col-sm-6 col-md-6 col-lg-4 list1__card1 efch ef-img-b">
								<div class="content1">
									<a>
										<p class="num1"><?php echo $i + 1; ?></p>
										<div class="list1__img1">
											<img src="/assets/landing-pages/fast/images/<?php echo $arr_img[$i]; ?>"
												alt="img">
										</div>
										<h4 class="title1"><?php echo $arr_title[$i]; ?></h4>

										<article class="text1">
											<p><?php echo $arr_content[$i]; ?></p>
										</article>
									</a>
								</div>
							</div>
							<?php endfor; ?>
						</div>
					</section>
				</div>
			</section>

			<section id="section4" class="p-top4 group-ef lazy-hidden section-onepage">
				<div class="container">
					<div class="c-main-title1">
						<h2 class="heading-no-color efch-2 ef-img-r">Báo chí nói gì về vietnamgroove?</h2>
					</div>

					<div class="row p-top4__list1 p-top4__list1-js">
						<div class="col-12 owl-carousel partners s-nav s-auto s-center_" data-res="7,4,3,2,1"
							paramowl="in=slideInLeft||out=fadeOut||autospeed=2000||margin=10,10,10,10,10||arrows=icon-arrow-1||start=0">
							<?php 
                            $arr_img = ['c-img1.png', 'c-img2.png', 'c-img3.png',
                            'c-img4.png', 'c-img5.png', 'c-img6.png', 'c-img7.png', 'c-img7.png'];
                            $items = [
							[
								"img"=>"vnexpress.png",
								"url" =>"https://vnexpress.net/kinh-doanh/vietnamgroove-nhay-vao-mang-cho-thue-nha-cao-cap-4057957.html"
							],
							[
								"img"=>"thanhnien.png",
								"url" =>"https://thanhnien.vn/cong-nghe/ra-mat-nen-tang-cong-nghe-thue-nha-sieu-toc-tren-internet-1185079.html"
							],
							[
								"img"=>"bizhub.png",
								'url'=>'http://bizhub.vn/corporate-news/real-estate-transaction-platform-vietnamgroove-enters-leasing_313383.html',
							],
							[
								"img"=>"tienphong.png",
								'url'=>'https://www.tienphong.vn/dia-oc/ra-mat-dich-vu-thue-nha-sieu-toc-1522079.tpo'
							],
							[
								"img"=>"ictnews.png",
								'url'=>'https://ictnews.vietnamnet.vn/kinh-doanh/doanh-nghiep/ceo-vietnamgroove-cong-nghe-ket-hop-con-nguoi-se-giup-thi-truong-bat-dong-san-minh-bach-hon-195106.ict'
							],
							[
								"img"=>"laodongtre.png",
								'url'=>'https://laodongtre.laodong.vn/thi-truong/vietnamgroove-ra-mat-dich-vu-cho-thue-nha-sieu-toc-785463.ldo'
							],
							[
								"img"=>"sggp.png",
								'url'=>'https://www.sggp.org.vn/an-toan-thuan-tien-khi-mua-ban-va-thue-nha-qua-vietnamgroove-646441.html'
							],
							[
								"img"=>"doanhnhansaigon.png",
								'url'=>'https://doanhnhansaigon.vn/san-pham-dich-vu/vietnamgroove-vn-ra-mat-dich-vu-thue-nha-sieu-toc-1097043.html'
							],
							[
								"img"=>"techtimes.png",
								'url'=>'https://www.techtimes.vn/nen-tang-vietnamgroove-ra-mat-dich-vu-thue-nha-sieu-toc/'
							],
							[
								"img"=>"techsignin.png",
								'url'=>'https://www.techsignin.com/tintuc/vietnamgroove-ra-mat-dich-vu-thue-nha-sieu-toc/'
							],
							[
								"img"=>"tiepthigiadinhonlines.jpg",
								'url'=>'http://www.tiepthigiadinhonlines.com/2020/02/vietnamgroovevn-ra-mat-dich-vu-thue-nha-sieu.html'
							],
							[
								"img"=>"tgs.png",
								'url'=>'https://tgs.vn/tin-tuc/doanh-nghiep/vietnamgroove-ra-mat-dich-vu-cho-thue-nha-sieu-toc.html'
							]
						];
						foreach ($items as $i => $item) :
						?>
							<div class="item">
								<a rel="nofollow" class="" href="<?php echo $item['url']; ?>" target="_blank">
									<img src="/assets/landing-pages/fast/images/logos/<?php echo $item['img']; ?>" alt="img">
								</a>
							</div>
							<?php endforeach; ?>
						</div>
					</div>
				</div>
			</section>
		</main>
	</div>

	<div id="quickview" class="divmodal"></div>

	<script type='text/javascript' src='/assets/js/common/App.Feature.js'></script>
	<script type='text/javascript' src='/assets/plugins/jquery.query/jquery.query.js'></script>
	<script type='text/javascript' src='/assets/landing-pages/fast/js/owl.carousel.min.js'></script>
	<script type='text/javascript' src='/assets/landing-pages/fast/js/imagesloaded.pkgd.min.js'></script>
	<script type='text/javascript' src='/assets/landing-pages/fast/js/jquery.magnific-popup.min.js'></script>
	<script type="text/javascript" src="/assets/landing-pages/fast/js/bootstrap.min.js"></script>
	<script type="text/javascript" src="/assets/landing-pages/fast/js/bootstrap-select.min.js"></script>
	<script type="text/javascript" src="/assets/modules/landingpages-mkt/fast/fast-mango.js?ver={{version}}"></script>
	<script type="text/javascript" src="/assets/modules/landingpages-mkt/fast/fast-pc.js?ver={{version}}"></script>
	<script type='text/javascript' src='/assets/landing-pages/fast/js/script-owl.js'></script>
	<script type='text/javascript' src='/assets/js/readmore.min.js'></script>
    <script type='text/javascript' src='/assets/js/common/message.js'></script>
    <script type='text/javascript' src='/assets/js/common/authen.js'></script>
</body>

</html>