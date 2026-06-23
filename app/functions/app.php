<?php

use Phalcon\Cache\Backend\File as BackFile;
use Phalcon\Cache\Frontend\Data as FrontData;

class App
{
    /**
    ** CACHE RELATIVE
    **/
    public static function setupCache($type) {
        $frontCache = new FrontData(
            [
                'lifetime' => 2592000,
            ]
        );
        if($type == 2){
            $cache = new BackFile(
                $frontCache,
                [
                    'prefix' => 'cache_',
                    'cacheDir' => APP_PATH.'/../cache_data/',
                ]
            );
        } else {
            $cache = new BackFile(
                $frontCache,
                [
                    'prefix' => 'cache_',
                    'cacheDir' => APP_PATH.'/../cache/',
                ]
            );
        }
        
        /*if (!$cache->exists("VERSION") || $cache->get('VERSION') != VERSION) {
            App::clearAllCache($cache);
        }*/
        return $cache;
    }

    public static function setCache($key, $value, $type=1, $lifeTime = 2592000) {
        $cache = App::setupCache($type, $lifeTime);

        $key = urlencode($key);

        $cache->save($key, $value);
    }

    public static function getCache($key, $type=1) {
        $cache = App::setupCache($type);

        $key = urlencode($key);
        
        return $cache->get($key);
    }

    public static function clearCache($key) {
        $cache = setupCache();
        if ($cache->exists($key)) {
            $cache->delete($key);
        } 
    }

    public static function clearAllCache($cache) {
        $keys = $cache->queryKeys();
        foreach ($keys as $key) {
            $cache->delete($key);
        }
    }

    /**
    ** COMMON
    **/
    public static function getCurrentClientIp()
    {
        if (!empty($_SERVER['HTTP_CLIENT_IP'])) {
            return $_SERVER['HTTP_CLIENT_IP'];
        } elseif (!empty($_SERVER['HTTP_X_FORWARDED_FOR'])) {
            return $_SERVER['HTTP_X_FORWARDED_FOR'];
        } else {
            return $_SERVER['REMOTE_ADDR'];
        }
        return "";
    }

    public static function renderPage(int $page = 1)
    {
        $fullUrl = str_replace('&advance=1', '', $_SERVER['REQUEST_URI']);
        $fullUrl = str_replace('advance=1', '', $fullUrl);
        $currentPage = explode("?", $fullUrl);
        if(!App::containMath($fullUrl, "/\/p\d{1,}/")){
            $pageStr = "/p1";
            if(!empty($currentPage[1])) {
                $pageStr .= "?";
            }
            $fullUrl = $currentPage[0].$pageStr. ($currentPage && count($currentPage) > 1 ? $currentPage[1] : '');
                        
            $currentPage[0] = $currentPage[0]."/p1";
        }

        $currentPage = explode("/", $currentPage[0]);

        $currentPage = end($currentPage);
        return str_replace("/".$currentPage, $page > 1 ? "/p".$page : "", $fullUrl);
    }

    public static function renderPageLink($current_page, $number, $type=1)
    {
        $max_page_display = 5;
        // if(IS_MOBILE || IS_IPAD)
        if(IS_MOBILE)
            $max_page_display = 4;
        $from_page = 1;
        $str = "";
        if($current_page - ($max_page_display / 2) > 0) {
            $from_page = $current_page - 2;
        }
        
        $to_page = $from_page + $max_page_display - 1;
        if($to_page > $number) {
            $from_page -= $to_page - $number;
            $to_page = $number;
            $from_page = max(1, $to_page - 4);
        }

        for ($i = $from_page; $i <= $to_page; $i++ ) {
            if($type == 1){
                $str .= '<a class="'. ($i == $current_page ? 'current' : 'paginate') .'" href="'. App::renderPage($i) .'">'. ($i) .'</a>';
            }else {
                $str .= ' <li><a class="page-numbers '. ($i == $current_page ? 'current ' : 'paginate') . ($i >= 1000 ? ' length-num ' : '').'" href="'. App::renderPage($i) .'">'. ($i) .'</a></li>';
            }
        }

        return $str;
    }

    public static function renderPageLinkFav($current_page, $number)
    {
        $max_page_display = 5;
        $from_page = 1;
        $str = "";
        if($current_page - ($max_page_display / 2) > 0) {
            $from_page = $current_page - 2;
        }
        
        $to_page = $from_page + $max_page_display - 1;
        if($to_page > $number) {
            $from_page -= $to_page - $number;
            $to_page = $number;
            $from_page = max(1, $to_page - 4);
        }

        for ($i = $from_page; $i <= $to_page; $i++ ) {
          $str .= '<a class="'. ($i == $current_page ? 'current' : 'paginate') .'" href="'. App::renderPageFav($i) .'">'. ($i) .'</a>';
        }

        return $str;
    }

