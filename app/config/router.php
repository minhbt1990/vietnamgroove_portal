<?php

$router = $di->getRouter(false);

// reconfig router by new slug
// A. search page
// 1. search listing by city + slug: /listingType/propertyType/city/slug  --> /mua/nha/hcm/quan-1-phuong-xyz-duong-abc
$router->add(
    "/(mua|thue)/{propertyType}/{city}/{slug}",
    [
        "controller" => "indexnew",
        "action"     => "searchListingCitySlug",
        "listingType"     => 1,
        "propertyType"     => 2,
        "city"      => 3,
        "slug"      => 4
    ]
);

$router->add(
    "/(mua|thue)/{propertyType}/{city}/{slug}/p{page}",
    [
        "controller" => "indexnew",
        "action"     => "searchListingCitySlug",
        "listingType"     => 1,
        "propertyType"     => 2,
        "city"      => 3,
        "slug"      => 4,
        "page"         => 5
    ]
);

$router->add(
    "/(mua|thue)/{propertyType}/{city}/{slug}/p{page}/autoload",
    [
        "controller" => "indexnew",
        "action"     => "searchListingCitySlug",
        "listingType"     => 1,
        "propertyType"     => 2,
        "city"      => 3,
        "slug"      => 4,
        "page"      => 5,
        "autoload"  => 6
    ]
);

// 2. search listing by city : /listingType/propertyType/city   --> /(mua|thue)/nha/hcm
$router->add(
    "/(mua|thue)/{propertyType}/{city}",
    [
        "controller" => "indexnew",
        "action"     => "searchListingCity",
        "listingType"     => 1,
        "propertyType"     => 2,
        "city"      => 3
    ]
);

$router->add(
    "/(mua|thue)/{propertyType}/{city}/p{page}",
    [
        "controller" => "indexnew",
        "action"     => "searchListingCity",
        "listingType"     => 1,
        "propertyType"     => 2,
        "city"      => 3,
        "page"      => 4
    ]
);

$router->add(
    "/(mua|thue)/{propertyType}/{city}/p{page}/autoload",
    [
        "controller" => "indexnew",
        "action"     => "searchListingCity",
        "listingType"     => 1,
        "propertyType"     => 2,
        "city"      => 3,
        "page"      => 4,
        "ajax"      => 'auto'
    ]
);

// 3. search dự án by city: /du-an/city   --> /du-an/hcm
$router->add(
    "/(du-an)/{city}",
    [
        "controller" => "indexnew",
        "action"     => "searchProjectCity",
        "listingType"     => 1,
        "city"      => 2
    ]
);
// 4. search dự án by city + slug : /du-an/city/slug   --> /du-an/hcm/quan-2
$router->add(
    "/(du-an)/{city}/{slug}",
    [
        "controller" => "indexnew",
        "action"     => "searchProjectCityDistrict",
        "listingType"     => 1,
        "city"      => 2,
        "slug"  => 3
    ]
);

$router->add(
    "/(du-an)/{city}/p{page}",
    [
        "controller" => "indexnew",
        "action"     => "searchProjectCity",
        "listingType"     => 1,
        "city"      => 2,
        "page"      => 3
    ]
);

$router->add(
    "/(du-an)/{city}/p{page}/autoload",
    [
        "controller" => "indexnew",
        "action"     => "searchProjectCity",
        "listingType"     => 1,
        "city"      => 2,
        "page"      => 3,
        "autoload"  => 4
    ]
);


$router->add(
    "/(du-an)/{city}/{slug}/p{page}",
    [
        "controller" => "indexnew",
        "action"     => "searchProjectCityDistrict",
        "listingType"     => 1,
        "city"      => 2,
        "slug"  => 3,
        "page"      => 4
    ]
);

