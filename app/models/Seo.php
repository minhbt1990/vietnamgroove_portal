<?php

class Seo {

    public static function GetSlug($propertyTypeId, $cityId, $districtId, $wardId=0) {
        if (App::contain($districtId, ",")) {
            $districtId = 0;
        }
        if (App::contain($wardId, ",")) {
            $wardId = 0;
        }
        return json_decode(Service::GetCache(sprintf(GET_SLUG, $propertyTypeId, $cityId, $districtId, $wardId), INCLUDE_LANG));
    }

    public static function HotDistricts($listingTypeId) {
        return json_decode(Service::GetCache(sprintf(GET_HOT_DISTRICT, $listingTypeId), INCLUDE_LANG));
    }

    public static function GetCities($propertyTypeId) {
        return json_decode(Service::GetCache(sprintf(GET_CITIES_WITH_SEO, $propertyTypeId), INCLUDE_LANG));
    }

    public static function DistrictsFromCity($cityId, $propertyTypeId) {
        return json_decode(Service::GetCache(sprintf(GET_DISTRICT_FROM_CITY_WITH_SEO, $cityId, $propertyTypeId), INCLUDE_LANG));
    }

    public static function Detail($slug) {
        return json_decode(Service::GetCache(sprintf(GET_SEO_DETAIL, $slug), INCLUDE_LANG));
    }

    public static function PageSlug($slug) {
        return json_decode(Service::GetCache(sprintf(GET_PAGE_SLUG, $slug), INCLUDE_LANG));
    }

    public static function SpecialLocation($propertyTypeId) {
        return json_decode(Service::GetCache(sprintf(GET_SEO_SPECIAL_LOCATIONS, $propertyTypeId), INCLUDE_LANG));
    }
}
