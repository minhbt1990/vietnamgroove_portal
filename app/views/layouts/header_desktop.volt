<!DOCTYPE HTML>
<html lang="vi">
<html prefix="og: http://ogp.me/ns#">
<head prefix="og: http://ogp.me/ns# fb: http://ogp.me/ns/fb# medium-com: http://ogp.me/ns/fb/medium-com#">
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
    <meta charset="utf-8">
    <meta name="google" content="notranslate" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta property="fb:app_id" content="437726473074188" />
    <meta http-equiv="imagetoolbar" content="no" />
    <title>{{pageInfo.title|default('Mua bán nhà đất, mua bán bất động sản nhà phố')}}</title>
    {% if url_amp %}
        <!-- amp -->
        <link rel="amphtml" href="{{ url_amp }}" />
    {% endif %}
    {% if url_active =='trang-chu' %}
        <meta name="description" content="{{pageInfo.description|default('vietnamgroove - Cổng thông tin, giao dịch nhà đất uy tín, sở hữu nguồn bất động sản chất lượng, đa dạng với thông tin minh bạch, được thẩm định đầy đủ rõ ràng và có thể giao dịch ngay.')}}">
    {% else %}
        <meta name="description" content="{{pageInfo.description|default('vietnamgroove - Cổng thông tin, giao dịch nhà đất uy tín, sở hữu nguồn bất động sản chất lượng, đa dạng với thông tin minh bạch, được thẩm định đầy đủ rõ ràng và có thể giao dịch ngay')}}">
    {% endif %}
    <link rel="manifest" href="/assets/js/_manifest-pc.json" data-pwa-version="set_by_pwa.js?ver={{version}}">
    <script type="application/ld+json">
        {
            "@context": "http://schema.org",
            "@type": "Organization",
            "name": "vietnamgroove",
            "url": "https://vietnamgroove.vn",
            "logo": "https://vietnamgroove.vn/assets/images/ver-4/pc/new-logo-footer.png",
            "contactPoint" : [{
                "@type" : "ContactPoint",
                "telephone" : "*4663",
                "email":"cskh@vietnamgroove.com",
                "contactType" : "customer service",
                "url":"https://vietnamgroove.vn/lien-he",
                "availableLanguage":"Vietnamese, English"
            }],
            "sameAs" : [
                "https://www.facebook.com/vietnamgroovevietnam",
                "https://www.youtube.com/channel/UCeIN3NL1ms3rSB6jWYUr19g",
                "https://www.linkedin.com/company/vietnamgroove/",
                "https://zalo.me/310578488608053699"
            ]
        }
    </script>
    <script type="application/ld+json">
        {
            "@context": "https://schema.org",
            "@type":"Webpage",
            "url":"https://<?php echo $_SERVER['HTTP_HOST']; ?><?php echo parse_url( preg_replace('/\/p\d{1,}/','',$_SERVER['REQUEST_URI']), PHP_URL_PATH ); ?>",
            "name": "{{pageInfo.title}}",
            "description":"{{pageInfo.description}}",
            "publisher":{
                "@type":"Organization",
                "name":"vietnamgroove",
                "url":"https://vietnamgroove.vn/"
            }
        }
    </script>
    {% if(isSearchSchema) %}
        <script type="application/ld+json">
            {
                "@context": "https://schema.org",
                "@type": "WebSite",
                "url": "https://vietnamgroove.vn",
                "potentialAction": {
                    "@type": "SearchAction",
                    "target": {
                    "@type": "EntryPoint",
                    "urlTemplate": "https://<?php echo $_SERVER['HTTP_HOST']; ?>{{urlSchema}}{{'?q={'~querySchema~'}'}}"
                    },
                "query-input": "required name={{querySchema}}"
                }
            }
        </script>
    {% endif %}
    {% if(isHome) %}
        <script type="application/ld+json">
            {
                "@context": "http://schema.org",
                "@type": "LocalBusiness",
                "image": "https://vietnamgroove.vn/assets/images/ver-4/pc/new-logo-footer.png",
                "@id": "https://vietnamgroove.vn/",
                "name": "vietnamgroove.vn",
                "telephone": "*4663",
                "priceRange": "$$$",
                "address":
                    {
                        "streetAddress":"Tầng 5, Tòa Nhà Flemington, Số 182, Lê Đại Hành, Phường 15, Quận 11",
                        "addressLocality":"Hồ Chí Minh",
                        "postalCode": "70000",
                        "addressCountry":"Việt Nam"
                    },
                "openingHoursSpecification": {
                    "@type": "OpeningHoursSpecification",
                    "dayOfWeek": [
                        "Monday",
                        "Tuesday",
                        "Wednesday",
                        "Thursday",
                        "Friday",
                        "Saturday",
                        "Sunday"],
                    "opens": "00:00",
                    "closes": "23:59"
                }
            }
        </script>
    {% endif %}
    {% if(isSearch) %}
        <script type="application/ld+json">
            {
                "@context": "https://schema.org",
                "@type": "BreadcrumbList",
                "itemListElement": [
                    {
                        "@type": "ListItem",
                        "position": 1,
                        "item": {
                            "@id":"https://vietnamgroove.vn/",
                            "name": "Home"
                        }
                    },
                    {% for index, item in breadcrumbs if index > 0 %}
                        {% if !loop.last %}
                            {
                                "@type": "ListItem",
                                "position": {{ index+1 }},
                                "item": {
                                    "@id": "https://vietnamgroove.vn{{ item['href'] }}",
                                    "name": "{{ item['text'] }}"
                                }
                            },
                        {% else %}
                            {
                                "@type": "ListItem",
                                "position": {{ index+1 }},
                                "item": {
                                    "@id": "https://vietnamgroove.vn{{ item['href'] }}",
                                    "name": "{{ item['text'] }}"
                                }
                            }
                        {% endif %}
                    {% endfor %}
                ]
            }
        </script>
    {% endif %}
    {% if(isDetail) %}
        <script type="application/ld+json">
            {
                "@context": "https://schema.org",
                "@type": "BreadcrumbList",
                "itemListElement": [
                    {
                        "@type": "ListItem",
                        "position": 1,
                        "item": {
                            "@id":"https://vietnamgroove.vn/",
                            "name": "Home"
                        }
                    },
                    {% for index, item in breadcrumbs if index > 0 %}
                        {% if !loop.last %}
                            {
                                "@type": "ListItem",
                                "position": {{ index+1 }},
                                "item": {
                                    "@id": "https://vietnamgroove.vn{{ item['href'] }}",
                                    "name": "{{ item['text'] }}"
                                }
                            },
                        {% else %}
                            {
                                "@type": "ListItem",
                                "position": {{ index+1 }},
                                "item": {
                                    "@type":"WebPage",
                                    "@id": "https://<?php echo $_SERVER['HTTP_HOST']; ?>{{uri}}",
                                    "name": "{{ listing.title }}"
                                }
                            }
                        {% endif %}
                    {% endfor %}
                ]
            }
        </script>
    {% endif %}
    <!-- Google Tag Manager -->
        <script>(function(w,d,s,l,i){w[l]=w[l]||[];w[l].push({'gtm.start':
        new Date().getTime(),event:'gtm.js'});var f=d.getElementsByTagName(s)[0],
        j=d.createElement(s),dl=l!='dataLayer'?'&l='+l:'';j.async=true;j.src=
        'https://www.googletagmanager.com/gtm.js?id='+i+dl;f.parentNode.insertBefore(j,f);
        })(window,document,'script','dataLayer','GTM-MH7WSC');</script>
    <!-- End Google Tag Manager -->
    <meta content="vietnamgroove - Cổng thông tin, giao dịch nhà đất uy tín, sở hữu nguồn bất động sản chất lượng, đa dạng với thông tin minh bạch, được thẩm định đầy đủ rõ ràng và có thể giao dịch ngay"/>
    <meta name="keywords" content="{{pageInfo.keywords|default('')}}">
    <meta name="author" content="vietnamgroove">
    {% include 'index/_meta_pagination_block.volt' %}
    <meta property="og:title" content="{{pageInfo.title|default('vietnamgroove.vn - Mua bán bất động sản nhà phố')}}" />
    <meta property="og:site_name" content="vietnamgroove"/>
    <meta property="og:description" content="{{ pageInfo.description|default('Thông tin tin cậy - Giao dịch dễ dàng. Xem ngay!') }}" />
    <meta property="og:image" content="{{ pageInfo.photo|default('https://vietnamgroove.vn/assets/images/fb-logo.png') }}" />
    <meta property="og:image:secure_url" content="{{pageInfo.photo|default('https://vietnamgroove.vn/assets/images/fb-logo.png')}}" />
    <meta property="og:image:width" content="960">
    <meta property="og:image:height" content="540">
    <meta name="p:domain_verify" content="ad34dd0d88384df8beaa07b3af73f2d9"/>
    <meta name="google-site-verification" content="4_HKqfoIddKoaxdo5dk_6Svc92neQb2auTysijdy6Ok" />
    <meta name="theme-color" content="#ffffff">
    {% if(isDetail) is not defined or true %}
        {% if (isNotIndex is defined or env!='PRODUCTION')%}
            <meta name="robots" content="NOINDEX,NOFOLLOW">
        {% else %}
            <meta name="robots" content="INDEX,FOLLOW">
        {% endif %}
    {% endif %}
    <meta content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" name="viewport">
    <link rel="canonical" href="https://<?php echo $_SERVER['HTTP_HOST']; ?><?php echo parse_url( preg_replace('/\/p\d{1,}/','',$_SERVER['REQUEST_URI']), PHP_URL_PATH ); ?>" />
    <link rel="shortcut icon" type="image/x-icon" href="/assets/images/icons/favicon.ico?v=2.2">
    <link rel="apple-touch-icon" href="/assets/images/icons/favicon.ico?v=2.2">
    <link rel="apple-touch-icon-precomposed" href="/assets/images/icons/favicon.ico?v=2.2">
    <link rel="dns-prefetch" href="//www.googletagmanager.com/" />
    <link rel="dns-prefetch" href="//www.google-analytics.com/" />
    <link rel="dns-prefetch" href="//www.stats.g.doubleclick.net/" />
    <script src="https://vietnamgroove.vn/assets/js/pwa-pc.js?ver={{version}}" defer></script>
    <link rel="stylesheet" href="{{ pageCss }}?ver={{version}}" async/>
    
    <script src="https://cdn.onesignal.com/sdks/OneSignalSDK.js" defer></script>
    <script>
        var version = "{{ version }}";
        var keysGoogle = "{{ keysGoogle }}";
        var sessionToken = "{{ sessionToken }}";
        var isLogin = false, userInfo = null, insider_object = null;
        var device = "{{ device }}";
        {% if(user) %}
            isLogin = true;
            userInfo = {{user ? user|json_encode : null}};
            insider_object = {{ insider_object ? insider_object|json_encode : null}};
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
<body itemscope="" itemtype="http://schema.org/Website" class="{{ isset(device) ? device : '' }} {{ url_active }} {{ is_page }} {{ ua }}">
    <script type="text/javascript">
        var url_active  = "{{ url_active }}";
    </script>
    <!-- Google Tag Manager (noscript) -->
    <noscript><iframe src="https://www.googletagmanager.com/ns.html?id=GTM-MH7WSC" height="0" width="0" style="display:none;visibility:hidden"></iframe></noscript>
    <!-- End Google Tag Manager (noscript) -->
    {% if !closeApp and isIpad %}
        <!-- layout 1 header -->
        <div class="download-app app-1">
            <div class="bl-app-info">
                <a class="a-close" onclick="closeApp();"></a>
                <img src="/assets/images/ver-4/pc/ic-location.png" alt="" width="53" />
                <div class="bl-left">
                    <h3>vietnamgroove - Dịch vụ BĐS</h3>
                    <p class="p-text">Tìm BĐS nhanh hơn - chính xác hơn</p>
                    <p class="p-stars">
                        4,5 <img src="/assets/images/ver-4/pc/stars.png" alt="" width="85" /> (94 lượt đánh giá)
                    </p>
                    <div class="bl-btn">
                        <a href="{{ device_os == 'ios' ? 'https://itunes.apple.com/us/app/vietnamgroove-dịch-vụ-bất-động-sản/id1437366845?ls=1&mt=8' : 'https://play.google.com/store/apps/details?id=vn.vietnamgroove.sam' }}" class="btn btn-download">Tải Về</a>
                    </div>
                </div>
            </div>
        </div>
	{% endif %}
    <div id="wrapper">
        <div id="panel">
            <div class="container">
                <div class="meta">
                    <a href="tel:*4663" class="a-hotline"></a>
                    <a href="mailto:cskh@vietnamgroove.com?Subject=Liên hệ">
                        <i class="ic ic-mail"></i> cskh@vietnamgroove.com
                    </a>
                </div>
            </div>
        </div>
        <header id="header" class="fixe" role="banner">
            <div class="container">
                <a href="/" id="logo"><img {{ isIpad ? 'class="logo-ipad"' : '' }} src="/assets/images/ver-4/pc/new-logo-header.svg" alt="vietnamgroove"></a>
                <ul class="menu-top-header left" data-style="1">
                    <li class="children purchase">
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
                                <p class="p-li"><a href="/mua/shophouse/hcm">Shophouse</a></p>
                                <p class="p-li"><a href="/mua/shophouse-chan-de/hcm">Shophouse chân đế</a></p>
                            </li>
                            <li class="bl-property land">
                                <p class="p-title">ĐẤT</p>
                                <p class="p-li"><a href="/mua/dat-nen/hcm">Đất nền</a></p>
                                <p class="p-li"><a href="/mua/nha-xuong-nha-kho/hcm">Nhà xưởng - nhà kho</a></p>
                                <p class="p-li"><a href="/mua/dat-nong-nghiep/hcm">Đất nông nghiệp</a></p>
                            </li>
                        </ul>
                    </li>
                    <li class="children rent">
                        <a href="/thue/bat-dong-san/hcm"><span>Thuê</span></a>
                        <ul class="ul-property">
                            <li class="bl-property house">
                                <p class="p-title">Nhà</p>
                                <p class="p-li"><a href="/thue/biet-thu/hcm">Biệt thự</a></p>
                                <p class="p-li"><a href="/thue/nha/hcm">Nhà riêng</a></p>
                                <p class="p-li"><a href="/thue/phong-rieng/hcm">Phòng cho thuê</a></p>
                                <p class="p-li"><a href="/thue/can-ho-dich-vu/hcm">Căn hộ dịch vụ</a></p>
                                <p class="p-li"><a href="/thue/mat-bang/hcm">Mặt bằng</a></p>
                            </li>
                            <li class="bl-property project">
                                <p class="p-title">DỰ ÁN</p>
                                <p class="p-li"><a href="/thue/can-ho/hcm">Căn hộ</a></p>
                                <p class="p-li"><a href="/thue/phong-chung-cu/hcm">Phòng cho thuê</a></p>
                                <p class="p-li"><a href="/thue/can-ho-officetel/hcm">Officetel</a></p>
                                <p class="p-li"><a href="/thue/can-ho-studio/hcm">Studio</a></p>
                                <p class="p-li"><a href="/thue/can-ho-dich-vu-du-an/hcm">Căn hộ dịch vụ</a></p>
                                <p class="p-li"><a href="/thue/can-ho-penthouse/hcm">Penthouse</a></p>
                                <p class="p-li"><a href="/thue/biet-thu-du-an/hcm">Biệt thự</a></p>
                                <p class="p-li"><a href="/thue/can-ho-duplex/hcm">Duplex</a></p>
                                <p class="p-li"><a href="/thue/nha-lien-ke/hcm">Nhà liền kề</a></p>
                                <p class="p-li"><a href="/thue/shophouse/hcm">Shophouse</a></p>
                                <p class="p-li"><a href="/thue/shophouse-chan-de/hcm">Shophouse chân đế</a></p>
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
                    <li><a href="/du-an-noi-bat"><span>Dự án</span></a></li>
                </ul>
                <div class="wrap-menu-header right">
                    <div class="group-header">
                        <div class="item">
                            <a href="/ky-gui-bds" class="btn">
                                Ký gửi BĐS
                            </a>
                        </div>
                        {% if (!user) %}
                            <a class="item item-user" data-toggle="modal" data-target="#popup-login">
                                <i class="ic ic-user"></i>
                            </a>
                        {% else %}
                            <a title="{{ user['name'] }}" href="javascript:;"  role="right" class="item item-user" id="dropdownMenuButton" data-toggle="dropdown">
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
                                <li><a class="dropdown-item" href="/tai-khoan/thong-bao">Cài đặt</a></li>
                                <li><a id="sign-out" class="dropdown-item" href="javascript:;">Đăng xuất</a></li>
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
                        <div href="#menu-toggle" id="menu-toggle" class="item imenu">
                            <span class="menu-btn x"><span></span></span> 
                        </div>
                    </div>
                    <ul class="menu-top-header " data-style="1"> 
                        <li><a href="/tin-tuc"><span>Tin tức</span></a></li>
                        <li><a href="/gia-nha-dat/hcm">Giá nhà đất</a></li>
                        <li class="children">
                            <a href="/dich-vu"><span>Dịch vụ</span></a>
                            <ul>
                                <li><a href="/thue-nha-sieu-toc">Thuê nhà siêu tốc</a></li>
                                <li><a href="/dich-vu">Dịch vụ 0Đ</a></li>
                                <li><a href="/quy-hoach" target="_blank" class="improve-pricing">Tra cứu quy hoạch & giá sơ bộ</a></li>
                            </ul>
                        </li>
                        <li><a href="/diem-giao-dich"><span>Điểm giao dịch</span></a></li>
                        <li><a href="/nghe-nghiep"><span>Tuyển dụng </span></a></li>
                    </ul>
                </div>
            </div>
        </header>
        
        <!-- Sidebar -->
        <div class="bg-slider-menu">
            <i id='close-nav' class="a-close"></i>
            {% if(isHome) %}
                <div id="sidebar-wrapper" class="slider-no-scroll">
            {% else %}
                <div id="sidebar-wrapper" class="slider-scroll">
            {% endif %}
                <ul class="sidebar-nav">
                    <li class="li-1"><a href="/" id="">Trang chủ</a></li>
                    <li class="li-2 dropdown">
                        <div class="dropdown-child">
                            <a class="dropdown-toggle text-other a-type" data-toggle="dropdown" data-hover="dropdown" aria-expanded="false">Mua</a>
                            <div class="dropdown-menu sub-menu">
                                <div class="bl-property house">
                                    <p class="p-title">Nhà</p>
                                    <p class="p-li"><a href="/mua/biet-thu/hcm">Biệt thự</a></p>
                                    <p class="p-li"><a href="/mua/nha/hcm">Nhà riêng</a></p> 
                                </div>
                                <div class="bl-property project">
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
                                </div>
                                <div class="bl-property land">
                                    <p class="p-title">ĐẤT</p>
                                    <p class="p-li"><a href="/mua/dat-nen/hcm">Đất nền</a></p>
                                    <p class="p-li"><a href="/mua/nha-xuong-nha-kho/hcm">Nhà xưởng - nhà kho</a></p>
                                    <p class="p-li"><a href="/mua/dat-nong-nghiep/hcm">Đất nông nghiệp</a></p>
                                </div>
                            </div>
                        </div>
                    </li>
                    <li class="li-12 dropdown">
                        <div class="dropdown-child">
                            <a class="dropdown-toggle text-other a-type" data-toggle="dropdown" data-hover="dropdown" aria-expanded="false">Thuê</a>
                            <div class="dropdown-menu sub-menu">
                                <div class="bl-property house">
                                    <p class="p-title">Nhà</p>
                                    <p class="p-li"><a href="/thue/biet-thu/hcm">Biệt thự</a></p>
                                    <p class="p-li"><a href="/thue/nha/hcm">Nhà riêng</a></p>
                                    <p class="p-li"><a href="/thue/phong-chung-cu/hcm">Phòng cho thuê</a></p>
                                    <p class="p-li"><a href="/thue/can-ho-dich-vu/hcm">Căn hộ dịch vụ</a></p>
                                    <p class="p-li"><a href="/thue/mat-bang/hcm">Mặt bằng</a></p>
                                </div>
                                <div class="bl-property project">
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
                                </div>
                                <div class="bl-property office">
                                    <p class="p-title">VĂN PHÒNG</p>
                                    <p class="p-li"><a href="/thue/van-phong/hcm">Văn phòng</a></p>
                                </div>
                                <div class="bl-property land">
                                    <p class="p-title">ĐẤT</p>
                                    <p class="p-li"><a href="/thue/dat-nen/hcm">Đất nền</a></p>
                                    <p class="p-li"><a href="/thue/nha-xuong-nha-kho/hcm">Nhà xưởng - nhà kho</a></p>
                                    <p class="p-li"><a href="/thue/dat-nong-nghiep/hcm">Đất nông nghiệp</a></p>                               
                                </div>
                            </div>
                        </div>
                    </li>
                    <li class="li-3"><a href="/du-an-noi-bat" id="nav-du-an">Dự án</a></li>
                    <li class="li-6"><a href="/tin-tuc">Tin tức</a></li>
                    <li class="li-15"><a href="/gia-nha-dat/hcm">Giá nhà đất</a></li>
                    <li class="li-5 dropdown">
                        <div class="dropdown-child">
                            <a class="dropdown-toggle text-other a-type" data-toggle="dropdown" data-hover="dropdown" aria-expanded="false">Dịch vụ</a>
                            <ul class="dropdown-menu sub-menu">
                                <li><a href="/thue-nha-sieu-toc">Thuê nhà siêu tốc</a></li>
                                <li><a href="/dich-vu">Dịch vụ 0Đ</a></li>
                                <li><a href="/quy-hoach" target="_blank" class="improve-pricing">Tra cứu quy hoạch & giá sơ bộ</a></li>
                            </ul>
                        </div>
                    </li>
                    <li class="li-8"><a href="/diem-giao-dich">Điểm giao dịch</a></li>
                    <li class="li-10"><a href="/nghe-nghiep">Tuyển dụng <span class="span-hot-recruitment">HOT</span></a></li>
                    <li class="li-4"><a href="/moi-gioi" id="nav-moi-gioi">Hợp tác môi giới</a></li>
                    <li class="li-9 dropdown">
                        <div class="dropdown-child">
                            <a class="dropdown-toggle text-other a-type" data-toggle="dropdown" data-hover="dropdown" aria-expanded="false">Về vietnamgroove</a>
                            <ul class="dropdown-menu sub-menu">
                                <li><a href="/ve-vietnamgroove">Giới thiệu</a></li>
                                <li><a href="/tro-giup">Những câu hỏi thường gặp</a></li>
                            </ul>
                        </div>
                    </li>
                </ul>
                <div class="bl-hotline">
                    <p class="bl-inline title-hotline">Hotline: </p>
                    <a href="tel:*4663" itemprop="telephone"></a>
                </div>
                <div class="bl-app">
                    <p class="title-app">Tải ứng dụng</p>
                    <a rel="noreferrer" target="_blank" href="https://itunes.apple.com/us/app/apple-store/id1437366845?mt=8">App store<p class="p-app app-store"></p></a>
                    <a rel="noreferrer" target="_blank" href="https://play.google.com/store/apps/details?id=vn.vietnamgroove.sam&hl=vi">App store<p class="p-app app-store-android"></p></a>
                </div>
            </div>
        </div>
        