$router->add(
    "/(du-an)/{city}/{district}/p{page}/autoload",
    [
        "controller" => "indexnew",
        "action"     => "searchProjectCityDistrict",
        "listingType"     => 1,
        "city"      => 2,
        "district"  => 3,
        "page"      => 4,
        "autoload"  => 5
    ]
);
// B. detail listing: /listingType/propertyType/city/district/id12345   --> /mua/nha/hcm/quan-3/id12345
$router->add(
    "/(mua|thue)/{propertyType}/{city}/{district}/id{listingid}",
    [
        "controller" => "indexnew",
        "action"     => "detail",
        "listingType"     => 1,
        "propertyType"  => 2,
        "city"      => 3,
        "district"  => 4,
        "listingid" => 5
    ]
);
// C. detail project : /du-an/city/district/slug-id1257   -->  /du-an/hcm/quan-1/vinhome-id1257
$router->add(
    "/du-an/{city}/{district}/{slug}-id{projectId}",
    [
        "controller" => "indexnew",
        "action"     => "project",
        "city"      => 1,
        "district"  => 2,
        "slug"      => 3,
        "projectId" => 4
    ]
);
// D. type project : /du-an/city/district/slug-id1257/type    -->   /du-an/hcm/quan-2/vinhome-id1257/ban
$router->add(
    "/du-an/{city}/{district}/{slug}-id{projectId}/(ban|thue)",
    [
        "controller" => "indexnew",
        "action"     => "typeproject",
        "city"       => 1,
        "district"   => 2,
        "slug"       => 3,
        "projectId"  => 4,
        'typeProject' => 5
    ]
);

$router->add(
    "/du-an/{city}/{district}/{slug}-id{projectId}/(ban|thue)/p{page}",
    [
        "controller" => "indexnew",
        "action"     => "typeproject",
        "city"       => 1,
        "district"   => 2,
        "slug"       => 3,
        "projectId"  => 4,
        "typeProject" => 5,
        "page"       => 6
    ]
);

// redirect 301: old link search
$router->add(
    "/(mua|thue)/{slug}",
    [
        "controller" => "indexnew",
        "action"     => "search",
        "listingType"     => 1,
        "slug"     => 2
    ]
);
// redirect 301: old link detail
$router->add(
    "/(mua|thue)/{slug}-id{listingid}",
    [
        "controller" => "indexnew",
        "action"     => "detailredirect",
        "listingType"     => 1,
        "slug"     => 2,
        "listingid"     => 3
    ]
);
// Define your routes here
$router->notFound(
    [
        'controller' => 'index',
        'action'     => 'error',
    ]
);

$router->add(
    "/{slug}",
    [
        "controller" => "page",
        "action"     => "landingpage",
        "slug"     => 1
    ]
);

$router->add(
    "/transfer-collection",
    [
        "controller" => "index",
        "action" => "transfercollection",
    ]
);


/* Regiter Facebook */
$router->add(
    "/check-acount",
    [
        "controller" => "authen",
        "action"     => "checkacount",
    ]
);

$router->add(
    "/dang-xuat",
    [
        "controller" => "authen",
        "action"     => "logout",
    ]
);

$router->add(
    "/xac-nhan-tai-khoan-facebook",
    [
        "controller" => "authen",
        "action"     => "confirmacount",
    ]
);
$router->add(
    "/kich-hoat-tai-khoan/{token}",
    [
        "controller" => "authen",
        "action"     => "confirmacountemail",
        "token"     => "",
    ]
);
$router->add(
    "/xac-nhan-tai-khoan",
    [
        "controller" => "authen",
        "action"     => "confirmotp",
    ]
);

$router->add(
    "/gui-otp",
    [
        "controller" => "authen",
        "action"     => "postotp",
    ]
);

$router->add(
    "/nha-gan-san-bay",
    [
        "controller" => "page",
        "action"     => "nhagansanbay",
    ]
);

$router->add(
    "/diy_app",
    [
        "controller" => "index",
        "action"     => "diyApp"
    ]
);

$router->add(
    "/app",
    [
        "controller" => "index",
        "action"     => "vietnamgrooveApp"
    ]
);

