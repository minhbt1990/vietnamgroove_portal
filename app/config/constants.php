<?php 

	define('VERSION', '22.14.28.10.2021');
	define("ENABLE_CACHE", false); // false là bật cache view
	define("INCLUDE_LANG", true);
	define("NOT_INCLUDE_LANG", false);

	define("BUY_TYPE_ID", 1);
	define("RENT_TYPE_ID", 2);

	define("LOCATION_SLUG_CACHE", "location_slug");
    define("DISTRICTS_CACHE", "districts_slug");
    define("CITIES_CACHE", "cities_slug");
    define("RANGES_CACHE", "ranges_slug");
    define("BANKS_CACHE", "banks_slug");
    
    define("HOME_PC_NEWS_CACHE", "home_pc_news");
    define("HOME_PC_HOT_KEYWORDS_CACHE", "home_pc_hot_keywords");
    define("HOME_PC_PROMO_SPECIAL_CACHE", "home_pc_promo_special");
    define("HOME_BANNER_CACHE", "home_banner");
    define("HOME_INFO_NEIGHBORHOOD_CACHE", "home_info_neighborhood");
    define("HOME_MB_NEWS_CACHE", "home_mb_news");
    define("REQUEST_TYPE_CACHE", "request_type");
    
	define("ORDER_BY_NONE", 5);
	define("ORDER_BY_PRICE", 1);
	define("ORDER_BY_PRICE_DESC", 2);
	define("ORDER_BY_SIZE", 3);
	define("ORDER_BY_SIZE_DESC", 4);

	define("NUMBER_THOUSAND", 1000);
	define("NUMBER_MILLION", 1000000);
	define("NUMBER_BILLION", 1000000000);

	define("MAX_PRICE", 1000000000000000);
	define("MAX_UNIT_PRICE", 500000000);
	define("MAX_SIZE", 999999);
	
	define("BED_OPTIONS", '["1","2","3","4","5+"]');
	define("BATH_OPTIONS", '["1","2","3","4","5+"]');

	define("BUY_DEFAULT_PROPERTY_ID", 11); // Nhà riêng bán
	define("RENT_DEFAULT_PROPERTY_ID", 1); // Căn hộ cho thuê

	define("FLOOR_OPTIONS", '[
		{"floorId": 0, "floorName": "Chỉ trệt"},
		{"floorId": 1, "floorName": "1"},
		{"floorId": 2, "floorName": "2"},
		{"floorId": 3, "floorName": "3"},
		{"floorId": 4, "floorName": "4"},
		{"floorId": 5, "floorName": "5"}
	]');

	define("DIRECTION_OPTIONS", '[
		{"directionId": 1, "directionName": "Đông"},
		{"directionId": 2, "directionName": "Tây"},
		{"directionId": 3, "directionName": "Nam"},
		{"directionId": 4, "directionName": "Bắc"},
		{"directionId": 5, "directionName": "Đông Bắc"},
		{"directionId": 6, "directionName": "Tây Bắc"},
		{"directionId": 7, "directionName": "Đông Nam"},
		{"directionId": 8, "directionName": "Tây Nam"}
	]');

	define("DEFAULT_SEARCH_POST_OLD", '{
	   "buildingId":null,
	   "numberFloor":null,
	   "maxBedroom":"99",
	   "maxBathroom":"99",
	   "listingTypeList":"1",
	   "maxPrice":"'.MAX_PRICE.'",
	   "maxSize":'.MAX_SIZE.',
	   "minBedroom":0,
	   "estimatedToDate":0,
	   "minBathroom":0,
	   "minPrice":0,
	   "propertyList":"11",
	   "minSize":0,
	   "directionList":"1,2,3,4,5,6,7,8",
	   "progressing":0,
	   "currencyCode":"VND",
	   "minYearBuilt":0,
	   "maxYearBuilt":9999,
	   "cityId":1,
       "wardIds":0,
	   "districtIds":null,
	   "moveInNow":null,
	   "haveFloor":null,
	   "projectList":null,
	   "developerList":null,
	   "device":"desktop",
       "guaranteed":0,
       "alley":null,
       "isAlley":null,
       "isRoadFront":null,
       "locations":null,
       "keyword":null,
       "statusListing":null,
       "statusIds": null,
       "minUnitPrice":0,
	   "maxUnitPrice":"'.MAX_UNIT_PRICE.'"
	}');
    
    define("DEFAULT_SEARCH_POST", '{
       "listingTypeList":"1",
       "propertyList":"0",
       "directionList":"1,2,3,4,5,6,7,8",
       "minSize":0,
       "maxSize":'.MAX_SIZE.',
       "minBedroom":0,
       "maxBedroom":"99",
       "minBathroom":0,
       "maxBathroom":"99",
	   "minNumberFloor":null,
       "maxNumberFloor":null,
       "minPrice":0,
	   "maxPrice":"'.MAX_PRICE.'",
       "position":null,
	   "currencyCode":"VND",
       "minAlley":null,
       "maxAlley":null,
	   "minYearBuilt":0,
	   "maxYearBuilt":9999,
       "statusListing":null,
	   "cityIds":1,
       "wardIds":null,
	   "districtIds":null,
       "forMap":false,
       "guaranteed":0,
       "locations":null,
       "keyword":null,
       "streetIds": null,
       "statusIds": null,
       "minUnitPrice":0,
	   "maxUnitPrice":"'.MAX_UNIT_PRICE.'"
	}');
    
    define("DEFAULT_OPTION_INDEX", '{}');

	define('DEFAULT_LOAN', array(
	    "years" => array(
	        0=> array(
	            "id"=> 10,
                "name"=> "10 năm",
                "value"=> 10,
                "isDefault"=> true),
            1=> array(
                "id"=> 15,
                "name"=> "15 năm",
                "value"=> 15,
                "isDefault"=> false
            )
        ),
        "interestedRate" => 7.7, //percent
        "ageRange" => array(
            0 => array("id"=> 1, "name"=> "20-30", "isDefault"=> true),
            1 => array("id"=> 2, "name"=> "31-45", "isDefault"=> false),
            2 => array("id"=> 3, "name"=> "45-50", "isDefault"=> false),
            3 => array("id"=> 4, "name"=> ">50", "isDefault"=> false)
        ),
        "currentJob" => array(
            0 => array("id"=> 1, "name"=> "Toàn thời gian", "isDefault"=> true),
            1 => array("id"=> 2, "name"=> "Tự kinh doanh", "isDefault"=> false),
            2 => array("id"=> 3, "name"=> "Không có việc", "isDefault"=> false),
        ),
        "monthlyIncome" => array(
            0 => array("id"=> 1, "name"=> "<15tr", "isDefault"=> true),
            1 => array("id"=> 2, "name"=> "15-20tr", "isDefault"=> false),
            2 => array("id"=> 3, "name"=> "20-30tr", "isDefault"=> false),
            3 => array("id"=> 3, "name"=> "30-50tr", "isDefault"=> false),
            4 => array("id"=> 3, "name"=> ">50tr", "isDefault"=> false),
        ),
        "paymentMethod" => array(
            0 => array("id"=> 1, "name"=> "Chuyển khoản qua ngân hàng", "isDefault"=> true),
            1 => array("id"=> 2, "name"=> "Tiền mặt", "isDefault"=> false),
        ),
    ))

?>
