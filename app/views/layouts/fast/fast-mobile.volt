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
	<!-- Google Tag Manager -->
	<script>
		(function (w, d, s, l, i) {
			w[l] = w[l] || [];
			w[l].push({
				'gtm.start': new Date().getTime(),
				event: 'gtm.js'
			});
			var f = d.getElementsByTagName(s)[0],
				j = d.createElement(s),
				dl = l != 'dataLayer' ? '&l=' + l : '';
			j.async = true;
			j.src =
				'https://www.googletagmanager.com/gtm.js?id=' + i + dl;
			f.parentNode.insertBefore(j, f);
		})(window, document, 'script', 'dataLayer', 'GTM-MH7WSC');
	</script>
	<!-- End Google Tag Manager -->
    <script src="https://cdn.onesignal.com/sdks/OneSignalSDK.js" async=""></script>
    <script>
        var version = "{{ version }}";
        var keysGoogle = "{{ keysGoogle }}";
        var isLogin = false, userInfo = null;
        {% if(user) %}
            isLogin = true;
            userInfo = {{user}};
        {% endif %}
        var OneSignal = window.OneSignal || [];
        OneSignal.push(function() {
            OneSignal.init({
                appId: '{{ appId }}',
                autoRegister: true,
                notifyButton: {
                    enable: false
                },
                promptOptions: {
                    actionMessage: "Nhận thông tin mới nhất về Bất động sản từ vietnamgroove!",
                    acceptButtonText: "Đồng ý",
                    cancelButtonText: "Bỏ qua"
                }
            });
        });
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
	<!-- Google Tag Manager (noscript) -->
	<noscript>
		<iframe src="https://www.googletagmanager.com/ns.html?id=GTM-MH7WSC" height="0" width="0" style="display:none;visibility:hidden"></iframe>
	</noscript>
	<!-- End Google Tag Manager (noscript) -->
	<div id="wrapper">
		<span class="menu-btn overlay"></span>
		<header id="header" class="fixe" role="banner">
			<div class="container">
				<a href="/" id="logo">
					<img src="/assets/images/ver-4/pc/new-logo-header.svg" alt="logo">
				</a>
				<div class="wrap-menu-header mobile">
					<ul class="menu-top-header nav-tabs">
						<li id="li1" class="active li-head"><a href="#wrapper">Đăng ký</a></li>
						<li id="li2" class="li-head"><a href="#section1">Danh sách nhà thuê</a></li>
						<li id="li3" class="li-head"><a href="#section2">Giới thiệu</a></li>
						<li id="li4" class="li-head"><a href="#section3">Làm sao thuê ?</a></li>
					</ul>
				</div>
				<div class="group-header">
                    <a target="_blank" href="/ky-gui-bds" class="btn-news">Ký gửi BĐS</a>
					<div class="item imenu"><span class="menu-btn x"><span></span></span></div>
				</div>
			</div>
		</header>
		<!-- End Mainmenu -->

		<section class="l-visual l-visual--type1 {{ isset(device) ? device : '' }}" id="section0">
			<div class="c-banner1">
				<div class="container">
					<section class="c-banner1__box2">
						<div class="title1">
							<a class="title1__icon1" href="tel:*4663"><i class="icon icon-phone"></i></a>
							<h2 style="text-align: justify;">Đăng ký tìm nhà <span class="line1">siêu tốc!</span></h2>
						</div>
						<form id="neededFrm0" class="c-form1" action="">
							<div class="input-placeholder c-form1__info form-group">
								<input type="text" required class="required consultName" name="consultName"
									placeholder="Họ và tên (*)">
							</div>

							<div class="input-placeholder c-form1__info form-group">
								<input class="required consultPhone" type="text" name="consultPhone" required="true"
									placeholder="Số điện thoại (*)">
							</div>

							<div class="c-form1__info form-group">
								<div class="c-form1__info__select form-group">
									<select class="consultPrice" name="consultPrice">
                                        <option value="" data-min="0" data-max="0">Giá muốn thuê (*)</option>
                                        <option value="1" data-min="6000000" data-max="9000000">6-9 triệu</option>
                                        <option value="2" data-min="9000000" data-max="12000000">9-12 triệu</option>
                                        <option value="3" data-min="12000000" data-max="15000000">12-15 triệu</option>
                                        <option value="4" data-min="15000000" data-max="1000000000">Trên 15 triệu</option>
                                    </select>
									<i class="icon icon-down-arrow"></i>
								</div>
							</div>

							<div class="c-form1__info">
								
								<div class="dropdown dropdown-property">
								    <button class="btn dropdown-toggle" type="button" id="dropdown-property-rent" data-toggle="dropdown" aria-haspopup="true" aria-expanded="true">
								        Loại BĐS
								        <i class="icon icon-down-arrow"></i>
								    </button>

									<input type="text" class="consultPropertyTypeName" name="_request" value="" style="visibility: hidden;position: absolute;" />

								    <div class="dropdown-menu dropdown-menu-property" aria-labelledby="dropdown-property-rent">
								        <div class="panel-group" id="property-rent" role="tablist" aria-multiselectable="true">
											{% for cat in propertyTypes[2] %}
												<div class="panel panel-default">
													<div class="panel-heading" role="tab" id="heading{{cat.categoryTypeId}}">
														<h4 class="panel-title">
															<a role="button" class="propTypeHead" data-toggle="collapse" data-parent="#property-rent" href="#collapse{{cat.categoryTypeId}}" aria-expanded="false" aria-controls="collapse{{cat.categoryTypeId}}">{{cat.categoryTypeName}}</a>
														</h4>
													</div>
													<div id="collapse{{cat.categoryTypeId}}" class="panel-collapse collapse" role="tabpanel" aria-labelledby="heading{{cat.categoryTypeId}}">
														<div class="panel-body">
															<ul class="ul-check-radio i-radio">
																{% for propType in cat.propertyTypes %}
																	<li class="property-type-radio">
																		<input type="radio" data-cat-id="{{cat.categoryTypeId}}" name="consultPropertyTypeVal" class="propTypeVal{{propType.propertyTypeId}}" value="{{propType.propertyTypeId}}">
																		<label for="">{{propType.propertyTypeName}}</label>
																	</li>
																{% endfor %}
															</ul>
														</div>
													</div>
												</div>
											{% endfor %}
								        </div>
								    </div>
								</div>
							</div>

							<div class="c-form1__info">
								<div class="c-form1__info__select form-group">
									<select class="consultDistrict" name="consultDistrict">
										<option value="">Quận/Huyện (*)</option>
										{% for district in districtspop %}
										<option value="{{ district.districtId }}">
											{{ district.districtName }}
										</option>
										{% endfor %}
									</select>
									<i class="icon icon-down-arrow"></i>
								</div>
							</div>

							<button type="button" class="c-btn1" onclick="consultMe(event, 0);">
								<i class="icon icon-point"></i>
								<span>THAM GIA NGAY</span>
							</button>
						</form>
					</section>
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

		<main class="l-main">
			<!-- p-top1 -->
			<section id="section1" class="p-top1 group-ef lazy-hidden section-onepage">
				<div class="container">
					<div class="c-main-title1">
						<h3 class="efch-2 ef-img-r">DANH SÁCH</h3>
						<h2 class="efch-2 ef-img-r">Nhà cho thuê mới nhất
							<span id="currentDistrictName">{{ districtName }}</span>
						</h2>
					</div>

					<div class="p-top1__selects">
                        <div class="c-select1">
                            <select id="sort" name="sort" class="selectpicker" data-hide-disabled="true" data-actions-box="true" data-count-selected-text="Đã chọn" data-selected-text-format="">
                                <option {{ orderType == 1 ? 'selected' : '' }} value="1">Giá thấp đến cao</option>
                                <option {{ orderType == 2 ? 'selected' : '' }}  value="2">Giá cao đến thấp</option>
                                <option {{ orderType == 5 ? 'selected' : '' }}  value="5">Mới nhất</option>
                            </select>
                        </div>
						<div class="c-select1">
							<!-- select new-->
							<select title="Mức giá" id="selPrice" class="selectpicker" data-hide-disabled="true"
								data-actions-box="true" data-count-selected-text="Đã chọn"
								data-selected-text-format="count>1">
								<option value="0" data-min-price="0" data-max-price="0">Mức giá</option>
								<option {{ (options.minPrice == 6000000 and options.maxPrice == 9000000) ? 'selected' : '' }}
									value="0" data-min-price="6000000" data-max-price="9000000">6 triệu - 9 triệu
                                </option>
								<option
									{{ (options.minPrice == 9000000 and options.maxPrice == 12000000) ? 'selected' : '' }}
									value="3000000" data-min-price="9000000" data-max-price="12000000">9 triệu - 12 triệu
								</option>
								<option
									{{ (options.minPrice == 12000000 and options.maxPrice == 15000000) ? 'selected' : '' }}
									value="5000000" data-min-price="12000000" data-max-price="15000000">12 triệu - 15 triệu
								</option>
								<option
									{{ (options.minPrice == 15000000) ? 'selected' : '' }}
									value="15000000" data-min-price="15000000" data-max-price="10000000000">Trên 15 triệu
								</option>
							</select>
						</div>

						<div class="c-select1 filter-property mobile">
							<div class="dropdown dropdown-property">
							    <button class="btn dropdown-toggle" type="button" id="dropdown-filter-rent" data-toggle="dropdown" aria-haspopup="true" aria-expanded="true">
							        Loại BĐS
							    </button>
							    <div class="dropdown-menu dropdown-menu-property-filter" aria-labelledby="dropdown-filter-rent">
							        <div class="panel-group" id="filter-rent" role="tablist" aria-multiselectable="true">
										{% for cat in propertyTypes[2] %}
											<div class="panel panel-default">
												<div class="panel-heading" role="tab" id="heading{{cat.categoryTypeId}}filter">
													<h4 class="panel-title">
														<a role="button" class="propTypeHead" data-toggle="collapse" data-parent="#filter-rent" href="#collapse{{cat.categoryTypeId}}filter" aria-expanded="false" aria-controls="collapse{{cat.categoryTypeId}}filter">{{cat.categoryTypeName}}</a>
													</h4>
												</div>
												<div id="collapse{{cat.categoryTypeId}}filter" class="panel-collapse collapse" role="tabpanel" aria-labelledby="heading{{cat.categoryTypeId}}filter">
													<div class="panel-body">
														<ul class="ul-check-radio i-radio">
															{% for propType in cat.propertyTypes %}
																<li class="property-type-radio">
																	<input type="radio" data-cat-id="{{cat.categoryTypeId}}" name="selPropertyType" class="propTypeVal{{propType.propertyTypeId}}" data-prop-name="{{ slug(propType.propertyTypeName) }}" value="{{propType.propertyTypeId}}">
																	<label for="">{{propType.propertyTypeName}}</label>
																</li>
															{% endfor %}
														</ul>
													</div>
												</div>
											</div>
										{% endfor %}
							        </div>
							    </div>
							</div>
						</div>

						<div class="c-select1">
							<!-- select new-->
							<select title="Tp. Hồ Chí Minh" id="selDistrict" class="selectpicker"
								data-hide-disabled="true" data-actions-box="true" data-count-selected-text="Đã chọn"
								data-selected-text-format="count>1">
								<option value="1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24">Hồ Chí
									Minh</option>
								{% for index, district in districtspop %}
								<option value="{{ district.districtId }}"
									{{ intval(options.districtIds) == (district.districtId) ? "selected" : "" }}>
									{{ district.districtName }}</option>
								{% endfor %}
							</select>
							<!-- /select -->
						</div>

						<a class="c-btn1 btn1" title="filter" onclick="filterRent()">
							<img class="icon1" src="/assets/landing-pages/fast/images/property.png" alt="property">
						</a>
					</div>

					<section class="p-top1__list1">
						<!-- carousel -->
						<div class="row group-ef lazy-hidden c-row-list1">
							<div class="col-12">
								<div id="listingRents">
									{% include 'layouts/fast/_listing_item_container' with ["listings" : listings, 'type' : 'fast'] %}
								</div>
							</div>
						</div>
					</section>

					{% if total > 0 %}
					<div class="p-top1__btn1" id="view-all-filter">
						<a class="c-btn1 btn-outline" onclick="viewAll();">Xem tất cả</a>
					</div>
					{% endif %}
				</div>
			</section>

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
											<a target="_blank" class="info2__btn1" href="/diem-giao-dich">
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
									<a <?php echo ($i == 0 ? 'onclick="$(document).scrollTop(0);"' : '') ?>>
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
								'url'=>'http://www.tiepthigiadinhonlines.com/2020/02/vietnamgroovevn-ra-mat-dich-vu-thue-nha-sieu.html?m=1'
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

			<section id="booking" class="p-top5 group-ef lazy-hidden section-onepage">
				<div class="container">
					<h2>Bạn vẫn chưa tìm được nhà ưng ý?</h2>
					<p>Còn rất nhiều nhà riêng, căn hộ, chung cư chưa được đăng lên, hãy để vietnamgroove tư vấn chọn giúp bạn!
					</p>
					<a class="c-btn1 c-btn-popup1-js btn-modal" data-modal="popup-bottom">
						TƯ VẤN MIỄN PHÍ
					</a>
				</div>
			</section>
		</main>

		<div class="c-footer">
			<div class="container">
				<div class="c-footer__box1">
					<div class="box1 box1--type1">
						<section class="logo1">
							<a href="/"><img src="/assets/images/ver-4/pc/new-logo-footer.png" alt="logo-footer"></a>
						</section>
						<div class="text1">
							<p>vietnamgroove công ty dịch vụ BĐS hiện đại, cung cấp nguồn bất động sản an toàn, 100% được thẩm
								định pháp lý cho người dùng có nhu cầu mua, bán và thuê BĐS. </p>
							<p>Tầng 5, Tòa Nhà Flemington, Số 182, Lê Đại Hành, Phường 15, Quận 11, Thành phố Hồ Chí Minh</p>
							<a target="_blank" href="/diem-giao-dich">
								<p class="address1"><i class="icon icon-map2"></i>30 Trung tâm giao dịch của vietnamgroove</p>
							</a>
                            <a target="_blank" href="/chinh-sach-bao-mat">Chính sách bảo mật</a>
						</div>
					</div>

					<div class="box1 box1--type2">
						<div class="c-footer__title1">
							<h2>Danh sách thuê nhà</h2>
						</div>

						<div class="box1__c1">
							<ul class="list1">
								<?php for($i = 0; $i < 10; $i++): ?>
								<li>
									<a target="_blank" href="/thue-nha-sieu-toc?quan={{ (i + 1) }}">
										Quận <?php echo $i + 1; ?>
									</a>
								</li>
								<?php endfor; ?>
							</ul>

							<ul class="list1">
								<?php for($i = 10; $i < 12; $i++): ?>
								<li>
									<a target="_blank" href="/thue-nha-sieu-toc?quan={{ (i + 1) }}">
										Quận <?php echo $i + 1; ?>
									</a>
								</li>
								<?php endfor; ?>

								<li>
									<a target="_blank" href="/thue-nha-sieu-toc?quan=14">
										Quận Bình Thạnh
									</a>
								</li>

								<li>
									<a target="_blank" href="/thue-nha-sieu-toc?quan=16">
										Quận Phú Nhuận
									</a>
								</li>

								<li>
									<a target="_blank" href="/thue-nha-sieu-toc?quan=17">
										Quận Tân Bình
									</a>
								</li>

								<li>
									<a target="_blank" href="/thue-nha-sieu-toc?quan=18">
										Quận Tân Phú
									</a>
								</li>

								<li>
									<a target="_blank" href="/thue-nha-sieu-toc?quan=13">
										Quận Bình Tân
									</a>
								</li>
                                
                                <li>
									<a target="_blank" href="/thue-nha-sieu-toc?quan=23">
										Huyện Nhà Bè
									</a>
								</li>
                                
                                <li>
									<a target="_blank" href="/thue-nha-sieu-toc?quan=21">
										Huyện Hóc Môn
									</a>
								</li>
                                
                                <li>
									<a target="_blank" href="/thue-nha-sieu-toc?quan=22">
										Huyện Bình Chánh
									</a>
								</li>
							</ul>
						</div>
					</div>

					<div class="box1 box1--type3">
						<div class="c-footer__title1">
							<h2>Đăng ký để biết thêm thông tin từ vietnamgroove</h2>
						</div>

						<div class="c-form1__register">
							<form id="email-subcribe">
								<div class="form-group">
									<input type="text" class="textinput" name="email" placeholder="Địa chỉ email">
									<input type="button" class="c-btn1 btnSubscribeEmail" value="Đăng ký">
								</div>
							</form>
						</div>
						<span class="vietnamgroove-newsletter hidden"></span>

						<div class="link1">
							<div class="c-footer__title1">
								<h2>Link</h2>
							</div>
							<ul>
								<li>
									<a rel="nofollow" class="item" title="" target="_blank"
										href="https://www.facebook.com/vietnamgroovevietnam">
										<i class="icon-facebook"></i>
									</a>
								</li>
								<li>
									<a rel="nofollow" class="item" title="" target="_blank" href="https://zalo.me/310578488608053699">
										<i class="img1">
											<img src="/assets/landing-pages/fast/images/zalo.svg" alt="zalo"
												style="margin-top: 8px;">
										</i>
									</a>
								</li>
								<li>
									<a rel="nofollow" class="item" title="" target="_blank"
										href="https://www.linkedin.com/company/vietnamgroove">
										<i class="icon-linkedin"></i>
									</a>
								</li>
								<li>
									<a rel="nofollow" class="item" title="" target="_blank"
										href="https://www.youtube.com/channel/UCeIN3NL1ms3rSB6jWYUr19g?view_as=subscriber"">
										<i class=" icon-youtube"></i>
									</a>
								</li>
							</ul>
						</div>

						<div class="contact1">
							<span class="contact1__text">Liên hệ</span>
							<a href="tel:*4663">
								<span class="contact1__num"><i class="icon icon-phone"></i>*4663</span>
							</a>
						</div>
					</div>
				</div>
			</div>
		</div>
        <div class="row footer-contact">
			<div class="col-6 btn-modal" id="hotline" data-modal="popup-bottom-contact">
				<a class="phone">Gọi Lại Cho Tôi</a>
			</div>
			<div class="col-6">
                <a target="_blank" class="item item-chat chat" href="https://www.messenger.com/t/vietnamgroovevietnam">
					Chat Với vietnamgroove
				</a>
			</div>
		</div>
		<p class="c-copyright">2021 © Copyright vietnamgroove. All rights reserved.</p>
	</div>

	<div id="quickview" class="divmodal"></div>

	<div id="popup" class="divmodal">
		<span class="close-modal"></span>
		<div class="contentModal">
			<div class="innerModal news-single">
				<span class="close-modal"><i class="icon-close" aria-hidden="true"></i></span>
				<div class="row">
					<div class="col-12 c-popup">
						<h4 class="c-popup__title1">ĐẶT LỊCH XEM</h4>
						<div id="form-booking" class="c-form1">
							<div class="input-placeholder c-form1__info form-group">
								<input id="customer-name" type="text" name="name" required class="form-control"
									placeholder="Họ và tên (*)">
							</div>

							<div class="popup__item1">
								<div class="input-placeholder c-form1__info form-group">
									<input id="customer-phone" name="phone" required class="form-control" type="text"
										placeholder="Số điện thoại (*)">
								</div>
								<div class="c-form1__info form-group">
									<input id="customer-email" type="email" class="form-control" name="email"
										placeholder="Địa chỉ email">
								</div>
							</div>

							<div class="popup__item1">
								<div class="c-form1__info form-group">
									<div class="c-form1__info__select">
										<input title="Bạn vui lòng chọn trong 14 ngày gần nhất" type='text' class="form-control" name="date" id='dp2' placeholder="Chọn ngày" />
										<i class="icon icon-down-arrow"></i>
									</div>
								</div>
							</div>

							<button id="btnSendInfo" type="button" class="c-btn1">
								<i class="icon icon-point"></i>
								<span>GỬI THÔNG TIN</span>
							</button>
						</div>
					</div>
				</div>

			</div>
		</div>
	</div>

	<div id="popup-bottom" class="divmodal popup-property mobile">
		<span class="close-modal"></span>
		<div class="contentModal">
			<div class="innerModal news-single">
				<span class="close-modal"><i class="icon-close" aria-hidden="true"></i></span>

				<div class="row">
					<div class="col-12 c-popup">
						<h4 class="c-popup__title1">TƯ VẤN MIỄN PHÍ</h4>
						<form id="neededFrm1" class="c-form1" action="">
							<div class="input-placeholder c-form1__info form-group">
								<input type="text" required class="required consultName" name="consultName"
									placeholder="Họ và tên (*)">
								<!-- <div class="placeholder">Họ và tên <span>*</span> </div> -->
							</div>

							<div class="popup__item1">
								<div class="input-placeholder c-form1__info form-group">
									<input required class="required consultPhone" name="consultPhone" type="text"
										placeholder="Số điện thoại (*)">
									<!-- <div class="placeholder">Số điện thoại <span>*</span> </div> -->
								</div>

								<div class="c-form1__info form-group">
									<div class="c-form1__info__select form-group">
                                        <select class="consultPrice" name="consultPrice">
                                            <option value="" data-min="0" data-max="0">Giá muốn thuê (*)</option>
                                            <option value="1" data-min="6000000" data-max="9000000">6-9 triệu</option>
                                            <option value="2" data-min="9000000" data-max="12000000">9-12 triệu</option>
                                            <option value="3" data-min="12000000" data-max="15000000">12-15 triệu</option>
                                            <option value="4" data-min="15000000" data-max="1000000000">Trên 15 triệu</option>
                                        </select>
                                        <i class="icon icon-down-arrow"></i>
                                    </div>
								</div>
							</div>

							<div class="popup__item1">
								<div class="c-form1__info">
									<div class="c-form1__info__select">
										<div class="dropdown dropdown-property">
										    <button class="btn dropdown-toggle" type="button" id="dropdown-popup-rent" data-toggle="dropdown" aria-haspopup="true" aria-expanded="true">
										        Loại BĐS
										        <i class="icon icon-down-arrow"></i>
										    </button>
										    <div class="dropdown-menu dropdown-menu-property-consult" aria-labelledby="dropdown-popup-rent">
										        <div class="panel-group" id="popup-property-rent" role="tablist" aria-multiselectable="true">
										            {% for cat in propertyTypes[2] %}
														<div class="panel panel-default">
															<div class="panel-heading" role="tab" id="heading{{cat.categoryTypeId}}consult">
																<h4 class="panel-title">
																	<a role="button" class="propTypeHead" data-toggle="collapse" data-parent="#popup-property-rent" href="#collapse{{cat.categoryTypeId}}consult" aria-expanded="false" aria-controls="collapse{{cat.categoryTypeId}}consult">{{cat.categoryTypeName}}</a>
																</h4>
															</div>
															<div id="collapse{{cat.categoryTypeId}}consult" class="panel-collapse collapse" role="tabpanel" aria-labelledby="heading{{cat.categoryTypeId}}consult">
																<div class="panel-body">
																	<ul class="ul-check-radio i-radio">
																		{% for propType in cat.propertyTypes %}
																		<li class="property-type-radio">
																			<input type="radio" data-cat-id="{{cat.categoryTypeId}}" name="consultPropertyTypeVal" class="propTypeVal{{propType.propertyTypeId}}" value="{{propType.propertyTypeId}}">
																			<label for="">{{propType.propertyTypeName}}</label>
																		</li>
																		{% endfor %}
																	</ul>
																</div>
															</div>
														</div>
													{% endfor %}
										        </div>
										    </div>
										</div>
									</div>
								</div>
								<div class="c-form1__info">
									<div class="c-form1__info__select form-group">
										<select class="consultDistrict" name="consultDistrict">
											<option value="">Quận/Huyện (*)</option>
											{% for district in districtspop %}
											<option value="{{ district.districtId }}">
												{{ district.districtName }}
											</option>
											{% endfor %}
										</select>
										<i class="icon icon-down-arrow"></i>
									</div>
								</div>
							</div>

							<button type="button" class="c-btn1" onclick="consultMe(event, 1);">
								<i class="icon icon-point"></i>
								<span>GỬI THÔNG TIN</span>
							</button>
						</form>
					</div>
				</div>
			</div>
		</div>
	</div>
                                        
    <div id="popup-bottom-contact" class="divmodal">
		<span class="close-modal"></span>
		<div class="contentModal">
			<div class="innerModal news-single">
				<span class="close-modal"><i class="icon-close" aria-hidden="true"></i></span>
				<div class="row">
					<div class="col-12 c-popup">
						<h4 class="c-popup__title1">Gọi Lại Cho Tôi</h4>
                        <p class="text-center">Nhân viên tư vấn vietnamgroove sẽ liên hệ để hỗ trợ bạn tìm nhà ưng ý</p>
						<form id="neededFrm2" class="c-form1" action="">
							<div class="input-placeholder c-form1__info form-group">
								<input type="text" required class="required consultName" name="consultName" placeholder="Họ và tên (*)">
							</div>

							<div class="popup__item1">
								<div class="input-placeholder c-form1__info form-group">
									<input required class="required consultPhone" name="consultPhone" type="text" placeholder="Số điện thoại (*)">
								</div>

								<div class="c-form1__info form-group">
									<input type="email" class="consultEmail" name="consultEmail" placeholder="Địa chỉ email">
								</div>
							</div>

							<div class="popup__item1">
								<div class="c-form1__info">
									<div class="c-form1__info__select">
										<select class="consultPropertyType">
											{% for index, propertyType in propertyTypes[2] if index > 0 %}
                                                <option value="{{ propertyType.propertyTypeId }}"
                                                    {{ index == 2 ? 'selected' : '' }}>{{ propertyType.propertyTypeName }}
                                                </option>
											{% endfor %}
										</select>
										<i class="icon icon-down-arrow"></i>
									</div>
								</div>
								<div class="c-form1__info">
									<div class="c-form1__info__select form-group">
										<select class="consultDistrict" name="consultDistrict">
											<option value="">Quận/Huyện (*)</option>
											{% for district in districtspop %}
                                                <option value="{{ district.districtId }}">
                                                    {{ district.districtName }}
                                                </option>
											{% endfor %}
										</select>
										<i class="icon icon-down-arrow"></i>
									</div>
								</div>
							</div>

							<div class="text-center">
								<button type="button" class="register-form" onclick="consultMe(event, 2);">
									<span>Đăng Ký</span>
								</button>
							</div>
                            <button type="button" class="register-form btn-modal hidden" data-modal="popup-success">test popup thành công</button>
						</form>
					</div>
				</div>
			</div>
		</div>
	</div>

	<div id="successModal" class="divmodal">
		<span class="close-modal"></span>
		<div class="contentModal">
			<div class="innerModal news-single">
				<span class="close-modal"><i class="icon-close" aria-hidden="true"></i></span>
				<div class="container max500 middle">
					<div class="contentModal text-center">
						<p><img src="/assets/landing-pages/fast/images/svg/success.svg"></p>
						<h2>Đặt lịch thành công</h2>
						<a class="c-btn1 btn1 btn-icon" href="/"><i class="icon-home"></i> Về trang chủ</a>
					</div>
				</div>
			</div>
		</div>
	</div>
                                        
    <div id="popup-success" class="divmodal">
		<span class="close-modal"></span>
		<div class="contentModal">
			<div class="innerModal news-single">
				<div class="container max500 middle">
					<div class="contentModal text-center">
						<img src="/assets/modules/landingpages-mkt/fast/images-mb/sha-pe.png">
						<p>Chúng tôi sẽ liên hệ với bạn trong thời gian sớm nhất</p>
						<a class="c-btn1 btn1 btn-icon" href="/thue-nha-sieu-toc">Trở về</a>
					</div>
				</div>
			</div>
		</div>
	</div>

	<div class="modal modal-popup modal-message" id="modal-done" tabindex="-1" role="dialog">
		<div class="modal-dialog coming-custom-dialog" role="document">
			<div class="text-center modal-content">
				<div class="text-center modal-body">
					<button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
					<p>Chúc mừng bạn đã đặt lịch xem thành công!</p>
				</div>
			</div>
		</div><!-- /.modal-dialog -->
	</div><!-- /.modal -->
    
    <div class="modal modal-popup" id="popup-modal-error" tabindex="-1" role="dialog">
		<div class="modal-dialog" role="document">
			<div class="modal-content">
				<button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
				<div class="modal-body text-center">
	                <img src="/assets/modules/detail/images/ic-error-detail.svg">
	                <p>Có lỗi xảy ra trong quá trình ghi nhận. Bạn vui lòng liên hệ với <br> chúng tôi để được tư vấn thêm!</p>
	                <div class="form-info-detail text-center">
                        <a target="_blank" href="http://m.me/vietnamgroovevietnam/?ref=error-popup"><button class="btn btn-popup">Liên hệ chúng tôi</button></a>
	                </div>
	            </div>
			</div>
		</div>
	</div>
    
    {% include "layouts/modal/modal_user_mobile.volt" %}
    
	<div id="loadding-ajax" style="display: none;">
		<img src="/assets/images/loading.svg">
		<div class="text">Đang tải...</div>
	</div>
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
    <script src="//static.accesstrade.vn/js/trackingtag/tracking.min.js"></script>
    <script type="text/javascript">
        AT.init({"campaign_id":1106, "is_reoccur": 1,"is_lastclick": 1} );
        AT.track();
    </script>
</body>

</html>