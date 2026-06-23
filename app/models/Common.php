<?php
class Common 
{

  	public static function ListPropertyType()
    {
      return json_decode(Service::GetCache(GET_PROPERTY_TYPES, INCLUDE_LANG));
    }

    public static function ListLocations()
    {
      return json_decode(Service::GetCache(GET_LOCATION, INCLUDE_LANG));
    }

    public static function Range()
    {
      return json_decode(Service::GetCache(GET_PROPERTY_TYPES, INCLUDE_LANG));
    }
    
    public static function DistrictNearby(int $cityId, int $districtId, int $listingTypeId, int $propertyTypeId)
    {
      return json_decode(Service::GetCache(sprintf(GET_SPECIAL_NEARBY_DISTRICT, $cityId, $districtId, $listingTypeId,$propertyTypeId), INCLUDE_LANG));
    }
    public static function GetStreet($streetName)
    { 
      return json_decode(Service::Post(GET_STREETS_BY_NAME, array("streetName" => $streetName) , INCLUDE_LANG)); 
    }

    public static function LegalServices()
    { 
      return json_decode(Service::GetCache(GET_LEGAL_SERVICE_LIST, INCLUDE_LANG)); 
    }
    
    public static function GetDataLandingpage($slug, $device)
    {
        return json_decode(Service::GetCacheCms(sprintf(GET_DATA_LANDINGPAGE, $slug, $device))); 
    }
    public static function GetBaner($position='home',$type='banner')
    {
        return json_decode(Service::GetCacheCms(sprintf(GET_BANNER,$type,$position)));
    }
    public static function PostEmailCampaign($data)
    {
       return json_decode(Service::PostEmailCampaign(POST_EMAIL_CAMPAIGN, $data));
    }
    public static function PostLandingMkt($data)
    {
       return json_decode(Service::PostLandingMkt(POST_LANDING_MKT, $data));
    }
    public static function PostEmailFav($data)
    {
       return json_decode(Service::Post(POST_EMAIL_FAV, $data,INCLUDE_LANG));
    }
    public static function PostWardDistrict($data)
    {
       return json_decode(Service::Post(POST_WARD_DISTRICT, $data,INCLUDE_LANG));
    }
    public static function GetRedirect($page)
    {
        return json_decode(Service::GetCacheCms(sprintf(GET_REDIRECT, $page)));
    }
    public static function GetAllItem()
    {
        return json_decode(Service::GetCacheCms(GET_ALL_ITEM));
    }
    public static function GetConfig()
    {
        return json_decode(Service::GetCacheCms(GET_CONFIG));
    }

    public static function SendJobfair($data)
    {
        return json_decode(Service::PostFile(POST_RECRUITMENT, $data,INCLUDE_LANG));
    }
    public static function SendRealEstatePrivate($data)
    {
        return json_decode(Service::PostLandingPage(POST_REAL_ESTATE_PRIVATE, $data,'2OYLeOuHHWa6wLJxsctNQw=='));
    }
    
    public static function GetTuyenDung()
    {
        return json_decode(Service::GetCacheCms(GET_TUYENDUNG));
    }

    public static function sendDataRegisterHackathon($infoRegister)
    {
        return json_decode(Service::PostLandingPage(POST_HACKATHON_REGISTER, $infoRegister,"2OYLeOuHHWa6wLJxsctNQw=="));
    }
    
    public static function ForgotPassword($phone){
        return json_decode(Service::PostSam(FORGOT_PASSWROD, $phone));
    }
    
    public static function ResetPassword($phone){
        return json_decode(Service::PostSam(RESET_PASSWROD, $phone));
    }
    
    public static function ChangePassword($dataPost){
        return json_decode(Service::PostSam(CHANGE_PASSWROD, $dataPost));
    }
    
    public static function getMyListings($page, $numberItem, $dataPost){
        return json_decode(Service::PostSam(sprintf(GET_MY_LISTINGS, $page, $numberItem), $dataPost));
    }
    
    public static function getMyAccount(){
        return json_decode(Service::GetSam(GET_MY_ACCOUNT));
    }
    