$router->add(
    "/vietnamgroove_app",
    [
        "controller" => "index",
        "action"     => "vietnamgrooveApp"
    ]
);

$router->add(
    "/vietnamgroove-easy",
    [
        "controller" => "page",
        "action"     => "vietnamgrooveeasy"
    ]
);

$router->add(
    "/uu-dai-dang-tin-doc-quyen",
    [
        "controller" => "page",
        "action"     => "uudai"
    ]
);



$router->add(
    "/mua",
    [
        "controller" => "index",
        "action"     => "landing",
        "listingType" => 1
    ]
);

$router->add(
    "/thue",
    [
        "controller" => "index",
        "action"     => "landing",
        'listingType'     => 2,
    ]
);

$router->add(
    "/content-thue",
    [
        "controller" => "page_content_for_rent",
        "action" => "rent"
    ]
);

$router->add(
    "/content-du-an",
    [
        "controller" => "page_content_for_rent",
        "action" => "project"
    ]
);

$router->add(
    "/content-listing-by-location-buy",
    [
        "controller" => "listing_by_location",
        "action" => "buy"
    ]
);

$router->add(
    "/content-listing-by-location-rent",
    [
        "controller" => "listing_by_location",
        "action" => "rent"
    ]
);

$router->add(
    "/block-same-price",
    [
        "controller" => "listing_by_location",
        "action" => "sameprice"
    ]
);

$router->add(
    "/block-same-project",
    [
        "controller" => "listing_by_location",
        "action" => "sameproject"
    ]
);

$router->add(
    "/block-buy-rent-for-detail-project/{projectId}/{listingType}",
    [
        "controller" => "listing_by_location",
        "action" => "rentBuyForDetailProject",
        "projectId"     => 1,
        "listingType"     => 2
    ]
);

$router->add(
    "/block-nearby-for-detail-project",
    [
        "controller" => "listing_by_location",
        "action" => "nearbyForDetailProject"
    ]
);

$router->add(
    "/content-listing-by-location-project",
    [
        "controller" => "listing_by_location",
        "action" => "project"
    ]
);

$router->add(
    "/content-listing-by-location-bdsforrent",
    [
        "controller" => "listing_by_location",
        "action" => "bdsforrent"
    ]
);

$router->add(
    "/dieu-khoan",
    [
        "controller" => "page",
        "action"     => "dieukhoan",
    ]
);
//
$router->add(
    "/sell-apartment",
    [
        "controller" => "agent",
        "action"     => "sellapartment",
    ]
);

$router->add(
    "/sell-home",
    [
        "controller" => "agent",
        "action"     => "sellhome",
    ]
);

$router->add(
    "/sell-ground",
    [
        "controller" => "agent",
        "action"     => "sellground",
    ]
);
// thuê để ở
$router->add(
    "/rent-stay-apartment",
    [
        "controller" => "agent",
        "action"     => "rentstayapartment",
    ]
);

$router->add(
    "/rent-stay-home",
    [
        "controller" => "agent",
        "action"     => "rentstayhome",
    ]
);

$router->add(
    "/rent-stay-villa",
    [
        "controller" => "agent",
        "action"     => "rentstayvilla",
    ]
);

$router->add(
    "/rent-stay-motel",
    [
        "controller" => "agent",
        "action"     => "rentstaymotel",
    ]
);
// thuê thương mại
$router->add(
    "/rent-trade-office",
    [
        "controller" => "agent",
        "action"     => "renttradeoffice",
    ]
);

$router->add(
    "/rent-trade-ground",
    [
        "controller" => "agent",
        "action"     => "renttradeground",
    ]
);

$router->add(
    "/rent-trade-villa",
    [
        "controller" => "agent",
        "action"     => "renttradevilla",
    ]
);

$router->add(
    "/rent-trade-home",
    [
        "controller" => "agent",
        "action"     => "renttradehome",
    ]
);
//
$router->add(
    "/tro-giup",
    [
        "controller" => "page",
        "action"     => "trogiup",
    ]
);

