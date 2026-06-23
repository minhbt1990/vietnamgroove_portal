<?php
header('Cache-Control: no-cache, no-store, must-revalidate');
use Phalcon\Mvc\Controller;

class ControllerBase extends Controller
{
    protected $infoUser = false;
    protected $sessionToken = null;
    protected $currentAction = null;
    protected $currentController = null;

    public function setPageCss($fileName){
        $path = "/assets/css/app/";
        // if((IS_MOBILE || IS_IPAD)){
        if((IS_MOBILE)){
            $path = "/assets/css/app/mobile/";
        }
        $this->view->pageCss = $path.$fileName;
        $this->view->isMobile = IS_MOBILE;
        $this->view->isIpad = IS_IPAD;
    }
    
    public function initialize()
    {
        $uri = $_SERVER['REQUEST_URI'];
        $this->view->version = VERSION;
        $this->view->keysGoogle = GOOGLE_KEY;
        $this->view->keysGoogleGeo = GOOGLE_KEY_GEO;
        $this->view->env = ENV;
        // check cookie nếu user closed popup app header thì fai sau 24h mới dc reopen popup
        if(IS_MOBILE || IS_IPAD){
            $this->view->closeApp = $_COOKIE['close-app'] ?? false;
        }
        //
        if(ENV == 'DEV'){
            $this->view->appId = "1626b97c-9dbd-471c-a2ec-511f617b9890";
        } elseif (ENV == 'TEST') {
            $this->view->appId = "c69c72b0-bed7-4252-af5a-dbcda3785c73";
        } elseif (ENV == 'PRODUCTION') {
            $this->view->appId = "d75bfbf5-fbf8-4557-ad36-4e9339307780";
        } else {
            $this->view->appId = "";
        }
        $ua = $_SERVER['HTTP_USER_AGENT'];
        if(strpos($ua, 'Firefox')){
            $this->view->ua = 'firefox';
        } else if(strpos($ua, 'Edge')){
            $this->view->ua = 'edge';
        } else {
            $this->view->ua = 'chrome';
        }
        $this->view->IS_AMP = false;
        $this->view->url_amp = null;
        $this->view->textPriceShow = 'Khoảng giá';
        $this->view->textUnitPriceShow = 'Đơn giá';
        $this->view->showSearchTop = true;
        $this->view->isSearch = false;
        $this->view->isSearchSchema = false;
        $this->view->isDetail = false;
        $this->view->isHome = false;
        $this->view->isFirstLoad = false;
        $this->view->isDisplayMenuBar = false;
        $this->view->isTradeCenter = false;
        $this->view->isDisplayCreateListing = true;
        $this->view->isDisplaySpecialDistricts = true;
        $this->view->infosOwnerFromSellerReport = '';
        $this->view->options = $this->getDefaultSearchOptions();
        $this->view->control_search = 'grid';
        $this->view->control_collection = 'list';
        $this->view->locations = $this->getLocation();
        
        if ($this->cookies->has('control_search')) {
            $this->view->control_search =$this->cookies->get('control_search')->getValue();
        }
        if ($this->cookies->has('control_collection')) {
            $this->view->control_collection =$this->cookies->get('control_collection')->getValue();
        }
                
        $this->view->is_page = $this->dispatcher->getActionName();
        if($this->view->is_page == 'error'){
            $arrayUrl = explode('?', $uri);
            if(count($arrayUrl) >= 2 && substr($arrayUrl[0], -1) == '/'){
                $rigthUrl = substr($arrayUrl[0], 0, -1).'?'.$arrayUrl[1];
                return $this->response->redirect($rigthUrl, true, 301);
            } else {
                if($uri == '/dich-vu-phap-ly' || $arrayUrl[0] == '/dich-vu-phap-ly'){
                    if($arrayUrl[1]){
                        return $this->response->redirect('/dich-vu?'.$arrayUrl[1], true, 301);
                    }
                    return $this->response->redirect('/dich-vu', true, 301);
                }
            }
        }
        if($this->currentAction == 'searchListingCity' || $this->currentAction == 'searchListingCitySlug' || $this->currentAction == 'searchProjectCity' || $this->currentAction == 'searchProjectCityDistrict' || $this->currentAction == 'featureProjects' || $this->currentAction == 'apartmentsInProject'){
            $arrayUrl = explode('?', $uri);
            if(count($arrayUrl) >= 2){
                $this->view->isSearchSchema = true;
                $this->view->urlSchema = $arrayUrl[0];
                $this->view->querySchema = urlencode($arrayUrl[1]);
            }
        }
        $this->view->uri = $uri;
        $this->view->cart = array("fav" => array(), "scheduled" => array());
        $this->view->cartFav = array();
        $this->view->cartScheduled = array();
        $this->view->user = false;
        $this->view->collection= false;
        $this->view->insider_object = false;
        
        $this->view->remenber_me= false;
        $this->view->useracount = '';
        $this->view->password = '';
        if ($this->cookies->has('remenber_pass')) {
            $this->view->remenber_me = json_decode($this->cookies->get('remenber_pass')->getValue());
            $this->view->useracount = $this->view->remenber_me ? $this->view->remenber_me->email ?? $this->view->remenber_me->phone:'';
            $this->view->password = $this->view->remenber_me ? $this->view->remenber_me->password :'';
        }
        // Set user form dashboard
        $this->view->isTransferDashboard = false;
        
        if($this->infoUser) {
            $user = [
                'userId' => $this->infoUser->userId,
                'type_user' => $this->infoUser->userTypeId,
                'name' => $this->infoUser->profile->name,
                'email' => $this->infoUser->email,
                'photo' => $this->infoUser->photo,
                'phone' => $this->infoUser->profile->phone,
                'socialUid' => $this->infoUser->socialUid,
                'createdDate' => $this->infoUser->createdDate,
                'facebookUid' => $this->infoUser->profile->facebookUid,
                'profileStatus' => $this->infoUser->profile->profileStatus->profileStatus ?? null,
                'profileStatusName' => $this->infoUser->profile->profileStatus->profileStatusName ?? null,
                'reqCooperation' => $this->infoUser->profile->reqCooperation,
                'lengthReqCooperation' => count($this->infoUser->profile->reqCooperation ?? array()),
                'wantToBeAgent' => $this->infoUser->wantToBeAgent,
                'course' => $this->infoUser->course
            ];
            $this->view->user = $user;
            
            $insider_object = new stdClass();
            $insider_object->user = [
                'email' => $this->infoUser->email,
                'email_optin' => true,
                'gdpr_optin' => true,
                'name' => $this->infoUser->profile->name,
                'user_id' => $this->infoUser->socialUid,
                'uuid' => $this->infoUser->socialUid,
                'phone_number' => $this->infoUser->profile->phone,
                'photo' => $this->infoUser->photo
            ];
            $this->view->insider_object = $insider_object;
            
            // reset value is user transfer
            $this->view->isTransferDashboard = isset($this->infoUser->isTransferDashboard) ?  true: false;
            $this->view->collection = Myuser::getList(1, 10)->data;
        }
        
        if($this->sessionToken) {
            $this->view->sessionToken = $this->sessionToken;
        }
        
        $link_diy = [
            'link' =>[
                'ios' =>'https://itunes.apple.com/us/app/vietnamgroove-dịch-vụ-bất-động-sản/id1437366845?ls=1&mt=8',
                'android' =>'https://play.google.com/store/apps/details?id=vn.vietnamgroove.sam'
            ],
            'open' =>[
                'ios' =>'vietnamgrooveapp://',
                'android' =>'vietnamgrooveapp://listing_detail'
            ]
        ];
        
        $this->view->link_diy = $_SERVER['REQUEST_URI'].'?utm_source=onsite&utm_medium=top_banner&utm_campaign=download_app_diy';
        
        if(isset($this->view->link_diy) && !empty($this->view->link_diy)){
            $this->view->device_os = MOBILE_DEVICE;
            $this->view->link_open_diy = isset($link_diy['open'][MOBILE_DEVICE]) ? $link_diy['open'][MOBILE_DEVICE]:false;
            $this->view->link_diy_redirect = isset($link_diy['link'][MOBILE_DEVICE]) ? $link_diy['link'][MOBILE_DEVICE]:false;
        }
        $this->view->diy_redirect_action =  $this->request->get("utm_campaign") == 'download_app_diy' ? true : false;

        if(!empty($_COOKIE["mycart"])){
            $myCart = json_decode($_COOKIE["mycart"]);
            if(!empty($myCart)) {
                $this->view->cart = $myCart;
                $this->view->cartFav =  array_map(function($item) {
                    return intval($item->id);
                }, $this->view->cart->fav);
                $this->view->cartScheduled =  array_map(function($item) {
                    return intval($item->id);
                }, $this->view->cart->scheduled);
            }
        }
        
        $this->view->backLink = '/';
        if(isset($_SERVER['HTTP_REFERER'])){
            $this->view->backLink = $_SERVER['HTTP_REFERER'];
        }

        // active menu
        $url = ltrim($_SERVER['REQUEST_URI'], "/");
        $array_url = $origin_url = explode('/',$url);
        $url = $this->view->url_active=!empty($array_url)?$array_url[0]:false;

        $array_url = explode('?',$url);
        $url = $this->view->url_active=!empty($array_url)?$array_url[0]:false;

        $array_url = explode('#',$url);
        $url = $this->view->url_active = !empty($array_url)?$array_url[0]:false;

        if(empty($url)) {
            $url = "trang-chu";
        }
      
        if($url == 'mua'){
            if($origin_url[1] == 'biet-thu'){
                $url = $this->view->url_active = 'mua/biet-thu/hcm';
            } else if($origin_url[1] == 'nha'){
                $url = $this->view->url_active = 'mua/nha/hcm';
            } else if($origin_url[1] == 'can-ho'){
                $url = $this->view->url_active = 'mua/can-ho/hcm';
            } else if($origin_url[1] == 'can-ho-studio'){
                $url = $this->view->url_active = 'mua/can-ho-studio/hcm';
            } else if($origin_url[1] == 'can-ho-penthouse'){
                $url = $this->view->url_active = 'mua/can-ho-penthouse/hcm';
            } else if($origin_url[1] == 'can-ho-duplex'){
                $url = $this->view->url_active = 'mua/can-ho-duplex/hcm';
            } else if($origin_url[1] == 'shophouse'){
                $url = $this->view->url_active = 'mua/shophouse/hcm';
            } else if($origin_url[1] == 'shophouse-chan-de'){
                $url = $this->view->url_active = 'mua/shophouse-chan-de/hcm';
            } else if($origin_url[1] == 'can-ho-officetel'){
                $url = $this->view->url_active = 'mua/can-ho-officetel/hcm';
            } else if($origin_url[1] == 'biet-thu-du-an'){
                $url = $this->view->url_active = 'mua/biet-thu-du-an/hcm';
            } else if($origin_url[1] == 'nha-lien-ke'){
                $url = $this->view->url_active = 'mua/nha-lien-ke/hcm';
            } else if($origin_url[1] == 'dat-nen-du-an'){
                $url = $this->view->url_active = 'mua/dat-nen-du-an/hcm';
            } else if($origin_url[1] == 'dat-nen'){
                $url = $this->view->url_active = 'mua/dat-nen/hcm';
            } else if($origin_url[1] == 'nha-xuong-nha-kho'){
                $url = $this->view->url_active = 'mua/nha-xuong-nha-kho/hcm';
            } else if($origin_url[1] == 'dat-nong-nghiep'){
                $url = $this->view->url_active = 'mua/dat-nong-nghiep/hcm';
            }
        } else if($url == 'thue'){
            if($origin_url[1] == 'biet-thu'){
                $url = $this->view->url_active = 'thue/biet-thu/hcm';
            } else if($origin_url[1] == 'nha'){
                $url = $this->view->url_active = 'thue/nha/hcm';
            } else if($origin_url[1] == 'phong-rieng'){
                $url = $this->view->url_active = 'thue/phong-rieng/hcm';
            } else if($origin_url[1] == 'can-ho-dich-vu'){
                $url = $this->view->url_active = 'thue/can-ho-dich-vu/hcm';
            } else if($origin_url[1] == 'mat-bang'){
                $url = $this->view->url_active = 'thue/mat-bang/hcm';
            } else if($origin_url[1] == 'can-ho'){
                $url = $this->view->url_active = 'thue/can-ho/hcm';
            } else if($origin_url[1] == 'phong-chung-cu'){
                $url = $this->view->url_active = 'thue/phong-chung-cu/hcm';
            } else if($origin_url[1] == 'can-ho-studio'){
                $url = $this->view->url_active = 'thue/can-ho-studio/hcm';
            } else if($origin_url[1] == 'can-ho-penthouse'){
                $url = $this->view->url_active = 'thue/can-ho-penthouse/hcm';
            } else if($origin_url[1] == 'can-ho-duplex'){
                $url = $this->view->url_active = 'thue/can-ho-duplex/hcm';
            } else if($origin_url[1] == 'shophouse'){
                $url = $this->view->url_active = 'thue/shophouse/hcm';
            } else if($origin_url[1] == 'shophouse-chan-de'){
                $url = $this->view->url_active = 'thue/shophouse-chan-de/hcm';
            } else if($origin_url[1] == 'can-ho-officetel'){
                $url = $this->view->url_active = 'thue/can-ho-officetel/hcm';
            } else if($origin_url[1] == 'can-ho-dich-vu-du-an'){
                $url = $this->view->url_active = 'thue/can-ho-dich-vu-du-an/hcm';
            } else if($origin_url[1] == 'biet-thu-du-an'){
                $url = $this->view->url_active = 'thue/biet-thu-du-an/hcm';
            } else if($origin_url[1] == 'nha-lien-ke'){
                $url = $this->view->url_active = 'thue/nha-lien-ke/hcm';
            } else if($origin_url[1] == 'van-phong'){
                $url = $this->view->url_active = 'thue/van-phong/hcm';
            } else if($origin_url[1] == 'dat-nen'){
                $url = $this->view->url_active = 'thue/dat-nen/hcm';
            } else if($origin_url[1] == 'nha-xuong-nha-kho'){
                $url = $this->view->url_active = 'thue/nha-xuong-nha-kho/hcm';
            } else if($origin_url[1] == 'dat-nong-nghiep'){
                $url = $this->view->url_active = 'thue/dat-nong-nghiep/hcm';
            }
        } else if($url == 'du-an'){
            $url = $this->view->url_active = 'du-an-noi-bat';
        }
        
        if(!App::contain($url, "/") && !App::contain($url, "?") && !App::contain($url, "#")) {
            $pageSlug = Seo::PageSlug($url);
            if($pageSlug->result){
                if(isset($pageSlug->data[0])){
                    $this->view->pageInfo = $pageSlug->data[0];
                }
            }
        }
        
        $this->view->districtspop = $this->getDistricts();
        
        /**
         * Get search bar
         * Reson of dispacher is search page load value for search bar
         * change into RENT_TYPE_ID if is Rent
         **/
        //@TODO: RENT_TYPE_ID if is Rent
        if($this->currentAction == 'searchListingCity' || $this->currentAction == 'searchListingCitySlug' || $this->currentAction == 'searchProjectCity' || $this->currentAction == 'searchProjectCityDistrict' || $this->currentAction == 'featureProjects')
        {
            $params = $this->dispatcher->getParams();
            $pageInfo = Listing::GetSeoSearchNew($params)->data;
            $this->view->pageInfo = $pageInfo;
            //$this->renderSearchBar(BUY_TYPE_ID, $pageInfo->districtId, $pageInfo->wardId);
        } else{
            if($this->currentAction == 'apartmentsInProject'){
                $params = new stdClass();
                $params->listingType = 'du-an-noi-bat';
                $pageInfo = Listing::GetSeoSearchNew($params)->data;
                $this->view->pageInfo = $pageInfo;
            } else {
                $this->renderSearchBar(BUY_TYPE_ID, false, false);
            }
        }
        $this->view->listingTypeIdSearch = 1; // mặc định là Mua bán
        
        // new logic tracking
        $gaSource = $this->request->get("utm_source");
        if(!empty($gaSource)){
            $this->saveCookie2('gaSource', $gaSource);
        }
        $gaMedium = $this->request->get("utm_medium");
        if(!empty($gaSource)){
            $this->saveCookie2('gaMedium', $gaMedium);
        }
        $gaCampaign = $this->request->get("utm_campaign");
        if(!empty($gaCampaign)){
            $this->saveCookie2('gaCampaign', $gaCampaign);
        }
        $gclid = $this->request->get("gclid");
        if(!empty($gclid)){
            $this->saveCookie2('gaSource', 'google');
        }
        $fbclid = $this->request->get("fbclid");
        if(!empty($fbclid)){
            $this->saveCookie2('gaSource', 'facebook');
        }
        if ($this->cookies->has('_ga')) {
            $this->view->gaId =$this->cookies->get('gaId')->getValue();
        }
        if(empty($_COOKIE["gaReferrer"])){
            if($_SERVER['HTTP_REFERER']){
                $this->saveCookie2('gaReferrer', $_SERVER['HTTP_REFERER']);
            }
        }
        // seen listing
        if ($this->session->has("seenListing") && $this->session->get("seenListing") != "null") {
            $this->view->seenListing = json_decode($this->session->get("seenListing"));
        }
        else {
            $this->session->set("seenListing", "[]");
            $this->view->seenListing =[];
        }
    }