    public static function renderPageFav(int $page = 1)
    {
        $fullUrl = $_SERVER['REQUEST_URI'];
        $currentPage = $_GET['fav'];       

        if(!empty($currentPage) || $page==1){
            return str_replace("?fav=".$currentPage, $page > 1 ? "?fav=".$page : "", $fullUrl);
        }
        return $fullUrl."?fav=".$page;
    }

    public static function textToVN($str)
    {
        $str = preg_replace("/(à|à|á|ạ|ả|ã|â|ầ|ấ|ậ|ẩ|ẫ|ă|ằ|ắ|ặ|ẳ|ẵ)/", "a", $str);
        $str = preg_replace("/(à|à|á|ạ|ả|ã|â|ầ|ấ|ậ|ẩ|ẫ|ă|ằ|ắ|ặ|ẳ|ẵ)/", "a", $str);

        $str = preg_replace("/(è|é|ẹ|ẻ|ẽ|ê|ề|ế|ệ|ể|ễ)/", "e", $str);
        $str = preg_replace("/(è|é|é|ẹ|ẻ|ẽ|ê|ề|ế|ệ|ể|ễ)/", "e", $str);

        $str = preg_replace("/(ì|í|ị|ỉ|ĩ)/", "i", $str);
        
        $str = preg_replace("/(ò|ó|ó|ọ|ỏ|õ|ô|ồ|ố|ộ|ổ|ỗ|ơ|ờ|ớ|ợ|ở|ỡ)/", "o", $str);
        $str = preg_replace("/(ò|ó|ó|ọ|ỏ|õ|ô|ồ|ố|ộ|ổ|ỗ|ơ|ờ|ớ|ợ|ở|ỡ)/", "o", $str);

        $str = preg_replace("/(ù|ú|ụ|ủ|ũ|ư|ừ|ứ|ự|ử|ữ)/", "u", $str);
        $str = preg_replace("/(ỳ|ý|ỵ|ỷ|ỹ)/", "y", $str);
        $str = preg_replace("/(đ)/", "d", $str);

        $str = preg_replace("/(À|Á|Ạ|Ả|Ã|Â|Ầ|Ấ|Ậ|Ẩ|Ẫ|Ă|Ằ|Ắ|Ặ|Ẳ|Ẵ)/", "A", $str);
        $str = preg_replace("/(È|É|Ẹ|Ẻ|Ẽ|Ê|Ề|Ế|Ệ|Ể|Ễ)/", "E", $str);
        $str = preg_replace("/(Ì|Í|Ị|Ỉ|Ĩ)/", "I", $str);
        $str = preg_replace("/(Ò|Ó|Ọ|Ỏ|Õ|Ô|Ồ|Ố|Ộ|Ổ|Ỗ|Ơ|Ờ|Ớ|Ợ|Ở|Ỡ)/", "O", $str);
        $str = preg_replace("/(Ù|Ú|Ụ|Ủ|Ũ|Ư|Ừ|Ứ|Ự|Ử|Ữ)/", "U", $str);
        $str = preg_replace("/(Ỳ|Ý|Ỵ|Ỷ|Ỹ)/", "Y", $str);
        $str = preg_replace("/(Đ)/", "D", $str);
        return $str;
    }

    public static function str2url($str = NULL, $sperator = "-")
    {
        if(!$str) return NULL;

        $str = mb_strtolower($str,'utf-8');
        $str = App::textToVN($str);

        $str = str_replace(array('&amp;', '&quot;', '&lt;', '&gt;', '*', '/')," ",$str);
        $str = preg_replace("/[^a-zA-Z0-9- ]/", "-", $str);
        $str = preg_replace('/\s\s+/', ' ', $str );
        $str = trim($str);
        $str = preg_replace('/\s+/', $sperator, $str );

        $str = str_replace("----","-",$str);
        $str = str_replace("---","-",$str);
        $str = str_replace("--","-",$str);
        $str = trim($str, $sperator);
        $str = strtolower($str);
        return $str;
    }
    
