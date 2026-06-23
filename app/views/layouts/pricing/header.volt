<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1">
    <title>{{pageInfo.title|default('vietnamgroove - Giá nhà đất')}}</title>
    <link rel="shortcut icon" href="/assets/images/icons/favicon.ico?v=1.1.0">
    <link rel='stylesheet' href='/assets/modules/landingpages-mkt/pricing/pc/css/main.css?ver={{version}}' type='text/css' media='all' />
    {%if (device == 'page-mobile') %}
        <link rel="stylesheet" type="text/css" href="/assets/css/svg-icons-lazy-mb.css?ver={{version}}" async>
        <link rel="stylesheet" type="text/css" href="/assets/css/simple-sidebar-mobile.css?ver={{version}}" async>
    {% endif %}
    <link rel="stylesheet" href="/assets/modules/landingpages-mkt/pricing/pc/css/header-footer-pc.css?ver={{version}}" />

    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
    <script src="/assets/plugins/bootstrapValidator/bootstrapValidator.js"></script>
    <script type="text/javascript" src="/assets/js/common/App.Feature.js"></script>
    <script type="text/javascript" src="/assets/js/common/App.UI.js"></script>

    <!-- META FOR FACEBOOK -->
	<meta name="description" content="{{pageInfo.description|default('vietnamgroove - Cổng thông tin, giao dịch nhà đất uy tín, sở hữu nguồn bất động sản chất lượng, đa dạng với thông tin minh bạch, được thẩm định đầy đủ rõ ràng và có thể giao dịch ngay.')}}">
	<meta name="author" content="vietnamgroove">
	<meta property="og:title" content="{{pageInfo.title|default('Giá nhà đất')}}" />
	<meta property="og:site_name" content="vietnamgroove" />
	<meta property="og:description" content="{{pageInfo.description}}" />
	<meta property="og:image" content="{{pageInfo.photo|default('https://vietnamgroove.vn/assets/images/fb-logo.png')}}" />
	<meta property="og:image:width" content="960" />
	<meta property="og:image:height" content="540" />
	<meta name="p:domain_verify" content="ad34dd0d88384df8beaa07b3af73f2d9" />
	<meta name="google-site-verification" content="4_HKqfoIddKoaxdo5dk_6Svc92neQb2auTysijdy6Ok" />
	<!-- END META FOR FACEBOOK -->
    <!-- Google Tag Manager -->
        <script>(function(w,d,s,l,i){w[l]=w[l]||[];w[l].push({'gtm.start':
        new Date().getTime(),event:'gtm.js'});var f=d.getElementsByTagName(s)[0],
        j=d.createElement(s),dl=l!='dataLayer'?'&l='+l:'';j.async=true;j.src=
        'https://www.googletagmanager.com/gtm.js?id='+i+dl;f.parentNode.insertBefore(j,f);
        })(window,document,'script','dataLayer','GTM-MH7WSC');</script>
    <!-- End Google Tag Manager -->
</head>

