<?php
class Listing 
{ 
  	public static function Detail($listingId)
    {
       return json_decode(Service::GetCache(sprintf(GET_LISTING_DETAIL,  $listingId), INCLUDE_LANG));
    }

    public static function ListDetail($dataPost)
    {
       return json_decode(Service::PostSam(GET_LIST_LISTING_DETAIL,  $dataPost, INCLUDE_LANG));
    }

    public static function GetVerifiedListings($dataPost)
    {
       return json_decode(Service::Post(GET_VERIFIED_LISTINGS, $dataPost));
    }
    
    public static function GetNewListings()
    {
       return json_decode(Service::GetCache(GET_NEW_LISTINGS, INCLUDE_LANG));
    }
    
    public static function GetHotListings($dataPost)
    {
       return json_decode(Service::Post(GET_HOT_LISTINGS, $dataPost));
    }
    
    public static function GetNews($term, $limit)
    {
       return json_decode(Service::GetNews(GET_NEWS, $term, $limit));
    }
    
    public static function GetNewsPC($term, $limit)
    {
       return json_decode(Service::GetNews(GET_NEWS_PC, $term, $limit));
    }
    
    public static function GetSeoSearch($slug)
    {
       return json_decode(Service::GetCache(sprintf(GET_SEO_DETAIL,  $slug), INCLUDE_LANG));
    }

    public static function Search($options, $page, $sort)
    {
       return json_decode(Service::Post(sprintf(GET_PROPERTIES,  $page, $sort), $options, INCLUDE_LANG));
    }
    
    public static function keywordSearch($post)
    {
        return json_decode(Service::PostSeach(SEARCH_KEYWORD, $post, INCLUDE_LANG));
    }
    
    public static function trackingKeywordSearch($post)
    {
        return json_decode(Service::PostSeach(TRACKING_KEYWORD, $post, INCLUDE_LANG));
    }
    public static function topKeyword($date,$sort,$limit,$trackon)
    {
        return json_decode(Service::GetSeach(sprintf(TOP_KEYWORD,$date,$sort,$limit,$trackon)));
    }

    public static function SearchSpecialLocation($options)
    {
       return json_decode(Service::Post(GET_PROPERTIES_FROM_SPECIAL_LOCATION, $options, INCLUDE_LANG));
    }

    public static function Similar($listingId)
    { 
       return json_decode(Service::GetCache(sprintf(GET_SIMILAR_LISTING,  $listingId), INCLUDE_LANG));
    }
    
    public static function GetRandomListing($propertyTypeId, $currencyCode)
    { 
       return json_decode(Service::GetCache(sprintf(GET_RANDOM_LISTING,  $propertyTypeId, $currencyCode), INCLUDE_LANG));
    }
    
    public static function GetTopView($currencyCode)
    { 
       return json_decode(Service::GetCache(sprintf(GET_TOP_VIEW, $currencyCode), INCLUDE_LANG));
    }
    
    public static function Nearby($listingId)
    {
       return json_decode(Service::GetCache(sprintf(GET_SPECIAL_RELATE_LISTING,  $listingId), INCLUDE_LANG));
    }
    
    public static function Exist($rlistingId)
    {
       return json_decode(Service::GetCache(sprintf(CHECK_EXIST,  $rlistingId), INCLUDE_LANG));
    }
    
    public static function RequestType()
    {
       return json_decode(Service::GetCache(GET_REQUEST_TYPE, INCLUDE_LANG));
    }
   
    public static function Calculate($data)
    {
      return json_decode(Service::PostSam(GET_LOAN_CALCULATOR, $data, INCLUDE_LANG));
    }
    
    public static function PostListing($data)
    {
      return json_decode(Service::Post(POST_LISTING, $data, INCLUDE_LANG));
    }

    public static function PostRequest($data)
    {
       return json_decode(Service::PostSam(POST_REQUEST_LISTING_INFO,  $data));
    }
    
    public static function PostService($data)
    {
      return json_decode(Service::PostSam(POST_SERVICE_NEW, $data));
    }

    public static function PostRequestLoanInfo($data)
    {
      return json_decode(Service::PostSam(POST_REQUEST_LOAN_INFO, $data));
    }
    public static function DetailCompare($data)
    {
      return json_decode(Service::Post(DETAIL_COMPARE, $data, INCLUDE_LANG));
    }
    public static function ListSeen($data)
    {
        return json_decode(Service::Post(GET_LISTSEEN, $data, INCLUDE_LANG));
    }

