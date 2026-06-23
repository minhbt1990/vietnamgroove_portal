<!DOCTYPE HTML>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
    <meta charset="utf-8">
    <meta name="apple-itunes-app" content="app-id=1437366845, affiliate-data=myAffiliateData, app-argument=https://vietnamgroove.vn">
    <meta name="google" content="notranslate" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta property="fb:app_id" content="437726473074188" />
    <meta http-equiv="imagetoolbar" content="no" />
    <meta name="p:domain_verify" content="ad34dd0d88384df8beaa07b3af73f2d9" />
    <meta name="google-site-verification" content="4_HKqfoIddKoaxdo5dk_6Svc92neQb2auTysijdy6Ok" />
    <title>{{ pageInfo.title|default('Mua bán nhà đất, mua bán bất động sản nhà phố') ~ " - vietnamgroove.vn"}}</title>
    {% if url_amp %}
        <!-- amp -->
        <link rel="amphtml" href="{{ url_amp }}" />
    {% endif %}
    {% if url_active =='trang-chu' %}
        <meta name="description" content="{{ pageInfo.description|default('vietnamgroove - Cổng thông tin, giao dịch nhà đất uy tín, sở hữu nguồn bất động sản chất lượng, đa dạng với thông tin minh bạch, được thẩm định đầy đủ rõ ràng và có thể giao dịch ngay.')}}">
    {% else %}
        <meta name="description" content="{{ pageInfo.description|default('vietnamgroove - Cổng thông tin, giao dịch nhà đất uy tín, sở hữu nguồn bất động sản chất lượng, đa dạng với thông tin minh bạch, được thẩm định đầy đủ rõ ràng và có thể giao dịch ngay') }}">
    {% endif %}
    
    <meta content="vietnamgroove - Cổng thông tin, giao dịch nhà đất uy tín, sở hữu nguồn bất động sản chất lượng, đa dạng với thông tin minh bạch, được thẩm định đầy đủ rõ ràng và có thể giao dịch ngay"/>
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
                "url":"https://vietnamgroove.vn"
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
    <meta name="keywords" content="{{pageInfo.keywords|default('')}}">
    <meta name="author" content="vietnamgroove">
    {% include 'index/_meta_pagination_block.volt' %}
    <meta property="og:title" content="{{pageInfo.title|default('vietnamgroove.vn - Mua bán bất động sản nhà phố')}}" />
    <meta property="og:site_name" content="vietnamgroove" />
    <meta property="og:description" content="{{ pageInfo.description|default('Thông tin tin cậy - Giao dịch dễ dàng. Xem ngay!') }}" />
    <meta property="og:image" content="{{ pageInfo.photo|default('https://vietnamgroove.vn/public/assets/images/fb-logo.png') }}" />
    <meta property="og:image:width" content="960" />
    <meta property="og:image:height" content="540" />
    <meta name="theme-color" content="#ffffff">
    <meta content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" name="viewport">
    <link rel="canonical" href="https://<?php echo $_SERVER['HTTP_HOST']; ?><?php echo parse_url( preg_replace('/\/p\d{1,}/','',$_SERVER['REQUEST_URI']), PHP_URL_PATH ); ?>" />
    {% if(isDetail) is not defined or true %}
        {% if (isNotIndex is defined or env!='PRODUCTION')%}
            <meta name="robots" content="NOINDEX,FOLLOW">
        {% else %}
            <meta name="robots" content="INDEX,FOLLOW">
        {% endif %}
    {% endif %}
    <link rel="shortcut icon" type="image/x-icon" href="/assets/images/icons/favicon.ico?v=2.2" async>
    <link rel="apple-touch-icon" href="/assets/images/icons/favicon.ico?v=2.2">
    <link rel="apple-touch-icon-precomposed" href="/assets/images/icons/favicon.ico?v=2.2">
    <link rel="stylesheet" href="{{ pageCss }}?ver={{version}}" async/>

    <script type="text/javascript">
        var keysGoogle = "{{ keysGoogle }}";
        var url_active = "{{ url_active }}";

        function goBack() {
            if (document.referrer) {
                window.history.back();
            } else {
                window.location = '/';
            }
        }
    </script>
    <script src="https://vietnamgroove.vn/assets/js/pwa-mobile.js?ver={{version}}" defer></script>
    <link rel="manifest" href="/assets/js/_manifest-mb.json" data-pwa-version="set_by_pwa.js?ver={{version}}">
    <script src="https://cdn.onesignal.com/sdks/OneSignalSDK.js" defer></script>
    <script>
        var version = "{{ version }}";
        var device = "{{ device }}";
        var isLogin = false, userInfo = null, insider_object = null;
        var sessionToken = "{{ sessionToken }}";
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