    public static function str2id($str = NULL, $sperator = "_")
    {
        if(!$str) return NULL;

        $str = mb_strtolower($str,'utf-8');
        $str = App::textToVN($str);

        $str = str_replace(array('&amp;', '&quot;', '&lt;', '&gt;', '*', '/')," ",$str);
        $str = preg_replace("/[^a-zA-Z0-9- ]/", "_", $str);
        $str = preg_replace('/\s\s+/', ' ', $str );
        $str = trim($str);
        $str = preg_replace('/\s+/', $sperator, $str );
        
        $str = str_replace("-","_",$str);
        $str = str_replace("____","_",$str);
        $str = str_replace("___","_",$str);
        $str = str_replace("__","_",$str);
        $str = trim($str, $sperator);
        $str = strtolower($str);
        if(substr($str, 0,1) == '1' || substr($str, 0,1) == '2' || substr($str, 0,1) == '3' ||
            substr($str, 0,1) == '4' || substr($str, 0,1) == '5' || substr($str, 0,1) == '6' ||
            substr($str, 0,1) == '7' || substr($str, 0,1) == '8' ||  substr($str, 0,1) == '9')
            $str = '_'.$str;
        return $str;
    }
    
    public static function str2name($str = NULL, $sperator = "-")
    {
        if(!$str) return NULL;

        $str = mb_strtolower($str,'utf-8');
        $str = App::textToVN($str);

        $str = str_replace(array('&amp;', '&quot;', '&lt;', '&gt;', '*', '/')," ",$str);
        $str = preg_replace("/[^a-zA-Z0-9- ]/", "-", $str);
        $str = preg_replace('/\s\s+/', ' ', $str );
        $str = trim($str);
        $str = preg_replace('/\s+/', $sperator, $str );

        $str = str_replace("----","-",$str);
        $str = str_replace("---","-",$str);
        $str = str_replace("--","-",$str);
        $str = trim($str, $sperator);
        $str = strtolower($str);
        return $str;
    }

    public static function contain($str, $found){
        if (strpos($str, $found) !== false) {
           return true;
        }
        return false;
    }
    public static function containMath($str, $found){
        if (preg_match($found, $str, $matches)){
            return true;
        }
        return false;
    }

    public static function swap(&$a, &$b){
        $temp = $a;
        $a = $b;
        $b = $temp;
    }

    public static function renderRangeSize($from, $to){
        $to = ($to === MAX_SIZE ? null : $to);
        $unit = "m";
        $default = "Diện tích";
        if(!$from && !$to) {
            return $default;
        }
        else {
            if($from && $to) {
                return "$from - $to $unit";
            } elseif(!$to) {
                return "> $from $unit"; 
            }
            elseif (!$from) {
                return "< $to $unit"; 
            }
        }
    }

    public static function renderRangePrice($from, $to){
        $to = ($to === MAX_PRICE ? 0 : $to);

        $unit = "ngàn";
        if($to > 999999999 || $from > 999999999) {
            $unit = "tỷ";
            $to = $to / NUMBER_BILLION;
            $from = $from / NUMBER_BILLION;
        } else if($to > 999999 || $from > 999999) {
            $unit = "triệu";
            $to = $to / NUMBER_BILLION;
            $from = $from / NUMBER_BILLION;
        }
        else {
            $to = $to / NUMBER_THOUSAND;
            $from = $from / NUMBER_THOUSAND;
        }

        $default = "Giá";

        if(!$from && !$to) {
            return $default;
        }
        else {
            if($from && $to) {
                return "$from - $to $unit";
            } elseif(!$to) {
                return "> $from $unit"; 
            }
            elseif (!$from) {
                return "< $to $unit"; 
            }
        }
    }

    public static function renderPrice($value){
        $unit = "ngan";
        if($value > 999999999) {
            $unit = "ty";
            $value = $value / NUMBER_BILLION;
        }
        else if($value > 999999) {
            $unit = "trieu";
            $value = $value / NUMBER_MILLION;
        }
        else {
            $value = $value / NUMBER_THOUSAND;
        }

        if($value)
            return "$value$unit";
        return false;
    }
    
    public static function renderPriceNotUnit($value){
        if($value > 999999999) {
            $value = $value / NUMBER_BILLION;
        }
        else if($value > 999999) {
            $value = $value / NUMBER_MILLION;
        }
        else {
            $value = $value / NUMBER_THOUSAND;
        }

        if($value)
            return "$value";
        return false;
    }
    
    public static function renderPriceNotUnitRound($value){
        if($value > 999999999) {
            $value = round($value / NUMBER_BILLION, 1);
        }
        else if($value > 999999) {
            $value = round($value / NUMBER_MILLION,1);
        }
        else {
            $value = round($value / NUMBER_THOUSAND,1);
        }

        if($value) {
            // If the $value is an integer number, no need to include ".0" at the end of the value
            return number_format($value, (int) $value * 10 / 10 == $value ? 0 : 1, ",", " ");
        }
        return false;
    }
    