    public static function getlistDraw($data)
    {
        return json_decode(Service::Post(GET_POINT_IN_POLYGON, $data, INCLUDE_LANG));
    }
    
    public static function GetBuyInRequests($options)
    {
        return json_decode(Service::Post(GET_BUY_IN_REQUEST, $options, INCLUDE_LANG));
    }
    
    public static function GetDetailListing($id){
        return json_decode(Service::GetSam(sprintf(GET_DETAIL_LISTING, $id)));
    }
    
    public static function GetDetailProject($projectId){
        return json_decode(Service::GetSam(sprintf(GET_DETAIL_PROJECT_V4, $projectId)));
    }
    
    public static function GetRentCost($projectId){
        return json_decode(Service::GetSam(sprintf(GET_RENT_COST, $projectId)));
    }
    
    public static function getDataRentHome($dataPost){
        return json_decode(Service::Post(GET_RENT_HOME, $dataPost));
    }
    
    public static function getDataRentProject(){
        return json_decode(Service::GetCache(GET_RENT_PROJECT, INCLUDE_LANG));
    }
    
    public static function BedroomsFromBuilding($buildingId)
    { 
      return json_decode(Service::GetSam(sprintf(GET_BEDROOM_FROM_BUILDING, $buildingId)));
    }
    
    public static function SearchSam($dataPost)
    {
       return json_decode(Service::PostSam(GET_PROPERTIES_SAM, $dataPost));
    }
    
    public static function GetHomeListings($dataPost)
    {
       return json_decode(Service::PostSam(GET_HOME_LISTINGS, $dataPost));
    }

    public static function GetDataDetailListing($listingId)
    {
       return  json_decode(Service::GetSam(sprintf(GET_LISTING_DETAIL, $listingId)));
    }
    
    public static function GetHomeProjectListings($dataPost)
    {
       return json_decode(Service::PostSam(GET_HOME_PROJECT_LISTINGS, $dataPost));
    }
    
    public static function GetSamePriceListings($dataPost)
    {
       return json_decode(Service::PostSam(GET_SAME_PRICE_LISTINGS, $dataPost));
    }

    public static function GetSameProjectListings($dataPost)
    {
       return json_decode(Service::PostSam(GET_SAME_PROJECT_LISTINGS, $dataPost));
    }

    public static function GetRentBuyListingsForDetailProject($projectId, $listingTypeId, $page, $numberItem)
    {
       return json_decode(Service::GetSam(sprintf(GET_RENT_BUY_PROJECT_FOR_DETAIL, $projectId, $listingTypeId, $page, $numberItem)));
    }
    
    public static function GetNearbyListingsForDetailProject($dataPost)
    {
       return json_decode(Service::PostSam(GET_NEARBY_DETAIL_PROJECT_LISTINGS, $dataPost));
    }

    public static function SubcribeEmailNews($dataPost)
    {
       return json_decode(Service::PostSam(SUBCRIBE_EMAIL_NEWS, $dataPost));
    }
    
    public static function SearchListing($dataPost)
    {
       return json_decode(Service::PostSam(GET_SEARCH_LISTING, $dataPost));
    }
    
    public static function GetRentBuyListingsProject($dataPost){
        return json_decode(Service::PostSam(GET_RENT_BUY_PROJECT, $dataPost));
    }
    
    public static function GetCollectionSearch($dataPost){
        return json_decode(Service::PostSam(GET_COLLECTION_SEARCH, $dataPost));
    }
    
    public static function DeleteSearch($id)
    {
        return json_decode(Service::Delete(sprintf(DEL_SEARCH, $id)));
    }
    
    public static function GetHomeListingsHotDistrict($dataPost)
    {
       return json_decode(Service::PostSam(GET_LISTINGS_HOT_DISTRICT, $dataPost));
    }
    
	public static function GetHotKeywords($page, $item)
    {
       return json_decode(Service::GetSam(sprintf(GET_HOT_KEYWORDS, $page, $item)));
	}
	
    public static function GetDistrictsSidebar($page, $item, $dataPost)
    {
       return json_decode(Service::PostSam(sprintf(GET_DISTRICTS_SIDEBAR, $page, $item), $dataPost));
    }
    
    public static function GetDistrictsSidebarDetail($listingId, $page, $item)
    {
       return json_decode(Service::GetSam(sprintf(GET_DISTRICTS_SIDEBAR_DETAIL, $listingId, $page, $item)));
    }
    