    public function getLocation(){
        $locations = App::getCache(LOCATION_SLUG_CACHE);
        if($locations === null) {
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
        else {
            $locations = json_decode($locations);
        }
        $locations = array_slice($locations, 0, 25); // get 25 values : hcm + 24 districts
        return App::arrayToObject($locations);
    }
    
    /**
     * BĐS đã xem
     */
    public function getListingSeen(){
        $listseens = [];
        $seenSession = $this->view->seenListing;
        if(count($seenSession) > 0){
            $listseens = Listing::ListSeen(array("rIds" => $seenSession))->data;
        }
        $this->view->listseens = $listseens;
    }

    protected function renderSearchBar($listingTypeId, $districtId = false, $wardId = false)
    {
        $this->view->minPrice = 0;
        $this->view->minUnitPrice = 0;
        $this->view->minSize = 0;
        $this->view->maxSize = MAX_SIZE;
        $this->view->maxPrice = MAX_PRICE;
        $this->view->maxUnitPrice = MAX_UNIT_PRICE;
        $this->view->maxDefaultSize = MAX_SIZE;
        $this->view->maxDefaultPrice = MAX_PRICE;

        $this->view->floors = json_decode(FLOOR_OPTIONS);
        $this->view->directions = json_decode(DIRECTION_OPTIONS);
        $this->view->baths = json_decode(BATH_OPTIONS);
        $this->view->beds = json_decode(BED_OPTIONS);

        $this->view->listingTypeId = $listingTypeId;
        $this->view->propertyTypeIdSearchKeyword = $listingTypeId == 1 ? 100 : ($listingTypeId == 2 ? 100 : 99);
        $this->view->listingTypeName = $listingTypeId == 1 ? "bán" : ($listingTypeId == 2 ? "thuê" : 'dự án');

        $this->view->s_cities = $this->getCities();
        
        $this->view->s_districts = $this->view->districtspop;
        $this->view->s_districtIds = array_map(function($district)
        {
            return $district->districtId;
        }, $this->view->s_districts);
        
        $data = new stdClass();
        if($districtId){
            $data->districtIds = strval($districtId);
            $this->view->s_wards = BasicInfo::WardsFromDistricts($data)->data;
        } else {
            $this->view->s_wards = [];
        }
        
        $this->view->s_wardIds = array_map(function($ward){
            return $ward->wardId ?? null;
        }, $this->view->s_wards);
        
        // check nếu 1 quận, 1 phường thì mới có đường
        $arrayDistrict = explode(',', $districtId);
        $arrayWard = explode(',', $wardId);
        
        if(count($arrayDistrict) == 1 && count($arrayWard) == 1 && $wardId){
            $this->view->s_streets = BasicInfo::streetsFromWard($wardId)->data;
        } else {
            $this->view->s_streets = [];
        }
            
        $this->view->s_streetIds = array_map(function($street){
            return $street->streetId;
        }, $this->view->s_streets);

        // Get all propertype then detect in view.
        $allPropertyType = new stdClass();
        $allPropertyType->propertyTypeId = 0;
        $allPropertyType->propertyTypeName = 'Tất cả';
        $allPropertyType->propertyTypeSlug = "bat-dong-san";
        //
        $this->ranges = $this->getRanges();
        $categories = array();
        foreach ($this->ranges as $key => $listingTypes) {
            $categories[$listingTypes->listingTypeId] = $listingTypes->categories;
        }
        $categories[99][0] = $allPropertyType;
        $this->view->propertyTypes = $categories;
    }

    public function beforeExecuteRoute() {
        if($this->session->has("user"))
            $this->infoUser = $this->session->get("user");
        if($this->session->has("sessionToken"))
            $this->sessionToken = $this->session->get("sessionToken");
        // Check permission
        $this->currentAction = $this->dispatcher->getActionName();
        $this->currentController = $this->dispatcher->getControllerName();
        if(in_array($this->currentController, $this->config->isLogin->toArray())){
            if(!$this->infoUser && $this->currentAction!="dangtin")
                $this->response->redirect('/#login='.$this->router->getMatchedRoute()->getPattern(),true);
            else if (empty($this->infoUser) && $this->currentAction=="dangtin")
                $this->response->redirect('/ky-gui-bds',true);
        }
    }

    protected function setJsonResponse($data) {
	    $this->view->disable();
	    $this->response->setContentType('application/json', 'UTF-8');
	    echo json_encode($data);
    }

    protected function saveSession($key,$data){
        $this->session->set($key, $data);
    }
    protected function saveCookie($key,$data,$time=false){
        $this->cookies->set(
            $key,
            $data,
            $time ? $time : time() + 30*24*60*60
        );
    }
    protected function saveCookie2($key,$data){
        $this->cookies->set(
            $key,
            $data
        );
    }
    protected function destroyCookie($key){
        $this->cookies->get($key)->delete();
    }

    protected function destroySession($key){
        $this->session->remove($key);
    }

    protected function getDefaultSearchOptions() {
    	return json_decode(DEFAULT_SEARCH_POST);
    }
    
    protected function getDefaultOptionsIndex(){
        return json_decode(DEFAULT_OPTION_INDEX);
    }

    protected function page_404() {
    	return $this->dispatcher->forward(['controller' => 'index', 'action' => 'error']);
    }

    protected function requestAMP()
    {
        /**
         * output: 1 => thue, ban; 2 => detail thue, ban
         *         3 => dự án,     4 => detail dự án
         *         FALSE => không phải trang AMP
         */
        $this->view->isMobile = IS_MOBILE;
        $result = false;
        // if(IS_MOBILE)
        // {
            $currentRoute = $this->router->getRewriteUri();

            $patternRentAndBuy = '/^\/thue|mua\/[a-zA-Z0-9\-]+/';
            $patternProject = '/^\/du-an\/[a-zA-Z0-9-]+/';
            $patternTypeOfProject = '/^\/du-an\/[a-zA-Z0-9-]+\/[a-zA-Z0-9-]+\/[a-zA-Z0-9-]+\/[a-z]+/';
            $isMatchedRentAndBuy = preg_match($patternRentAndBuy, $currentRoute);
            $isMatchedTypeOfProject = preg_match($patternTypeOfProject, $currentRoute);
            $isMatchedProject = preg_match($patternProject, $currentRoute);

            // Escape type of project url same as project list
            // if ($isMatchedTypeOfProject) {
            //     $this->loadView();
            //     return false;
            // }
           
            if ($isMatchedRentAndBuy) {
                if (!$this->request->get('amp') || $this->request->get('amp') !== 'true') {
                    if (strpos($_SERVER['REQUEST_URI'], '?') !== false) {
                        $this->view->url_amp = 'https://'. $_SERVER['HTTP_HOST'] . $_SERVER['REQUEST_URI'];
                        $this->view->url_amp .= htmlspecialchars("&amp=true");
                    } else {
                        $this->view->url_amp = 'https://'. $_SERVER['HTTP_HOST'] . $_SERVER['REQUEST_URI'] ."?amp=true";
                    }
                } else {
                    $slug = substr($currentRoute, strrpos($currentRoute, '/'));
                    $endStr = substr($slug, strrpos($slug, '-') + 1);
                    $result = strpos($endStr, 'id') !== false ? 2 : 1;            
                }

            } else if ($isMatchedTypeOfProject ) { 
                if (!$this->request->get('amp') || $this->request->get('amp') !== 'true') {
                    
                    if (strpos($_SERVER['REQUEST_URI'], '?') !== false) {
                        $this->view->url_amp = 'https://'. $_SERVER['HTTP_HOST'] . $_SERVER['REQUEST_URI'];
                        $this->view->url_amp .= htmlspecialchars("&amp=true");
                    } else {
                        $this->view->url_amp = 'https://'. $_SERVER['HTTP_HOST'] . $_SERVER['REQUEST_URI'] ."?amp=true";
                    }
                } else {
                    $result = 5;
                }

            } else if ($isMatchedProject && !$isMatchedTypeOfProject) {
                if (!$this->request->get('amp') || $this->request->get('amp') !== 'true') {
                    
                    if (strpos($_SERVER['REQUEST_URI'], '?') !== false) {
                        $this->view->url_amp = 'https://'. $_SERVER['HTTP_HOST'] . $_SERVER['REQUEST_URI'];
                        $this->view->url_amp .= htmlspecialchars("&amp=true");
                    } else {
                        $this->view->url_amp = 'https://'. $_SERVER['HTTP_HOST'] . $_SERVER['REQUEST_URI'] ."?amp=true";
                    }
                } else {
                    $slug = substr($currentRoute, strrpos($currentRoute, '/'));
                    $endStr = substr($slug, strrpos($slug, '-') + 1);
                    $result = strpos($endStr, 'id') !== false ? 4 : 3;
                }
            }

            // Gắn biến url_amp để switch qua lại trang bình thường và trang amp
            if ($result !== false) {
                $this->view->url_amp = 'https://'. $_SERVER['HTTP_HOST'] . $currentRoute;
            }
        // }
        
        // call back switchAmpType function
        //call_user_func(array('ControllerBase', 'switchAmpType'), $result);
        $this->switchAmpType($result);
    }

    public function switchAmpType($amp)
    {
        switch ($amp) {
            case 1:
                $this->view->setRenderLevel(\Phalcon\Mvc\View::LEVEL_ACTION_VIEW);
                $this->view->pick('indexnew/amp/list');
                $this->view->IS_AMP = true;
                break;
            case 2:
                $this->view->setRenderLevel(\Phalcon\Mvc\View::LEVEL_ACTION_VIEW);
                $this->view->pick('indexnew/amp/detail');
                $this->view->IS_AMP = true;
                break;
            case 3:
                $this->view->setRenderLevel(\Phalcon\Mvc\View::LEVEL_ACTION_VIEW);
                $this->view->pick('indexnew/amp/list_project');
                $this->view->IS_AMP = true;
                break;
            case 4:
                $this->view->setRenderLevel(\Phalcon\Mvc\View::LEVEL_ACTION_VIEW);
                $this->view->pick('indexnew/amp/detail_project');
                $this->view->IS_AMP = true;
                break;
            case 5:
                $this->view->setRenderLevel(\Phalcon\Mvc\View::LEVEL_ACTION_VIEW);
                $this->view->pick('indexnew/amp/list_type_project');
                $this->view->IS_AMP = true;
                break;
            default:
                $this->loadView();
                break;
        }
    }

    private function loadView()
    {
        if(IS_MOBILE) {
            $this->view->device='page-mobile';
            // Set layout for special event
            
            $this->view->setLayout('mobile');
            if(file_exists(APP_PATH . "/views/indexnew/mobile/".$this->router->getActionName().".volt")) {
                $this->view->pick("indexnew/mobile/".$this->router->getActionName());
            }
        } else {
            if(IS_IPAD)
                $this->view->device='page-ipad';
            else
                $this->view->device='page-desktop';
        }
    }
    
    public function getCities(){
        $allCity = App::getCache(CITIES_CACHE);
        if($allCity === null) {
            $allCity = BasicInfo::GetCities();
            if($allCity->result){
                App::setCache(CITIES_CACHE, json_encode($allCity->data));
                return App::arrayToObject($allCity->data);
            }
        }else {
            $allCity = json_decode($allCity);
            return App::arrayToObject($allCity);
        }
    }
    
    public function getDistricts(){
        $allDistrict = App::getCache(DISTRICTS_CACHE);
        if($allDistrict === null) {
            $allDistrict = BasicInfo::DistrictsFromCity(1);
            if($allDistrict->result){
                App::setCache(DISTRICTS_CACHE, json_encode($allDistrict->data));
                return App::arrayToObject($allDistrict->data);
            }
        }else {
            $allDistrict = json_decode($allDistrict);
            return App::arrayToObject($allDistrict);
        }
    }
    
    public function getRanges(){
        $allRange = App::getCache(RANGES_CACHE);
        if($allRange === null) {
            $allRange = Common::RangeNew();
            if($allRange->result){
                App::setCache(RANGES_CACHE, json_encode($allRange->data));
                return App::arrayToObject($allRange->data);
            }
        }else {
            $allRange = json_decode($allRange);
            return App::arrayToObject($allRange);
        }
    }
}