    public static function priceValueSlide($value, $listingTypeId) {
        $unit = "ngan";
        if($value >= 10000000000){
            if($listingTypeId == 1){
                $unit = " tỷ";
                $value = '10+';
            } else  {
                $unit = ' triệu';
                $value = "30+";
            }
        }
        else if ($value > 999999999) {
            $unit = " tỷ";
            $value = $value / 1000000000;
        }
        else if ($value > 999999) {
            $unit = " triệu";
            $value = $value / 1000000;
        }
        else {
            if($listingTypeId == 1){
                if($value === 0){
                    $unit = ' tỷ';
                }else{
                    $unit = " ngàn";
                }
            } else {
                if($value === 0){
                    $unit = ' triệu';
                }else{
                    $unit = " ngàn";
                }
            }
            
            $value = $value / 1000;
        }
        
        return $value . $unit;
    }
    
    public static function sizeValueSlide($value) {
        $unit = " m2";
        if($value == 0){
            return '0';
        } else if($value >= 999999){
            return '150+ m2';
        } else {
            return $value.$unit;
        }
    }

    public static function renderSize($value){
        $unit = "m";
        if($value)
            return "$value$unit";
        return false;
    }

    public static function renderListingLink($listing)
    {
        // url: /listingType/propertyType/city/district/id12345
        $type = $listing->listingTypeSlug ?? null;
        $propertySlug = $listing->propertyTypeSlug ?? null;
        $citySlug = $listing->citySlug ?? null;
        $districtSlug = $listing->districtSlug ?? null;
        $listingId = $listing->listingId ?? null;
        return "/$type/$propertySlug/$citySlug/$districtSlug/id$listingId";
    }
      
    public static function renderDistrictLinkFooter($district)
    {
        return "/mua/ban-nha-rieng-$district->slug";
    }

    public static function renderListingLinkApartment($listing){
        $slug = App::str2url($listing->title);
        return "/du-an/$slug-id$listing->listingId";
    }
    
    public static function renderLinkProject($project){
        $slug = App::str2url($project->projectName);
        return '/du-an/hcm/' . App::str2url($project->districtName) . "/$slug-id$project->projectId";
	}

	public static function renderLinkApartmentsInProject($project){
        return App::renderLinkProject($project) . "/danh-sach-can-ho";
	}

	public static function renderLinkProjectWithIdAndName($projectId, $projectName){
        $slug = App::str2url($projectName);
        return "/du-an/$slug-id$projectId";
	}
	
	public static function renderLinkProjectDistrict($districtName)
    {
        return '/du-an/hcm/' . App::str2url($districtName);
    }
        
    public static function renderLinkSearchProject($type, $project){
        $typeName = intval($type) != 1 ? "thue" : "ban";
        $slug = App::str2url($project->projectName);
        return "/du-an/$project->citySlug/$project->districtSlug/$slug-id$project->projectId/$typeName";
    }
    
    public static function renderListingSeoLink($listing)
    {
        $slug = App::str2url($listing->title);
        return "$slug-id$listing->rlistingId";
    }
    
    public static function arrayToObject($arr)
    {
        return json_decode(json_encode($arr));
    }

    public static function renderSearchLink($listingTypeId,$options,$page=false){
        if(is_object($options)) { // Check tham số options truyền vào là object
            if (isset($options->propertyTypeId))
                $seoObj = Seo::GetSlug($options->propertyTypeId, $options->cityId, $options->districtId);
            else
                $seoObj = Seo::GetSlug($options->propertyList, $options->cityId, $options->districtIds);
        }else{ // Check tham số options truyền vào là mảng.
            if (isset($options['propertyTypeId'])){
                $seoObj = Seo::GetSlug($options['propertyTypeId'], $options['cityId'], $options['districtId'], $options['wardId'] ?? null);
            } else {
                $seoObj = Seo::GetSlug($options['propertyList'] ?? null, $options['cityId'], $options['districtIds'] ?? null);
            }
        }
        if($seoObj->result) {
            if(!empty($seoObj->data->slug))
            {
                return "/".$seoObj->data->slug;
            }
            else return false;
        }
        return false;
    }

    public static function startsWith($haystack, $needle)
    {
        $length = strlen($needle);
        return (substr($haystack, 0, $length) === $needle);
    }

    public static function endsWith($haystack, $needle)
    {
        $length = strlen($needle);
        if ($length == 0) {
            return true;
        }

        return (substr($haystack, -$length) === $needle);
    }
    
    public static function substr($string, $start, $length){
        return substr($string, $start, $length);
    }
    