    public static function GetStreetsSidebarDetail($listingId, $page, $item)
    {
       return json_decode(Service::GetSam(sprintf(GET_STREETS_SIDEBAR_DETAIL, $listingId, $page, $item)));
    }
    
    public static function GetStreetsSidebar($page, $item, $dataPost)
    {
       return json_decode(Service::PostSam(sprintf(GET_STREETS_SIDEBAR, $page, $item), $dataPost));
	}
	
	public static function GetWardsSidebar($page, $item, $dataPost)
    {
       return json_decode(Service::PostSam(sprintf(GET_WARDS_SIDEBAR, $page, $item), $dataPost));
    }
    
    public static function GetIndexProjectListings($dataPost)
    {
       return json_decode(Service::PostSam(GET_INDEX_PROJECT_LISTINGS, $dataPost));
	}
	
	public static function GetRSSFeeds($dataPost)
    {
       return json_decode(Service::PostSam(GET_RSS_FEEDS, $dataPost));
    }
    
    public static function GetSeoSearchNew($dataPost)
    {
       return json_decode(Service::PostSam(GET_SEO_INFOS, $dataPost));
    }
    
    public static function GetChartInfo($dataPost)
    {
       return json_decode(Service::PostSam(GET_CHART_INFOS, $dataPost));
	}
	
    public static function GetLandPrice($dataPost)
    {
       return json_decode(Service::PostPricing(GET_LAND_PRICE, $dataPost));
	}
	
    public static function GetStreetsPricingChart($districtId)
    {
       return json_decode(Service::GetSam(sprintf(GET_STREETS_PRICING_CHART, $districtId)));
	}
	
	public static function GetChannelTypesPricingChart()
    {
       return json_decode(Service::GetPricing(GET_CHANNEL_TYPES_PRICING_CHART));
	}
	
	public static function GetPricingChartCity($dataPost)
    {
       return json_decode(Service::PostPricing(GET_PRICING_CHART_CITY, $dataPost));
	}
	
	public static function GetPricingChartDistrict($dataPost)
    {
       return json_decode(Service::PostPricing(GET_PRICING_CHART_DISTRICT, $dataPost));
	}

	public static function GetPricingTopChartStreet($dataPost)
    {
       return json_decode(Service::PostPricing(GET_PRICING_TOP_CHART_STREET, $dataPost));
	}
	
	public static function GetPricingColumnChartStreet($dataPost)
    {
       return json_decode(Service::PostPricing(GET_PRICING_COLUMN_CHART_STREET, $dataPost));
    }
    
    public static function GetHotListingPricingChart($dataPost, $page, $item)
    {
       return json_decode(Service::PostSam(sprintf(GET_HOT_LISTING_PRICING_CHART, $page, $item), $dataPost));
    }
    
    public static function GetAdvertisingPricingChart($dataPost, $page, $item)
    {
       return json_decode(Service::PostPricing(sprintf(GET_ADVERTISING_PRICING_CHART, $page, $item), $dataPost));
	}

	public static function GetChannelsByType($type)
    {
       return json_decode(Service::GetPricing(sprintf(GET_CHANNELS_BY_TYPE_PRICING_CHART, $type)));
	}
	
    public static function GetNeighborhoodScore($dataPost)
    {
       return json_decode(Service::PostPricing(GET_NEIGHBORHOOD_SCORE, $dataPost));
	}
	
    public static function GetAmenitiesGroups()
    {
       return json_decode(Service::GetPricing(GET_AMENITIES_GROUPS));
	}
	
    public static function GetNeighborhoodSearch($dataPost)
    {
       return json_decode(Service::PostPricing(GET_NEIGHBORHOOD_SEARCH, $dataPost));
    }
    
    public static function GetAveragePricingChart($dataPost, $page, $item)
    {
       return json_decode(Service::PostPricing(sprintf(GET_AVERAGE_PRICING_CHART, $page, $item), $dataPost));
    }
    
    public static function GetVicinityPricingChart($dataPost, $page, $item)
    {
       return json_decode(Service::PostPricing(sprintf(GET_VICINITY_PRICING_CHART, $page, $item), $dataPost));
    }
    
    public static function GetAverageStreetPricingChart($dataPost)
    {
       return json_decode(Service::PostPricing(GET_AVERAGE_STREET_PRICING_CHART, $dataPost));
    }
    
	public static function PhoneSubscribe($dataPost)
    {
       return json_decode(Service::PostSam(PHONE_SUBSCRIBE, $dataPost));
    }
    
    public static function PhoneSubscribePricing($dataPost)
    {
       return json_decode(Service::PostSam(PHONE_SUBSCRIBE_PRICING, $dataPost));
    }
    