<body itemscope="" itemtype="http://schema.org/Website" class="{{ isset(device) ? device : '' }} {{ is_page }} {{ ua }} {{ (link_diy|length > 0) ? ' has-diy':' not-diy'}}">
    <noscript>
        <iframe src="https://www.googletagmanager.com/ns.html?id=GTM-MH7WSC" height="0" width="0" style="display:none;visibility:hidden"></iframe>
    </noscript>
    <!-- header -->
    <div id="wrapper">
		{% if !closeApp and is_page <> 'thankyou' %}
            <!-- layout 1 -->
            <div class="download-app app-1">
                <div class="bl-app-info">
                    <a class="a-close" onclick="closeApp();"></a>
                    <img src="/assets/images/ver-5/mobile/logo-app.svg" alt="vietnamgroove" />
                    <div class="bl-left">
                        <h3>vietnamgroove - Nền tảng BĐS THẬT</h3>
                        <p class="p-text">Mua đúng - Bán nhanh - Thuê dễ</p>
                        <p class="p-stars">
                            <img src="/assets/images/ver-5/mobile/star-app.svg" alt="vietnamgroove" />
                        </p>
                    </div>
                    <div class="bl-btn">
                        <a href="{{ device_os == 'ios' ? 'https://itunes.apple.com/us/app/vietnamgroove-dịch-vụ-bất-động-sản/id1437366845?ls=1&amp;mt=8' : 'https://play.google.com/store/apps/details?id=vn.vietnamgroove.sam' }}" class="btn btn-download">Tải về</a>
                    </div>
                </div>
            </div>
		{% endif %}
        
        <span class="menu-btn overlay"> </span>
        <header id="header" role="banner" class="bl-scroll {{ !closeApp ? 'has-popup-app' : '' }}">
            <div class="container">
                <a href="/" id="logo"><img class="logo-mobile" src="/assets/images/ver-4/pc/new-logo-header.svg" alt="vietnamgroove"></a>
                <div class="group-header">
                    <div class="item isearch">
                        <a class="btn-search btnModal" data-modal="searchModal">
                            <i class="icon-search"> </i>
                        </a>
                    </div>
                    <div class="item ">
                        <a href="/ky-gui-bds" class="btn btn-2">Ký gửi BĐS</a>
                    </div>
                </div>
            </div>
        </header>
        <!-- end header -->
        <!-- sideBar menu scroll-->
        <div id="menufull" class="menufull">
            <div id="sidebar-wrapper" class="slider-scroll">
                <i id='close-nav-mobile' class="a-close"></i>
                <ul class="sidebar-nav">
                    <li class="li-1"><a href="/">Trang chủ</a></li>
                    <div class="bl-aboutus bl-buys dropdown-child">
                        <a class="a-type" id="dropdown-about" data-toggle="dropdown" aria-haspopup="true" aria-expanded="true">Mua</a>
                        <div class="dropdown-menu" aria-labelledby="dropdown-about">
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
                    <div class="bl-aboutus bl-rents dropdown-child">
                        <a class="a-type" id="dropdown-about" data-toggle="dropdown" aria-haspopup="true" aria-expanded="true">Thuê</a>
                        <div class="dropdown-menu" aria-labelledby="dropdown-about">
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
                    <li class="li-3"><a href="/du-an-noi-bat" id="nav-du-an">Dự án</a></li>
                    <li class="li-6"><a href="/tin-tuc" id="nav-news">Tin tức</a></li>
                    <li class="li-15"><a href="/gia-nha-dat/hcm">Giá nhà đất</a></li>
                    <div class="bl-aboutus bl-service dropdown-child">
                        <a class="a-type" id="dropdown-about" data-toggle="dropdown" aria-haspopup="true" aria-expanded="true">Dịch vụ</a>
                        <ul class="dropdown-menu" aria-labelledby="dropdown-about">
                            <li><a href="/thue-nha-sieu-toc">Thuê nhà siêu tốc</a></li>
                            <li><a href="/dich-vu">Dịch vụ 0Đ</a></li>
                            <li><a href="/quy-hoach" target="_blank" class="improve-pricing">Tra cứu quy hoạch & giá sơ bộ</a></li>
                        </ul>
                    </div>
                    <li class="li-8"><a href="/diem-giao-dich">Điểm giao dịch</a></li>
                    <li class="li-9"><a href="/nghe-nghiep">Tuyển dụng <span class="span-hot-recruitment">HOT</span></a></li>
                    <li class="li-4"><a href="/moi-gioi" id="nav-moi-gioi">Hợp tác môi giới</a></li>
                </ul>
                <div class="sidebar-devider"></div>
                <div class="bl-aboutus dropdown-child">
                    <a class="a-type" id="dropdown-about" data-toggle="dropdown" aria-haspopup="true" aria-expanded="true">Về vietnamgroove</a>
                    <ul class="dropdown-menu" aria-labelledby="dropdown-about">
                        <li><a href="/ve-vietnamgroove">Giới thiệu</a></li>
                        <li><a href="/tro-giup">Những câu hỏi thường gặp</a></li>
                    </ul>
                </div>
                <div class="sidebar-devider"></div>
                <div class="bl-hotline">
                    <p class="bl-inline title-hotline">Hotline </p>
                    <a href="tel:*4663" itemprop="telephone"></a>
                </div>
                <div class="sidebar-devider"></div>
                <div class="bl-app">
                    <p class="title-app">Tải ứng dụng</p>
                    <a rel="noreferrer" target="_blank" href="https://itunes.apple.com/us/app/apple-store/id1437366845?mt=8">
                        <p class="p-app app-store"></p>
                    </a>
                    <a rel="noreferrer" target="_blank" href="https://play.google.com/store/apps/details?id=vn.vietnamgroove.sam&hl=vi">
                        <p class="p-app app-store-android"></p>
                    </a>
                </div>
            </div>
        </div>

        {{ content() }}
        <!-- download app -->
        <div class="bl-downloadapp">
            <div class="container">
                <h3>vietnamgroove - Nền tảng BĐS THẬT</h3>
                <p class="p-note">Tải ngay ứng dụng vietnamgroove App <br> để tìm kiếm BĐS nhanh và hiệu quả hơn</p>
                <div class="bl-download">
                    <a href="https://itunes.apple.com/us/app/vietnamgroove-dịch-vụ-bất-động-sản/id1437366845?ls=1&amp;mt=8" class="a-ios">
                        <img src="/assets/modules/mobile-home/images/ver-5/appstore.svg" alt="" />
                    </a>
                    <a href="https://play.google.com/store/apps/details?id=vn.vietnamgroove.sam" class="a-android">
                        <img src="/assets/modules/mobile-home/images/ver-5/playstore.svg" alt="" />
                    </a>
                </div>
            </div>
        </div>
        
        <div id="before-footer">
            <div class="wlogo">
                <div class="row">
                    <div class="col-7">
                        <a href="/" class="logo"><img class="lazy-hidden" data-lazy-type="image" data-lazy-src="/assets/images/ver-5/mobile/new-logo-footer.svg" alt="vietnamgroove"></a>
                    </div>
                    <div class="col-5 div-hotline">
                        <p class="text">Hotline tư vấn 24/7</p>
                        <a href="tel:*4663" itemprop="telephone"><img src="/assets/images/ver-5/mobile/hotline-ft.svg" alt=""/></a>
                    </div>
                </div>
            </div>
            <div class="bl-company">
                <div class="row">
                    <div class="col-7">
                        <div class="widget">
                            <h4 class="widget-title">Về vietnamgroove</h4>
                            <ul class="menu">
                                <li><a href="/ve-vietnamgroove">Giới thiệu</a></li>
                                <li><a href="/tin-tuc">Tin tức</a></li>
                                <li><a href="/nghe-nghiep">Tuyển dụng</a></li>
                                <li><a href="/chinh-sach-bao-mat">Chính sách bảo mật</a></li>
                            </ul>
                        </div>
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
                    <div class="col-5">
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
                </div>
            </div>
            <div class="wmenu">
                <div class="row grid-space-10">
                    <div class="col-4">
                        <a rel="noreferrer" target="_blank" href="http://online.gov.vn/Home/WebDetails/26334">
                            <img class="logo-bocongthuong" alt="vietnamgroove" title="" src="/assets/images/img-dathongbao.png" />
                        </a>
                    </div>
                    <div class="col-8">
                        <ul class="list-social">
                            <li><a rel="noreferrer" target="_blank" href="https://www.facebook.com/vietnamgroovevietnam"><i class="ic ic-fb"></i></a></li>
                            <li><a rel="noreferrer" target="_blank" href="https://www.youtube.com/channel/UCeIN3NL1ms3rSB6jWYUr19g?view_as=subscriber"><i class="ic ic-youtube"></i></a></li>
                            <li><a rel="noreferrer" target="_blank" href="https://www.linkedin.com/company/vietnamgroove"><i class="ic ic-linkedin"></i></a></li>
                            <li><a rel="noreferrer" target="_blank" href="https://zalo.me/310578488608053699/"><i class="ic ic-zalo"></i></a></li>
                        </ul>
                    </div>
                </div>
            </div>
            <div class="wform">
                <div id="email-subcribe" class="searchform input">
                    <div class="form-group">
                        <input name="email" class="textinput" type="email" required placeholder="Nhập email để nhận thông tin mới nhất"/>
                    </div>
                    <button id="btnSubscribeEmail" type="submit" aria-label="subscribe email" class="searchbutton"><i class="ic ic-arrow-b"> </i></button>
                </div>
                <span class="vietnamgroove-newsletter hidden"></span>
            </div>

        </div>
        <div class="wmenu-ft">
            <a href="/dieu-khoan">Điều khoản sử dụng</a> | <a href="/chinh-sach-bao-mat">Bảo mật thông tin khách hàng</a>
        </div>
        <div class="link-to-like hidden">
            <a href="/yeu-thich">Chia sẻ lựa chọn của bạn <i class="icon-reply"></i></a>
        </div>
        <div id="footer">
            <div class="row">
                <div class="col-3">
                    <a href="/" class="item">
                        <span class="img"><i class="ic ic-bds"></i> </span>
                        <span class="name">Tìm BĐS</span>
                    </a>
                </div>
                <div class="col-3">
                    <a href="/tin-tuc" class="item">
                        <span class="img"><i class="ic ic-news"></i> </span>
                        <span class="name">Tin tức</span>
                    </a>
                </div>
                <div class="col-3">
                    <a href="/gia-nha-dat/hcm" class="item item-price">
                        <span class="img">
                            <i class="ic ic-price"></i>
                        </span>
                        <span class="name">Định giá</span>
                    </a>
                </div>
                <div class="col-3">
                    {% if (!user) %}
                        <a href="/tac-vu-nguoi-dung" class="item">
                            <span class="img"><i class="ic ic-user"></i></span>
                            <span class="name">Cá nhân</span>
                        </a>
                    {% else %}
                        <a href="/quan-ly-tai-khoan" class="item">
                            <span class="img"><i class="ic ic-user"></i></span>
                            <span class="name">Cá nhân</span>
                        </a>
                    {% endif %}
                </div>
                <div class="col-3 extend">
                    <a class="item menu-btn-2">
                        <span class="img"><i class="ic ic-menu-m"></i> </span>
                        <span class="name">Menu</span>
                    </a>
                </div>
            </div>
        </div>
        <a id="btnRequireLogin" class="btn btnModal hidden" data-modal="requireLogin">Require Popup</a>
        <!-- end new footer -->
        
        <!--Chat-->
        <div class="bl-chat">
            <div class="bl-a-chat">
                <a class="bl-social close" style="display: none"></a>
                <a class="bl-social phone" data-toggle="modal" data-target="#modal-callback" style="display: none"></a>
                <a target="_blank" href="https://www.messenger.com/t/vietnamgroovevietnam" class="bl-social messenger" style="display: none"></a>
                <span id="showpop" rev="o" class="show-popup no-show"></span>
                <span id="i-chat" class="show-popup showed" style="display: none"></span>
            </div>
        </div>
        <!--#Chat-->
        <div class="modal modal-popup modal-form-callback" id="modal-callback" tabindex="-1" role="dialog">
                <div class="modal-dialog" role="document">
                    <div class="modal-content">
                        <div class="text-center modal-body form-callback">
                            <form id="frmContact" style="width: 100%;">
                                <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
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
                                    <a href="tel:*4663" class="btn btn-call">GỌI CHO vietnamgroove NGAY</a>
                                </div>
                                <p class="p-text-send">Khi bạn gửi yêu cầu. Chúng tôi sẽ liên hệ lại để <br/>tư vấn cho bạn hoàn toàn miễn phí.</p>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        
    </div><!--End #wrapper-->
        
    {% if(collection)%}
        <script type="text/template" class="lazy-html">
            {% include "layouts/modal/modal_add_collection.volt" %}
            {% include "layouts/modal/modal_select_collection.volt" %}
        </script>
    {% endif %}

    <script type="text/template" class="lazy-html">
        <div id='common-modals'>
            {% include "layouts/_modal.volt" %}
            {% include "layouts/modal/modal_user_mobile.volt" %}
        </div>
    </script>
    
    <!-- Popup LOGIN-->
    <div class="modal modal-popup modal-login" data-redirect="reload" id="popup-login" tabindex="-1" role="dialog">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-body">
                    <button type="button" class="closes" data-dismiss="modal" aria-label="Close"></button>
                    <div class="bl-logo-title">Đăng nhập tài khoản với vietnamgroove</div>
                    <button class="btn btn-fb btn-login-fb">Đăng nhập qua Facebook</button>
                    <p class="p-text">-Hoặc đăng nhập bằng email/ số điện thoại-</p>
                    <div class="bl-input form-horizontal">
                        <form id="form-login" class="form-login">
                            <div class="form-group">
                                <div class="bl-div div-phone">
                                    <input type="text" name="acount" class="form-control" value="{{ useracount }}" placeholder="email@example.com / 073023000"/>
                                </div>
                            </div>

                            <div class="form-group">
                                <div class="bl-div div-password">
                                    <input data-type="password" type="password" name="password" value="{{ password }}" class="form-control" placeholder="Mật khẩu"/>
                                    <span class="span-eyes"></span>
                                </div>
                            </div>
                            <div class="bl-remember">
                                <div class="bl-table">
                                    <div class="bl-inline bl-brand">
                                        <div class="checkbox bl-checkbox">
                                            <input id="remenber_pass_1" {{remenber_me ? 'checked="checked"':''}} class="requestType" type="checkbox" name="remenber_pass" value="1">
                                            <label for="remenber_pass_1">Ghi nhớ tài khoản</label>
                                        </div>
                                    </div>
                                    <div class="bl-inline pull-right"><p id="forgot-password">Quên mật khẩu?</p></div>
                                </div>
                            </div>
                            <div class="bl-button text-center">
                                <div class="form-group">
                                    <button type="button" class="btn btn-login" id="login-normal">Đăng Nhập</button>
                                </div>
                            </div>
                            <div class="text-center">
                                <div class="bl-creat-account"><a href="javascript:;" onclick="$('#popup-login').modal('hide'); $('#popup-signup').modal('show');">Tạo tài khoản mới</a></div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    {% include "indexnew/modal/searchBar.volt" %}
    {% include "indexnew/modal/_require_login.volt" %}
    
    <script type="text/javascript">
        var active_compare = false;
    </script>

    <div id="loadding-ajax" style="display: none;">
        <img class="lazy" src="" data-src="/assets/images/loading.svg" />
        <div>Đang tải...</div>
    </div>

    <script type='text/javascript'>
        var link_sam_redirect = '{{ link_diy_redirect }}';
        var device_os = '{{ device_os }}';
        {% if(link_diy) %}
            var link_open_diy = '{{ link_open_diy }}';
        {% endif %}
    </script>
    {{ assets.outputJs() }}
    <!-- Google Tag Manager -->
    <script>(function(w,d,s,l,i){w[l]=w[l]||[];w[l].push({'gtm.start':
        new Date().getTime(),event:'gtm.js'});var f=d.getElementsByTagName(s)[0],
        j=d.createElement(s),dl=l!='dataLayer'?'&l='+l:'';j.async=true;j.src=
        'https://www.googletagmanager.com/gtm.js?id='+i+dl;f.parentNode.insertBefore(j,f);
        })(window,document,'script','dataLayer','GTM-MH7WSC');</script>
	<!-- End Google Tag Manager -->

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