<body>
    <!-- Google Tag Manager (noscript) -->
    <noscript><iframe src="https://www.googletagmanager.com/ns.html?id=GTM-MH7WSC" height="0" width="0" style="display:none;visibility:hidden"></iframe></noscript>
    <!-- End Google Tag Manager (noscript) -->
    <div id="wrapper">
        {% if(device == "page-desktop") %}
            <div id="panel">
                <div class="container">
                    <div class="metas">
                        <a href="tel:*4663" class="a-hotline"></a>
                        <a href="mailto:cskh@vietnamgroove.com?Subject=Liên hệ">
                            <i class="ic ic-mail"></i> cskh@vietnamgroove.com
                        </a>
                    </div>
                </div>
            </div>
            <span class="menu-btn overlay"> </span>
        {% endif %}
        <header id="header" class="fixe" role="banner">
            <div class="container">
                <a href="/" id="logo"><img class="{{ device }}" src="/assets/images/ver-4/pc/new-logo-header.svg" alt="vietnamgroove"></a>
                <ul class="menu-top-header left" data-style="1">
                    <li class="children">
                        <a href="/mua/bat-dong-san/hcm"><span>Mua</span></a>
                        <ul class="ul-property">
                            <li class="bl-property house">
                                <p class="p-title">Nhà</p>
                                <p class="p-li"><a href="/mua/biet-thu/hcm">Biệt thự</a></p>
                                <p class="p-li"><a href="/mua/nha/hcm">Nhà riêng</a></p> 
                            </li>
                            <li class="bl-property project">
                                <p class="p-title">DỰ ÁN</p>
                                <p class="p-li"><a href="/mua/can-ho/hcm">Căn hộ</a></p>
                                <p class="p-li"><a href="/mua/can-ho-officetel/hcm">Officetel</a></p>
                                <p class="p-li"><a href="/mua/can-ho-studio/hcm">Studio</a></p>
                                <p class="p-li"><a href="/mua/biet-thu-du-an/hcm">Biệt thự</a></p>
                                <p class="p-li"><a href="/mua/can-ho-penthouse/hcm">Penthouse</a></p>
                                <p class="p-li"><a href="/mua/nha-lien-ke/hcm">Nhà liền kề</a></p>
                                <p class="p-li"><a href="/mua/can-ho-duplex/hcm">Duplex</a></p>
                                <p class="p-li"><a href="/mua/dat-nen-du-an/hcm">Đất nền</a></p>
                                <p class="p-li"><a href="/mua/can-ho-shophouse/hcm">Shophouse</a></p>
                            </li>
                            <li class="bl-property land">
                                <p class="p-title">ĐẤT</p>
                                <p class="p-li"><a href="/mua/dat-nen/hcm">Đất nền</a></p>
                                <p class="p-li"><a href="/mua/nha-xuong-nha-kho/hcm">Nhà xưởng - nhà kho</a></p>
                                <p class="p-li"><a href="/mua/dat-nong-nghiep/hcm">Đất nông nghiệp</a></p>
                            </li>
                        </ul>
                    </li>
                    <li class="children">
                        <a href="/thue/bat-dong-san/hcm"><span>Thuê</span></a>
                        <ul class="ul-property">
                            <li class="bl-property house">
                                <p class="p-title">Nhà</p>
                                <p class="p-li"><a href="/thue/biet-thu/hcm">Biệt thự</a></p>
                                <p class="p-li"><a href="/thue/nha/hcm">Nhà riêng</a></p>
                                <p class="p-li"><a href="/thue/phong-chung-cu/hcm">Phòng cho thuê</a></p>
                                <p class="p-li"><a href="/thue/can-ho-dich-vu/hcm">Căn hộ dịch vụ</a></p>
                                <p class="p-li"><a href="/thue/mat-bang/hcm">Mặt bằng</a></p>
                            </li>
                            <li class="bl-property project">
                                <p class="p-title">DỰ ÁN</p>
                                <p class="p-li"><a href="/thue/can-ho/hcm">Căn hộ</a></p>
                                <p class="p-li"><a href="/thue/can-ho-officetel/hcm">Officetel</a></p>
                                <p class="p-li"><a href="/thue/can-ho-studio/hcm">Studio</a></p>
                                <p class="p-li"><a href="/thue/can-ho-dich-vu-du-an/hcm">Căn hộ dịch vụ</a></p>
                                <p class="p-li"><a href="/thue/can-ho-penthouse/hcm">Penthouse</a></p>
                                <p class="p-li"><a href="/thue/biet-thu-du-an/hcm">Biệt thự</a></p>
                                <p class="p-li"><a href="/thue/can-ho-duplex/hcm">Duplex</a></p>
                                <p class="p-li"><a href="/thue/nha-lien-ke/hcm">Nhà liền kề</a></p>
                                <p class="p-li"><a href="/thue/can-ho-shophouse/hcm">Shophouse</a></p>
                            </li>
                            <li class="bl-property office">
                                <p class="p-title">VĂN PHÒNG</p>
                                <p class="p-li"><a href="/thue/van-phong/hcm">Văn phòng</a></p>
                            </li>
                            <li class="bl-property land">
                                <p class="p-title">ĐẤT</p>
                                <p class="p-li"><a href="/thue/dat-nen/hcm">Đất nền</a></p>
                                <p class="p-li"><a href="/thue/nha-xuong-nha-kho/hcm">Nhà xưởng - nhà kho</a></p>
                                <p class="p-li"><a href="/thue/dat-nong-nghiep/hcm">Đất nông nghiệp</a></p>                               
                            </li>
                        </ul>
                    </li>
                    <li><a href="/du-an/hcm"><span>Dự án</span></a></li>
                </ul>
                <div class="wrap-menu-header right">
                    <ul class="menu-top-header " data-style="1"> 
                        <li><a href="/tin-tuc"><span>Tin tức</span></a></li>
                        <li class="active"><a href="/gia-nha-dat/hcm">Giá nhà đất</a></li>
                        <li class="children">
                            <a href="/dich-vu"><span>Dịch vụ</span></a>
                            <ul>
                                <li><a href="/khuyen-mai">Thuê nhà miễn phí</a></li>
                                <li><a href="/thue-nha-sieu-toc">Thuê nhà siêu tốc</a></li>
                                <li><a href="/dich-vu">Dịch vụ 0Đ</a></li>
                            </ul>
                        </li>
                        <li><a href="/diem-giao-dich"><span>Điểm giao dịch</span></a></li>
                        <li><a href="/nghe-nghiep"><span>Tuyển dụng </span></a></li>
                    </ul>
                </div>
                {% if(device == "page-desktop") %}
                    <div class="group-header">
                        <div class="item">
                            <a href="/ky-gui-bds" class="btn">
                                Ký gửi BĐS
                            </a>
                        </div>
                        {% if (!user) %} 
                            <a class="item item-user" href="/tai-khoan">
                                <i class="ic ic-user"></i>
                            </a>
                        {% else %}
                            <a title="{{ user['name'] }}" style="margin-left: 10px; margin-right: 10px; color: #fff" 
                            href="javascript:;"  role="right" class="dropdown-toggle item item-user" id="dropdownMenuButton" data-toggle="dropdown">
                               <img style="border-radius: 100%;" src="{{ user['photo'] }}" width="30px" height="30px">
                            </a>
                            <ul style="right: 0; left: inherit" class="dropdown-menu" aria-labelledby="dropdownMenuButton">
                                <li><a class="dropdown-item" href="/tai-khoan">Tài khoản</a></li>
                                <li><a class="dropdown-item" href="/tin-dang">BĐS ký gửi</a></li>
                                <li><a class="dropdown-item" href="/bo-suu-tap">Bộ sưu tập</a></li>
                                <li><a class="dropdown-item" href="/bo-tim-kiem">Bộ tìm kiếm</a></li>
                                {% if(user['type_user'] == 4) %}
                                    <li><a class="dropdown-item" href="/quan-ly-khach-hang">Quản lý khách hàng</a></li>
                                {% endif %}
                                <li><a class="dropdown-item" href="javascript:;" onclick="userChangePass();">Đổi mật khẩu</a></li>
                                <li><a id="sign-out" class="dropdown-item" href="/dang-xuat">Đăng xuất</a></li>
                            </ul>
                        {% endif %}
                        <a class="item item-like active" href="/yeu-thich">
                            <span class="img">
                                <i class="ic ic-like"></i>
                                <span class="count number-cart" {{cartFav|length === 0 ? 'style="display:none;"' : ''}} >
                                    {{cartFav|length}}
                                </span>
                            </span>
                        </a>
                    </div>
                {% elseif (device == 'page-mobile') %}
                    <div class="group-header group-mobile">
                        <div class="item ">
                            <a href="/ky-gui-bds" class="btn btn-2">Ký gửi BĐS</a>
                        </div>
                    </div>
                {% endif %}
            </div>
        </header>
    <!-- End Mainmenu --> 

    <div class="wrap-menu-mb" >
        <div class="wrapul main">
            <div class="menu-head">
                <a href="/" class="logo"> <img src="/assets/modules/landingpages-mkt/pricing/pc/images/logo.png" alt=""></a>
                <span class="menu-btn x"><span></span></span>
            </div>
            <div class="inner">
                <ul class="menu nav-tabs"> 
                    <?php include 'include/mainmenu.php';?>
                </ul> 
            </div>
        </div> 
    </div>