    public static function GetBanner($type, $position)
    {
       return json_decode(Service::GetSam(sprintf(GET_BANNER_HOME, $type, $position)));
    }
    
    public static function GetSlider()
    {
       return json_decode(Service::GetSam(GET_SLIDER_HOME));
    }
    
    public static function GetBannerNeighborhoodMobile()
    {
       return json_decode(Service::GetSam(GET_BANNER_NEIGHBORHOOD_MOBILE));
    }
    
    public static function GetBannerNeighborhoodPC()
    {
       return json_decode(Service::GetSam(GET_BANNER_NEIGHBORHOOD_PC));
    }

    public static function PostRequestService($data)
    {
      return json_decode(Service::PostSam(POST_REQUEST_SERVICE, $data));
    }

    public static function GetRequestService($listingId)
    {
      return json_decode(Service::GetSam(sprintf(GET_REQUEST_SERVICE, $listingId)) );
    }
    
    public static function PostUpdateInfosOwner($data)
    {
      return json_decode(Service::PostSam(POST_REQUEST_CHANGE_INFOS, $data));
    }
    
    public static function GetDraftInfos($listingId)
    {
      return json_decode(Service::GetSam(sprintf(GET_DRAFT_INFOS, $listingId)) );
    }
    
    public static function GetInfoSellerReport($listingId, $source, $access_token)
    {
        if(!empty($access_token)){
            return json_decode(Service::GetSamSellerReport(sprintf(GET_INFO_SELLER_REPORT, $listingId).'?source='. $source .'&access_token='.$access_token));
        }
        return json_decode(Service::GetSam(sprintf(GET_INFO_SELLER_REPORT, $listingId)));
    }
    public static function GetSellerReport($listingId)
    {
         return json_decode(Service::GetSamSellerReport(sprintf(GET_INFO_SELLER_REPORT, $listingId)));
    }
    
    public static function PutViewedEmailSellerReport($listingId){
        return json_decode(Service::PutSam(sprintf(PUT_VIEWED_EMAIL_SELLER, $listingId),'') );
    }
    
    public static function PostRegisterLixi($data)
    {
      return json_decode(Service::PostSam(POST_REGISTER_LIXI, $data));
    }
    
    public static function PostRequestProjectDetail($data)
    {
      return json_decode(Service::PostSam(POST_REQUEST_PROJECT_DETAIL, $data));
    }
    
    public static function GetRentBuyListingsForDetailProjectPage($dataPost)
    {
       return json_decode(Service::PostSam(GET_RENT_BUY_PROJECT_FOR_DETAIL_PAGE, $dataPost));
    }
    
    public static function GetKeySearchBar($dataPost)
    {
       return json_decode(Service::PostSam(GET_KEYS_SEARCHBAR, $dataPost));
    }

    public static function GetPricingChartData($listingId, $dataPost)
    {
        return json_decode(Service::PostSam(sprintf(GET_PRICING_CHART_DATA, $listingId), $dataPost));
    }

    public static function GetAmenitiesGroup()
    {
        return json_decode(Service::GetPricing(GET_AMENITIES_GROUP));
    }
    
    public static function GetListSubAmenities($lat, $lng, $parent_id)
    {
        return json_decode(Service::GetPricing(GET_LIST_SUB_AMENITIES .'?lat='.$lat.'&lng='.$lng.'&parent_id='.$parent_id));
    }
    
    public static function ListSuggestCompare($listingTypeId, $itemNumber, $ids)
    {
       return json_decode(Service::PostSam(sprintf(GET_LIST_SUGGEST_COMPARE, $listingTypeId, $itemNumber), $ids));
    }
    
    public static function GetBannerFromCms($id)
    {
      return json_decode(Service::GetSam(sprintf(GET_BANNER_FROM_CMS, $id)) );
    }
    
    public static function DeleteSocial()
    {
        return json_decode(Service::Delete(DEL_SOCIAL));
    }
    
    public static function TrackingSearchListing($dataPost)
    {
       return json_decode(Service::PostSam(TRACKING_SEARCH_LISTING, $dataPost));
    }
    
    public static function GetFilesPdf($listingId, $page, $items)
    {
      return json_decode(Service::GetFront(sprintf(GET_PDF_FILES_DOWNLOAD, $listingId, $page, $items)) );
    }
    
    public static function GetProjectKeyCondos()
    {
      return json_decode(Service::GetSam(GET_PROJECT_KEYCONDOS));
    }
}