    public static function renderPagingPricingAverage($current_page, $number, $isCity, $listingType)
    {
        $max_page_display = 5;
        // if(IS_MOBILE || IS_IPAD)
        if(IS_MOBILE)
            $max_page_display = 4;
        $from_page = 1;
        $str = "";
        if($current_page - ($max_page_display / 2) > 0) {
            $from_page = $current_page - 2;
        }
        
        $to_page = $from_page + $max_page_display - 1;
        if($to_page > $number) {
            $from_page -= $to_page - $number;
            $to_page = $number;
            $from_page = max(1, $to_page - 4);
        }

        for ($i = $from_page; $i <= $to_page; $i++ ) {
            $str .= ' <li><a class="page-numbers '. ($i == $current_page ? 'current ' : 'paginate') .'" onclick="clickPagiAverBuyRent(this, '.$i.', '.$current_page.', '.$number.', '.$isCity.', '.$listingType.'); return false;" >'. ($i) .'</a></li>';
        }

        return $str;
    }
    
    public static function renderPagingPricingAdvertising($current_page, $number, $isCity)
    {
        $max_page_display = 8;
        // if(IS_MOBILE || IS_IPAD)
        if(IS_MOBILE)
            $max_page_display = 4;
        $from_page = 1;
        $str = "";
        if($current_page - ($max_page_display / 2) > 0) {
            $from_page = $current_page - 2;
        }
        
        $to_page = $from_page + $max_page_display - 1;
        if($to_page > $number) {
            $from_page -= $to_page - $number;
            $to_page = $number;
            $from_page = max(1, $to_page - 4);
        }

        for ($i = $from_page; $i <= $to_page; $i++ ) {
            $str .= ' <li><a class="page-numbers '. ($i == $current_page ? 'current ' : 'paginate') .'" onclick="clickPagiAdvertising(this, '.$i.', '.$current_page.', '.$number.', '.$isCity.'); return false;" >'. ($i) .'</a></li>';
        }

        return $str;
    }
    // Shortens a number and attaches K, M, B, etc. accordingly
    public static function renderNumberShorten($number, $precision = 0, $divisors = null) {

        // Setup default $divisors if not provided
        if (!isset($divisors)) {
            $divisors = array(
                pow(1000, 0) => '', // 1000^0 == 1
                pow(1000, 1) => 'K', // Thousand
                pow(1000, 2) => 'M', // Million
                pow(1000, 3) => 'B', // Billion
            );    
        }

        // Loop through each $divisor and find the
        // lowest amount that matches
        foreach ($divisors as $divisor => $shorthand) {
            if (abs($number) < ($divisor * 1000)) {
                // We found a match!
                break;
            }
        }

        if (is_float($number / $divisor)) {
            $precision = 1;
        }

        // We found our match, or there were no matches.
        // Either way, use the last defined value for $divisor.
        return number_format($number / $divisor, $precision) . $shorthand;
    }
    // Shortens a number and attaches K, M, B, etc. accordingly
    public static function renderNumberShortenWithStyle($number, $precision = 0) {

        // Setup default $divisors if not provided
        $divisors = array(
            pow(1000, 0) => '', // 1000^0 == 1
            pow(1000, 1) => '<br/><span>ngàn</span>', // Thousand
            pow(1000, 2) => '<br/><span>triệu</span>', // Million
            pow(1000, 3) => '<br/><span>tỷ</span>', // Billion
        );    

        // Loop through each $divisor and find the
        // lowest amount that matches
        foreach ($divisors as $divisor => $shorthand) {
            if (abs($number) < ($divisor * 1000)) {
                // We found a match!
                break;
            }
        }

        if (is_float($number / $divisor)) {
            $precision = 1;
        }

        // We found our match, or there were no matches.
        // Either way, use the last defined value for $divisor.
        return number_format($number / $divisor, $precision, ',', '.') . $shorthand;
    }
    
    public static function renderListingLinkLevel($listing, $level)
    {
        $type = $listing->listingTypeSlug ?? null;
        $propertySlug = $listing->propertyTypeSlug ?? null;
        $citySlug = $listing->citySlug ?? null;
        $districtSlug = $listing->districtSlug ?? null;
        $wardSlug = $listing->wardSlug ?? null;
        $streetSlug = $listing->streetSlug ?? null;
        if($level == 1){
            // quận
            return "/$type/$propertySlug/$citySlug/$districtSlug";
        } else if($level == 2) {
            // phường
            return "/$type/$propertySlug/$citySlug/$districtSlug-$wardSlug";
        }  else if($level == 3){
            // đường
            return "/$type/$propertySlug/$citySlug/$districtSlug-$wardSlug-$streetSlug";
        }
        return "/$type/$propertySlug/$citySlug";
    }
}