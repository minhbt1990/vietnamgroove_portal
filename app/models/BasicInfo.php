<?php
class BasicInfo 
{
    public static function HotDistricts($listingTypeId)
    {
       return json_decode(Service::GetCache(sprintf(GET_HOT_DISTRICT, $listingTypeId), INCLUDE_LANG));
    }

    public static function SpecialDistricts($listingTypeId)
    {
       return json_decode(Service::GetCache(sprintf(GET_SPECIAL_DISTRICT, $listingTypeId), INCLUDE_LANG));
    }

    public static function GetCities()
    {
       return json_decode(Service::GetCache(GET_CITIES, INCLUDE_LANG));
    }
    
    public static function DistrictsFromCity($cityId)
    {
        return json_decode(Service::GetSam(sprintf(GET_DISTRICT_BY_CITY, $cityId)));
    }

    public static function WardsFromDistrict($districtId)
    {
        return json_decode(Service::GetSam(sprintf(GET_WARD_BY_DISTRICT, $districtId)));
    }
    
    public static function streetsFromWard($wardId)
    {
      return json_decode(Service::GetSam(sprintf(GET_STREET_BY_WARD, $wardId)));
    }
    
    public static function BankInfo()
    {
       return json_decode(Service::GetCache(GET_BANK_CONFIG, INCLUDE_LANG));
    }

    public static function AllSpecialLocation()
    {
       return json_decode(Service::GetCache(GET_SPECIAL_LOCATIONS, INCLUDE_LANG));
    }

    public static function CustomerContact($infoContact)
    {
        return json_decode(Service::Post(POST_CONTACT, $infoContact,INCLUDE_LANG));
    }
    
    public static function WardsFromDistricts($districtIds)
    {
        return json_decode(Service::PostSam(GET_WARD_BY_DISTRICTS, $districtIds));
    }
}