$router->add("/api/{name}/:params",
    [
        'controller' => "api",
        'action'     => "call",
        'name'     => 1,
        'params'     => 2,
    ]
);


$router->add(
    "/lien-he",
    [
        "controller" => "page",
        "action"     => "lienhe"
    ]
);

$router->add(
    "/dich-vu",
    [
        "controller" => "index",
        "action"     => "dichvu",
    ]
);

$router->add(
    "/yeu-thich",
    [
        "controller" => "indexnew",
        "action"     => "yeuthich",
    ]
);


$router->add(
    "/ky-gui-bds",
    [
        "controller" => "index",
        "action"     => "dangtinbannha",
    ]
);


$router->add(
    "/chinh-sua-tin-dang/{id:[0-9]+}",
    [
        "controller" => "myuser",
        "action"     => "editlisting",
    ]
);

$router->add(
    "/chinh-sua-tin-dang-chu-nha/{id:[0-9]+}",
    [
        "controller" => "myuser",
        "action"     => "editlistingowner",
    ]
);

$router->add(
    "/ban",
    [
        "controller" => "page",
        "action"     => "sale",
    ]
);

$router->add(
    "/thay-doi-mat-khau/{code}",
    [
        "controller" => "authen",
        "action"     => "resetpass",
    ]
);

$router->add(
    "/bo-suu-tap/p{page}",
    [
        "controller" => "myuser",
        "action"     => "mycollection",
        "page"    =>1
    ]
);
$router->add(
    "/bo-suu-tap",
    [
        "controller" => "myuser",
        "action"     => "mycollection",
    ]
);

$router->add(
    "/bo-suu-tap/chi-tiet/{id}",
    [
        "controller" => "index",
        "action"     => "mycollectiondetail",
        "id"    => 0
    ]
);
$router->add(
    "/bo-suu-tap/chi-tiet/{id}/p{page}",
    [
        "controller" => "index",
        "action"     => "mycollectiondetail",
        "id"    => 0,
        "page"    =>1
    ]
);

$router->add(
    "/khoa-hoc-moi-gioi",
    [
        "controller" => "index",
        "action"     => "training",
    ]
);


$router->add(
    "/tin-dang",
    [
        "controller" => "myuser",
        "action"     => "mylisting",
    ]
);

$router->add(
    "/tai-khoan",
    [
        "controller" => "myuser",
        "action"     => "myaccount",
    ]
);

$router->add(
    "/quan-ly-tai-khoan",
    [
        "controller" => "myuser",
        "action"     => "manageaccount",
    ]
);

$router->add(
    "/tac-vu-nguoi-dung",
    [
        "controller" => "authen",
        "action"     => "nologin",
    ]
);

$router->add(
    "/quan-ly-khach-hang",
    [
        "controller" => "myuser",
        "action"     => "managecustomer",
    ]
);

$router->add(
    "/quan-ly-khach-hang/p{page}",
    [
        "controller" => "myuser",
        "action"     => "managecustomer",
        "page"    =>1
    ]
);

$router->add(
    "/my-account-agent",
    [
        "controller" => "myuser",
        "action"     => "myaccountagent",
    ]
);

$router->add(
    "/agent/upload-image",
    [
        "controller" => "api",
        "action"     => "upload"
    ]
);


$router->add(
    "/ve-vietnamgroove",
    [
        "controller" => "page",
        "action"     => "gioithieu",
    ]
);

$router->add(
    "/moi-gioi",
    [
        "controller" => "page",
        "action"     => "moigioi",
    ]
);