    public static function getDistrictsMyAccount($cityId){
        return json_decode(Service::GetSam(sprintf(GET_DISTRICTS_MY_ACCOUNT, $cityId)));
    }
    
    public static function PostListingAgent($data)
    {
        return json_decode(Service::PostSam(POST_LISTING_AGENT, $data, INCLUDE_LANG));
    }
    
    public static function PutUpdateListing($data)
    {
        return json_decode(Service::PutSam(PUT_UPDATE_LISTING, $data, INCLUDE_LANG));
    }
    
    public static function PostListingQuickly($data)
    {
        return json_decode(Service::PostSam(POST_LISTING_QUICKLY, $data, INCLUDE_LANG));
    }
    
    public static function PostListingNew($data)
    {
        return json_decode(Service::PostSam(POST_LISTING_NEW, $data, INCLUDE_LANG));
    }

    public static function getTc($data)
    {
        return json_decode(Service::PostSam(GET_TC_BY_DISTRICT, $data, false));
    }
    
    public static function SendSms($dataPost){
        return json_decode(Service::Post(POST_SMS_APP, $dataPost, INCLUDE_LANG));
    }
    
    public static function getBuyerList($page, $numberItem, $dataPost){
        return json_decode(Service::PostSam(sprintf(GET_BUYER_LIST, $page, $numberItem), $dataPost));
    }
    
    public static function getBuyerChart($dataPost){
        return json_decode(Service::PostSam(GET_BUYER_CHART, $dataPost));
    }
    
    public static function getBuyerDetailListing($page, $numberItem, $dataPost){
        return json_decode(Service::PostSam(sprintf(GET_BUYER_DETAIL_LISTING, $page, $numberItem), $dataPost));
    }
    
    public static function getBuyerDetail($dataPost){
        return json_decode(Service::PostSam(GET_BUYER_DETAIL, $dataPost));
    }

    public static function GetRegisterContact(){
        return json_decode(Service::GetSam(GET_REGISTER_CONTACT));
    }
    
    public static function PostStopOpenContact($dataPost){
        return json_decode(Service::PostSam(POST_STOP_OPEN_CONTACT,$dataPost));
    }
    
    public static function RequestFindHome($dataPost){
        return json_decode(Service::PostSam(POST_FIND_HOME,$dataPost));
    }
    
    public static function getListBanks(){
        return json_decode(Service::GetSam(GET_LIST_BANK));
    }
    
    public static function getBranchByBank($id){
        return json_decode(Service::GetSam(sprintf(GET_BRANCH_BY_BANK,$id)));
    }
    
    public static function getTradeCenter($dataPost){
        return json_decode(Service::PostSam(GET_TRADE_CENTER,$dataPost));
    }
    
    public static function getDistrictTc(){
        return json_decode(Service::GetSam(GET_DISTRICT_TC));
    }
    
    public static function PostSaveSearch($data)
    {
        return json_decode(Service::PostSam(SAVE_SEARCH, $data));
    }
    
    public static function GetAdvantage($type)
    {
      return json_decode(Service::GetSam(sprintf(GET_ADVANTAGE_PROJECT, $type)));
    }
    
    public static function PostShareSocial($dataPost)
    {
        return json_decode(Service::PostSam(SHARE_SOCIAL, $dataPost));
    }
    
    public static function GetListShares($code)
    {
        return json_decode(Service::GetSam(sprintf(GET_LIST_SHARE_SOCIAL, $code)));
    }
    
    public static function GetSearchSlug($data)
    {
        return json_decode(Service::PostSam(GET_SEARCH_SLUG, $data));
	}
	
	public static function RegisterServicePromotion($data) {
		return json_decode(Service::PostSam(REGISTER_SERVICE_PROMOTION, $data));
	}
    
    public static function PutUpdateStatusSettingNoti($data)
    {
        return json_decode(Service::PutSam(PUT_UPDATE_STATUS_SETTING_NOTI, $data));
    }
    
    public static function GetTokenMapsPlanning(){
        return json_decode(Service::GetSam(GET_TOKEN_MAPS_PLANNING));
    }
    
    public static function RangeNew()
    {
      return json_decode(Service::GetSam(GET_PROPERTY_TYPES_NEW));
    }
}