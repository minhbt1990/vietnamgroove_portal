<?php
	// Lấy thông tin chung 
	// %s => Slug của trang
	define('GET_PAGE_SLUG', 'sitemap/%s');

	// Lấy thông tin chung 
	define('GET_PROPERTY_TYPES', 'ranges');

	// Lấy thông tin địa điểm đặc biệt 
	// %d => Loại bất động sản 
	define('GET_SEO_SPECIAL_LOCATIONS', 'special-address/%d');

	// Lấy thông tin chung 
	define('GET_SPECIAL_LOCATIONS', 'special-address');

	// Lấy thông tin các quận huyện để tìm kiếm
	define('GET_LOCATION', "get_locations");

	// Lấy thông tin SEO của 1 đường link
	define('GET_SEO_DETAIL', "seo/property/%s");

	// Lấy thông tin SEO của 1 đường link
	// %d => Loại bất động sản mua/thuê
	define('GET_HOT_DISTRICT', "hot-districts/%d"); 

	// Lấy thông tin SEO của 1 đường link
	// %d => Loại bất động sản mua/thuê
	define('GET_SPECIAL_DISTRICT', "special-districts/%d"); 

	// Lấy thông tin SEO quận liền kề
	// %d => ID thành phố
	// %d => ID quận
	// %d => ID loại giao dịch
	// %d => ID loại bất động sản
	define('GET_SPECIAL_NEARBY_DISTRICT', "special-districts/neighbour/%d/%d/%d/%d"); 

	// Lấy  danh sách thành phố
	define('GET_CITIES', "cities"); 

	// Lấy danh sách quận trong thành phố
	// %d => Id của thành phố
	define('GET_DISTRICT_FROM_CITY', "cities/%d/districts"); 

	// Lấy danh sách phường trong quận
	// %d => Id của quận
	define('GET_WARD_FROM_DISTRICT', "district/%d/wards");
	
	// Lấy  danh sách thành phố
	// %d => Id loại hình bất động sản
	define('GET_CITIES_WITH_SEO', "seo/cities/%d"); 

	// Lấy danh sách quận trong thành phố
	// %d => Id của thành phố
	// %d => Id loại hình bất động sản
	define('GET_DISTRICT_FROM_CITY_WITH_SEO', "seo/cities/%d/districts/%d"); 

	/***** LISTING ******/
	// Tìm kiếm tin đăng
	// %d => Loại bất động sản
	// %d => Thành phố
	// %d => Quận
    // %d => Phường
    //define('GET_SLUG', "seo/property/%d/%d/%d/0");
	define('GET_SLUG', "seo/property/%d/%d/%d/%d");

	// Đặt lịch xem - Gửi yêu cầu nhận thông tin
	// %d => Trang
	define('POST_REQUEST_LISTING_INFO', "listings/request"); 
	
	// Gửi yêu cầu nhận thông tin vay vốn
	// %d => Trang
    define('POST_REQUEST_LOAN_INFO', "listings/loan/request-info"); 
	 
	// Tìm kiếm tin đăng
	// %d => Trang
	// %d => Sắp xếp
	define('GET_PROPERTIES', "get-properties/%d/%d");

	// Tìm kiếm tin đăng xung quanh địa danh đặc biệt
	// %d => Trang
	// %d => Sắp xếp
	define('GET_PROPERTIES_FROM_SPECIAL_LOCATION', "listings/distance");

    // Khi khách hàng gửi thông tin liên hệ
    // %d => Trang
    // %d => Liên hệ
    define('POST_CONTACT', "customer/question/");

	
	// Lấy thông tin chi tiết tin đăng
	// %d => Id của tin đăng
	define('GET_LISTING_DETAIL', "v4/listings/%d"); 

    define('GET_MY_LISTING_DETAIL', "listings/%d/%s");

    // Lấy danh sách thông tin chi tiết tin đăng
    // olf define('GET_LIST_LISTING_DETAIL', "listing/list"); 
	define('GET_LIST_LISTING_DETAIL', "v4/listings/list"); 

	// Lấy thông tin chi tiết tin đăng
	// %d => Loại giao dịch , 1 -> Thuê , 2 -> Mua
	define('GET_VERIFIED_LISTINGS', "listing-verified"); 

	// Lấy thông tin khoản vay từng ngân hàng 
	define('GET_BANK_CONFIG', "listings/config"); 

	// Tính toán thông tin cho thuê
	// %d => Id của ngân hàng - removed in protal v3
	// %d => Số tiền vay
	// %d => Số năm
	define('GET_LOAN_CALCULATOR', "banks/calculator");

	// Lấy thông tin tin đăng địa điểm gần 
	define('GET_SPECIAL_RELATE_LISTING', "listings/special/%d"); 

	// Lấy thông tin tin đăng địa điểm tương tự
	// %d => ID listing hiện tại
	define('GET_SIMILAR_LISTING', "listings/similar/%d"); 
	
	/****** ĐĂNG TIN ******/
	// Lấy thông tin nhu cầu
	define('GET_REQUEST_TYPE', "listings/request-type");
    
	// Đăng tin
	define('POST_LISTING', "listings"); 
	
	// Lấy thông tin đường bằng từ khóa
	define('GET_STREETS_BY_NAME', 'streets/list/by-search');

	/****** DỊCH VỤ ******/
	// Lấy danh sách pháp lý
	define('GET_LEGAL_SERVICE_LIST', "service/legal-procedures"); 

	// Đăng ký dịch vụ
	define('POST_SERVICE', "service");

    // Đăng ký dịch vụ
    define('DETAIL_COMPARE', "listings/lists");
    
    // Lấy danh sách random tin tức - slider on sidebar-main
    // %d => propertyTypeId
    // %d => currencyCode
	define('GET_RANDOM_LISTING', "listing/random/%d/%d");
    
    // Lấy top 5 danh sách tin tức xem nhiều nhất - sidebarmain
    // %d => currencyCode
    define('GET_TOP_VIEW', "listing/top/%d");
    
    // Get data object of landing page by slug + device
    // %d => slug
    // %d => device
    define('GET_DATA_LANDINGPAGE', 'landing-page/get-data-by-slug/%s/%s');

    // Get banner home
    define('GET_BANNER_HOME', "v4/cms/banner/get-list-bannerbyposition/%s/%s/1");
    define('GET_BANNER', "banner/get-list-bannerbyposition/%s/%s/1");
    // Đặt lịch xem - Gửi yêu cầu nhận thông tin
	// %d => Trang
	define('POST_EMAIL_CAMPAIGN', "campaign/customer");
    
    define('POST_LANDING_MKT', "statistic");

    // GET authour user new by test
    define('GET_AUTHOR_USER', "oauth/token");
    // get list seen
    define('GET_LISTSEEN', "listings/lists");
    // post email fav
    define('POST_EMAIL_FAV', "listings/sendfavorites");
    //
    define('POST_WARD_DISTRICT', "ward-district");
    // Get Redirect with paging from seo tools
    // %d => page
    define('GET_REDIRECT', 'redirect?page=%d');
    
    // Get all items internal link from seo tools
    define('GET_ALL_ITEM', 'internal-link/getall-keywords');
    // Get config
    define('GET_CONFIG', 'configcms/internal-link');
    
    define('POST_RECRUITMENT', 'recruitment');
 
    // list danh sách vị trí tuyển dụng active
    define('GET_TUYENDUNG', 'recruitment/listactive');

    define('POST_REAL_ESTATE_PRIVATE', 'campaign/save');
    define('POST_HACKATHON_REGISTER', "campaign/save");
    //
    define('FORGOT_PASSWROD', "users/password/forgot");
    // Authencation //
    define('POST_LOGIN', "users/sign-in");
    define('POST_LOGOUT', "users/sign-out");
    define('POST_REGISTER', "users/sign-up");
    define('POST_CONFIRM_OTP', "users/verify-code");
    define('POST_RESEND_OTP', "users/verify-code/resend");
    define('RESET_PASSWROD', "users/reset-password");
    define('CHANGE_PASSWROD', "users/change-password");
    define('COMFIRM_EMAIL', "users/verify/%s");
    define('GET_PROFILE', "users/profile");
    define('GET_USER_BY_TOKEN', "users/info/%s");
    define('POST_UPDATE_PROFILE', "users/profile/");
    define('POST_UPDATE_AVATAR', "users/profile/avatar/");

    // Collection //
    define('LIST_COLLECTION', "baskets/%d/%d");
    define('RLISTING_COLLECTION', "basket/%d/listings/%d/%d");
    define('GET_COLLECTION', "baskets/%d");
    define('ADD_COLLECTION', "baskets");
    define('DELETE_COLLECTION', "baskets/delete");
    define('GET_LISTING_COLLECTION', "baskets/%d/listings/%d/%d");
    define('ADD_LIST_TO_COLLECTION', "baskets/%d/listings");
    define('DELETE_LIST_IN_COLLECTION', "baskets/%d/listings/delete");
    define('GET_TC_BY_DISTRICT', "tc");

    // Course //
    define('GET_COURSE', "courses/%d/%d");
    define('REGISTER_COURSE', "courses/register");
    define('CHECK_PHOME', "users/check-exists-phone-and-sendotp");


    // get my listing
    // %d page
    // %d numberItem
    // %s tokenValue
    define('GET_MY_LISTINGS', "listings/%d/%d");

    // get my account
    define('GET_MY_ACCOUNT', "users/profile");
    // get my account
    // %d cityId
    define('GET_DISTRICTS_MY_ACCOUNT', "districts/%d");
    define('GET_NEW_LISTINGS', "listings/sortbydate");
    define('GET_NEWS', "news/getnew");
    define('POST_LISTING_AGENT', "listings");
    define('PUT_UPDATE_LISTING', "listings");
    define('GET_HOT_LISTINGS', "listings/hotlisting");
    define('POST_SMS_APP', "customer/sendapp");
    define('GET_BUY_IN_REQUEST', "search/monthlypayment");
    define('GET_DETAIL_LISTING', "listings/%d/to-update");
    define('POST_LISTING_QUICKLY', "listings/quickly");
    // Search keyword
    define('SEARCH_KEYWORD', "searchs/fetch");
    define('TRACKING_KEYWORD', "searchs/tracking");
    define('TOP_KEYWORD', "searchs/statistic/%d/%d/%d/%d");
    // get buyer list
    define('GET_BUYER_LIST', "report/buyer-list/%d/%d");
    define('GET_BUYER_CHART', "report/buyer-chart");
    define('GET_BUYER_DETAIL_LISTING', "report/buyer-detail-listing/%d/%d");
    define('GET_BUYER_DETAIL', "report/buyer-detail");
    define('GET_REGISTER_CONTACT', "users/registered-corporation/1");
    define('POST_STOP_OPEN_CONTACT', "users/request-open-or-stop-cooperation");
    define('POST_FIND_HOME', "listings/request-find-house");
    define('GET_LIST_BANK', "banks");
    define('GET_BRANCH_BY_BANK', "banks/%d/branchs");
    define('GET_TRADE_CENTER', "tc");
    define('GET_DISTRICT_TC', "districts/-1/true");
    define('CHECK_EXIST', "listings/exist/%d");
    define('POST_LISTING_NEW', "listings/add");
    define('GET_DETAIL_PROJECT', "listings/%d/2/1");
    define('GET_DETAIL_PROJECT_V4', "v4/projects/%d");
    define('GET_RENT_COST', "buildings/rent-cost-list/%d/2");
    define('GET_RENT_HOME', "listings/rent");
    define('GET_RENT_PROJECT', "listings/project");
    define('GET_BEDROOM_FROM_BUILDING', "buildings/rent-cost-list/%d");
    // Tìm kiếm tin đăng từ SAM
	define('GET_PROPERTIES_SAM', "get-properties");
    // new ver.4
    define('GET_HOME_LISTINGS', "v4/listings");
    define('GET_HOME_PROJECT_LISTINGS', "v4/projects/search");
    define('GET_SAME_PRICE_LISTINGS', "v4/listings/same-price-range");
    define('GET_SAME_PROJECT_LISTINGS', "v4/listings/project");
    define('GET_RENT_BUY_PROJECT_FOR_DETAIL', "v4/listings/%d/%d/%d/%d");
    define('GET_NEARBY_DETAIL_PROJECT_LISTINGS', "v4/projects/nearby");
    define('SUBCRIBE_EMAIL_NEWS', "v4/email-subscribe");
    define('SAVE_SEARCH', "histories/save-search-criteria");
    define('GET_ADVANTAGE_PROJECT', "channel-types/%d");
    define('GET_SEARCH_LISTING', "v4/listings/search");
    define('GET_RENT_BUY_PROJECT', "v4/projects/listing");
    define('GET_COLLECTION_SEARCH', "histories/search-criteria/1/1000");
    define('DEL_SEARCH', "histories/del-search-criteria/%s");
    define('SHARE_SOCIAL', "behaviour");
    define('GET_LIST_SHARE_SOCIAL', "behaviour/%s");
    define('GET_DISTRICT_BY_CITY', "districts/%d");
    define('GET_WARD_BY_DISTRICT', "wards/%d");
    define('GET_STREET_BY_WARD', "streets/%d");
    
    // PC ver 4
	define('GET_LISTINGS_HOT_DISTRICT', "v4/listings/hot-district");
    define('GET_DISTRICTS_SIDEBAR',"v4/listings/sidebar-districts/%d/%d");
    define('GET_STREETS_SIDEBAR',"v4/listings/sidebar-streets/%d/%d");
    define('GET_WARDS_SIDEBAR',"v4/listings/sidebar-wards/%d/%d");
	define('GET_HOT_KEYWORDS', "v4/hot-keywords/%d/%d");
    define('GET_INDEX_PROJECT_LISTINGS', "v4/projects/home");
    define('GET_DISTRICTS_SIDEBAR_DETAIL',"v4/listings/%d/sidebar-districts/%d/%d");
    define('GET_STREETS_SIDEBAR_DETAIL',"v4/listings/%d/sidebar-streets/%d/%d");
    define('GET_NEWS_PC', "news/pc/getnew");
	define('GET_SEARCH_SLUG', "v4/slugs");
	define('GET_RSS_FEEDS', "v4/feed");
	define('REGISTER_SERVICE_PROMOTION', "v4/promo");
	define('POST_RESEND_OTP_V4', "v4/customers/send-otp");
    define('GET_SEO_INFOS', "v4/seo-profile");
    define('GET_WARD_BY_DISTRICTS', "wards");
	define('POST_SERVICE_NEW', "v4/customers/service");
    
    // Pricing
    define('GET_CHART_INFOS', "v4/seo-profile/pricing-chart");
    define('GET_LAND_PRICE', "pricing/land-prices");
	define('GET_STREETS_PRICING_CHART', "streets/district/%d");
	define('GET_CHANNEL_TYPES_PRICING_CHART', "pricing/channel-types");
	define('GET_CHANNELS_BY_TYPE_PRICING_CHART', "pricing/channel-types/%s");
	define('GET_PRICING_CHART_CITY', "pricing/city/chart");
	define('GET_PRICING_CHART_DISTRICT', "pricing/district/chart");
	define('GET_PRICING_TOP_CHART_STREET', "pricing/street/top-chart");
	define('GET_PRICING_COLUMN_CHART_STREET', "pricing/street/column-chart");
    define('GET_HOT_LISTING_PRICING_CHART', "v4/listings/pricing-chart/%d/%d");
    define('GET_ADVERTISING_PRICING_CHART', "pricing/prices/%d/%d");
    define('GET_NEIGHBORHOOD_SCORE', "neighborhood/score");
    define('GET_AVERAGE_PRICING_CHART', "pricing/average_prices/%d/%d");
    define('GET_AMENITIES_GROUPS', "neighborhood/amenities-group");
    define('GET_NEIGHBORHOOD_SEARCH', "neighborhood/search");
    define('GET_VICINITY_PRICING_CHART', "pricing/street/vicinity-prices/%d/%d");
    define('GET_AVERAGE_STREET_PRICING_CHART', "pricing/street/mid-prices");
    define('PHONE_SUBSCRIBE', "v4/phone-subscribe");
    define('PHONE_SUBSCRIBE_PRICING', "v4/phone-subscribe");
    define('GET_SLIDER_HOME', "v4/cms/landing-page/get-list-landing-page");
    define('GET_BANNER_NEIGHBORHOOD_MOBILE', "v4/cms/landing-page/get-list-neighborhood");
    define('GET_BANNER_NEIGHBORHOOD_PC', "v4/cms/landing-page/get-list-neighborhood/web");

    // Gửi yêu cầu services
	define('POST_REQUEST_SERVICE', "seller-request-change-listing/request-services");
	define('GET_REQUEST_SERVICE', "seller-request-change-listing/requested-services/%d");
    define('POST_REQUEST_CHANGE_INFOS', "seller-request-change-listing/request-change");
    define('GET_DRAFT_INFOS', "seller-request-change-listing/draft-listing/%d");
    define('GET_INFO_SELLER_REPORT', "v4/listings/seller-report/%d");
    define('GET_INFOS_USER_AUTOFILL', "v4/listings/owner-info/%d");
    define('GET_SETTING_NOTI', "notification");
    define('PUT_UPDATE_STATUS_SETTING_NOTI', "notification");
    define('PUT_VIEWED_EMAIL_SELLER', "seller-request-change-listing/track-open-seller-report/%d");
    define('POST_REQUEST_PROJECT_DETAIL', "v4/projects/contact");
    define('GET_RENT_BUY_PROJECT_FOR_DETAIL_PAGE', "v4/listings/list-by-project");
    define('GET_KEYS_SEARCHBAR', "get-general-data-name");
    define('GET_PRICING_CHART_DATA', "pricing-chart/listing/%d");
    define('GET_TOKEN_MAPS_PLANNING', "integration/bdqh_token");
    define('GET_AMENITIES_GROUP', "neighborhood/amenities/0");
    define('GET_LIST_SUB_AMENITIES', "neighborhood/amenities/listSubAmenities");
    define('GET_LIST_SUGGEST_COMPARE', "v4/listings/comparison/suggestion/%d/%d");
    define('GET_BANNER_FROM_CMS', "v4/cms/banner/%d");
    define('DEL_SOCIAL', "users/social/facebook");
    define('TRACKING_SEARCH_LISTING', "v4/listings/tracking/search");
    // Lấy thông tin chung propertyType new 
	define('GET_PROPERTY_TYPES_NEW', 'property/type');
    define('GET_PDF_FILES_DOWNLOAD', "seller-report/detail-of/%d/%d/%d");
    define('GET_PROJECT_KEYCONDOS', "v4/projects/key-condo");
    define('POST_CREATE_NEW_COLLECTION_ANOTHER_ACCOUNT', "baskets/insert-full-basket");
    
    //  
?>