$router->add(
    "/chinh-sach-bao-mat",
    [
        "controller" => "page",
        "action"     => "chinhsachbaomat",
    ]
);
$router->add(
    "/dat-lich-thanh-cong",
    [
        "controller" => "page",
        "action"     => "datlichthanhcong",
    ]
);
$router->add(
    "/gui-yeu-cau-thanh-cong",
    [
        "controller" => "page",
        "action"     => "guiyeucauthanhcong",
    ]
);
$router->add(
    "/yeu-thich-thanh-cong",
    [
        "controller" => "page",
        "action"     => "yeuthichthanhcong",
    ]
);
$router->add(
    "/dang-tin-thanh-cong",
    [
        "controller" => "page",
        "action"     => "dangtinthanhcong",
    ]
);
$router->add(
    "/nghe-nghiep",
    [
        "controller" => "page",
        "action"     => "nghenghiep",
    ]
);

$router->add(
    "/thank-you",
    [
        "controller" => "page",
        "action"     => "thankyou",
    ]
);

$router->add(
    "/diem-giao-dich",
    [
        "controller" => "page",
        "action"     => "tradecenter",
    ]
);

$router->add(
    "/diem-giao-dich/p{page}",
    [
        "controller" => "page",
        "action"     => "tradecenter",
        "page"       => 1
    ]
);

$router->add(
    "/thank-you-ban",
    [
        "controller" => "page",
        "action"     => "thankyouban",
    ]
);

$router->add(
    "/gui-loi-yeu-thuong",
    [
        "controller" => "page",
        "action"     => "event",
    ]
);


$router->add(
    "/top-nha-5-ty",
    [
        "controller" => "page",
        "action"     => "toplisting",
    ]
);

$router->add(
    "/job-fair",
    [
        "controller" => "special",
        "action"     => "jobfair",
    ]
);

$router->add(
    "/hackathon-2018",
    [
        "controller" => "hackathon",
        "action"     => "hackathon",
    ]
);

$router->add(
    "/staff-of-the-year-2018",
    [
        "controller" => "vote",
        "action"     => "index",
    ]
);

$router->add(
    "/download-app-ban-bds",
    [
        "controller" => "index",
        "action"     => "directdiy",
    ]
);
/* User feed Facebook */
$router->add(
    "/feed/feedFB.csv",
    [
        "controller" => "index",
        "action"     => "feedfacebook",
    ]
);
/* User feed Facebook */
$router->add(
    "/bat-dong-san-an-toan",
    [
        "controller" => "page",
        "action"     => "realestateprivate",
    ]
);

$router->add(
    "/bat-dong-san-noi-bat-2019",
    [
        "controller" => "page",
        "action"     => "bds2019",
    ]
);

$router->add(
    "/get-buy-in-request",
    [
        "controller" => "index",
        "action"     => "getBuyInRequest",
    ]
);

$router->add(
    "/get-bds2019",
    [
        "controller" => "index",
        "action"     => "getBds2019",
    ]
);

/**
* Cache genarate
*/
$router->add(
    "/cache/location-slug",
    [
        "controller" => "cache",
        "action" => "locationSlug"
    ]
);

$router->add(
    "/cache/listing-detail/{id}",
    [
        "controller" => "cache",
        "action" => "listingDetail",
        "id" => 1
    ]
);


/**
 * Modal view
 */
$router->add(
    "/modal/need-home",
    [
        "controller" => "modal",
        "action" => "needHome"
    ]
);

$router->add(
    "/modal/commons",
    [
        "controller" => "modal",
        "action" => "commons"
    ]
);

$router->add(
    "/bo-tim-kiem",
    [
        "controller" => "myuser",
        "action"     => "mysearchs",
    ]
);

$router->add(
    "/share/{code}",
    [
        "controller" => "indexnew",
        "action"     => "share",
        "code" => 1
    ]
);
$router->add(
    "/khuyen-mai",
    [
        "controller" => "promotion",
        "action"     => "promo"
    ]
);

$router->add(
    "/khuyen-mai/cam-on",
    [
        "controller" => "promotion",
        "action"     => "thankyou"
    ]
);

$router->add(
    "/thue-nha-sieu-toc",
    [
        "controller" => "fast",
        "action"     => "fast"
    ]
);

