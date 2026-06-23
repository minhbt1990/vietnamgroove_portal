<?php

class IndexServices{

	public static function cacheLocationSlug(){
            $locations = array();
            $slugCities = Seo::GetCities(BUY_DEFAULT_PROPERTY_ID)->data;            
            $rentSlugCities = Seo::GetCities(RENT_DEFAULT_PROPERTY_ID)->data;

            foreach ($slugCities as $key => $city) {
                if($rentSlugCities[$key]->cityId == $city->cityId) {
                    $slugCities[$key]->buySlug = $city->slug;
                    $slugCities[$key]->rentSlug = $rentSlugCities[$key]->slug;
                    unset($slugCities[$key]->slug);
                }
            }
            foreach ($slugCities as $key => $city) {
                array_push($locations, array(
                    "id" => $city->cityId,
                    "name" => $city->cityName,
                    "buySlug" => $city->buySlug,
                    "rentSlug" => $city->rentSlug,
                    "isCity" => true
                ));

                $slugDistricts = Seo::DistrictsFromCity($city->cityId, BUY_DEFAULT_PROPERTY_ID)->data;
                $rentSlugDistricts =  Seo::DistrictsFromCity($city->cityId, RENT_DEFAULT_PROPERTY_ID)->data;
                //var_dump($slugDistricts);exit();
                foreach ($slugDistricts as $key => $district) {
                    if($rentSlugDistricts[$key]->districtId == $district->districtId) {
                        $slugDistricts[$key]->buySlug = $district->slug;
                        $slugDistricts[$key]->rentSlug = $rentSlugDistricts[$key]->slug;
                        unset($slugDistricts[$key]->slug);
                    }
                }

                foreach ($slugDistricts as $key => $district) {
                    array_push($locations, array(
                        "id" => $district->districtId,
                        "name" => $district->districtName,
                        "buySlug" => $district->buySlug,
                        "rentSlug" => $district->rentSlug,
                        "isCity" => false
                    ));
                }
            }
            App::setCache(LOCATION_SLUG_CACHE, json_encode($locations));
	}

	public static function cacheTest(){
		return ["cache"=>"ok"];
	}
}