<?php

use Phalcon\Mvc\View;
class IndexController extends ControllerBase
{
    public function initialize() {
        parent::initialize();
        // if(IS_MOBILE || IS_IPAD){
        if(IS_MOBILE){
            $this->view->device='page-mobile';
            if(IS_IPAD)
                $this->view->device='page-ipad';
            // Set layout for special event
            if(LAYOUT_EVENT){
                $this->view->setLayout("special/".LAYOUT_EVENT.'_mobile');
                if(file_exists(APP_PATH . "/views/special/".LAYOUT_EVENT."/".$this->router->getActionName().".volt")) {
                    $this->view->pick("special/".LAYOUT_EVENT."/".$this->router->getActionName());
                }else{
                    if(file_exists(APP_PATH . "/views/mobile/".$this->router->getActionName().".volt")) {
                        $this->view->pick("mobile/".$this->router->getActionName());
                    }
                }
            }else{
                $this->view->setLayout('mobile');
                if(file_exists(APP_PATH . "/views/mobile/".$this->router->getActionName().".volt")) {
                    $this->view->pick("mobile/".$this->router->getActionName());
                }
            }

        }else{
            $this->view->device='page-desktop';
            if(LAYOUT_EVENT){
                $this->view->setLayout("special/".LAYOUT_EVENT);
                if(file_exists(APP_PATH . "special/views/".LAYOUT_EVENT."/".$this->router->getActionName().".volt")) {
                    $this->view->pick("special/".LAYOUT_EVENT."/".$this->router->getActionName());
                }
            }
        }
    }

    public function searchForSpecialLocation($type, $slug, int $page){
        $propertyTypeId = $type->propertyTypeId;
        $listingTypeId = $type->listingTypeId;

        $specialLocation = false;

        $locations = Seo::SpecialLocation($propertyTypeId)->data;

        foreach ($locations as $key => $location) {
            $needle = $location->slug . "-" . $location->districtSlug;
            if(App::endsWith($slug, $needle)) {
                $specialLocation = $location;
                break;
            }
        }
        //echo json_encode($specialLocation);exit();
        if($specialLocation) {
            $this->view->pageInfo = $specialLocation;
            $this->view->pageInfo->propertyTypeName = $type->propertyTypeName;
            $this->view->pageInfo->districtName = $specialLocation->districtName;
            $this->view->pageInfo->cityId = $specialLocation->cityId;
            $this->view->pageInfo->listingTypeId = $listingTypeId;
            $this->view->pageInfo->propertyTypeIds = $propertyTypeId;
            $this->view->pageInfo->districtIds = $specialLocation->districtId;
            $this->view->pageInfo->onlyCity = null;
            $this->view->pageInfo->onlyDistrict = null;
            $this->view->pageInfo->wardName = null;
            $this->view->pageInfo->wardIds = null;

            $listingTypeName = $listingTypeId === 1 ? "Mua" : "Thuê";

            if(empty($this->view->pageInfo->h1)) {
                $this->view->pageInfo->h1 = "$type->propertyTypeName gần $specialLocation->name";
            }

            if(empty($this->view->pageInfo->title)) {
                $this->view->pageInfo->title = "$listingTypeName $type->propertyTypeName $specialLocation->name $specialLocation->districtName - vietnamgroove.vn";
            }


            if(empty($this->view->pageInfo->description)) {
                $this->view->pageInfo->description = "$listingTypeName $type->propertyTypeName $specialLocation->name $specialLocation->name với đầy đủ thông tin về diện tích, giá cả, liên hệ rõ ràng tại vietnamgroove.";
            }

            $option =  array(
                "propertyTypeId" => $propertyTypeId,
                "id" => $specialLocation->id,
                "pageNumber" => $page,
                "orderById" => $this->view->sortWay
            );
            //return Listing::SearchSpecialLocation($option);
        }

        return false;
    }
    
    public function landingAction(int $listingType)
    {
        if($listingType == 1){
            return $this->response->redirect('/mua/nha/hcm', true, 301);
        } else {
            return $this->response->redirect('/thue/can-ho-chung-cu-tphcm', true, 301);
        }
    }