$router->add(
    "/thue-nha-sieu-toc/cam-on",
    [
        "controller" => "fast",
        "action"     => "thankyou"
    ]
);

$router->add(
	"/feed",
	[
		"controller" => "rss",
		"action"     => "rss",
	]
);

$router->add(
	"/du-an-hcm{slug}",
	[
		"controller" => "indexnew",
		"action"     => "redirectproject",
        "slug"     => 1
	]
);

$router->add(
	"/du-an/du-an{slug}",
	[
		"controller" => "indexnew",
		"action"     => "redirectproj",
        "slug"     => 1
	]
);

// Pricing chart
// 1. city
$router->add(
	"/gia-nha-dat/{city}",
	[
		"controller" => "pricing",
		"action"     => "city",
        "city"      => 1
	]
);
// 2. city/slug
$router->add(
	"/gia-nha-dat/{city}/{slug}",
	[
		"controller" => "pricing",
		"action"     => "citySlug",
        "city"      => 1,
        "slug"      => 2
	]
);

$router->add(
	"/gia-nha-dat/danh-gia-tien-ich-bds",
	[
		"controller" => "pricing",
		"action"     => "utility"
	]
);
//

$router->add(
    "/mua-nha-nhu-y",
    [
        "controller" => "fast",
        "action"     => "buy"
    ]
);

$router->add(
    "/mua-nha-nhu-y/cam-on",
    [
        "controller" => "fast",
        "action"     => "thankyoubuy"
    ]
);

$router->add(
    "/app/khuyen-mai",
    [
        "controller" => "promotion",
        "action"     => "app"
    ]
);

$router->add(
    "/app/thue-nha-sieu-toc",
    [
        "controller" => "fast",
        "action"     => "app"
    ]
);

$router->add(
    "/app/dich-vu/phap-ly-bat-dong-san",
    [
        "controller" => "promotion",
        "action"     => "juridical"
    ]
);

$router->add(
    "/app/dich-vu/thong-tin-quy-hoach",
    [
        "controller" => "promotion",
        "action"     => "zoning"
    ]
);

$router->add(
    "/app/dich-vu/thu-tuc-va-ho-so-vay-mua-nha",
    [
        "controller" => "promotion",
        "action"     => "loan"
    ]
);

$router->add(
    "/app/dich-vu/dam-bao-thanh-toan-ngan-hang",
    [
        "controller" => "promotion",
        "action"     => "pay"
    ]
);

// 1. city
$router->add(
	"/app/gia-nha-dat/{city}",
	[
		"controller" => "pricing",
		"action"     => "appCity",
        "city"      => 1
	]
);
// 2. city/slug
$router->add(
	"/app/gia-nha-dat/{city}/{slug}",
	[
		"controller" => "pricing",
		"action"     => "appCitySlug",
        "city"      => 1,
        "slug"      => 2
	]
);

