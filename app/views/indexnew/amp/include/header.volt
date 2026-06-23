<amp-analytics type="googleanalytics">
    <script type="application/json">
        {
          "vars": {
            "account": "UA-67618034-1"
          },
          "triggers": {
            "trackPageview": {
              "on": "visible",
              "request": "pageview"
            }
          }
        }
    </script>
</amp-analytics>
<amp-sidebar id="sidebar" side="left" layout="nodisplay" aria-hidden="true" role="menu">
	<!-- sideBar menu scroll-->
	<div id="menufull" class="menufull">
		<div id="sidebar-wrapper" class="slider-scroll">
			<button type="reset" class="close-button " id="menu-button" on="tap:sidebar.toggle"></button>
			<ul class="sidebar-nav">
				<li class="li-1">
					<a href="/">Trang chủ</a>
				</li>
				<li class="li-2">
					<a href="/mua/nha/hcm" id="nav-mua">Mua</a>
				</li>
				<li class="li-3">
					<a href="/mua/nha/hcm" id="nav-ban">Bán</a>
				</li>
				<li class="li-12">
					<a href="/thue/can-ho/hcm" id="nav-ban">Thuê</a>
				</li>
				<li class="li-4">
					<a href="/moi-gioi" id="nav-moi-gioi">Hợp tác môi giới</a>
				</li>
				<li class="li-5">
					<a href="/dich-vu">Dịch vụ</a>
				</li>
				<li class="li-6">
					<a href="/tin-tuc">Tin tức</a>
				</li>
				<li class="li-7">
					<a href="/lien-he">Liên hệ</a>
				</li>
				<li class="li-8">
					<a href="/diem-giao-dich">Trung tâm giao dịch</a>
				</li>
				<li class="li-9">
					<a href="/nghe-nghiep">Tuyển dụng
						<span class="span-hot-recruitment">HOT</span>
					</a>
				</li>
				<li class="bl-aboutus">
					<a id="dropdown-about" href="/ve-vietnamgroove?src=menu_side">Về vietnamgroove</a>
				</li>
				<li class="li-10">
					<a href="/tro-giup?src=menu_side">Những câu hỏi thường gặp</a>
				</li>
			</ul>
			<div class="sidebar-devider"></div>
			<div class="bl-hotline">
				<p class="bl-inline title-hotline">Hotline:
				</p>
				<a href="tel:*4663" itemprop="telephone">
					<p class="phone">*4663</p>
				</a>
			</div>
			<div class="sidebar-devider"></div>
			<div class="bl-app">
				<p class="title-app">Tải ứng dụng</p>
				<a target="_blank" href="https://itunes.apple.com/us/app/apple-store/id1437366845?mt=8">
					<p class="p-app app-store"></p>
				</a>
				<a target="_blank" href="https://play.google.com/store/apps/details?id=vn.vietnamgroove.sam&hl=vi">
					<p class="p-app app-store-android"></p>
				</a>
			</div>
		</div>
	</div>
</amp-sidebar>

<header id="header" role="banner">
	<div class="container">
		<a href="/" id="logo">
			<amp-img src="/assets/images/ver-4/amp/logo.png" width="98" height="30" alt=""></amp-img>
		</a>

		<div class="group-header">
			<div class="item isearch">
				<a href="/mua/nha/hcm" class="btn-search " >
					<i class="icon-search"></i>
				</a>
			</div>
			<div class="item ">
				<a class="btn btn-2" href="/ky-gui-bds">Ký gửi BĐS</a>
			</div>
		</div>
	</div>
</header>

<!-- Putting amp-install-serviceworkwr below the fold -->
<amp-install-serviceworker src="https://vietnamgroove.vn/sw.js" data-iframe-src="https://vietnamgroove.vn/sw.html" layout="nodisplay"></amp-install-serviceworker>