    public function errorAction()
    {
        $this->setPageCss('404.css');
        header("HTTP/1.0 404 Not Found");
        /* redirect 301 : Minhnguyen */
        $uri = $_SERVER['REQUEST_URI'];
        if($uri != '/'){
            $codeRedirect = Common::GetRedirect(0);
            if($codeRedirect->code == 200){
                $redirect =  $codeRedirect->data;
                $listRedirect = $redirect->list;
                $currentUrl = $_SERVER["REQUEST_URI"];
                foreach ($listRedirect as $item) {
                    if($item->type_redirect == 301)
                    {
                        if(!empty($item->url_origin) && !empty($item->url_proper)){
                            if(startsWith($currentUrl, $item->url_origin)){
                                redirect301($item->url_proper);
                            } else if($currentUrl == $item->url_origin) {
                                redirect301($item->url_proper);
                            }
                        }
                    }
                }
            }
        }
        
        if(IS_MOBILE || IS_IPAD){
            $this->view->pick("mobile/error");
        }
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/no-script-min.js?v=".VERSION);
        } else {
            $this->assets->addJs("/assets/js/app/no-script-min.js?v=".VERSION);
        }
    }
    
    public function dichvuAction()
    {
        $this->setPageCss('dich_vu.css');
        $this->view->cities = BasicInfo::GetCities()->data;
        $this->view->districts = BasicInfo::DistrictsFromCity($this->view->cities[0]->cityId)->data;
        $this->view->wards = BasicInfo::WardsFromDistrict($this->view->districts[0]->districtId)->data;

        // Lấy các bds bán
        $propertyTypes = array();
        $ranges = Common::Range()->data;
        $legals = Common::LegalServices()->data;
        foreach ($ranges as $key => $listingTypes) {
            if($listingTypes->listingTypeId === BUY_TYPE_ID) {

                foreach ($listingTypes->propertyTypes as $key => $type) {
                    array_push($propertyTypes, (object)array(
                        "propertyTypeId" => $type->propertyTypeId,
                        "propertyTypeName" => $type->propertyTypeName
                    ));
                }
                break;
            }
        }
        $this->view->legals = $legals;
        $this->view->getPropertyTypes = $propertyTypes;
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/services-min.js?v=".VERSION);
        } else {
            // Desktop
            $this->assets->addJs("/assets/js/app/services-min.js?v=".VERSION);
        }
    }
    
    public function diyAppAction()
    {
        $iPod    = stripos($_SERVER['HTTP_USER_AGENT'],"iPod");                                                                    
        $iPhone  = stripos($_SERVER['HTTP_USER_AGENT'],"iPhone");                                                                  
        $iPad    = stripos($_SERVER['HTTP_USER_AGENT'],"iPad");                                                                    
        $Android = stripos($_SERVER['HTTP_USER_AGENT'],"Android");                                                                 
        $webOS   = stripos($_SERVER['HTTP_USER_AGENT'],"webOS");                                                                   
                                                                                                                                   
        //do something with this information                                                                                       
        if( $iPod || $iPhone || $iPad ){
            header("Location: https://itunes.apple.com/us/app/vietnamgroove-diy/id1214229993?ls=1&mt=8");
        } else {
            header("Location: https://play.google.com/store/apps/details?id=vn.vietnamgroove.createlistingdiy&hl=vi");
        }
        die(); 
    }

    public function vietnamgrooveAppAction(){
        $iPod    = stripos($_SERVER['HTTP_USER_AGENT'],"iPod");                                                                    
        $iPhone  = stripos($_SERVER['HTTP_USER_AGENT'],"iPhone");                                                                  
        $iPad    = stripos($_SERVER['HTTP_USER_AGENT'],"iPad");                                                                    
        $Android = stripos($_SERVER['HTTP_USER_AGENT'],"Android");                                                                 
        $webOS   = stripos($_SERVER['HTTP_USER_AGENT'],"webOS");                                                                   
                                                                                                                                   
        //do something with this information                                                                                       
        if( $iPod || $iPhone || $iPad ){
            header("Location: https://itunes.apple.com/us/app/apple-store/id1437366845?mt=8");
        } else {
            header("Location: https://play.google.com/store/apps/details?id=vn.vietnamgroove.sam&hl=vi");
        }
        die(); 
    }
    
    public function feedFacebookAction(){
       //$this->response->setHeader("Content-Type", "text/csv");
       //$this->response->setHeader("Content-Disposition", 'attachment; filename="feedFB.csv"');
       return $this->response->redirect(SERVICE_FEED_FACE.'?access=06QhVy2iyZgGaVhoWj83SA==', true, 301);
       //$contenFeed = file_get_contents(SERVICE_FEED_FACE.'?access=06QhVy2iyZgGaVhoWj83SA==');
       //echo $contenFeed;
        $this->view->disable();
    }
       

    /**
     * function render calendar
     * @param $numOfDays is number days will be rendered from today, default 2 weeks (14 days)
     * @return array
     * */
    protected function renderCalendar($numOfDays = 14) {
        $days = range(0, $numOfDays);
        $names = array(
            "MON" => "Thứ 2",
            "TUE" => "Thứ 3",
            "WED" => "Thứ 4",
            "THU" => "Thứ 5",
            "FRI" => "Thứ 6",
            "SAT" => "Thứ 7",
            "SUN" => "Chủ nhật"
        );
        $calendars = array_map(function ($nextDay) use ($names) {
            $today = new DateTime();
            $date  = $today->modify('+'. $nextDay .' day');

            $name = strtoupper($date->format('D'));
            $nameVn = $names[$name];
            return (object)array(
                "name" => $name,
                "nameVn" => $nameVn,
                "date" => $date->format('d'),
                "month" => $date->format('m'),
                "year" => $date->format('Y'), // return 4 digits
                "timestamp" => $date->getTimestamp()
            );
        }, $days);

        return $calendars;
    }
    
    
    function getBuyInRequestAction (){
        $this->view->setRenderLevel(
            View::LEVEL_ACTION_VIEW
        );
        $type = '';
        if(isset($_GET['type']))
            $type = $_GET['type'];
        //$post = $_POST['options'];
        $post = $this->request->getJsonRawBody(false);
        $response = Listing::GetBuyInRequests($post);
        $this->view->buyInRequest4 = $response->data;
        $this->view->type = $type;
    }
    
    /**
     * Đăng tin mới : dành cho cả 3 case
     */
    public function dangtinbannhaAction()
    {
        $this->setPageCss('dang-tin-ban-nha.css');
        $this->view->isDisplayCreateListing = false;
        $this->view->types = $this->getRequestType();
        
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/dang-tin-ban-nha-min.js?v=".VERSION);
        } else {
            // Desktop
            $this->assets->addJs("/assets/js/app/dang-tin-ban-nha-min.js?v=".VERSION);
        }
    }

    public function trainingAction(){
        $this->setPageCss('training.css');
        $slugCities = Seo::GetCities(BUY_DEFAULT_PROPERTY_ID)->data;
        $slugDistricts = Seo::DistrictsFromCity($slugCities[0]->cityId, BUY_DEFAULT_PROPERTY_ID)->data;
        $currentDistrcit = $slugDistricts[0]->districtId;
        $dataPost = [
            "fromDate"=> time()*1000,
            "toDate"=> (time()+(24*60*60*365))*1000,
            "districtIds"=> null,
            "tcId"=> null,
        ];

        if($this->request->isPost()) {
            $post = $this->request->getPost();
            if(isset($post['district_id']) && $post['district_id']!=-1){
                $dataPost['districtIds'] = [(int) $post['district_id']];
                $currentDistrcit = $post['district_id'];
            }
            if(isset($post['tc']) && $post['tc']!=-1)
                $dataPost['tcId'] = $post['tc'];
        }
        $data_reponse =  Myuser::getCourse($dataPost,1,100)->data;
        $tcList = Common::getTc(['districtIds' =>[(int) $currentDistrcit]])->data->list ?? false;



        $this->view->listCourse = $data_reponse->list;
        $this->view->districts = $slugDistricts;
        $this->view->tcList = $tcList;
        $this->view->dataPost = $dataPost;
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/training-min.js?v=".VERSION);
        } else {
            // Desktop
            $this->assets->addJs("/assets/js/app/training-min.js?v=".VERSION);
        }
    }

    public function transfercollectionAction(){
        $data = $this->request->getQuery();
        if(isset($data['accessToken']) && isset($data['basketId'])){
            $infoUser = Myuser::getUserByToken($data['accessToken']);
                if($infoUser->result){
                    // Log is redirect from dashboard
                    $infoUser = $infoUser->data;
                    $infoUser->profile = $infoUser;
                    $infoUser->accessToken = $data['accessToken'];
                    $infoUser->profile_code = 200;
                    $this->destroySession('user');
                    $infoUser->isTransferDashboard = 1;
                    $this->saveSession('user', $infoUser);
                    return $this->response->redirect('/bo-suu-tap/chi-tiet/'.$data['basketId'],true);
                }else{
                    if($infoUser->code==402) {
                        return $this->response->redirect('/#not-active', true);
                    }else{
                        return $this->page_404();
                    }
                }
        }else{
            return $this->page_404();
        }
    }
    
    public function myCollectionDetailAction($id, $page =1){
        $this->setPageCss('chi-tiet-bo-suu-tap.css');
        $this->view->detailCollection = Myuser::getCollection((int)$id)->data ?? null;
        
        $totalListingNotSaled = $this->view->detailCollection->listingIdsStr;
        if($totalListingNotSaled){
            $arrTotalListingNotSaled = explode(',', $totalListingNotSaled);
        }
        $this->view->totalListingNotSaled = count($arrTotalListingNotSaled);
        
        $item = 9;
        if(IS_MOBILE || IS_IPAD){
            $item = 8;
        }
        // Lấy thông tin sắp xếp
        $sortText = $this->request->get("sapxep");
        $this->view->sortType = null;
        if(!empty($sortText)) {
            preg_match_all("/[\d]/", $sortText, $matches);
            $sortText = join("", $matches[0]);
            if(!empty($sortText)) {
                if(!empty($sortText) && intval($sortText) > 0 && intval($sortText) < 9) {
                    $this->view->sortType = intval($sortText);
                }
            }
        }
        $this->view->favList = Myuser::getListingCollectionPage((int)$id,1,100, $this->view->sortType)->data->list ?? null;
        $this->view->currentPageFav = $page;
        $this->view->totalPagesFav = ceil(count($this->view->favList)/$item);
        $this->view->totalItemsFav = count($this->view->favList);
        
        if(count($this->view->favList) > 0){
            if($page == 1){
                $this->view->favList = array_slice($this->view->favList, 0, $item);
            }
            else{
                $this->view->favList = array_slice($this->view->favList, ($page-1)*$item, $item);
            }
        }
        
        if(!is_array($this->view->favList)){
            $this->view->favList = [$this->view->favList];
        }
        
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/chi-tiet-bo-suu-tap-min.js?v=".VERSION);
        } else {
            // Desktop
            $this->assets->addJs("/assets/js/app/chi-tiet-bo-suu-tap-min.js?v=".VERSION);
        }
    }

    private function getRequestType()
    {
        $requestTypes = App::getCache(REQUEST_TYPE_CACHE);
        if ($requestTypes === null) {
            $requestTypes = Listing::RequestType()->data;

            App::setCache(REQUEST_TYPE_CACHE, json_encode($requestTypes));
        } else {
            $requestTypes = json_decode($requestTypes);
        }
        return $requestTypes;
    }
    
    public function openAppAction()
    {
        if(!IS_MOBILE && ! IS_IPAD){
            // on PC web
            $arrUrl = explode('?', $_SERVER['REQUEST_URI']);
            if($arrUrl[0] == '/listings'){
                // detail listing
                $id = $this->request->get("id");
                return $this->response->redirect('https://vietnamgroove.vn/mua/nha/hcm/quan-1/id'.$id, true, 301);
            } else if($arrUrl[0] == '/baskets'){
                // detail collection
                $id = $this->request->get("id");
                return $this->response->redirect('https://vietnamgroove.vn/bo-suu-tap/chi-tiet/'.$id, true, 301);
            } else if($arrUrl[0] == '/promo'){
                // promo
                $code = $this->request->get("code");
                if($code == 2){
                    //2. Dịch vụ thông tin quy hoạch
                    return $this->response->redirect('https://vietnamgroove.vn/dich-vu#thong-tin-quy-hoach', true, 301);
                } else if($code == 3){
                    // 3. Dịch vụ thủ tục và hồ sơ vay mua nhà
                    return $this->response->redirect('https://vietnamgroove.vn/dich-vu#thu-tuc-va-ho-so-vay-mua-nha', true, 301);
                } else if($code == 4){
                    // 4. Dịch vụ đảm bảo thanh toán ngân hàng
                    return $this->response->redirect('https://vietnamgroove.vn/dich-vu#dam-bao-thanh-toan-ngan-hang', true, 301);
                } else if($code == 5){
                    // 5. Dịch vụ pháp lý BĐS
                    return $this->response->redirect('https://vietnamgroove.vn/dich-vu#phap-ly-bat-dong-san', true, 301);
                } else if($code == 6){
                    // 6. Thuê nhà siêu tốc
                    return $this->response->redirect('https://vietnamgroove.vn/thue-nha-sieu-toc', true, 301);
                } else if($code == 7){
                    // 7. Khuyến mãi
                    return $this->response->redirect('https://vietnamgroove.vn/khuyen-mai', true, 301);
                }
            } else if($arrUrl[0] == '/projects'){
                // detail project
                $id = $this->request->get("id");
                return $this->response->redirect('https://vietnamgroove.vn/du-an/hcm/quan-9/vinhomes-grand-park-id'.$id, true, 301);
            } else if($arrUrl[0] == '/neighborhood'){
                // neighborhood
                $quan = $this->request->get("slug");
                return $this->response->redirect('https://vietnamgroove.vn/gia-nha-dat/hcm/'.$quan, true, 301);
            } else if($arrUrl[0] == '/pricing/location'){
                // pricing chart
                $slug = $this->request->get("slug");
                return $this->response->redirect('https://vietnamgroove.vn/gia-nha-dat/hcm/'.$slug, true, 301);
            } else if($arrUrl[0] == '/pricing/appraisal'){
                // dich-vu#dinh-gia-bat-dong-san
                return $this->response->redirect('https://vietnamgroove.vn/dich-vu#dinh-gia-bat-dong-san', true, 301);
            } else if($arrUrl[0] == '/users'){
                // profile
                return $this->response->redirect('https://vietnamgroove.vn/tai-khoan', true, 301);
            } else if($arrUrl[0] == '/listings/post'){
                // đăng tin
                return $this->response->redirect('https://vietnamgroove.vn/ky-gui-bds', true, 301);
            } else if($arrUrl[0] == '/users/agent/benefit'){
                // lợi ích môi giới
                return $this->response->redirect('https://vietnamgroove.vn/moi-gioi', true, 301);
            } else if($arrUrl[0] == '/tc'){
                // trung tâm giao dịch
                return $this->response->redirect('https://vietnamgroove.vn/diem-giao-dich', true, 301);
            } else if(strpos($arrUrl[0], 'app/share')){
                $arrShare = explode('/', $arrUrl[0]);
                // share listing like
                return $this->response->redirect('https://vietnamgroove.vn/share/'.$arrShare[3], true, 301);
            } else if($arrUrl[0] == '/listings/search'){
                // search listing
                $urlSearch = '/';
                $queryParams = '';
                // Xử lý GET parametter
                $listingTypeId = $this->request->get("listingTypeList");
                $dataPost = new stdClass();
                $dataPost->CityID = $this->request->get("cityIds");
                $dataPost->ListingTypeID = $listingTypeId;
                $dataPost->PropertyTypeIDs = $this->request->get("propertyList");
                $dataPost->DistrictIDs = $this->request->get("districtIds");
                $dataPost->WardIDs = $this->request->get("wardIds");
                $resp = Common::GetSearchSlug($dataPost);
                $urlSearch.= $resp->data->slug;
                // query params
                // price
                $minPrice = $this->request->get("minPrice");
                $maxPrice = $this->request->get("maxPrice");
                if($maxPrice > 0 && $minPrice > 0){
                    $queryParams.= 'gia='.App::renderPriceNotUnit($minPrice).'-'.App::renderPrice($maxPrice);
                } else if($maxPrice > 0 && $minPrice == 0){
                    $queryParams.= 'gia=0'.'-'.App::renderPrice($maxPrice);
                }
                //size
                $minSize = $this->request->get("minSize");
                $maxSize = $this->request->get("maxSize");
                if($maxSize > 0 && $minSize > 0){
                    $queryParams.= '&dientich='.$minSize.'-'.$maxSize;
                } else if($maxSize > 0 && $minSize == 0){
                    $queryParams.= '&dientich=0'.'-'.$maxSize;
                }
                // tầng
                $floorText = $this->request->get("maxNumberFloor");
                if($floorText){
                    $queryParams.= '&tang='.$floorText;
                }
                // hướng
                $directionText = $this->request->get("directionList");
                if($directionText){
                    $queryParams.= '&huong='.$directionText;
                }
                // phòng ngủ
                $bedText = $this->request->get("maxBedroom");
                if($bedText){
                    $queryParams.= '&phongngu='.$bedText;
                }
                // phòng tắm
                $bathText = $this->request->get("maxBedroom");
                if($bathText){
                    $queryParams.= '&phongtam='.$bathText;
                }
                // status listing
                $status_listing = $this->request->get("statusListing");
                if($status_listing){
                    $queryParams.= '&statusListing='.$status_listing;
                }
                // vị trí : mặt tiền/hẻm
                $position = $this->request->get("position");
                if($position == 1){
                    // mặt tiền
                    $queryParams.= '&isRoadFront=1';
                } else if($position == 2){
                    // hẻm
                    $queryParams.= '&isAlley=1';
                }
                // keyword
                $keyword = $this->request->get("keyword");
                if($keyword){
                    $queryParams.= '&keyword='.$keyword;
                }
                // virtualtouring
                $virtualtouring = $this->request->get("virtualtouring");
                if($virtualtouring){
                    $queryParams.= '&virtualtouring='.$virtualtouring;
                }
                if(!empty($queryParams)){
                    $urlSearch.= '?'.$queryParams;
                }
                return $this->response->redirect($urlSearch, true, 301);
            } else if($arrUrl[0] == '/projects/search'){
                // search project
                $urlSearch = '/du-an/hcm';
                $queryParamsProject = '';
                $districtIDs = $this->request->get("districtIds");
                // xử lý chỗ search dự án với quận : /quận
                if($districtIDs){
                    foreach ($this->view->s_districts as $district){
                        if($districtIDs == $district->districtId){
                            $urlSearch.= '/'.$district->districtSlug;
                            break;
                        }
                    }
                }
                
                // price
                $minPrice = $this->request->get("minPrice");
                $maxPrice = $this->request->get("maxPrice");
                if($maxPrice > 0 && $minPrice > 0){
                    $queryParamsProject.= 'gia='.App::renderPriceNotUnit($minPrice).'-'.App::renderPrice($maxPrice);
                } else if($maxPrice > 0 && $minPrice == 0){
                    $queryParamsProject.= 'gia=0'.'-'.App::renderPrice($maxPrice);
                }
                // năm xây dựng
                $year = $this->request->get("minYearBuilt");
                if($year){
                    $queryParamsProject.= '&year='.$year;
                }
                // loại giá của dự án
                if($maxPrice > NUMBER_BILLION){
                    $queryParamsProject.= '&loaigia=1';
                } else if($maxPrice && $maxPrice < NUMBER_BILLION) {
                    $queryParamsProject.= '&loaigia=2';
                }
                // keyword
                $keyword = $this->request->get("keyword");
                if($keyword){
                    $queryParamsProject.= '&keyword='.$keyword;
                }
                // virtualtouring
                $virtualtouring = $this->request->get("virtualtouring");
                if($virtualtouring){
                    $queryParamsProject.= '&virtualtouring='.$virtualtouring;
                }
                if(!empty($queryParamsProject)){
                    $urlSearch.= '?'.$queryParamsProject;
                }
                return $this->response->redirect($urlSearch, true, 301);
            }
            else {
                return $this->response->redirect('https://vietnamgroove.vn', true, 301);
            }
        } else {
            if(App::contain($_SERVER['REQUEST_URI'], "/promo")){
                // Promo
                // Xử lý GET parametter
                $code = $this->request->get("code");
                $webview = $this->request->get("webview");
                if($code == 6){
                    // thuê nhà siêu tốc
                    if($webview){
                        if (IS_MOBILE) {
                            $this->view->device = 'page-mobile';
                            if (IS_IPAD)
                                $this->view->device = 'page-ipad';
                            $this->view->setLayout('fast/fast-app');
                        }
                    } else {
                        $arrUrl = explode('?', $_SERVER['REQUEST_URI']);
                        $url = "https://vietnamgroove.page.link/?link=https://".$_SERVER['SERVER_NAME']. $arrUrl[0] .(isset($arrUrl[1]) ? ('?' . urlencode($arrUrl[1])) : '') ."&apn=vn.vietnamgroove.sam&isi=1437366845&ibi=vn.vietnamgroove.vietnamgrooveApp";
                        header("Location: $url");
                        die();
                    }
                } elseif($code == 7){
                    // khuyến mãi
                    if($webview){
                        if (IS_MOBILE) {
                            $this->view->device = 'page-mobile';
                            if (IS_IPAD){
                                $this->view->device = 'page-ipad';
                            }
                            $this->view->setLayout('promo/promo_app');
                        }
                    } else {
                        $arrUrl = explode('?', $_SERVER['REQUEST_URI']);
                        $url = "https://vietnamgroove.page.link/?link=https://".$_SERVER['SERVER_NAME']. $arrUrl[0] .(isset($arrUrl[1]) ? ('?' . urlencode($arrUrl[1])) : '') ."&apn=vn.vietnamgroove.sam&isi=1437366845&ibi=vn.vietnamgroove.vietnamgrooveApp";
                        header("Location: $url");
                        die();
                    }
                } elseif($code == 2){
                    // thông tin quy hoạch
                    if($webview){
                        $this->setPageCss('dich_vu.css');
                        if (IS_MOBILE) {
                            $this->view->device = 'page-mobile';
                            if (IS_IPAD){
                                $this->view->device = 'page-ipad';
                            }
                            $this->view->setLayout('promo/zoning');
                        }
                    } else {
                        $arrUrl = explode('?', $_SERVER['REQUEST_URI']);
                        $url = "https://vietnamgroove.page.link/?link=https://".$_SERVER['SERVER_NAME']. $arrUrl[0] .(isset($arrUrl[1]) ? ('?' . urlencode($arrUrl[1])) : '') ."&apn=vn.vietnamgroove.sam&isi=1437366845&ibi=vn.vietnamgroove.vietnamgrooveApp";
                        header("Location: $url");
                        die();
                    }
                } elseif($code == 3){
                    // Thủ tục và hồ sơ vay mua nhà
                    if($webview){
                        $this->setPageCss('dich_vu.css');
                        if (IS_MOBILE) {
                            $this->view->device = 'page-mobile';
                            if (IS_IPAD){
                                $this->view->device = 'page-ipad';
                            }
                            $this->view->setLayout('promo/loan');
                        }
                    } else {
                        $arrUrl = explode('?', $_SERVER['REQUEST_URI']);
                        $url = "https://vietnamgroove.page.link/?link=https://".$_SERVER['SERVER_NAME']. $arrUrl[0] .(isset($arrUrl[1]) ? ('?' . urlencode($arrUrl[1])) : '') ."&apn=vn.vietnamgroove.sam&isi=1437366845&ibi=vn.vietnamgroove.vietnamgrooveApp";
                        header("Location: $url");
                        die();
                    }
                } elseif($code == 4){
                    // Đảm bảo thanh toán ngân hàng
                    if($webview){
                        $this->setPageCss('dich_vu.css');
                        if (IS_MOBILE) {
                            $this->view->device = 'page-mobile';
                            if (IS_IPAD){
                                $this->view->device = 'page-ipad';
                            }
                            $this->view->setLayout('promo/pay');
                        }
                    } else {
                        $arrUrl = explode('?', $_SERVER['REQUEST_URI']);
                        $url = "https://vietnamgroove.page.link/?link=https://".$_SERVER['SERVER_NAME']. $arrUrl[0] .(isset($arrUrl[1]) ? ('?' . urlencode($arrUrl[1])) : '') ."&apn=vn.vietnamgroove.sam&isi=1437366845&ibi=vn.vietnamgroove.vietnamgrooveApp";
                        header("Location: $url");
                        die();
                    }
                }  elseif($code == 5){
                    // Pháp lý bđs
                    if($webview){
                        $this->setPageCss('dich_vu.css');
                        if (IS_MOBILE) {
                            $this->view->device = 'page-mobile';
                            if (IS_IPAD){
                                $this->view->device = 'page-ipad';
                            }
                            $this->view->setLayout('promo/juridical');
                        }
                    } else {
                        $arrUrl = explode('?', $_SERVER['REQUEST_URI']);
                        $url = "https://vietnamgroove.page.link/?link=https://".$_SERVER['SERVER_NAME']. $arrUrl[0] .(isset($arrUrl[1]) ? ('?' . urlencode($arrUrl[1])) : '') ."&apn=vn.vietnamgroove.sam&isi=1437366845&ibi=vn.vietnamgroove.vietnamgrooveApp";
                        header("Location: $url");
                        die();
                    }
                }
            }
            elseif(App::contain($_SERVER['REQUEST_URI'], "/neighborhood")){
                // neighborhood
                $webview = $this->request->get("webview");
                if($webview){
                    // Xử lý GET parametter
                    $city = $this->request->get("city");
                    $slug = $this->request->get("slug");
                    $params = new \stdClass();
                    $params->city = $city;
                    $params->slug = $slug;
                    $pageInfo = Listing::GetChartInfo($params)->data;
                    $this->view->pageSEO = $pageInfo;

                    $channelsByType = Listing::GetChannelsByType('chart');
                    if ($channelsByType->result) {
                        $this->view->channelsByType = $channelsByType->data->list;
                    }        
                    $this->view->haveResultData = 1;
                    $dataPostNeighborhoodScore = new \stdClass();
                    $dataPostNeighborhoodScore->cityId = 1;
                    $dataPostNeighborhoodScore->districtId = $pageInfo->districtId;
                    $neighborhoodScore = Listing::GetNeighborhoodScore($dataPostNeighborhoodScore);
                    if ($neighborhoodScore->result) {
                        $neighborhoodScore = $neighborhoodScore->data;
                        $this->view->neighborhoodScore = $neighborhoodScore;
                    }

                    $amenitiesGroups = Listing::GetAmenitiesGroups();
                    if ($amenitiesGroups->result) {
                        $amenitiesGroups = $amenitiesGroups->data->list;
                        $this->view->amenitiesGroups = $amenitiesGroups;
                    }

                    $this->assets->addJs('/assets/modules/landingpages-mkt/pricing/pc/js/pricing-pc-district.js?v='.VERSION);

                    // channel type (propertyType of pricing chart)
                    $channelTypes = Listing::GetChannelTypesPricingChart();
                    if ($channelTypes->result) {
                        $channelTypes = $channelTypes->data->list;
                    }
                    $this->view->channelTypes = $channelTypes;

                    if (IS_MOBILE) {
                        $this->view->device = 'page-mobile';
                        if (IS_IPAD)
                            $this->view->device = 'page-ipad';
                        $this->view->setLayout('pricing/district_score_app');
                        $this->view->pick('pricing/district_score_app');
                    }
                } else {
                    $arrUrl = explode('?', $_SERVER['REQUEST_URI']);
                    $url = "https://vietnamgroove.page.link/?link=https://".$_SERVER['SERVER_NAME']. $arrUrl[0] .(isset($arrUrl[1]) ? ('?' . urlencode($arrUrl[1])) : '') ."&apn=vn.vietnamgroove.sam&isi=1437366845&ibi=vn.vietnamgroove.vietnamgrooveApp";
                    header("Location: $url");
                    die();
                }
            }
            elseif(App::contain($_SERVER['REQUEST_URI'], "/pricing/location")){
                // Pricing
                $webview = $this->request->get("webview");
                $page = 1;
                if($webview){
                    // Xử lý GET parametter
                    $city = $this->request->get("city");
                    $slug = $this->request->get("slug");
                    $params = new \stdClass();
                    $params->city = $city;
                    $params->slug = $slug;
                    $pageInfo = Listing::GetChartInfo($params)->data;
                    $this->view->pageSEO = $pageInfo;
                    if(!$slug){
                        // city only
                        $this->view->haveResultData = 1;
                        $this->view->viewAll = '/mua/bat-dong-san/hcm';

                        // BĐS đang rao
                        $dataPostAdvertising = new stdClass();
                        $dataPostAdvertising->cityId = $pageInfo->cityId;
                        $dataPostAdvertising->propertyTypeId = 1695; // nhà riêng - hẻm
                        $dataPostAdvertising->listingTypeId = 1;
                        $dataPostAdvertising->hierarchyTypeId = 1698; // hẻm >= 3m
                        $advertising = Listing::GetAdvertisingPricingChart($dataPostAdvertising, 1, 10);
                        if($advertising->result){
                            $this->view->advertisings = $advertising->data->list;
                            $this->view->totalPagesAdvertising = $advertising->data->totalPages;
                            $this->view->currentPage = 1;
                        }
                        // Bán/Thuê BĐS giá trung bình
                        $dataPostAverageBuy = new stdClass();
                        $dataPostAverageBuy->cityId = $pageInfo->cityId;
                        $dataPostAverageBuy->listingTypeId = 1;
                        $averageBuy = Listing::GetAveragePricingChart($dataPostAverageBuy,1,10);
                        if($averageBuy->result){
                            $this->view->averageBuys = $averageBuy->data->list;
                            $this->view->totalPagesAverageBuy = $averageBuy->data->totalPages;
                            $this->view->currentPage = 1;
                        }

                        $dataPostAverageRent = new stdClass();
                        $dataPostAverageRent->cityId = $pageInfo->cityId;
                        $dataPostAverageRent->listingTypeId = 2;
                        $averageRent = Listing::GetAveragePricingChart($dataPostAverageRent,1,10);
                        if($averageRent->result){
                            $this->view->averageRents = $averageRent->data->list;
                            $this->view->totalPagesAverageRent = $averageBuy->data->totalPages;
                            $this->view->currentPage = 1;
                        }

                        //
                        $dataPost = new \stdClass();
                        $dataPost->cityId = 1;
                        $landPrice = Listing::GetLandPrice($dataPost);
                        if ($landPrice->result) {
                            $this->view->landPrice = $landPrice->data;
                        }
                        //
                        $channelTypes = Listing::GetChannelTypesPricingChart();
                        if ($channelTypes->result) {
                            $channelTypes = $channelTypes->data->list;
                        }
                        $this->view->channelTypes = $channelTypes;

                        $channelsByType = Listing::GetChannelsByType('chart');
                        if ($channelsByType->result) {
                            $this->view->channelsByType = $channelsByType->data->list;
                        }

                        if (IS_MOBILE) {
                            $this->view->device = 'page-mobile';
                            if (IS_IPAD){
                                $this->view->device = 'page-ipad';
                            }
                            $this->view->setLayout('pricing/city_app');
                        }
                        $this->assets->addJs('/assets/modules/landingpages-mkt/pricing/pc/js/pricing-pc-city.js?v='.VERSION);
                    } else {
                        // district or district + street
                        // get all streets by district
                        $s_wards = Listing::GetStreetsPricingChart($pageInfo->districtId);
                        $this->view->s_wards = $s_wards->data;

                        $channelsByType = Listing::GetChannelsByType('chart');
                        if ($channelsByType->result) {
                            $this->view->channelsByType = $channelsByType->data->list;
                        }        
                        // kiểm tra xem slug là district hay street
                        if($pageInfo->streetIds){
                            // street
                            $this->view->pageInfo = (object) array(
                                "title" => "Dữ Liệu Giá Nhà Đất $pageInfo->streetName Cập Nhật Tháng ". date('m/Y'),
                                "description" => "Theo dõi và so sánh giá nhà đất $pageInfo->streetName với hệ thống dữ liệu lớn nhất Việt Nam. Giúp đưa quyết định đầu tư và mua bán bđs chính xác",
                                "photo"     => $photo
                            );
                            $this->view->setLayout('pricing/street_app');
                            $this->view->pick('pricing/street_app');
                            // Giá bđs lân cận - street page
                            $dataPostVicinity = new stdClass();
                            $dataPostVicinity->cityId = $pageInfo->cityId;
                            $dataPostVicinity->districtId = $pageInfo->districtId;
                            $dataPostVicinity->streetIds = explode('_', $pageInfo->streetIds);
                            $vicinity = Listing::GetVicinityPricingChart($dataPostVicinity, $page, 10);
                            if($vicinity->result){
                                $this->view->vicinitys = $vicinity->data->list;
                                $this->view->totalVicinity = $vicinity->data->totalPages;
                                $this->view->currentPageVicinity = $page;
                                $this->view->paging = 0;
                                if($page > 1){
                                    $this->view->paging = 1;
                                }
                            }
                            // giá trung bình - street page
                            $dataPostAverageStreet = new stdClass();
                            $dataPostAverageStreet->cityId = $pageInfo->cityId;
                            $dataPostAverageStreet->districtId = $pageInfo->districtId;
                            $dataPostAverageStreet->streetIds = explode('_', $pageInfo->streetIds);
                            $averageStreet = Listing::GetAverageStreetPricingChart($dataPostAverageStreet);
                            if($averageStreet->result){
                                $this->view->averageStreets = $averageStreet->data;
                            }
                            $this->assets->addJs('/assets/modules/landingpages-mkt/pricing/pc/js/pricing-pc-street.js?v='.VERSION);
                        } else {
                            // district
                            $this->view->pageInfo = (object) array(
                                "title" => "Dữ Liệu Giá Nhà Đất $pageInfo->districtName Cập Nhật Tháng ". date('m/Y'),
                                "description" => "Theo dõi và so sánh giá nhà đất $pageInfo->districtName với hệ thống dữ liệu lớn nhất Việt Nam. Giúp đưa quyết định đầu tư và mua bán bđs chính xác",
                                "photo"     => $photo
                            );

                            $this->view->setLayout('pricing/district_app');
                            $this->view->pick('pricing/district_app');

                            $dataPostNeighborhoodScore = new \stdClass();
                            $dataPostNeighborhoodScore->cityId = 1;
                            $dataPostNeighborhoodScore->districtId = $pageInfo->districtId;
                            $neighborhoodScore = Listing::GetNeighborhoodScore($dataPostNeighborhoodScore);
                            if ($neighborhoodScore->result) {
                                $neighborhoodScore = $neighborhoodScore->data;
                                $this->view->neighborhoodScore = $neighborhoodScore;
                            }

                            $amenitiesGroups = Listing::GetAmenitiesGroups();
                            if ($amenitiesGroups->result) {
                                $amenitiesGroups = $amenitiesGroups->data->list;
                                $this->view->amenitiesGroups = $amenitiesGroups;
                            }

                            $this->assets->addJs('/assets/modules/landingpages-mkt/pricing/pc/js/pricing-pc-district.js?v='.VERSION);
                        }
                        // Land Price
                        $dataPostLandPrice = new \stdClass();
                        $dataPostLandPrice->cityId = 1;
                        $dataPostLandPrice->districtId = $pageInfo->districtId;
                        if($pageInfo->streetIds){
                            // page street
                            $dataPostLandPrice->streetIds = explode('_', $pageInfo->streetIds);
                        }

                        $landPrice = Listing::GetLandPrice($dataPostLandPrice);
                        $this->view->haveResultData = 1;
                        if($landPrice->code == 404){
                            $this->view->haveResultData = 0;
                        }

                        if ($landPrice->result) {
                            $this->view->landPrice = $landPrice->data;
                        }
                        $this->view->viewAll = "/mua/bat-dong-san/hcm/$slug";

                        // BĐS đang rao
                        $dataPostAdvertising = new stdClass();
                        $dataPostAdvertising->cityId = $pageInfo->cityId;
                        $dataPostAdvertising->districtId = $pageInfo->districtId;
                        $dataPostAdvertising->propertyTypeId = 1695; // nhà riêng - hẻm
                        $dataPostAdvertising->listingTypeId = 1;
                        $dataPostAdvertising->hierarchyTypeId = 1698; // hẻm >= 3m
                        $advertising = Listing::GetAdvertisingPricingChart($dataPostAdvertising, 1, 10);
                        if($advertising->result){
                            $this->view->advertisings = $advertising->data->list;
                            $this->view->totalPagesAdvertising = $advertising->data->totalPages;
                            $this->view->currentPage = 1;
                        }

                        // Bán/Thuê BĐS giá trung bình
                        $dataPostAverageBuy = new stdClass();
                        $dataPostAverageBuy->cityId = $pageInfo->cityId;
                        $dataPostAverageBuy->listingTypeId = 1;
                        $dataPostAverageBuy->districtId = $pageInfo->districtId;

                        $averageBuy = Listing::GetAveragePricingChart($dataPostAverageBuy,1,10);
                        if($averageBuy->result){
                            $this->view->averageBuys = $averageBuy->data->list;
                            $this->view->totalPagesAverageBuy = $averageBuy->data->totalPages;
                            $this->view->currentPage = 1;
                        }

                        $dataPostAverageRent = new stdClass();
                        $dataPostAverageRent->cityId = $pageInfo->cityId;
                        $dataPostAverageRent->listingTypeId = 2;
                        $dataPostAverageRent->districtId = $pageInfo->districtId;

                        $averageRent = Listing::GetAveragePricingChart($dataPostAverageRent,1,10);
                        if($averageRent->result){
                            $this->view->averageRents = $averageRent->data->list;
                            $this->view->totalPagesAverageRent = $averageRent->data->totalPages;
                            $this->view->currentPage = 1;
                        }

                        // channel type (propertyType of pricing chart)
                        $channelTypes = Listing::GetChannelTypesPricingChart();
                        if ($channelTypes->result) {
                            $channelTypes = $channelTypes->data->list;
                        }
                        $this->view->channelTypes = $channelTypes;

                        if (IS_MOBILE) {
                            $this->view->device = 'page-mobile';
                            if (IS_IPAD){
                                $this->view->device = 'page-ipad';
                            }
                            // kiểm tra xem slug là district hay street
                            if($pageInfo->streetIds){
                                // street
                                $this->view->setLayout('pricing/street_app');
                                $this->view->pick('pricing/street_app');
                            } else {
                                // district
                                $this->view->setLayout('pricing/district_app');
                                $this->view->pick('pricing/district_app');
                            }
                        }
                    }
                } else {
                    $arrUrl = explode('?', $_SERVER['REQUEST_URI']);
                    $url = "https://vietnamgroove.page.link/?link=https://".$_SERVER['SERVER_NAME']. $arrUrl[0] .(isset($arrUrl[1]) ? ('?' . urlencode($arrUrl[1])) : '') ."&apn=vn.vietnamgroove.sam&isi=1437366845&ibi=vn.vietnamgroove.vietnamgrooveApp";
                    header("Location: $url");
                    die();
                }
            }
            else {
                $arrUrl = explode('?', $_SERVER['REQUEST_URI']);
                $url = "https://vietnamgroove.page.link/?link=https://".$_SERVER['SERVER_NAME']. $arrUrl[0] .(isset($arrUrl[1]) ? ('?' . urlencode($arrUrl[1])) : '') ."&apn=vn.vietnamgroove.sam&isi=1437366845&ibi=vn.vietnamgroove.vietnamgrooveApp";
                header("Location: $url");
                die();
            }
        }
    }
    
    protected function preventTagHtml($content)
    {
        /* get all items internal link from seo tool */
//        $content = $this->preventTagHtml($this->view->listing->description);
//        if($content == false){
//            $this->view->listing->description = $listing->description;
//        } else{
//            $this->view->listing->description = $content;
//        }
        /* end internal link */
        $countMatch = substr_count($content,"</a>");
        $codeListConfig = Common::GetConfig();
        if($codeListConfig->code != 200){
            return false;
        } elseif ($codeListConfig->code == 200){
            $listConfig = $codeListConfig->data;
        }
        $numLinkKey = $listConfig->number_link_key;
        $numberLinkmaxIntenal = $listConfig->number_linkmax_intenal - $countMatch;
        $tabInternal = $listConfig->tab_internal;
        $tabExternal = $listConfig->tab_external;
        $tabIn = '';
        $tabEx = '';
        if($tabInternal)
            $tabIn = "target='_BLANK'";
        if($tabExternal)
            $tabEx = "target='_BLANK'";
        $codeAllItems = Common::GetAllItem();
        if($codeAllItems->code != 200){
            return false;
        } else {
            $allItems = $codeAllItems->data;
        }
        $count = 0;
        $i = 0;
        foreach ($allItems as $item){
            if(strpos($item->url,'vietnamgroove.vn')!=false){
                // internal
                $content = preg_replace("/$item->key /", "<a $tabIn class='none-decor' href='".$item->url."'>$item->key </a>", $content, $numLinkKey, $count);
                $content = preg_replace("/$item->key[,]/", "<a $tabIn class='none-decor' href='".$item->url."'> $item->key,</a>", $content, $numLinkKey, $count);
                $content = preg_replace("/$item->key[.]/", "<a $tabIn class='none-decor' href='".$item->url."'> $item->key.</a>", $content, $numLinkKey, $count);
                $content = preg_replace("/$item->key[:]/", "<a $tabIn class='none-decor' href='".$item->url."'> $item->key:</a>", $content, $numLinkKey, $count);
                $content = preg_replace("/$item->key[;]/", "<a $tabIn class='none-decor' href='".$item->url."'> $item->key;</a>", $content, $numLinkKey, $count);
                $content = preg_replace("/$item->key[?]/", "<a $tabIn class='none-decor' href='".$item->url."'> $item->key?</a>", $content, $numLinkKey, $count);
            } else {
                // external
                $content = preg_replace("/$item->key /", "<a rel='nofollow' $tabEx class='none-decor' href='".$item->url."'>$item->key </a>", $content, $numLinkKey, $count);
                $content = preg_replace("/$item->key[,]/", "<a rel='nofollow' $tabEx class='none-decor' href='".$item->url."'>$item->key,</a>", $content, $numLinkKey, $count);
                $content = preg_replace("/$item->key[.]/", "<a rel='nofollow' $tabEx class='none-decor' href='".$item->url."'>$item->key.</a>", $content, $numLinkKey, $count);
            }
            $i+=$count;
            if($i==$numberLinkmaxIntenal){
                break;
            }
        }
        // h1
        preg_match('#<h1[^>]*>(.*?)</h1>#i', $content, $match1);
        if($match1){
            $stringMatch = strip_tags($match1[0],"<h1>");
            $content = str_replace($match1[0], $stringMatch, $content);
        }
        
        // h2
        preg_match('#<h2[^>]*>(.*?)</h2>#i', $content, $match2);
        if($match2){
            $stringMatch = strip_tags($match2[0],"<h2>");
            $content = str_replace($match2[0], $stringMatch, $content);
        }
        
        //h3
        preg_match('#<h3[^>]*>(.*?)</h3>#i', $content, $match3);
        if($match3){
            $stringMatch = strip_tags($match3[0],"<h3>");
            $content = str_replace($match3[0], $stringMatch, $content);
        }
        
        //h4
        preg_match('#<h4[^>]*>(.*?)</h4>#i', $content, $match4);
        if($match4){
            $stringMatch = strip_tags($match4[0],"<h4>");
            $content = str_replace($match4[0], $stringMatch, $content);
        }
        
        //h5
        preg_match('#<h5[^>]*>(.*?)</h5>#i', $content, $match5);
        if($match5){
            $stringMatch = strip_tags($match5[0],"<h5>");
            $content = str_replace($match5[0], $stringMatch, $content);
        }
        
        //h6
        preg_match('#<h6[^>]*>(.*?)</h6>#i', $content, $match6);
        if($match6){
            $stringMatch = strip_tags($match6[0],"<h6>");
            $content = str_replace($match6[0], $stringMatch, $content);
        }
        
        //Bold - strong
        preg_match('#<strong[^>]*>(.*?)</strong>#i', $content, $match7);
        if($match7){
            $stringMatch = strip_tags($match7[0],"<strong>");
            $content = str_replace($match7[0], $stringMatch, $content);
        }
        
        //
        preg_match('#<b[^>]*>(.*?)</b>#i', $content, $match8);
        if($match8){
            $stringMatch = strip_tags($match8[0],"<b>");
            $content = str_replace($match8[0], $stringMatch, $content);
        }
        
        // i - em
        preg_match('#<em[^>]*>(.*?)</em>#i', $content, $match9);
        if($match9){
            $stringMatch = strip_tags($match9[0],"<em>");
            $content = str_replace($match9[0], $stringMatch, $content);
        }
        
        return $content;
    }
}