$router->add(
	"/app/diem-tien-ich/{city}/{slug}",
	[
		"controller" => "pricing",
		"action"     => "appScoreCitySlug",
        "city"      => 1,
        "slug"      => 2
	]
);
// deepLink for open app
// 1. detail listing
$router->add(
    "/listings",
    [
        "controller" => "index",
        "action"     => "openApp"
    ]
);
// 2. detail collection
$router->add(
    "/baskets",
    [
        "controller" => "index",
        "action"     => "openApp"
    ]
);
// 3. search listing
$router->add(
    "/listings/search",
    [
        "controller" => "index",
        "action"     => "openApp"
    ]
);
// 4. promotion
$router->add(
    "/promo",
    [
        "controller" => "index",
        "action"     => "openApp"
    ]
);
// 5. list project
$router->add(
    "/projects/listing",
    [
        "controller" => "index",
        "action"     => "openApp"
    ]
);
// 6. detail project
$router->add(
    "/projects",
    [
        "controller" => "index",
        "action"     => "openApp"
    ]
);
// 7. neighborhood
$router->add(
    "/neighborhood",
    [
        "controller" => "index",
        "action"     => "openApp"
    ]
);
// 8. only Định giá
$router->add(
    "/pricing",
    [
        "controller" => "index",
        "action"     => "openApp"
    ]
);
// 9. Thẩm định
$router->add(
    "/pricing/appraisal",
    [
        "controller" => "index",
        "action"     => "openApp"
    ]
);
// 10. Homepage
$router->add(
    "/homepage",
    [
        "controller" => "index",
        "action"     => "openApp"
    ]
);
// 11. trò chuyện
$router->add(
    "/conversation",
    [
        "controller" => "index",
        "action"     => "openApp"
    ]
);
// 12. profile
$router->add(
    "/users",
    [
        "controller" => "index",
        "action"     => "openApp"
    ]
);
// 13. post listing: đăng tin
$router->add(
    "/listings/post",
    [
        "controller" => "index",
        "action"     => "openApp"
    ]
);
// 14. dream house
$router->add(
    "/listings/request",
    [
        "controller" => "index",
        "action"     => "openApp"
    ]
);
// 15. Forgot password
$router->add(
    "/users/password/forgot",
    [
        "controller" => "index",
        "action"     => "openApp"
    ]
);
// 16. Agent benefit
$router->add(
    "/users/agent/benefit",
    [
        "controller" => "index",
        "action"     => "openApp"
    ]
);
// 17. TC detail
$router->add(
    "/tc",
    [
        "controller" => "index",
        "action"     => "openApp"
    ]
);
// 18. detail Định giá of a location
$router->add(
    "/pricing/location",
    [
        "controller" => "index",
        "action"     => "openApp"
    ]
);
// 19. share listing
$router->add(
    "/app/share/{code}",
    [
        "controller" => "index",
        "action"     => "openApp",
        "code"     => 1
    ]
);
// 20. search listing
$router->add(
    "/projects/search",
    [
        "controller" => "index",
        "action"     => "openApp"
    ]
);

// setting noti
$router->add(
    "/tai-khoan/thong-bao",
    [
        "controller" => "myuser",
        "action"     => "mysetting",
    ]
);
// webview seller report on app
$router->add(
	"/user/listing-report/{listingid}",
	[
		"controller" => "webview",
		"action"     => "sellerReport",
        "listingid"      => 1
	]
);
// rental
$router->add(
    "/du-an/{city}/{district}/{slug}-id{projectId}/danh-sach-can-ho",
    [
        "controller" => "indexnew",
        "action"     => "apartmentsInProject",
        "city"      => 1,
        "district"  => 2,
        "slug"      => 3,
        "projectId" => 4
    ]
);

$router->add(
    "/du-an/{city}/{district}/{slug}-id{projectId}/danh-sach-can-ho/p{page}",
    [
        "controller" => "indexnew",
        "action"     => "apartmentsInProject",
        "city"      => 1,
        "district"  => 2,
        "slug"      => 3,
        "projectId" => 4,
        'page'      => 5
    ]
);

$router->add(
    "/(du-an-noi-bat)",
    [
        "controller" => "indexnew",
        "action"     => "featureProjects",
        "listingType"     => 1,
    ]
);

$router->add(
    "/more-feature-projects/block-number-{page}",
    [
        "controller" => "listing_by_location",
        "action"     => "moreFeatureProjects",
        "page"      => 1
    ]
);

$router->add(
    "/so-sanh-bat-dong-san",
    [
        "controller" => "indexnew",
        "action"     => "compareListing",
    ]
);  

$router->add(
    "/quy-hoach",
    [
        "controller" => "indexnew",
        "action"     => "planning"
    ]
);

$router->add(
    "/dang-tin",
    [
        "controller" => "indexnew",
        "action"     => "search",
        "listingType"     => 1,
        "slug"     => 2
    ]
);

$router->handle();
