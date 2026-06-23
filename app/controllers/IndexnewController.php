<?php

use Phalcon\Mvc\View;
class IndexnewController extends ControllerBase
{
    protected $infoUser = false;
    protected $currentAction = null;
    protected $currentController = null;
    
    public function initialize() {
        parent::initialize();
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
    
    public function indexAction()
    {
        $this->setPageCss('home.css');
        $this->view->isHome = true;
        $currentCustomer = null;
        if (!empty($_COOKIE['cinfo'])) {
            $currentCustomer = json_decode($_COOKIE['cinfo']);
        }
        $this->view->currentCustomer = $currentCustomer;
        // banner from cms
        $bannerHome = Listing::GetBannerFromCms(104)->data;
        $sliderHome = Listing::GetBannerFromCms(118)->data;

        // danh sách quận huyện neighborhood
        $responseNeighborhood = $this->getInfoNeighborhood();
        
        // Danh sách dự án nổi bật key condos
        $projectKey = Listing::GetProjectKeyCondos()->data;
        $this->view->projectKeys = $projectKey->list;
        
        if(IS_MOBILE){
            $this->view->districtNeighboors = array_chunk($responseNeighborhood,3);
            // banner on header
            $this->view->bannerHomeMobile = $bannerHome->dataMobile;
            $this->view->sliderHome = $sliderHome->dataMobile;
            
            // bđs mua
            $dataPost = new stdClass();
            $dataPost->filter = new stdClass();
            $dataPost->additional = new stdClass();
            $dataPost->additional->paging = new stdClass();
            $dataPost->additional->ordering = new stdClass();

            $dataPost->filter->listingTypeList = '1';
            $dataPost->filter->propertyList = '11,13,8,14';
            $dataPost->filter->latitude = null;
            $dataPost->filter->longitude = null;

            $dataPost->additional->paging->limit = 4;
            $dataPost->additional->paging->page = 1;
            $dataPost->additional->ordering->name = null;
            $dataPost->additional->ordering->operator = null;
            $dataPost->additional->ordering->orderType = 5;

            $respones = Listing::GetHomeListings($dataPost);
            if($respones->result){
                $this->view->listings = $respones->data->list;
            }
            //
            if($this->view->user){
                // mb, logined
                $this->assets->addJs("/assets/js/app/mobile/home-logined-min.js?v=".VERSION);
            } else {
                // mb, no login
                $this->assets->addJs("/assets/js/app/mobile/home-min.js?v=".VERSION);
            }
        } else {
            $this->view->districtNeighboors = array_chunk($responseNeighborhood,6);
            $this->view->bannerHomePC = $bannerHome->dataDesktop;
            $this->view->sliderHome = $sliderHome->dataDesktop;
            // Desktop
            $this->view->showSearchTop = false;
            // danh sách bđs bán
            $dataSend = new stdClass();

            $dataSend->filter = new stdClass();
            $dataSend->filter->listingTypeList = '1';
            $dataSend->filter->propertyList = '11,13,8,14';
            $dataSend->filter->latitude = null;
            $dataSend->filter->longitude = null;

            $dataSend->additional = new stdClass();

            $dataSend->additional->paging = new stdClass();
            $dataSend->additional->paging->limit = 24;
            $dataSend->additional->paging->page = 1;

            $dataSend->additional->ordering = new stdClass();
            $dataSend->additional->ordering->name = null;
            $dataSend->additional->ordering->operator = null;
            $dataSend->additional->ordering->orderType = 5;

            $resultBuy = Listing::GetHomeListings($dataSend);
            if($resultBuy->result){
                $this->view->buyListings = $resultBuy->data->list;
			}
			
			// danh sách bđs thuê
			$dataSend->filter->listingTypeList = '2';
			$dataSend->filter->propertyList = '1,2';
			$resultRent = Listing::GetHomeListings($dataSend);
            if($resultRent->result){
                $this->view->rentListings = $resultRent->data->list;
			}
            
            if($this->view->user){
                // pc, logined
                $this->assets->addJs("/assets/js/app/home-logined-min.js?v=".VERSION);
            } else {
                // pc, no login
                $this->assets->addJs("/assets/js/app/home-min.js?v=".VERSION);
            }
        }
    }
    
    // start search page
    // 1. /listingType/propertyType/city   --> /(mua|thue)/nha/hcm
    public function searchListingCityAction($listingType, $propertyType, $city, $page = 1, $ajax = false)
    {
        if((int)$page <= 0){
            return $this->page_404();
        }
        $this->setPageCss('search.css');
        $this->view->isSearch = true;
        $this->view->currentPage = $page;
        // phần chung mobile + pc
        if($this->view->isSearch){
            if($listingType == 'mua'){
                $listingTypeId = 1;
            } else if($listingType == 'thue'){
                $listingTypeId = 2;
            }
            $this->view->propertyTypeName = str_replace('Chung cư/căn hộ','Chung cư / căn hộ',$this->view->pageInfo->propertyTypeName) ?? null;
            
            if(isset($this->view->pageInfo->listingTypeId) && $listingTypeId != $this->view->pageInfo->listingTypeId){
                if($listingTypeId == 1){
                    $listingTypeRedirect = "mua";
                } else if($listingTypeId == 2){
                    $listingTypeRedirect = "thue";
                }
                $correctUrl = '/'.$listingTypeRedirect.'/'.$propertyType.'/'.$city;
                return $this->response->redirect($correctUrl, true, 301);
            }
            // Lấy thông tin sắp xếp
            $sortText = $this->request->get("sapxep");
            $this->view->orderType = null;
            if(!empty($sortText)) {
                preg_match_all("/[\d]/", $sortText, $matches);
                $sortText = join("", $matches[0]);
                if(!empty($sortText)) {
                    if(!empty($sortText) && intval($sortText) > 0 && intval($sortText) < 9) {
                        $this->view->orderType = intval($sortText);
                    }
                }
            }
            // redirect to 404 page if search page don't have page infos SEO.
            if(!isset($this->view->pageInfo->listingTypeId)) {
                return $this->page_404();
            }
            // Lấy thông tin listing tại trang tương ứng
            $options = $this->getDefaultSearchOptions();

			$options->wardIds = $this->view->pageInfo->wardIds;
            if($this->view->pageInfo->onlyDistrict) {
                $options->wardIds = null;
            }

            if($this->view->pageInfo->onlyCity) {
                $options->districtIds = null;
                $options->wardIds = null;
            }

            if(!empty($this->view->pageInfo->directionId)) {
                $options->directionList = $this->view->pageInfo->directionId;
            }

            if(!empty($this->view->pageInfo->minPrice)){
                $options->minPrice = $this->view->pageInfo->minPrice;
            }
                
            if(!empty($this->view->pageInfo->maxPrice)){
                $options->maxPrice = $this->view->pageInfo->maxPrice;
            }
            
            if(!empty($this->view->pageInfo->minUnitPrice)){
                $options->minUnitPrice = $this->view->pageInfo->minUnitPrice;
            }
            if(!empty($this->view->pageInfo->maxUnitPrice)){
                $options->maxUnitPrice = $this->view->pageInfo->maxUnitPrice;
            }
                
            if(!empty($this->view->pageInfo->minSize)){
                $options->minSize = $this->view->pageInfo->minSize;
            }
                
            if(!empty($this->view->pageInfo->maxSize)){
                $options->maxSize = $this->view->pageInfo->maxSize;
            }
                
            if(!empty($this->view->pageInfo->numberFloors)){
                $options->minNumberFloor = $this->view->pageInfo->numberFloors;
                $options->maxNumberFloor = $this->view->pageInfo->numberFloors;
            }

            if(!empty($this->view->pageInfo->bedRooms)) {
                $options->minBedroom = $this->view->pageInfo->bedRooms;
                $options->maxBedroom = $this->view->pageInfo->bedRooms;
            }

            if(!empty($this->view->pageInfo->bathRooms)) {
                $options->minBathroom = $this->view->pageInfo->bathRooms;
                $options->maxBathroom = $this->view->pageInfo->bathRooms;
            }

            if(!empty($this->view->pageInfo->minYearBuilt)){
                $options->minYearBuilt = $this->view->pageInfo->minYearBuilt;
            }
                
            if(!empty($this->view->pageInfo->maxYearBuilt)){
                $options->maxYearBuilt = $this->view->pageInfo->maxYearBuilt;
            }
                
            if(!empty($this->view->pageInfo->streetIds)){
                $options->streetIds = $this->view->pageInfo->streetIds;
            }
                
            // Xử lý GET parametter
            $priceText = $this->request->get("gia");
            $unitPriceText = $this->request->get("dongia");
            $sizeText = $this->request->get("dientich");
            $directionText = $this->request->get("huong");
            $bathText = $this->request->get("phongtam");
            $bedText = $this->request->get("phongngu");
            $floorText = $this->request->get("tang");
            $status_listing = $this->request->get("statusListing");
            $isRoadFront = $this->request->get("isRoadFront");
            $isAlley = $this->request->get("isAlley");
            $alley = $this->request->get("alley");
            $keyword = $this->request->get("keyword");
            $loai = $this->request->get("loai");
            $district = $this->request->get("quan");
            $ward = $this->request->get("phuong");
            $virtualtouring = $this->request->get("virtualtouring");
            $advance = $this->request->get("advance");
            
            $this->view->advance = $advance;
            // check if select multi quận
            if($district){
                $options->districtIds = $district;
            } else {
                if($this->view->pageInfo->districtIds){
                    $options->districtIds = $this->view->pageInfo->districtIds;
                }
            }

            // check if select multi phường
            if($ward){
                $options->wardIds = $ward;
            }
            
            if($this->view->pageInfo->listingTypeId){
                $options->listingTypeList = $this->view->pageInfo->listingTypeId;
            } else {
                $options->listingTypeList = '1,2';
            }
            
            // check if select multi propertyType
            if($loai){
                $options->propertyList = $loai;
            } else {
                if($this->view->pageInfo->propertyTypeIds){
                    $options->propertyList = $this->view->pageInfo->propertyTypeIds;
                } else {
                    $options->propertyList = '1,2,11,13,8,14';
                }
            }
            
            if($district && $ward){
                // 0: multi quận, multi phường
                $this->renderSearchBar($listingTypeId, $district, $ward);
            } else if($district && !$ward){
                // 1. multi quận, not phường
                $this->renderSearchBar($listingTypeId, $district, $this->view->pageInfo->wardId);
            } else if($ward && !$district){
                // 2. multi phường, not multi quận
                $this->renderSearchBar($listingTypeId, $this->view->pageInfo->districtId, $ward);
            } else {
                $this->renderSearchBar($listingTypeId, $this->view->pageInfo->districtId, $this->view->pageInfo->wardId);
            }
            
            if($floorText === "0" || !empty($floorText)) {
                preg_match_all("/[\d]/", $floorText, $matches);
                $floorText = join("", $matches[0]);

                if($floorText === "0" || !empty($floorText)) {

                    if(($floorText === "0" || !empty($floorText)) && intval($floorText) >-1) {
                        $options->minNumberFloor = $floorText;
                        $options->maxNumberFloor = $floorText;
                    }
                }
            }

            if(!empty($bedText)) {
                preg_match_all("/[\d]/", $bedText, $matches);
                $bedText = join("", $matches[0]);
                if(!empty($bedText)) {
                    if($bedText == 5){
                        $options->minBedroom = $bedText;
                        $options->maxBedroom = 99;
                    } else {
                        $options->maxBedroom = $options->minBedroom = $bedText;
                    }
                }
            }

            if(!empty($bathText)) {
                preg_match_all("/[\d]/", $bathText, $matches);
                $bathText = join("", $matches[0]);
                if(!empty($bathText)) {
                    if($bathText == 5){
                        $options->minBathroom = $bathText;
                        $options->maxBathroom = 99;
                    } else {
                        $options->maxBathroom = $options->minBathroom = $bathText;
                    }
                }
            }

            if(!empty($directionText)) {
                preg_match_all("/[\d]/", $directionText, $matches);
                $directionText = join(",", $matches[0]);
                if(!empty($directionText) && intval($directionText) < 9 && intval($directionText) > 0) {
                    $options->directionList = $directionText;
                }
            }
            
            $textPriceShow = 'Khoảng giá';
            if(!empty($priceText)) {
                $base = NUMBER_THOUSAND; // Mặc định là 1 ngàn
                if(App::contain($priceText, "ty")) {
                    $base = NUMBER_BILLION; // Chuyển sang mặc định là 1 tỷ
                    $textPriceShow = str_replace('ty', ' tỷ', $priceText);
                } else if(App::contain($priceText, "trieu")) {
                    $base = NUMBER_MILLION; // Chuyển sang mặc định là 1 triệu
                    $textPriceShow = str_replace('trieu', ' triệu', $priceText);
                }

                if(!App::contain($priceText, "-")) {
                    $priceText .= "-".(MAX_PRICE / $base);
                }
                // Chỉnh lại cho đúng định dạng
                preg_match_all("/[\d-]/", $priceText, $matches);
                $priceText = join("", $matches[0]);
                if(!empty($priceText)) {
                    // Lấy ra từ đến theo %d - %d định dạng
                    $priceArray = explode("-", $priceText);
                    $from = $priceArray[0] * $base;
                    $to = $priceArray[1] * $base;
                    
                    if($from > $to) {
                        App::swap($from, $to);
                    }
                    $options->minPrice = floatval($from);
                    $options->maxPrice = floatval($to);
                }
            }
            $this->view->textPriceShow = str_replace('-', ' ~ ', $textPriceShow);
            
            $textUnitPriceShow = 'Đơn giá';
            if(!empty($unitPriceText)) {
                $base = NUMBER_THOUSAND; // Mặc định là 1 ngàn
                $base = NUMBER_MILLION; // Chuyển sang mặc định là 1 triệu
                $textUnitPriceShow = str_replace('trieu', ' triệu', $unitPriceText);

                if(!App::contain($unitPriceText, "-")) {
                    $unitPriceText .= "-".(MAX_UNIT_PRICE / $base);
                }
                // Chỉnh lại cho đúng định dạng
                preg_match_all("/[\d-]/", $unitPriceText, $matches);
                $unitPriceText = join("", $matches[0]);
                if(!empty($unitPriceText)) {
                    // Lấy ra từ đến theo %d - %d định dạng
                    $priceArray = explode("-", $unitPriceText);
                    $from = $priceArray[0] * $base;
                    $to = $priceArray[1] * $base;
                    
                    if($from > $to) {
                        App::swap($from, $to);
                    }

                    $options->minUnitPrice = floatval($from);
                    $options->maxUnitPrice = floatval($to);
                }
            }
            $this->view->textUnitPriceShow = str_replace('-', ' ~ ', $textUnitPriceShow);

            $textSizeShow = 'Diện tích';
            if(!empty($sizeText)) {
                $textSizeShow = $sizeText;
                if(!App::contain($sizeText, "-")) {
                    $sizeText .= "-".(MAX_SIZE);
                }
                // Chỉnh lại cho đúng định dạng
                preg_match_all("/[\d-]/", $sizeText, $matches);
                $sizeText = join("", $matches[0]);
                if(!empty($sizeText)) {
                    // Lấy ra từ đến theo %d - %d định dạng
                    $sizeArray = explode("-", $sizeText);
                    $from = $sizeArray[0];
                    $to = $sizeArray[1];

                    if($from > $to) {
                        App::swap($from, $to);
                    }

                    $options->minSize = floatval($from);
                    $options->maxSize = floatval($to);
                }
            }
            $this->view->textSizeShow = str_replace('-', ' ~ ', $textSizeShow). ($textSizeShow == 'Diện tích' ? '' : ' m<sup>2</sup>');
            
            if(!empty($status_listing)){
                $options->statusListing = $status_listing;
            } else{
                $options->statusListing = null;
            }
            
            if(!empty($isRoadFront)){
                $options->position = 1;
            }
                
            if(!empty($isAlley)){
                $options->position = 2;
            }
                
            if(!empty($isAlley)){
                if(!empty($alley) && $alley!= 0){
                    $options->minAlley = null;
                    $options->maxAlley = intval($alley);
                } else {
                    $options->minAlley = null;
                    $options->maxAlley = null;
                }
            }
            
            if (!empty($keyword)){
                $options->keyword = $keyword;
            }
            if (!empty($virtualtouring)){
                $options->virtualtouring = $virtualtouring;
            }
            $limit = 12;
            if(IS_MOBILE){
                $limit = 8;
                $page = isset($_COOKIE['pageIndex']) ? intval($_COOKIE['pageIndex']) : $page;
            }
            
//            $action = $this->request->get("action");
//            if($action == 1){
//                if(IS_IPAD){
//                    $options->device = 'tablet';
//                } elseif (IS_MOBILE) {
//                    $options->device = 'mobile';
//                } else {
//                    $options->device = 'desktop';
//                }
//            }
            
            $dataPost = new stdClass();
            $dataPost->filter = new stdClass();
            $dataPost->additional = new stdClass();
            $dataPost->additional->paging = new stdClass();
            $dataPost->additional->ordering = new stdClass();

            $dataPost->filter = $options;
            $dataPost->additional->paging->limit = $limit;
            $dataPost->additional->paging->page = $page;
            $dataPost->additional->ordering->name = null;
            $dataPost->additional->ordering->operator = null;
            $dataPost->additional->ordering->orderType = $this->view->orderType;
            
            $this->view->dataPost = $dataPost;
            // Xử lý phần option
            if($listingTypeId != 99){
                // mua/thuê
                $result =  Listing::SearchListing($dataPost)->data;
//                if($action == 1){
//                    $tracking = Listing::TrackingSearchListing($dataPost);
//                }
            }
            $this->view->listings = $result->list;
            $this->view->totalPages = $result->totalPages;
            $this->view->total = $result->totalItems;
            $this->view->options = $options;
            if(IS_MOBILE){
                if ($result->totalPages == 0) {
                    $this->view->listingsSuggest = array_chunk($result->list, 4);
                }
            }
            // thanh breadscrumb search on only mobile
            $searchOptions = new stdClass();
            $searchOptions->listingTypeId = $listingTypeId;
            $searchOptions->propertyTypeIds = $options->propertyList;
            $searchOptions->cityIds = 1;
            $searchOptions->districtIds = $options->districtIds;
            $searchOptions->wardIds = $options->wardIds;
            $searchOptions->streetIds = $options->streetId;
            $searchOptions->directionIds = $directionText;
            $searchOptions->statusListingIds = $options->statusListing;
            $searchOptions->statusProjectProgressIds = $options->statusIds;

            $responeSearchBarKeys = Listing::GetKeySearchBar($searchOptions)->data;
            $responeSearchBarKeys->bathRoom = $options->minBathroom > 0 ? $options->minBathroom : null;
            $responeSearchBarKeys->bedRoom = $options->minBedroom > 0 ? $options->minBedroom : null;
            $responeSearchBarKeys->floor = $options->minNumberFloor > 0 ? $options->minNumberFloor : null;
            $responeSearchBarKeys->isRoadFront = $options->position; // 1.mặt tiền ; 2.Hẻm
            $responeSearchBarKeys->virtual = $options->virtualtouring;
            $responeSearchBarKeys->price = $this->view->textPriceShow != 'Khoảng giá' ? $this->view->textPriceShow : null;
            $responeSearchBarKeys->size = $this->view->textSizeShow != 'Diện tích' ? $this->view->textSizeShow : null;
            $responeSearchBarKeys->unitPrice = $this->view->textUnitPriceShow != 'Đơn giá' ? $this->view->textUnitPriceShow : null;
            $this->view->responeSearchBarKeys = $responeSearchBarKeys;
            
            if($this->cookies->has("options")){
                $this->destroyCookie('options');
                $this->saveCookie('options', json_encode($options));
            }else{
                $this->saveCookie('options', json_encode($options));
            }
            $this->view->listingTypeId = $listingTypeId;
            $this->view->listingTypeIdSearch = $listingTypeId;
            $this->view->propertyTypeIdSearchKeyword = $listingTypeId == 1 ? 100 : ($listingTypeId == 2 ? 100 : 99);
		}
		// Popular projects
        $this->view->popularProjects = $this->getPopularProjects(null, null, 6);

		$this->view->slugViewMoreUrl = '';
        
        // Tạo Breadcrum
        $breadcrumbs = array();
        $option_1 = [
            'propertyTypeId' => $this->view->pageInfo->propertyTypeId,
            'cityId' => $this->view->pageInfo->cityId,
            'districtId' => 0,
        ];
        
        if ($this->view->pageInfo->propertyTypeId == 8 || $this->view->pageInfo->propertyTypeId == 1) {
            $breadcrumbs[] = array(
                'text' => 'Chung cư/Căn hộ',
                'href' => App::renderSearchLink($listingTypeId, $option_1, $this->view->currentPage)
            );
        } else if ($this->view->pageInfo->propertyTypeId == 13) {
            $breadcrumbs[] = array(
                'text' => 'Đất nền',
                'href' => App::renderSearchLink($listingTypeId, $option_1, $this->view->currentPage)
            );
        } else if ($this->view->pageInfo->propertyTypeId == 14) {
            $breadcrumbs[] = array(
                'text' => 'Đất nền dự án',
                'href' => App::renderSearchLink($listingTypeId, $option_1, $this->view->currentPage)
            );
        } else if ($this->view->pageInfo->propertyTypeId == 11 || $this->view->pageInfo->propertyTypeId == 2) {
            $breadcrumbs[] = array(
                'text' => 'Nhà riêng',
                'href' => App::renderSearchLink($listingTypeId, $option_1, $this->view->currentPage)
            );
        } else {
            if($listingTypeId == 1){
                $href = '/mua/bat-dong-san/hcm';
            } else {
                $href = '/thue/bat-dong-san/hcm';
            }
			$breadcrumbs[] = array(
                'text' => 'BĐS',
                'href' => $href
            );
		}

        if ($this->view->pageInfo->onlyCity) {
            if($this->view->pageInfo->propertyTypeId == null){
                if($listingTypeId == 1){
                    $url_1 = '/mua/bat-dong-san/hcm';
                } else {
                    $url_1 = '/thue/bat-dong-san/hcm';
                }
            } else {
                $url_1 = App::renderSearchLink($listingTypeId, $option_1, $this->view->currentPage);
            }
            
            $breadcrumbs[] = array(
                'text' => 'HCM',
                'href' => $url_1
            );
        }
        
        $this->view->breadcrumbs = $breadcrumbs;
        
        // meta title
        $title = '';
        if($this->view->pageInfo->title == null){
            if($listingTypeId == 1){
                $title.= 'Mua bán '.$this->view->pageInfo->propertyTypeName;
            } else if($listingTypeId == 2){
                $title.= 'Cho thuê '.$this->view->pageInfo->propertyTypeName;
            }
            if($this->view->pageInfo->streetIds){
                $title.= ' tại '.$this->view->pageInfo->streetName.', ';
            }else{
                $title.= ' tại ';
            }
            $title.= $this->view->pageInfo->cityName;
            $this->view->pageInfo->title = $title;
        }
        // create meta description by rule.
        $description = '';
        if($this->view->pageInfo->description == null){
            $description.= 'Có '.$this->view->total .' bất động sản ';
            if($listingTypeId == 1){
                $description.= 'mua bán '.$this->view->pageInfo->propertyTypeName;
            } else if($listingTypeId == 2){
                $description.= 'cho thuê '.$this->view->pageInfo->propertyTypeName;
            }
            $description.= ' tại '.$this->view->pageInfo->cityName;
            $description.= '. vietnamgroove - Cổng thông tin, giao dịch nhà đất uy tín, sở hữu nguồn bất động sản chất lượng, đa dạng với thông tin minh bạch, được thẩm định đầy đủ rõ ràng và có thể giao dịch ngay';
            $this->view->pageInfo->description = $description;
        }
        //
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/search-listing-city-min.js?v=".VERSION);
        } else {
            // Desktop
            $this->assets->addJs("/assets/js/app/search-listing-city-min.js?v=".VERSION);
        }
        // list district and streets on sidebar
        $dataPostSidebar = new stdClass();
        $dataPostSidebar->propertyTypeIds = $loai ? $loai : $this->view->pageInfo->propertyTypeIds;
        $dataPostSidebar->districtIds = $district ? $district : null;

        $sidebarDistricts = Listing::GetDistrictsSidebar(1, 8, $dataPostSidebar);
        if($sidebarDistricts->result){
            $this->view->sidebarDistricts = $sidebarDistricts->data->list;
        }

        if ($district) {
            $dataPostSidebar->wardIds = $ward;
            $sidebarWards = Listing::GetWardsSidebar(1, 8, $dataPostSidebar);
            if($sidebarWards->result){
                $this->view->sidebarWards = $sidebarWards->data->list;
            }
        }
        // compare listing
        $this->view->compares = array();
        $this->view->compareIds = array();
        $listId= array();
        if(!empty($_COOKIE["mycompare"])){
            $myCompare = json_decode($_COOKIE["mycompare"]);
            $listId = array();
            if(!empty($myCompare)) {
                for ($i=0; $i < count($myCompare); $i++){
                    $listId[$i] = $myCompare[$i]->listingId;
                }
                $this->view->compares = $myCompare;
                $this->view->compareIds = $listId;
            }
        }
        // end compare
        // banner from cms
        $bannerCms = Listing::GetBannerFromCms(116);
        $this->view->bannerCms = $bannerCms->data;
    }
    // 2. /listingType/propertyType/city/slug  --> /mua/nha/hcm/quan-1-phuong-ben-thanh-duong-abc
    public function searchListingCitySlugAction($listingType, $propertyType, $city, $slug, $page = 1, $ajax = false)
    {
        if((int)$page <= 0){
            return $this->page_404();
        }
        $this->setPageCss('search.css');
        $this->view->isSearch = true;
        $this->view->currentPage = $page;
        // phần chung mobile + pc
        if($this->view->isSearch){
            if($listingType == 'mua'){
                $listingTypeId = 1;
            } else {
                $listingTypeId = 2;
            }
            $this->view->baseUrl = "/".$listingType."/".$slug;
            $this->view->propertyTypeName = str_replace('Chung cư/căn hộ','Chung cư / căn hộ',$this->view->pageInfo->propertyTypeName) ?? null;
            if(isset($this->view->pageInfo->listingTypeId) && $listingTypeId != $this->view->pageInfo->listingTypeId){
                if($listingTypeId == 1){
                    $listingTypeRedirect = "mua";
                } else {
                    $listingTypeRedirect = "thue";
                }
                $correctUrl = "/".$listingTypeRedirect."/".$slug;
                return $this->response->redirect($correctUrl, true, 301);
            }
            // Lấy thông tin sắp xếp
            $sortText = $this->request->get("sapxep");
			$this->view->orderType = null;
            if(!empty($sortText)) {
                preg_match_all("/[\d]/", $sortText, $matches);
                $sortText = join("", $matches[0]);
                if(!empty($sortText)) {
                    if(!empty($sortText) && intval($sortText) > 0 && intval($sortText) < 9) {
                        $this->view->orderType = intval($sortText);
                    }
                }
            }
            // redirect to 404 page if search page don't have page infos SEO.
            if(!isset($this->view->pageInfo->listingTypeId)) {
                return $this->page_404();
            }
            // Lấy thông tin listing tại trang tương ứng
            $options = $this->getDefaultSearchOptions();

			$options->wardIds = $this->view->pageInfo->wardIds;
            if($this->view->pageInfo->onlyDistrict) {
                $options->wardIds = null;
            }

            if($this->view->pageInfo->onlyCity) {
                $options->districtIds = null;
                $options->wardIds = null;
            }

            if(!empty($this->view->pageInfo->directionId)) {
                $options->directionList = $this->view->pageInfo->directionId;
            }

            if(!empty($this->view->pageInfo->minPrice))
                $options->minPrice = $this->view->pageInfo->minPrice;

            if(!empty($this->view->pageInfo->maxPrice))
                $options->maxPrice = $this->view->pageInfo->maxPrice;
            
            if(!empty($this->view->pageInfo->minUnitPrice)){
                $options->minUnitPrice = $this->view->pageInfo->minUnitPrice;
            }
            if(!empty($this->view->pageInfo->maxUnitPrice)){
                $options->maxUnitPrice = $this->view->pageInfo->maxUnitPrice;
            }
            if(!empty($this->view->pageInfo->minSize))
                $options->minSize = $this->view->pageInfo->minSize;

            if(!empty($this->view->pageInfo->maxSize))
                $options->maxSize = $this->view->pageInfo->maxSize;

            if(!empty($this->view->pageInfo->numberFloors)){
                $options->minNumberFloor = $this->view->pageInfo->numberFloors;
                $options->maxNumberFloor = $this->view->pageInfo->numberFloors;
            }

            if(!empty($this->view->pageInfo->bedRooms)) {
                $options->minBedroom = $this->view->pageInfo->bedRooms;
                $options->maxBedroom = $this->view->pageInfo->bedRooms;
            }

            if(!empty($this->view->pageInfo->bathRooms)) {
                $options->minBathroom = $this->view->pageInfo->bathRooms;
                $options->maxBathroom = $this->view->pageInfo->bathRooms;
            }

            if(!empty($this->view->pageInfo->minYearBuilt))
                $options->minYearBuilt = $this->view->pageInfo->minYearBuilt;

            if(!empty($this->view->pageInfo->maxYearBuilt))
                $options->maxYearBuilt = $this->view->pageInfo->maxYearBuilt;
            
            if(!empty($this->view->pageInfo->streetIds))
                $options->streetIds = $this->view->pageInfo->streetIds;
            
            if(!empty($this->view->pageInfo->streetId))
                $options->streetId = $this->view->pageInfo->streetId;
            
            // Xử lý GET parametter
            $priceText = $this->request->get("gia");
            $unitPriceText = $this->request->get("dongia");
            $sizeText = $this->request->get("dientich");
            $directionText = $this->request->get("huong");
            $bathText = $this->request->get("phongtam");
            $bedText = $this->request->get("phongngu");
            $floorText = $this->request->get("tang");
            $status_listing = $this->request->get("statusListing");
            $isRoadFront = $this->request->get("isRoadFront");
            $isAlley = $this->request->get("isAlley");
            $alley = $this->request->get("alley");
            $keyword = $this->request->get("keyword");
            $loai = $this->request->get("loai");
            $district = $this->request->get("quan");
            $ward = $this->request->get("phuong");
            $virtualtouring = $this->request->get("virtualtouring");
            $advance = $this->request->get("advance");
            
            $this->view->advance = $advance;
            // check if select multi quận
            if($district){
                $options->districtIds = $district;
            } else {
                if($this->view->pageInfo->districtIds){
                    $options->districtIds = $this->view->pageInfo->districtIds;
                }
            }
            // check if select multi phường
            if($ward){
                $options->wardIds = $ward;
            }

            if($this->view->pageInfo->listingTypeId){
				$options->listingTypeList = $this->view->pageInfo->listingTypeId;
            } else {
				$options->listingTypeList = '1,2';
            }
            
            // check if select multi propertyType
            if($loai){
                $options->propertyList = $loai;
            } else {
                if($this->view->pageInfo->propertyTypeIds){
                    $options->propertyList = $this->view->pageInfo->propertyTypeIds;
                } else {
                    $options->propertyList = '1,2,11,13,8,14';
                }
            }
            
            if($district && $ward){
                // 0: multi quận, multi phường
                $this->renderSearchBar($listingTypeId, $district, $ward);
            } else if($district && !$ward){
                // 1. multi quận, not phường
                $this->renderSearchBar($listingTypeId, $district, $this->view->pageInfo->wardId);
            } else if($ward && !$district){
                // 2. multi phường, not multi quận
                $this->renderSearchBar($listingTypeId, $this->view->pageInfo->districtId, $ward);
            } else {
                $this->renderSearchBar($listingTypeId, $this->view->pageInfo->districtId, $this->view->pageInfo->wardId);
            }
            
            if($floorText === "0" || !empty($floorText)) {
                preg_match_all("/[\d]/", $floorText, $matches);
                $floorText = join("", $matches[0]);

                if($floorText === "0" || !empty($floorText)) {

                    if(($floorText === "0" || !empty($floorText)) && intval($floorText) >-1) {
                        $options->minNumberFloor = $floorText;
                        $options->maxNumberFloor = $floorText;
                    }
                }
            }

            if(!empty($bedText)) {
                preg_match_all("/[\d]/", $bedText, $matches);
                $bedText = join("", $matches[0]);
                if(!empty($bedText)) {
                    if($bedText == 5){
                        $options->minBedroom = $bedText;
                        $options->maxBedroom = 99;
                    } else {
                        $options->maxBedroom = $options->minBedroom = $bedText;
                    }
                }
            }

            if(!empty($bathText)) {
                preg_match_all("/[\d]/", $bathText, $matches);
                $bathText = join("", $matches[0]);
                if(!empty($bathText)) {
                    if($bathText == 5){
                        $options->minBathroom = $bathText;
                        $options->maxBathroom = 99;
                    } else {
                        $options->maxBathroom = $options->minBathroom = $bathText;
                    }
                }
            }

            if(!empty($directionText)) {
                preg_match_all("/[\d]/", $directionText, $matches);
                $directionText = join(",", $matches[0]);
                if(!empty($directionText) && intval($directionText) < 9 && intval($directionText) > 0) {
                    $options->directionList = $directionText;
                }
            }

            $textPriceShow = 'Khoảng giá';
            if(!empty($priceText)) {
                $base = NUMBER_THOUSAND; // Mặc định là 1 ngàn
                if(App::contain($priceText, "ty")) {
                    $base = NUMBER_BILLION; // Chuyển sang mặc định là 1 tỷ
                    $textPriceShow = str_replace('ty', ' tỷ', $priceText);
                } else if(App::contain($priceText, "trieu")) {
                    $base = NUMBER_MILLION; // Chuyển sang mặc định là 1 triệu
                    $textPriceShow = str_replace('trieu', ' triệu', $priceText);
                }

                if(!App::contain($priceText, "-")) {
                    $priceText .= "-".(MAX_PRICE / $base);
                }
                // Chỉnh lại cho đúng định dạng
                preg_match_all("/[\d-]/", $priceText, $matches);
                $priceText = join("", $matches[0]);
                if(!empty($priceText)) {
                    // Lấy ra từ đến theo %d - %d định dạng
                    $priceArray = explode("-", $priceText);
                    $from = $priceArray[0] * $base;
                    $to = $priceArray[1] * $base;
                    
                    if($from > $to) {
                        App::swap($from, $to);
                    }

                    $options->minPrice = floatval($from);
                    $options->maxPrice = floatval($to);
                }
            }
            $this->view->textPriceShow = str_replace('-', ' ~ ', $textPriceShow);

            $textUnitPriceShow = 'Đơn giá';
            if(!empty($unitPriceText)) {
                $base = NUMBER_THOUSAND; // Mặc định là 1 ngàn
                $base = NUMBER_MILLION; // Chuyển sang mặc định là 1 triệu
                $textUnitPriceShow = str_replace('trieu', ' triệu', $unitPriceText);

                if(!App::contain($unitPriceText, "-")) {
                    $unitPriceText .= "-".(MAX_UNIT_PRICE / $base);
                }
                // Chỉnh lại cho đúng định dạng
                preg_match_all("/[\d-]/", $unitPriceText, $matches);
                $unitPriceText = join("", $matches[0]);
                if(!empty($unitPriceText)) {
                    // Lấy ra từ đến theo %d - %d định dạng
                    $priceArray = explode("-", $unitPriceText);
                    $from = $priceArray[0] * $base;
                    $to = $priceArray[1] * $base;
                    
                    if($from > $to) {
                        App::swap($from, $to);
                    }

                    $options->minUnitPrice = floatval($from);
                    $options->maxUnitPrice = floatval($to);
                }
            }
            $this->view->textUnitPriceShow = str_replace('-', ' ~ ', $textUnitPriceShow);
            
            $textSizeShow = 'Diện tích';
            if(!empty($sizeText)) {
                $textSizeShow = $sizeText;
                if(!App::contain($sizeText, "-")) {
                    $sizeText .= "-".(MAX_SIZE);
                }
                // Chỉnh lại cho đúng định dạng
                preg_match_all("/[\d-]/", $sizeText, $matches);
                $sizeText = join("", $matches[0]);
                if(!empty($sizeText)) {
                    // Lấy ra từ đến theo %d - %d định dạng
                    $sizeArray = explode("-", $sizeText);
                    $from = $sizeArray[0];
                    $to = $sizeArray[1];

                    if($from > $to) {
                        App::swap($from, $to);
                    }

                    $options->minSize = floatval($from);
                    $options->maxSize = floatval($to);
                }
            }
            $this->view->textSizeShow = str_replace('-', ' ~ ', $textSizeShow). ($textSizeShow == 'Diện tích' ? '' : ' m<sup>2</sup>');

            if(!empty($status_listing)) {
				$options->statusListing = $status_listing;
			} else {
				$options->statusListing = null;
			}
            
            if(!empty($isRoadFront)) {
				$options->position = 1;
			}

            if(!empty($isAlley)) {
				$options->position = 2;
			}

            if(!empty($isAlley)) {
                if(!empty($alley) && $alley!= 0){
                    $options->minAlley = null;
                    $options->maxAlley = intval($alley);
                } else {
                    $options->minAlley = null;
                    $options->maxAlley = null;
                }
            }

            if (!empty($keyword)) {
                $options->keyword = $keyword;
			}
            if (!empty($virtualtouring)) {
                $options->virtualtouring = $virtualtouring;
			}
            
			$limit = 12;
            if(IS_MOBILE){
                $page = isset($_COOKIE['pageIndex']) ? intval($_COOKIE['pageIndex']) : $page;
            }
//            $action = $this->request->get("action");
//            if($action == 1){
//                if(IS_IPAD){
//                    $options->device = 'tablet';
//                } elseif (IS_MOBILE) {
//                    $options->device = 'mobile';
//                } else {
//                    $options->device = 'desktop';
//                }
//            }
			$dataPost = new stdClass();
            $dataPost->filter = $options;

            $dataPost->additional = new stdClass();
            
            $dataPost->additional->paging = new stdClass();
            $dataPost->additional->paging->limit = $limit;
            $dataPost->additional->paging->page = $page;

            $dataPost->additional->ordering = new stdClass();
            $dataPost->additional->ordering->name = null;
            $dataPost->additional->ordering->operator = null;
            $dataPost->additional->ordering->orderType = $this->view->orderType;

            $this->view->dataPost = $dataPost;
			$result =  Listing::SearchListing($dataPost)->data;
//            if($action == 1){
//                $tracking = Listing::TrackingSearchListing($dataPost);
//            }
            $this->view->listings = $result->list;
            $this->view->totalPages = $result->totalPages;
            $this->view->total = $result->totalItems;
            $this->view->options = $options;
            if(IS_MOBILE){
                if ($result->totalPages == 0) {
                    $this->view->listingsSuggest = array_chunk($result->list, 4);
                }
            }
            // thanh breadscrumb search on only mobile
            $searchOptions = new stdClass();
            $searchOptions->listingTypeId = $listingTypeId;
            $searchOptions->propertyTypeIds = $options->propertyList;
            $searchOptions->cityIds = 1;
            $searchOptions->districtIds = $options->districtIds;
            $searchOptions->wardIds = $options->wardIds;
            $searchOptions->streetIds = $options->streetId;
            $searchOptions->directionIds = $directionText;
            $searchOptions->statusListingIds = $options->statusListing;
            $searchOptions->statusProjectProgressIds = $options->statusIds;

            $responeSearchBarKeys = Listing::GetKeySearchBar($searchOptions)->data;
            $responeSearchBarKeys->bathRoom = $options->minBathroom > 0 ? $options->minBathroom : null;
            $responeSearchBarKeys->bedRoom = $options->minBedroom > 0 ? $options->minBedroom : null;
            $responeSearchBarKeys->floor = $options->minNumberFloor > 0 ? $options->minNumberFloor : null;
            $responeSearchBarKeys->isRoadFront = $options->position; // 1.mặt tiền ; 2.Hẻm
            $responeSearchBarKeys->virtual = $options->virtualtouring;
            $responeSearchBarKeys->price = $this->view->textPriceShow != 'Khoảng giá' ? $this->view->textPriceShow : null;
            $responeSearchBarKeys->size = $this->view->textSizeShow != 'Diện tích' ? $this->view->textSizeShow : null;
            $responeSearchBarKeys->unitPrice = $this->view->textUnitPriceShow != 'Đơn giá' ? $this->view->textUnitPriceShow : null;
            $this->view->responeSearchBarKeys = $responeSearchBarKeys;

            if($this->cookies->has("options")){
                $this->destroyCookie('options');
                $this->saveCookie('options', json_encode($options));
            }else{
                $this->saveCookie('options', json_encode($options));
            }
            $this->view->listingTypeId = $listingTypeId;
            $this->view->listingTypeIdSearch = $listingTypeId;
            $this->view->propertyTypeIdSearchKeyword = 100;
		}
		// Popular projects
        $this->view->popularProjects = $this->getPopularProjects(null, null, 6);
		
		$this->view->slugViewMoreUrl = '';
		if ($this->view->pageInfo->districtName) {
			foreach ($this->view->locations as $location) {
				if ($location->id == intval($this->view->pageInfo->districtIds)) {
					if ($listingTypeId == 1) {
						$this->view->slugViewMoreUrl = '/' . $location->buySlug;
					} else {
						$this->view->slugViewMoreUrl = '/' . $location->rentSlug;
					}
					break;
				}
			}
        }

       // Tạo Breadcrum
       $breadcrumbs = array();
       $option_1 = [
			'propertyTypeId' => $this->view->pageInfo->propertyTypeId,
			'cityId' => $this->view->pageInfo->cityId,
			'districtId' => 0,
		];
        if ($this->view->pageInfo->propertyTypeId == 8 || $this->view->pageInfo->propertyTypeId == 1) {
            $breadcrumbs[] = array(
                'text' => 'Chung cư/Căn hộ',
                'href' => App::renderSearchLink($listingTypeId, $option_1, $this->view->currentPage)
            );
        } else if ($this->view->pageInfo->propertyTypeId == 13) {
            $breadcrumbs[] = array(
                'text' => 'Đất nền',
                'href' => App::renderSearchLink($listingTypeId, $option_1, $this->view->currentPage)
            );
        } else if ($this->view->pageInfo->propertyTypeId == 14) {
            $breadcrumbs[] = array(
                'text' => 'Đất nền dự án',
                'href' => App::renderSearchLink($listingTypeId, $option_1, $this->view->currentPage)
            );
        } else if ($this->view->pageInfo->propertyTypeId == 11 || $this->view->pageInfo->propertyTypeId == 2) {
            $breadcrumbs[] = array(
                'text' => 'Nhà riêng',
                'href' => App::renderSearchLink($listingTypeId, $option_1, $this->view->currentPage)
            );
        } else {
            if($listingTypeId == 1){
                $href = '/mua/bat-dong-san/hcm';
            } else {
                $href = '/thue/bat-dong-san/hcm';
            }
			$breadcrumbs[] = array(
                'text' => 'BĐS',
                'href' => $href
            );
		}
        
        if($this->view->pageInfo->propertyTypeId == null){
            if($listingTypeId == 1){
                $url_1 = '/mua/bat-dong-san/hcm';
            } else {
                $url_1 = '/thue/bat-dong-san/hcm';
            }
        } else {
            $url_1 = App::renderSearchLink($listingTypeId, $option_1, $this->view->currentPage);
        }
		
		$breadcrumbs[] = array(
			'text' => 'HCM',
			'href' => $url_1
		);

		if ($this->view->pageInfo->districtId) {
			$url_2 = $url_1 . '/' . App::str2url($this->view->pageInfo->districtName);
			$breadcrumbs[] = array(
				'text' => $this->view->pageInfo->districtShortName,
				'href' => $url_2
			);
		}

		if ($this->view->pageInfo->wardId) {
			$url_3 = $url_2 . '-' . App::str2url($this->view->pageInfo->wardName);
			$breadcrumbs[] = array(
				'text' => $this->view->pageInfo->wardShortName,
				'href' => $url_3
			);
		}

		if ($this->view->pageInfo->streetId) {
			if ($this->view->pageInfo->wardId) {
				$url_4 = $url_3 . '-' . App::str2url($this->view->pageInfo->streetName);
			} else {
				$url_4 = $url_2 . '-' . App::str2url($this->view->pageInfo->streetName);
			}
			
			$breadcrumbs[] = array(
				'text' => $this->view->pageInfo->streetName,
				'href' => $url_4
			);
		}
		
		$this->view->breadcrumbs = $breadcrumbs;
        
        // meta title
        $title = '';
        if($this->view->pageInfo->title == null){
            if($listingTypeId == 1){
                $title.= 'Mua bán '.$this->view->pageInfo->propertyTypeName;
            } else {
                $title.= 'Cho thuê '.$this->view->pageInfo->propertyTypeName;
            }
            if($this->view->pageInfo->streetIds){
                $title.= ' tại '.$this->view->pageInfo->streetName.', ';
            }else{
                $title.= ' tại ';
            }
            if($this->view->pageInfo->wardId){
                $title.= $this->view->pageInfo->wardName;
                if($this->view->pageInfo->districtId){
                    $title.= ', '.$this->view->pageInfo->districtName;
                    $title.= ', '.$this->view->pageInfo->cityName;
                } else {
                    $title.= $this->view->pageInfo->cityName;
                }
            }else{
                if($this->view->pageInfo->districtId){
                    $title.= $this->view->pageInfo->districtName;
                    $title.= ', '.$this->view->pageInfo->cityName;
                } else {
                    $title.= $this->view->pageInfo->cityName;
                }
            }
            $this->view->pageInfo->title = $title;
        }
        // create meta description by rule.
        $description = '';
        if($this->view->pageInfo->description == null){
            $description.= 'Có '.$this->view->total .' bất động sản ';
            if($listingTypeId == 1){
                $description.= 'mua bán '.$this->view->pageInfo->propertyTypeName;
            } else if($listingTypeId == 2){
                $description.= 'cho thuê '.$this->view->pageInfo->propertyTypeName;
            }
            if($this->view->pageInfo->streetIds){
                $description.= ' tại '.$this->view->pageInfo->streetName.', ';
            }else{
                $description.= ' tại ';
            }
            if($this->view->pageInfo->wardId){
                $description.= $this->view->pageInfo->wardName;
                if($this->view->pageInfo->districtId){
                    $description.= ', '.$this->view->pageInfo->districtName;
                    $description.= ', '.$this->view->pageInfo->cityName;
                } else {
                    $description.= $this->view->pageInfo->cityName;
                }
            }else{
                if($this->view->pageInfo->districtId){
                    $description.= $this->view->pageInfo->districtName;
                    $description.= ', '.$this->view->pageInfo->cityName;
                } else {
                    $description.= $this->view->pageInfo->cityName;
                }
            }
            $description.= '. vietnamgroove - Cổng thông tin, giao dịch nhà đất uy tín, sở hữu nguồn bất động sản chất lượng, đa dạng với thông tin minh bạch, được thẩm định đầy đủ rõ ràng và có thể giao dịch ngay';
            $this->view->pageInfo->description = $description;
        }
        //
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/search-listing-city-slug-min.js?v=".VERSION);
        } else {
            // Desktop
            $this->assets->addJs("/assets/js/app/search-listing-city-slug-min.js?v=".VERSION);
        }
        // sideBar widget
        $dataPostSidebar = new stdClass();
        $dataPostSidebar->propertyTypeIds = $loai ? $loai : $this->view->pageInfo->propertyTypeIds;
        $dataPostSidebar->districtIds = $district ? $district : $this->view->pageInfo->districtIds;

        if($ward || $this->view->pageInfo->wardId){
            $dataPostSidebar->wardIds = $ward ? $ward : (string)$this->view->pageInfo->wardId;
        }

        $sidebarWards = Listing::GetWardsSidebar(1, 8, $dataPostSidebar);
        $this->view->sidebarWards = $sidebarWards->data->list;

        if ($this->view->pageInfo->streetIds) {
            // Lấy block phường và đường
            $sidebarStreets = Listing::GetStreetsSidebar(1, 8, $dataPostSidebar);
            $this->view->sidebarStreets = $sidebarStreets->data->list;
        } else {
            // Lấy block quận và phường

            $sidebarDistricts = Listing::GetDistrictsSidebar(1, 8, $dataPostSidebar);
            $this->view->sidebarDistricts = $sidebarDistricts->data->list;
        }
        // compare listing
        $this->view->compares = array();
        $this->view->compareIds = array();
        $listId= array();
        if(!empty($_COOKIE["mycompare"])){
            $myCompare = json_decode($_COOKIE["mycompare"]);
            $listId = array();
            if(!empty($myCompare)) {
                for ($i=0; $i < count($myCompare); $i++){
                    $listId[$i] = $myCompare[$i]->listingId;
                }
                $this->view->compares = $myCompare;
                $this->view->compareIds = $listId;
            }
        }
        // end compare
        // banner from cms
        $bannerCms = Listing::GetBannerFromCms(116);
        $this->view->bannerCms = $bannerCms->data;
    }
    // 3. /du-an/city   --> /du-an/hcm
    public function searchProjectCityAction($listingType, $city, $page = 1, $ajax = false)
    {
        if((int)$page <= 0){
            return $this->page_404();
        }
        $this->setPageCss('search.css');
        $this->view->isSearch = true;
        $this->view->currentPage = $page;
        // phần chung mobile + pc
        if($this->view->isSearch){
            $listingTypeId = 99;
            $this->view->baseUrl = "/du-an/hcm";
            $this->view->propertyTypeName = $this->view->pageInfo->propertyTypeName ?? null;
            
            // Lấy thông tin sắp xếp
            $sortText = $this->request->get("sapxep");
            $this->view->orderType = null;
            if(!empty($sortText)) {
                preg_match_all("/[\d]/", $sortText, $matches);
                $sortText = join("", $matches[0]);
                if(!empty($sortText)) {
                    if(!empty($sortText) && intval($sortText) > 0 && intval($sortText) < 9) {
                        $this->view->orderType = intval($sortText);
                    }
                }
            }
            // redirect to 404 page if search page don't have page infos SEO.
            if(empty($this->view->pageInfo)) {
                return $this->page_404();
            }
            // Lấy thông tin listing tại trang tương ứng
            $options = $this->getDefaultSearchOptions();

            if($this->view->pageInfo->onlyCity ?? null) {
                $options->districtIds = null;
                $options->wardIds = null;
            }

            if(!empty($this->view->pageInfo->minPrice))
                $options->minPrice = $this->view->pageInfo->minPrice;

            if(!empty($this->view->pageInfo->maxPrice))
                $options->maxPrice = $this->view->pageInfo->maxPrice;
            
            // Xử lý GET parametter
            $priceText = $this->request->get("gia");
            $yearBuild = $this->request->get("year");
            $keyword = $this->request->get("keyword");
            $district = $this->request->get("quan");
            $typePrice = $this->request->get("loaigia");
            $virtualtouring = $this->request->get("virtualtouring");
            $progressProject = $this->request->get("tiendo");
            $advance = $this->request->get("advance");
            
            $this->view->advance = $advance;
            if ($this->view->pageInfo->districtIds ?? null) {
                $options->districtIds = $this->view->pageInfo->districtIds;
            } else {
                if(!empty($district)){
                    $options->districtIds = $district;
                    $this->view->propertyTypeName = 'Dự án';
                }
            }

            if ($this->view->pageInfo->listingTypeId ?? null) {
				$options->listingTypeList = '1,2';

                if($typePrice == 1){
                    $options->typePrice = '1';
                } else if($typePrice == 2){
                    $options->typePrice = '2';
                } else {
                    $options->typePrice = '2';
                }
            } else {
                if($typePrice == 1){
                    // chọn Giá mua
                    $options->listingTypeList = '1';
                    $options->typePrice = '1';
                } else if($typePrice == 2){
                    // chọn Giá thuê
                    $options->listingTypeList = '2';
                    $options->typePrice = '2';
                } else {
                    $options->listingTypeList = '1,2';
                    $options->typePrice = '2';
                }
            }
            
            if ($this->view->pageInfo->propertyTypeIds ?? null) {
                $options->propertyList = $this->view->pageInfo->propertyTypeIds;
            } else {
                if($typePrice == 1){
                    // chọn Giá mua
                    $options->propertyList = '11,13,8,14';
                } else if($typePrice == 2){
                    // chọn Giá thuê
                    $options->propertyList = '1,2';
                } else {
                    $options->propertyList = '1,2,11,13,8,14';
                }
			}
			
            if(!empty($progressProject)){
                $options->statusIds = $progressProject;
            } else{
                $options->statusIds = null;
            }
            
            if($district){
                // 1. multi quận, not phường
                $this->renderSearchBar($listingTypeId, $district, $this->view->pageInfo->wardId);
            } else {
                $this->renderSearchBar($listingTypeId, $this->view->pageInfo->districtId ?? null, $this->view->pageInfo->wardId ?? null);
            }

            $textPriceShow = 'Khoảng giá';
            if(!empty($priceText)) {
                $base = NUMBER_THOUSAND; // Mặc định là 1 ngàn
                if(App::contain($priceText, "ty")) {
                    $base = NUMBER_BILLION; // Chuyển sang mặc định là 1 tỷ
                    $textPriceShow = str_replace('ty', ' tỷ', $priceText);
                } else if(App::contain($priceText, "trieu")) {
                    $base = NUMBER_MILLION; // Chuyển sang mặc định là 1 triệu
                    $textPriceShow = str_replace('trieu', ' triệu', $priceText);
                }

                if(!App::contain($priceText, "-")) {
                    $priceText .= "-".(MAX_PRICE / $base);
                }
                // Chỉnh lại cho đúng định dạng
                preg_match_all("/[\d-]/", $priceText, $matches);
                $priceText = join("", $matches[0]);
                if(!empty($priceText)) {
                    // Lấy ra từ đến theo %d - %d định dạng
                    $priceArray = explode("-", $priceText);
                    $from = $priceArray[0] * $base;
                    $to = $priceArray[1] * $base;
                    
                    if($from > $to) {
                        App::swap($from, $to);
                    }

                    $options->minPrice = floatval($from);
                    $options->maxPrice = floatval($to);
                }
            }
            $this->view->textPriceShow = str_replace('-', ' ~ ', $textPriceShow);
            
            $this->view->textSizeShow = 'Diện tích';
            
            if (!empty($keyword)){
                $options->keyword = $keyword;
            }
            if (!empty($virtualtouring)){
                $options->virtualtouring = $virtualtouring;
            }
            
            if(!empty($yearBuild)) {
                preg_match_all("/[\d]/", $yearBuild, $matches);
                $yearBuild = join("", $matches[0]);
                if(!empty($yearBuild)) {
                    $options->minYearBuilt = $yearBuild;
                    $options->maxYearBuilt = date("Y");
                }
            }
            $limit = IS_MOBILE ? 4 : 9;
			if(IS_MOBILE){
                $page = isset($_COOKIE['pageIndex']) ? intval($_COOKIE['pageIndex']) : $page;
            }
            // thanh breadscrumb search on only mobile
            $searchOptions = new stdClass();
            $searchOptions->listingTypeId = $listingTypeId;
            $searchOptions->cityIds = 1;
            $searchOptions->districtIds = $options->districtIds;
            $searchOptions->statusProjectProgressIds = $options->statusIds;

            $responeSearchBarKeys = Listing::GetKeySearchBar($searchOptions)->data;
            $responeSearchBarKeys->virtual = $options->virtualtouring;
            $responeSearchBarKeys->yearBuilt = $options->minYearBuilt;
            $responeSearchBarKeys->price = $this->view->textPriceShow != 'Khoảng giá' ? $this->view->textPriceShow : null;
            $this->view->responeSearchBarKeys = $responeSearchBarKeys;
//            $action = $this->request->get("action");
//            if($action == 1){
//                if(IS_IPAD){
//                    $options->device = 'tablet';
//                } elseif (IS_MOBILE) {
//                    $options->device = 'mobile';
//                } else {
//                    $options->device = 'desktop';
//                }
//            }
            $dataPost = new stdClass();
            $dataPost->filter = new stdClass();
            $dataPost->additional = new stdClass();
            $dataPost->additional->paging = new stdClass();
            $dataPost->additional->ordering = new stdClass();

            $dataPost->filter = $options;
            $dataPost->additional->paging->limit = $limit;
            $dataPost->additional->paging->page = $page;
            $dataPost->additional->ordering->name = null;
            $dataPost->additional->ordering->operator = null;
            $dataPost->additional->ordering->orderType = $this->view->orderType;
            
            $this->view->dataPost = $dataPost;
			// dự án
			$result =  Listing::GetHomeProjectListings($dataPost)->data;
//            if($action == 1){
//                $tracking = Listing::TrackingSearchListing($dataPost);
//            }
            $this->view->listings = $result->list;
            $this->view->totalPages = $result->totalPages;
            $this->view->total = $result->totalItems;
            $this->view->options = $options;
            if($this->cookies->has("options")){
                $this->destroyCookie('options');
                $this->saveCookie('options', json_encode($options));
            }else{
                $this->saveCookie('options', json_encode($options));
            }
            $this->view->listingTypeId = $listingTypeId;
            $this->view->listingTypeIdSearch = $listingTypeId;
            $this->view->propertyTypeIdSearchKeyword = 99;
		}
		
		$this->view->slugViewMoreUrl = '';

       // Tạo Breadcrum
        $breadcrumbs = array();
        $option_1 = [
            'propertyTypeId' => $this->view->pageInfo->propertyTypeId,
            'cityId' => $this->view->pageInfo->cityId,
            'districtId' => 0,
        ];
        $breadcrumbs[] = array(
            'text' => 'Dự án',
            'href' => App::renderSearchLink($listingTypeId, $option_1, $this->view->currentPage)
        );

        if ($this->view->pageInfo->onlyCity ?? null) {
            $url_1 = App::renderSearchLink($listingTypeId, $option_1, $this->view->currentPage);
            $breadcrumbs[] = array(
                'text' => 'HCM',
                'href' => $url_1
            );
        }

        $this->view->breadcrumbs = $breadcrumbs;
        
        // meta title
        $title = '';
        if (($this->view->pageInfo->title ?? null) == null) {
			$title.= 'Dự án ';

            if ($this->view->pageInfo->districtId ?? null) {
				$title.= $this->view->pageInfo->districtName;
				$title.= ', '.$this->view->pageInfo->cityName;
			} else {
				$title.= ($this->view->pageInfo->cityName ?? '');
			}

            $this->view->pageInfo->title = $title;
        }
        // create meta description by rule.
        $description = '';
        if (($this->view->pageInfo->description ?? null) == null) {
            $description.= 'Có '.$this->view->total . ' bất động sản ' . ($this->view->pageInfo->cityName ?? '');
            $description.= '. vietnamgroove - Cổng thông tin, giao dịch nhà đất uy tín, sở hữu nguồn bất động sản chất lượng, đa dạng với thông tin minh bạch, được thẩm định đầy đủ rõ ràng và có thể giao dịch ngay';
            $this->view->pageInfo->description = $description;
        }
        //
        $dataPostSidebar = new stdClass();
        $dataPostSidebar->propertyTypeIds = '99';
        $dataPostSidebar->districtIds = $district ? $district : null;

        $sidebarDistricts = Listing::GetDistrictsSidebar(1, 8, $dataPostSidebar);
        if($sidebarDistricts->result){
            $this->view->sidebarDistricts = $sidebarDistricts->data->list;
        }
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/search-project-city-min.js?v=".VERSION);
        } else {
            $this->assets->addJs("/assets/js/app/search-project-city-min.js?v=".VERSION);
        }
    }
    // 4. /du-an/city/slug   --> /du-an/hcm/quan-3
    public function searchProjectCityDistrictAction($listingType, $city, $slug, $page = 1, $ajax = false)
    {
        if((int)$page <= 0){
            return $this->page_404();
        }
        $this->setPageCss('search.css');
        $this->view->isSearch = true;
        $this->view->currentPage = $page;
        // phần chung mobile + pc
        if($this->view->isSearch){
            $listingTypeId = 99;
            $this->view->baseUrl = "/du-an/hcm/".$this->view->pageInfo->districtSlug;
            $this->view->propertyTypeName = $this->view->pageInfo->propertyTypeName;

            // Lấy thông tin sắp xếp
            $sortText = $this->request->get("sapxep");
			$this->view->orderType = null;
            if(!empty($sortText)) {
                preg_match_all("/[\d]/", $sortText, $matches);
                $sortText = join("", $matches[0]);
                if(!empty($sortText)) {
                    if(!empty($sortText) && intval($sortText) > 0 && intval($sortText) < 9) {
                        $this->view->orderType = intval($sortText);
                    }
                }
            }
            // redirect to 404 page if search page don't have page infos SEO.
            if(empty($this->view->pageInfo)) {
                return $this->page_404();
            }
            // Lấy thông tin listing tại trang tương ứng
            $options = $this->getDefaultSearchOptions();

            if($this->view->pageInfo->onlyCity) {
                $options->districtIds = null;
                $options->wardIds = null;
            }

            if(!empty($this->view->pageInfo->minPrice))
                $options->minPrice = $this->view->pageInfo->minPrice;

            if(!empty($this->view->pageInfo->maxPrice))
				$options->maxPrice = $this->view->pageInfo->maxPrice;
			
            if(!empty($this->view->pageInfo->minUnitPrice)){
                $options->minUnitPrice = $this->view->pageInfo->minUnitPrice;
            }
            if(!empty($this->view->pageInfo->maxUnitPrice)){
                $options->maxUnitPrice = $this->view->pageInfo->maxUnitPrice;
            }
            // Xử lý GET parametter
            $priceText = $this->request->get("gia");
            $yearBuild = $this->request->get("year");
            $keyword = $this->request->get("keyword");
            $virtualtouring = $this->request->get("virtualtouring");
			$typePrice = $this->request->get("loaigia");
            $progressProject = $this->request->get("tiendo");
            $advance = $this->request->get("advance");
            
            $this->view->advance = $advance;
			// check if select multi quận
            
            if($this->view->pageInfo->districtIds){
                $options->districtIds = $this->view->pageInfo->districtIds;
            }

            if($this->view->pageInfo->listingTypeId){
				$options->listingTypeList = '1,2';

                if($typePrice == 1){
                    $options->typePrice = '1';
                } else if($typePrice == 2){
                    $options->typePrice = '2';
                } else {
                    $options->typePrice = '2';
                }
            } else {
                if($typePrice == 1){
                    // chọn Giá mua
                    $options->listingTypeList = '1';
                    $options->typePrice = '1';
                } else if($typePrice == 2){
                    // chọn Giá thuê
                    $options->listingTypeList = '2';
                    $options->typePrice = '2';
                } else {
                    $options->listingTypeList = '1,2';
                    $options->typePrice = '2';
                }
            }
            
            if($this->view->pageInfo->propertyTypeIds){
                $options->propertyList = $this->view->pageInfo->propertyTypeIds;
            } else {
                if($typePrice == 1){
                    // chọn Giá mua
                    $options->propertyList = '11,13,8,14';
                } else if($typePrice == 2){
                    // chọn Giá thuê
                    $options->propertyList = '1,2';
                } else {
                    $options->propertyList = '1,2,11,13,8,14';
                }
			}
            
            if(!empty($progressProject)){
                $options->statusIds = $progressProject;
            } else{
                $options->statusIds = null;
            }
			
			// 1. multi quận, not phường
			$this->renderSearchBar($listingTypeId, $this->view->pageInfo->districtIds, $this->view->pageInfo->wardId);

            $textPriceShow = 'Khoảng giá';
            if(!empty($priceText)) {
                $base = NUMBER_THOUSAND; // Mặc định là 1 ngàn
                if(App::contain($priceText, "ty")) {
                    $base = NUMBER_BILLION; // Chuyển sang mặc định là 1 tỷ
                    $textPriceShow = str_replace('ty', ' tỷ', $priceText);
                } else if(App::contain($priceText, "trieu")) {
                    $base = NUMBER_MILLION; // Chuyển sang mặc định là 1 triệu
                    $textPriceShow = str_replace('trieu', ' triệu', $priceText);
                }

                if(!App::contain($priceText, "-")) {
                    $priceText .= "-".(MAX_PRICE / $base);
                }
                // Chỉnh lại cho đúng định dạng
                preg_match_all("/[\d-]/", $priceText, $matches);
                $priceText = join("", $matches[0]);
                if(!empty($priceText)) {
                    // Lấy ra từ đến theo %d - %d định dạng
                    $priceArray = explode("-", $priceText);
                    $from = $priceArray[0] * $base;
                    $to = $priceArray[1] * $base;
                    
                    if($from > $to) {
                        App::swap($from, $to);
                    }

                    $options->minPrice = floatval($from);
                    $options->maxPrice = floatval($to);
                }
            }
            $this->view->textPriceShow = str_replace('-', ' ~ ', $textPriceShow);
            
            $this->view->textSizeShow = 'Diện tích';
            
            if (!empty($keyword)){
                $options->keyword = $keyword;
            }
            if (!empty($virtualtouring)){
                $options->virtualtouring = $virtualtouring;
            }
            
            if(!empty($yearBuild)) {
                preg_match_all("/[\d]/", $yearBuild, $matches);
                $yearBuild = join("", $matches[0]);
                if(!empty($yearBuild)) {
                    $options->minYearBuilt = $yearBuild;
                    $options->maxYearBuilt = date("Y");
                }
            }
            $limit = IS_MOBILE ? 4 : 9;
			if(IS_MOBILE){
                $page = isset($_COOKIE['pageIndex']) ? intval($_COOKIE['pageIndex']) : $page;
            }
            // thanh breadscrumb search on only mobile
            $searchOptions = new stdClass();
            $searchOptions->listingTypeId = $listingTypeId;
            $searchOptions->cityIds = 1;
            $searchOptions->districtIds = $options->districtIds;
            $searchOptions->statusProjectProgressIds = $options->statusIds;

            $responeSearchBarKeys = Listing::GetKeySearchBar($searchOptions)->data;
            $responeSearchBarKeys->virtual = $options->virtualtouring;
            $responeSearchBarKeys->yearBuilt = $options->minYearBuilt;
            $responeSearchBarKeys->price = $this->view->textPriceShow != 'Khoảng giá' ? $this->view->textPriceShow : null;
            $this->view->responeSearchBarKeys = $responeSearchBarKeys;
//            $action = $this->request->get("action");
//            if($action == 1){
//                if(IS_IPAD){
//                    $options->device = 'tablet';
//                } elseif (IS_MOBILE) {
//                    $options->device = 'mobile';
//                } else {
//                    $options->device = 'desktop';
//                }
//            }
            $dataPost = new stdClass();
            $dataPost->filter = new stdClass();
            $dataPost->additional = new stdClass();
            $dataPost->additional->paging = new stdClass();
            $dataPost->additional->ordering = new stdClass();

            $dataPost->filter = $options;
            $dataPost->additional->paging->limit = $limit;
            $dataPost->additional->paging->page = $page;
            $dataPost->additional->ordering->name = null;
            $dataPost->additional->ordering->operator = null;
            $dataPost->additional->ordering->orderType = $this->view->orderType;

            $this->view->dataPost = $dataPost;
            // Xử lý phần option
			$result =  Listing::GetHomeProjectListings($dataPost)->data;
//            if($action == 1){
//                $tracking = Listing::TrackingSearchListing($dataPost);
//            }
            $this->view->listings = $result->list;
            $this->view->totalPages = $result->totalPages;
            $this->view->total = $result->totalItems;
			$this->view->options = $options;
			
            if($this->cookies->has("options")){
                $this->destroyCookie('options');
                $this->saveCookie('options', json_encode($options));
            }else{
                $this->saveCookie('options', json_encode($options));
            }
            $this->view->listingTypeId = $listingTypeId;
            $this->view->listingTypeIdSearch = $listingTypeId;
            $this->view->propertyTypeIdSearchKeyword = 99;
		}
		
		$this->view->slugViewMoreUrl = '';
		if ($this->view->pageInfo->districtName) {
			foreach ($this->view->locations as $location) {
				if ($location->id == intval($this->view->pageInfo->districtIds)) {
					if ($typePrice == 1) {
						$this->view->slugViewMoreUrl = '/' . $location->buySlug;
					} else {
						$this->view->slugViewMoreUrl = '/' . $location->rentSlug;
					}
					break;
				}
			}
        }

       // Tạo Breadcrum
        $breadcrumbs = array();
        $option_1 = [
            'propertyTypeId' => $this->view->pageInfo->propertyTypeId,
            'cityId' => $this->view->pageInfo->cityId,
            'districtId' => 0,
        ];
        $breadcrumbs[] = array(
            'text' => 'Dự án',
            'href' => App::renderSearchLink($listingTypeId, $option_1, $this->view->currentPage)
        );
        
        $url_1 = App::renderSearchLink($listingTypeId, $option_1, $this->view->currentPage);
        $breadcrumbs[] = array(
            'text' => 'HCM',
            'href' => $url_1
        );

        if ($this->view->pageInfo->districtId) {
            $optiop_2 = [
                'propertyTypeId' => $this->view->pageInfo->propertyTypeId,
                'cityId' => $this->view->pageInfo->cityId,
                'districtId' => $this->view->pageInfo->districtId,
            ];
            $url_2 = App::renderSearchLink($listingTypeId, $optiop_2, $this->view->currentPage);
            $breadcrumbs[] = array(
                'text' => $this->view->pageInfo->districtShortName,
                'href' => $url_2
            );
        }
        
        $this->view->breadcrumbs = $breadcrumbs;
        
        // meta title
        $title = '';
        if($this->view->pageInfo->title == null){
			$title.= 'Dự án ';

            if($this->view->pageInfo->districtId){
				$title.= $this->view->pageInfo->districtName;
				$title.= ', '.$this->view->pageInfo->cityName;
			} else {
				$title.= $this->view->pageInfo->cityName;
			}

            $this->view->pageInfo->title = $title;
        }
        // create meta description by rule.
        $description = '';
        if($this->view->pageInfo->description == null){
            $description.= 'Có '.$this->view->total .' bất động sản ';

			if($this->view->pageInfo->districtId){
				$description.= $this->view->pageInfo->districtName;
				$description.= ', '.$this->view->pageInfo->cityName;
			} else {
				$description.= $this->view->pageInfo->cityName;
			}

            $description.= '. vietnamgroove - Cổng thông tin, giao dịch nhà đất uy tín, sở hữu nguồn bất động sản chất lượng, đa dạng với thông tin minh bạch, được thẩm định đầy đủ rõ ràng và có thể giao dịch ngay';
            $this->view->pageInfo->description = $description;
        }
        //
        $dataPostSidebar = new stdClass();
        $dataPostSidebar->propertyTypeIds = '99';
        $dataPostSidebar->districtIds = $this->view->pageInfo->districtIds;

        $sidebarDistricts = Listing::GetDistrictsSidebar(1, 8, $dataPostSidebar);
        if($sidebarDistricts->result){
            $this->view->sidebarDistricts = $sidebarDistricts->data->list;
        }
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/search-project-city-district-min.js?v=".VERSION);
        } else {
            $this->assets->addJs("/assets/js/app/search-project-city-district-min.js?v=".VERSION);
        }
    }
    // action cũ
    public function searchAction($listingType, $slug, int $page = 1, $ajax = false)
    {
        // redirect
        $lines = file("redirect.txt", FILE_IGNORE_NEW_LINES);
        if($lines) {
            $items = array();
            foreach ($lines as $key => $line) {
                $structure = explode(" ", $line);
                if(count($structure) == 3) {
                    $froms = str_replace("start:","",$structure[1]);
                    $from = explode('?',$froms);
                    array_push($items, array(
                        "redirect" => $structure[0],
                        "from" => $from[0],
                        "to" => $structure[2]
                    ));
                }
            }
            $current_uri = explode('?',$_SERVER["REQUEST_URI"]);
            $currentUrl = $current_uri[0];
            foreach ($items as $key => $item) {
                if($currentUrl == $item["from"]) {
                    redirect301($item["to"]);
                }
            }
		}
		
		return $this->page_404();
    }
    // end search page
    private function getSamePrice($listingId)
    {
        $dataPostListing = new stdClass();
        $dataPostListing->filter = new stdClass();
        $dataPostListing->additional = new stdClass();
        $dataPostListing->additional->paging = new stdClass();
        $dataPostListing->additional->ordering = new stdClass();

        $dataPostListing->filter->listingId = $listingId;
        $dataPostListing->filter->listingTypeList = $this->view->listing->listingTypeId;
        $dataPostListing->filter->propertyList = $this->view->listing->propertyTypeId;

        $dataPostListing->filter->statusListing = $this->view->listing->stampType;
        $dataPostListing->filter->cityIds = $this->view->listing->cityId;
        $dataPostListing->filter->districtIds = $this->view->listing->districtId;

        $dataPostListing->additional->paging->limit = 3;
        $dataPostListing->additional->paging->page = 1;

        $dataPostListing->additional->ordering->name = null;
        $dataPostListing->additional->ordering->operator = null;
        $dataPostListing->additional->ordering->orderType = 1;
        
        $respones = Listing::GetSamePriceListings($dataPostListing);

        $this->view->same_price_list = isset($respones->data) ? $respones->data->list : '';        
    }

    private function getSameproject($listingId)
    {
        $dataPostListing = new stdClass();
        $dataPostListing->filter = new stdClass();
        $dataPostListing->additional = new stdClass();
        $dataPostListing->additional->paging = new stdClass();
        $dataPostListing->additional->ordering = new stdClass();

        $dataPostListing->filter->listingId = $listingId;
        $dataPostListing->filter->listingTypeList = $this->view->listing->listingTypeId;
        $dataPostListing->filter->propertyList = $this->view->listing->propertyTypeId;
        $dataPostListing->filter->projectId = $this->view->listing->projectId;

        $dataPostListing->additional->paging->limit = 8;
        $dataPostListing->additional->paging->page = 1;

        $dataPostListing->additional->ordering->name = null;
        $dataPostListing->additional->ordering->operator = null;
        $dataPostListing->additional->ordering->orderType = 1;
        
        $respones = Listing::GetSameProjectListings($dataPostListing);
        
        $this->view->same_project_list = isset($respones->data) ? $respones->data->list : '';
    }

    private function getPopularProjects($lat, $long, $limit = 6) {
        // dự án nổi bật
        $dataPostListing = new stdClass();
        $dataPostListing->filter = new stdClass();
        $dataPostListing->additional = new stdClass();
        $dataPostListing->additional->paging = new stdClass();
        $dataPostListing->additional->ordering = new stdClass();
        
        $dataPostListing->additional->paging->limit = $limit;
        $dataPostListing->additional->paging->page = 1;
        $dataPostListing->additional->ordering->name = null;
        $dataPostListing->additional->ordering->operator = null;
        // Order type is 9, that mean we are fetching the latest project.
        // This parameter's value is new in backend side.
        $dataPostListing->additional->ordering->orderType = 9;

        $respone = Listing::GetHomeProjectListings($dataPostListing);
        if($respone->result){
            return $respone->data->list;
        }
        return null;
    }

    private function rentBuyForDetailProject($projectId, $listingTypeId, $limit = 12, $page = 1, $orderType = null)
    {
        $dataPost = new stdClass();
        $dataPost->projectId = $projectId;
        $dataPost->listingTypeId = $listingTypeId;
        $dataPost->page = $page;
        $dataPost->numberItem = $limit;
        $dataPost->orderType = $orderType;

        $respones = Listing::GetRentBuyListingsForDetailProjectPage($dataPost);

        if($respones->result){
            if ($listingTypeId == 1) {                
                $this->view->detail_buy = $respones->data->list;
                $this->view->totalBuy = $respones->data->totalItems;
                $this->view->totalPagesForSale = $respones->data->totalPages;
            }
            else {
                $this->view->detail_rent = $respones->data->list;
                $this->view->totalRent = $respones->data->totalItems;
                $this->view->totalPagesForRent = $respones->data->totalPages;
            }
        }
    }

    private function nearbyForDetailProject($projectId, $limit = 3)
    {
        $dataPostListing = new stdClass();
        $dataPostListing->filter = new stdClass();
        $dataPostListing->additional = new stdClass();
        $dataPostListing->additional->paging = new stdClass();
        $dataPostListing->additional->ordering = new stdClass();

        $dataPostListing->filter->projectId = $projectId;

        $dataPostListing->additional->paging->limit = $limit;
        $dataPostListing->additional->paging->page = 1;

        $dataPostListing->additional->ordering->name = null;
        $dataPostListing->additional->ordering->operator = null;
        $dataPostListing->additional->ordering->orderType = 5;

        $respones = Listing::GetNearbyListingsForDetailProject($dataPostListing);
        
        if($respones->result) {
            $this->view->near_detail_project = $respones->data->list;
        }
    }
    
    public function detailAction($listingType, $property, $city, $district, $listingId)
    {
        $this->setPageCss('listing-detail.css');
        $this->view->isDetail = true;
        $this->view->popup = $this->request->get("popup");
        if(!empty($this->view->popup)){
            $arrUrl = explode('?', $_SERVER['REQUEST_URI']);
            $this->view->pathName = $arrUrl[0]; // để sau khi login, isOwner, listingTypeId == 1 && popup thì trong js pushState url, bỏ param popup đi
            // bắn api post đã xem report
            $viewedEmail = Listing::PutViewedEmailSellerReport($listingId);
        }
        if(!empty($this->view->popup) && $this->view->user == false){
            // chưa login, và được redirect từ email với param Popup => lưu lại full link để chạy sau khi user signup và login
            $this->saveCookie('from_seller_mail', $_SERVER['REQUEST_URI'], time()+600);
            // Call api lấy infos owner để auto fill vào form Signup
            $infosUserAutoFill = Authen::GetInfosUserFromListingId($listingId);
            if($infosUserAutoFill->result){
                $this->view->infosOwnerFromSellerReport = $infosUserAutoFill->data;
            }
        }
        // phần chung mobile + pc
        if($this->view->isDetail){
            if(!is_numeric($listingId)) {
                return $this->page_404();
            }
            $this->view->showButtonSearch = true;
            $this->view->listingType = ($listingType == 'mua') ? 1 : 2;
            $this->view->listing = Listing::GetDataDetailListing($listingId)->data;
            
            $listing = $this->view->listing;
            if(!$listing->listingTypeId) {
                return $this->page_404();
            }
            
            // logic is checked in BE
            $listing->photos = array_merge($this->view->listing->photos, $this->view->listing->photoGcns);
            
            // reset photos and thumbnail set image default if photo is empty
            if (empty($listing->photos)) {
                $listing->photos[0] = (object)array(
                    "link" => "/assets/images/listing-no-image-detail.jpg",
                    "caption" => "vietnamgroove"
                );
            }
            
            $this->view->propertyTypeName = $listing->propertyTypeName;
            
            if($listing->statusId == 7){
                $listing->rented = 1;
            } else {
                $listing->rented = 0;
            }

            $correctUrl = App::renderListingLink($listing);
            $serverUrl = $_SERVER["REQUEST_URI"];

            if(App::contain($serverUrl, "?")) {
                $array_url = explode('?',$serverUrl);
                $serverUrl = $array_url[0];
            }
            if(App::contain($correctUrl, "#")) {
                $array_url = explode('#',$serverUrl);
                $serverUrl = $array_url[0];
            }
            if($serverUrl != $correctUrl) {
                return $this->response->redirect($correctUrl, true, 301);
            }
            if(!empty( $this->request->get("useDefaultPhoto"))){
                $listing->useDefaultPhoto = false;
            }
            
            $this->view->listing = $listing;
            $this->view->img360 = $listing->virtualTour360s && count($listing->virtualTour360s) ? $listing->virtualTour360s[0] : null;
            $this->view->suggestLoan = round(($this->view->listing->price * 70) / 100);
            $this->view->bankInfo = $this->getBanks();

            // Tạo Breadcrum
            $breadcrumbs=array();

            $text = 'nhà riêng';
            if ($listing->propertyTypeId == 8 || $listing->propertyTypeId == 1 ) {
                $text = 'chung cư';
            } else if ($listing->propertyTypeId == 9) {
                $text = 'biệt thự';
            } else if ($listing->propertyTypeId == 12) {
                $text = 'dự án mới';
            } else if ($listing->propertyTypeId == 13) { 
                $text = 'đất nền'; 
            } else if ($listing->propertyTypeId == 14) { 
                $text = 'đất nền dự án';
            } 
            $option_1 = [
                'propertyTypeId'=>$this->view->listing->propertyTypeId,
                'cityId'=>$this->view->listing->cityId,
                'districtId'=>0,
            ];
            
            if ($listing->listingTypeId == 1 ) {
                $breadcrumbs[] = array(
                    'text' => 'Bán ' . $text,
                    'href' => App::renderSearchLink($listing->listingTypeId,$option_1,$this->view->currentPage)
                );
            } else {
                $breadcrumbs[] = array(
                    'text' => 'Thuê ' . $text,
                    'href' => App::renderSearchLink($listing->listingTypeId,$option_1,$this->view->currentPage)
                );
            }

            $url_1 = App::renderSearchLink($listing->listingTypeId,$option_1,$this->view->currentPage);
            $breadcrumbs[]=array(
                'text'=> 'HCM',
                'href'=> $url_1
            );

            $url_2 = $url_1.'/'.App::str2url($listing->districtName);
            $this->view->linkDistrict = $url_2;
            $breadcrumbs[]=array(
                'text'=> $listing->districtShortName,
                'href'=> $url_2
            );
            
            $url_3 = $url_2.'-'.App::str2url($listing->wardName);
            $this->view->linkWard = $url_3;
            $breadcrumbs[]=array(
                'text'=> $listing->wardShortName,
                'href'=> $url_3
            );
            $url_4 = $url_3.'-'.App::str2url($listing->streetName);
            $breadcrumbs[]=array(
                'text'=> $listing->streetName,
                'href'=> $url_4
            );
            
            $this->view->breadcrumbs = $breadcrumbs;
            
            $this->view->listingTypeId = $listing->listingTypeId;
            $this->view->propertyTypeIdSearchKeyword = $listing->listingTypeId == 1 ? 100 : ($listing->listingTypeId == 2 ? 100 : 99);
            
            $pageInfo = array();
            $tags = $this->view->listing->metaTags;
            foreach ($tags as $key => $tag) {
                if(!empty($tag->metaContent))
                $pageInfo[$tag->metaName] = $tag->metaContent;

            }
            $pageInfo["photo"] = $this->view->listing->photos[0]->link;
            $this->view->pageInfo = (object)$pageInfo;
            
            $title = '';
            if($listing->title == null){
                if($listing->listingTypeId == 1){
                    $title.= 'Mua bán '.$listing->propertyTypeName;
                } else if($listing->listingTypeId == 2){
                    $title.= 'Cho thuê '.$listing->propertyTypeName;
                } else {
                    $title.= 'Dự án ';
                }
                if($listing->streetId){
                    $title.= ' tại '.$listing->streetName.', ';
                }else{
                    $title.= ' tại ';
                }
                if($listing->wardId){
                    $title.= $listing->wardName;
                }
                if($listing->districtId){
                    $title.= ', '.$listing->districtName;
                    $title.= ', '.$listing->cityName;
                } else {
                    $title.= $listing->cityName;
                }
                $this->view->pageInfo->title = $title;
            }
            // active sub menu detail page
            if($listing->listingTypeId == 1){
                if($listing->propertyTypeId == 11){
                    $this->view->url_active = 'mua/nha/hcm';
                } else if($listing->propertyTypeId == 13){
                    $this->view->url_active = 'mua/dat-nen/hcm';
                } else if($listing->propertyTypeId == 8){
                    $this->view->url_active = 'mua/can-ho/hcm';
                } else if($listing->propertyTypeId == 14){
                    $this->view->url_active = 'mua/dat-nen-du-an/hcm';
                }
            } else if($listing->listingTypeId == 2){
                if($listing->propertyTypeId == 1){
                    $this->view->url_active = 'thue/can-ho/hcm';
                } else if($listing->propertyTypeId == 2){
                    $this->view->url_active = 'thue/nha/hcm';
                }
            }
		}
		if($this->view->IS_AMP){
            $this->getSamePrice($listingId);
        }

        // get view all listing same price url
        $price = round(App::renderPriceNotUnit($this->view->listing->price));
        if($this->view->listing->listingTypeId == 1){
            $price = "?gia=".($price-1)."-".($price+1)."ty";
        } else {
            $price = "?gia=".($price-5)."-".($price+5)."trieu";
        }
        $dataPostSamePrice = new stdClass();
        $dataPostSamePrice->CityID = $this->view->listing->cityId;
        $dataPostSamePrice->ListingTypeID = $this->view->listing->listingTypeId;
        $dataPostSamePrice->PropertyTypeIDs = $this->view->listing->propertyTypeId;
        $dataPostSamePrice->DistrictIDs = $this->view->listing->districtId;
        $resp = Common::GetSearchSlug($dataPostSamePrice);
        if($resp->result){
            $this->view->linkViewAllSamePrice = '/'.$resp->data->slug.$price;
        }
        // search bar options
        if($listingType == 'mua'){
            $listingTypeId = 1;
        } else if($listingType == 'thue'){
            $listingTypeId = 2;
        } else {
            $listingTypeId = 99;
        }
        $this->view->listingTypeIdSearch = $listingTypeId;

        // Search desktop
        $this->renderSearchBar($listingTypeId, $listing->districtId, $listing->wardId);
        $options = $this->getDefaultSearchOptions();
        $options->listingTypeList = strval($listing->listingTypeId);
        $options->propertyList = strval($listing->propertyTypeId);
        $options->directionList = strval($listing->directionId);
        $options->position = $listing->propertyPosition;
        $options->cityIds = strval($listing->cityId);
        $options->districtIds = strval($listing->districtId);
        $options->wardIds = strval($listing->wardId);
        $options->streetIds = $listing->streetId;
        $options->streetId = $listing->streetId;
        $options->minNumberFloor = $listing->numberFloor;
        $options->minBedroom = $listing->bedRooms;
        $options->minBathroom = $listing->bathRooms;
        $options->minPrice = $listing->price;
        $this->view->options = $options;
        // list district and streets on sidebar
        $sidebarDistricts = Listing::GetDistrictsSidebarDetail($listingId, 1, 10);
        if($sidebarDistricts->result){
            $this->view->sidebarDistricts = $sidebarDistricts->data->list;
        }
        $sidebarStreets = Listing::GetStreetsSidebarDetail($listingId, 1, 15);
        if($sidebarStreets->result){
            $this->view->sidebarStreets = $sidebarStreets->data->list;
        }


        // $dataPost = array (
        //     'dataType' => 'MONTHLY',
        //     'numberOfItem' => 13,
        // );
        // $pricing_chart = Listing::GetPricingChartData($listingId, $dataPost);
        //$this->view->pricing_chart = $pricing_chart;
        //$this->view->listing_id = $listingId;

        // $amennities_group = Listing::GetAmenitiesGroup();
        // $this->view->amennities_group = $amennities_group->data->list;

        if(IS_MOBILE){
            if($this->view->user){
                // mb, logined
                $this->assets->addJs("/assets/js/app/mobile/listing-detail-logined-min.js?v=".VERSION);
            } else {
                if($listingTypeId == 1) {
                    $this->assets->addJs("/assets/js/app/mobile/listing-detail-pricing-min.js?v=".VERSION);
                } else {
                    // mb, no login
                    $this->assets->addJs("/assets/js/app/mobile/listing-detail-min.js?v=".VERSION);
                }
            }
        } else {
            if($listingTypeId == 1) {
                $this->assets->addJs("/assets/js/app/listing-detail-pricing-min.js?v=".VERSION);
            } else {
                $this->assets->addJs("/assets/js/app/listing-detail-min.js?v=".VERSION);
            }
        }
        /**
         * seller report
         */
        if($listing->isOwner){
            // chủ nhà chính chủ của listing này
            // services
            $services = Listing::GetRequestService($listingId);
            if($services->result){
                $this->view->servives = $services->data;
            }
            // thông tin tạm : giá, hình ảnh, infos
            $draftInfos = Listing::GetDraftInfos($listingId);
            if($draftInfos->result){
                $this->view->draftInfos = $draftInfos->data;
            }
            // lấy file pdf
            $itemPdf = 6;
            if(IS_MOBILE){
                $itemPdf = 1000;
            }
            $filesPdf = Listing::GetFilesPdf($listingId, 1, $itemPdf)->data;
            $this->view->totalItemsPdf = $filesPdf->totalItems;
            $this->view->downloadFiles = $filesPdf->list;
        }
        // compare listing
        $this->view->compares = array();
        $this->view->compareIds = array();
        $listId= array();
        if(!empty($_COOKIE["mycompare"])){
            $myCompare = json_decode($_COOKIE["mycompare"]);
            $listId = array();
            if(!empty($myCompare)) {
                for ($i=0; $i < count($myCompare); $i++){
                    $listId[$i] = $myCompare[$i]->listingId;
                }
                $this->view->compares = $myCompare;
                $this->view->compareIds = $listId;
            }
        }
        // end compare
        // seen listing
        $seenListing = $this->view->seenListing;
        if (empty($seenListing) || !in_array($listingId, $seenListing) ) {
            array_push($seenListing, (int)$listingId);
            $this->session->set("seenListing", json_encode($seenListing));
            $this->view->seenListing = $seenListing;
        }
        // banner from cms
        $bannerCms = Listing::GetBannerFromCms(117);
        $this->view->bannerCms = $bannerCms->data;
    }

    public function yeuthichAction()
    {
        
        $this->setPageCss('yeu-thich.css');
        $currentCustomer = null;
        if (!empty($_COOKIE['cinfo'])) {
            $currentCustomer = json_decode($_COOKIE['cinfo']);
        }
        $isFullInfo = true;

        if(empty($currentCustomer) == null || empty($currentCustomer['name'])) {
            $isFullInfo = false;
        }

        $this->view->currentCustomer = $currentCustomer;
        $this->view->isFullInfo = $isFullInfo;
        $dataPost = new stdClass();
        $dataPost->shareIds = implode(',',$this->view->cartFav);
        $dataPost->shareType = 1653;
        $shareSocial = Common::PostShareSocial($dataPost);

        if($shareSocial->result){
            $this->view->urlShare = $_SERVER['SERVER_NAME'].$shareSocial->data->url;
        }
        
        if(IS_MOBILE){

            if($this->infoUser){
                return $this->response->redirect('/bo-suu-tap', true, 301);
            }
            
            $this->view->linkSearchDefault= "/mua/nha/hcm";
            
            $this->view->favList = count($this->view->cartFav) > 0 ?  Listing::ListDetail(array("rIds" => $this->view->cartFav))->data : array();
            if(!is_array($this->view->favList)){
                $this->view->favList = [$this->view->favList];
            }
            
            $this->assets->addJs("/assets/js/app/mobile/yeu-thich-min.js?v=".VERSION);
        } else {
            // Desktop
            if($this->infoUser){
                return $this->response->redirect('/bo-suu-tap', true, 301);
            }
            
            $this->view->linkSearchDefault= "/mua/nha/hcm";
            
            $this->view->favList = count($this->view->cartFav) > 0 ?  Listing::ListDetail(array("rIds" => $this->view->cartFav))->data : array();
            if(!is_array($this->view->favList)){
                $this->view->favList = [$this->view->favList];
            }
           
            $this->assets->addJs("/assets/js/app/yeu-thich-min.js?v=".VERSION);
        }
    }

    public function projectAction($city, $district, $slug, $projectId)
    {
        if(!is_numeric($projectId)) {
            return $this->page_404();
        }
        // thue - căn hộ chung cư - listingType = 2, propertyTypeId = 1
        $this->setPageCss('du-an.css');
        $project = Listing::GetDetailProject($projectId);
        if(empty($slug)){
            $correctUrl = App::renderLinkProject($project->data);
            $serverUrl = $_SERVER["REQUEST_URI"];

            if(App::contain($serverUrl, "?")) {
                $array_url = explode('?',$serverUrl);
                $serverUrl = $array_url[0];
            }
            if(App::contain($correctUrl, "#")) {
                $array_url = explode('#',$serverUrl);
                $serverUrl = $array_url[0];
            }
            if($serverUrl != $correctUrl) {
                return $this->response->redirect($correctUrl, true, 301);
            }
        }
        $this->rentBuyForDetailProject($projectId, 1, 8);
        $this->rentBuyForDetailProject($projectId, 2, 8);
        $this->nearbyForDetailProject($projectId, 6);

		$this->view->project = $project->data;
        
		$listing = $project->data;
        $this->view->slugProjectName = $this->view->project->districtSlug;
        
        $pageInfo = array();
        $tags = $listing->metaTags;
        foreach ($tags as $key => $tag) {
            if(!empty($tag->metaContent))
            $pageInfo[$tag->metaName] = $tag->metaContent;

        }
        $pageInfo["photo"] = $listing->photos[0]->link;
        $this->view->pageInfo = (object)$pageInfo;
        
        // meta title
        if(!isset($pageInfo['title'])){
           $this->view->pageInfo->title = 'Bán và cho thuê dự án '.$this->view->project->projectName. ' '.$this->view->project->districtName.' '.$this->view->project->cityName;
        }
        // create meta description page detail project by rule
        if(!isset($pageInfo['description'])){
            $description = 'Dự án '.$this->view->project->projectName.' tại '.$this->view->project->address;
            $description.= '. Tổng cộng có ';
            if($this->view->project->numberOfListingForSale){
                $description.= $this->view->project->numberOfListingForSale.' BĐS được giao bán giá chỉ '.$this->view->project->formatPrice.',';
            }
            if($this->view->project->numberOfListingForRent){
                $description.= ' và '.$this->view->project->numberOfListingForRent.' BĐS cho thuê. ';
            }
            $description.= 'Nhà đầu tư '.$this->view->project->investorName;
            $description.= '. vietnamgroove mang đến thông tin đầy đủ về các dự án bất động sản mua bán và cho thuê đã kiểm duyệt với mức giá hấp dẫn, giúp bạn dễ dàng trong việc tìm kiếm và đầu tư nhà đất hiệu quả.';
            $this->view->pageInfo->description = $description;
        }

        
        $this->view->images = array(
            count($this->view->project->photos) > 0 ? array($this->view->project->photos[0]->link, "Toàn cảnh dự án", 0, $this->view->project->photos) : null,
            count($this->view->project->photoInHouses) > 0 ? array($this->view->project->photoInHouses[0]->link, "Không gian căn hộ", 1, $this->view->project->photoInHouses) : null,
            count($this->view->project->photoModels) > 0 ? array($this->view->project->photoModels[0]->link, "Căn hộ mẫu", 2, $this->view->project->photoModels) : null,
        );
        $this->view->filtered_images = array_values(array_filter($this->view->images));
        $this->view->filtered_length = count($this->view->filtered_images);

        // Filter building: This condition can be changed later, depend on the production's data
        // Accept block which has full data only.
        function valid_block($block) {
            return $block->blockName && $block->numberFloor && $block->numberOfBasement && $block->numberElevator;
        }

        // Accept building which has atleast 1 valid block only.
        function valid_building($building) {
            $filtered_blocks = array_values(array_filter($building->blocks, "valid_block"));
            $building->filtered_blocks = $filtered_blocks;
            return count($filtered_blocks) > 0;
        }
        $this->view->filtered_buildings = array_values(array_filter($this->view->project->buildings, "valid_building"));


        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/du-an-min.js?v=".VERSION);
        } else {
			$this->view->listingTypeIdSearch = 99;

			// Search desktop
			$this->renderSearchBar('99', $this->view->project->districtId, $this->view->project->wardId);
			$options = $this->getDefaultSearchOptions();
			$options->listingTypeList = '99';
            $options->propertyList = '99';
			$options->cityIds = strval($this->view->project->cityId);
			$options->districtIds = strval($this->view->project->districtId);
			$options->wardIds = strval($this->view->project->wardId);
			$options->streetIds = strval($this->view->project->streetId);
            $options->streetId = strval($this->view->project->streetId);
            $options->typePrice = 2;
			$this->view->options = $options;
            
            $this->assets->addJs("/assets/js/app/du-an-min.js?v=".VERSION);
        }
    }
    
    public function typeprojectAction($city, $district, $slug, $projectId, $typeProject, int $page = 1)
    {
        $this->setPageCss('loai-du-an.css');
        // Lấy thông tin sắp xếp
        $sortText = $this->request->get("sapxep");
        $this->view->orderType = ORDER_BY_NONE;
        if(!empty($sortText)) {
            preg_match_all("/[\d]/", $sortText, $matches);
            $sortText = join("", $matches[0]);
            if(!empty($sortText)) {
                if(!empty($sortText) && intval($sortText) > 0 && intval($sortText) < 7) {
                    $this->view->orderType = intval($sortText);
                }
            }
        }
        if(empty($slug)){
            $project = Listing::GetDetailProject($projectId);
            $correctUrl = App::renderLinkProject($project->data)."/$typeProject";
            $serverUrl = $_SERVER["REQUEST_URI"];

            if(App::contain($serverUrl, "?")) {
                $array_url = explode('?',$serverUrl);
                $serverUrl = $array_url[0];
            }
            if(App::contain($correctUrl, "#")) {
                $array_url = explode('#',$serverUrl);
                $serverUrl = $array_url[0];
            }
            if($serverUrl != $correctUrl) {
                return $this->response->redirect($correctUrl, true, 301);
            }
        }
        $dataPost = new stdClass();
        $this->view->currentPage = $page;

        $dataPost->filter = new stdClass();
        $dataPost->filter->listingTypeList = ($typeProject == 'ban' ? '1' : '2');
        $dataPost->filter->projectId = $projectId;

        $dataPost->additional = new stdClass();

        $dataPost->additional->paging = new stdClass();
        $dataPost->additional->paging->limit = 12;
        $dataPost->additional->paging->page = $page;

        $dataPost->additional->ordering = new stdClass();
        $dataPost->additional->ordering->orderType = $this->view->orderType;
        $dataPost->additional->ordering->name = null;
        $dataPost->additional->ordering->operator = null;

        $respones = Listing::GetRentBuyListingsProject($dataPost);
        $this->view->totalPages = $respones->data->totalPages;
		$this->view->total = $respones->data->totalItems;
        if($respones->result){
            $this->view->listing = $respones->data->list[0];
            $this->view->listingTypeList = $dataPost->filter->listingTypeList;
        }
        $this->renderSearchBar(
            '99', 
            $this->view->pageInfo ? $this->view->pageInfo->districtId : null, 
            $this->view->pageInfo ? $this->view->pageInfo->wardId : null
        );
        $this->view->listingTypeIdSearch = '99';
        $options = $this->getDefaultSearchOptions();
        $options->listingTypeList = '99';
        $options->propertyList = '99';
        $options->cityIds = $this->view->pageInfo ? strval($this->view->pageInfo->cityId) : '';
        $options->districtIds = $this->view->pageInfo ? strval($this->view->pageInfo->districtId) : '';
        $options->wardIds = $this->view->pageInfo ? strval($this->view->pageInfo->wardId) : '';
        $options->typePrice = ($typeProject == 'ban' ? '1' : '2');
        $this->view->options = $options;
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/loai-du-an-min.js?v=".VERSION);
        } else {
            // Desktop
			$this->view->pageInfo = Listing::GetSeoSearch($slug)->data;
			$this->view->listingTypeIdSearch = 99;

			// Search desktop
            $dataPostListing = new stdClass();
            $dataPostListing->filter = new stdClass();
            $dataPostListing->additional = new stdClass();
            $dataPostListing->additional->paging = new stdClass();
            $dataPostListing->additional->ordering = new stdClass();

			$dataPostListing->filter->projectId = $projectId;

			$dataPostListing->additional->paging->limit = 4;
			$dataPostListing->additional->paging->page = 1;

			$dataPostListing->additional->ordering->name = null;
			$dataPostListing->additional->ordering->operator = null;
			$dataPostListing->additional->ordering->orderType = 5;

			$relatedProjectsResponse = Listing::GetNearbyListingsForDetailProject($dataPostListing);
			
			if($relatedProjectsResponse->result) {
				$this->view->relatedProjects = $relatedProjectsResponse->data->list;
			}

			$this->assets->addJs("/assets/js/app/loai-du-an-min.js?v=".VERSION);
        }
        
        $pageInfo = array();
        $tags = $this->view->listing->metaTags;
        
        foreach ($tags as $key => $tag) {
            if(!empty($tag->metaContent))
            $pageInfo[$tag->metaName] = $tag->metaContent;
        }
        $pageInfo["photo"] = $this->view->listing->photo->link;
        foreach ($pageInfo as $k => $v){
            if (!$this->view->pageInfo) {
                $this->view->pageInfo = new stdClass();
            }

            $this->view->pageInfo->$k = $v;
        }
        // meta title
        $this->view->pageInfo->title = 'Danh sách BĐS '. ($typeProject == 'ban' ? 'bán ' : 'thuê ') .'thuộc dự án '.$this->view->listing->projectName;
        
        // create meta description page type project by rule
        $description = 'Có ';
        if($typeProject == 'ban'){
            $description.= $this->view->listing->numberOfListingForSale.' BĐS bán';
        } else {
            $description.= $this->view->listing->numberOfListingForRent.' BĐS cho thuê';
        }
        $description.= ' thuộc dự án '.$this->view->listing->projectName;
        $description.= '. Địa chỉ '.$this->view->listing->address;
        $description.= '. vietnamgroove mang đến thông tin đầy đủ về các dự án bất động sản bán đã kiểm duyệt với mức giá hấp dẫn, giúp bạn dễ dàng trong việc tìm kiếm và đầu tư nhà đất hiệu quả.';
        $this->view->pageInfo->description = $description;
    }
    
    public function shareAction($code)
    {
        $this->setPageCss('home.css');
        $reponse = Common::GetListShares($code);
        $ids = [];
        if($reponse->result){
            $ids = explode(',', $reponse->data->shareIds);
        }
        $this->view->ids = $ids;
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/share-min.js?v=".VERSION);
        } else {
            // Desktop
            $this->assets->addJs("/assets/js/app/share-min.js?v=".VERSION);
        }
    }
    
    public function getBanks()
    {
        $allBank = App::getCache(BANKS_CACHE);
        if($allBank === null) {
            $allBank = BasicInfo::BankInfo();
            if($allBank->result){
                App::setCache(BANKS_CACHE, json_encode($allBank->data));
                return App::arrayToObject($allBank->data);
            }
        }else {
            $allBank = json_decode($allBank);
            return App::arrayToObject($allBank);
        }
    }

    private function getHomeNewsPC()
    {
        $news = App::getCache(HOME_PC_NEWS_CACHE);
        if ($news === null) {
            $news = new stdClass();

            // Danh sách bài viết phong thủy
            $responseFengShuis = Listing::GetNewsPC(868, 4);
            if ($responseFengShuis->result) {
                $news->fengShuis = $responseFengShuis->data->list;
            }

            // Danh sách bài viết kiến trúc
            $responseArchitectures = Listing::GetNewsPC(869, 4);
            if ($responseArchitectures->result) {
                $news->architectures = $responseArchitectures->data->list;
            }

            // Danh sách bài viết nổi bật
            $responseFeatureds = Listing::GetNewsPC(9999, 6);
            if ($responseFeatureds->result) {
                $news->featureds = $responseFeatureds->data->list;
            }

            App::setCache(HOME_PC_NEWS_CACHE, json_encode($news));
        } else {
            $news = json_decode($news);
        }
        return $news;
    }

    private function getHomeHotKeywords()
    {
        $hotKeywords = App::getCache(HOME_PC_HOT_KEYWORDS_CACHE);
        if ($hotKeywords === null) {
            $hotKeywords = new stdClass();

            // Danh sách từ khóa hot
            $resultHotKeyword = Listing::GetHotKeywords(1, 18);
            if ($resultHotKeyword->result) {
                $hotKeywords = $resultHotKeyword->data->list;
            }

            App::setCache(HOME_PC_HOT_KEYWORDS_CACHE, json_encode($hotKeywords));
        } else {
            $hotKeywords = json_decode($hotKeywords);
        }
        return $hotKeywords;
    }

    private function getHomeNewsMobile()
    {
        $news = App::getCache(HOME_MB_NEWS_CACHE);
        if ($news === null) {
            $news = new stdClass();

            $news_360s = Listing::GetNews(856, 4);
            if($news_360s != null){
                $news->news_360s = $news_360s->data->list;
            }
            
            $newsMarkets = Listing::GetNews(862, 4);
            if($newsMarkets != null){
                $news->newsMarkets = $newsMarkets->data->list;
            }

            App::setCache(HOME_MB_NEWS_CACHE, json_encode($news));
        } else {
            $news = json_decode($news);
        }
        return $news;
    }
    
    public function detailredirectAction($listingType, $slug, $listingId)
    {
        if(!is_numeric($listingId)) {
            return $this->page_404();
        }
        $listing = Listing::GetDataDetailListing($listingId)->data;
        if(!$listing->listingId) {
            return $this->response->redirect("/", true, 301);
        }
        $correctUrl = App::renderListingLink($listing);
        $serverUrl = $_SERVER["REQUEST_URI"];

        if(App::contain($serverUrl, "?")) {
            $array_url = explode('?',$serverUrl);
            $serverUrl = $array_url[0];
        }
        if(App::contain($correctUrl, "#")) {
            $array_url = explode('#',$serverUrl);
            $serverUrl = $array_url[0];
        }
        if($serverUrl != $correctUrl) {
            return $this->response->redirect($correctUrl, true, 301);
        }
    }
    
    public function redirectprojectAction($slug){
        // redirect
        $lines = file("redirect-project-1.txt", FILE_IGNORE_NEW_LINES);
        if($lines) {
            $items = array();
            foreach ($lines as $key => $line) {
                $structure = explode(" ", $line);
                if(count($structure) == 3) {
                    $froms = str_replace("start:","",$structure[1]);
                    $from = explode('?',$froms);
                    array_push($items, array(
                        "redirect" => $structure[0],
                        "from" => $from[0],
                        "to" => $structure[2]
                    ));
                }
            }
            $current_uri = explode('?',$_SERVER["REQUEST_URI"]);
            $currentUrl = $current_uri[0];
            foreach ($items as $key => $item) {
                if($currentUrl == $item["from"]) {
                    redirect301($item["to"]);
                }
            }
		}
		
		//return $this->page_404();
    }
    
    public function redirectprojAction($slug){
        // redirect
        $lines = file("redirect-project-2.txt", FILE_IGNORE_NEW_LINES);
        if($lines) {
            $items = array();
            foreach ($lines as $key => $line) {
                $structure = explode(" ", $line);
                if(count($structure) == 3) {
                    $froms = str_replace("start:","",$structure[1]);
                    $from = explode('?',$froms);
                    array_push($items, array(
                        "redirect" => $structure[0],
                        "from" => $from[0],
                        "to" => $structure[2]
                    ));
                }
            }
            $current_uri = explode('?',$_SERVER["REQUEST_URI"]);
            $currentUrl = $current_uri[0];
            foreach ($items as $key => $item) {
                if($currentUrl == $item["from"]) {
                    redirect301($item["to"]);
                }
            }
		}
		
		//return $this->page_404();
    }
    /**
     * get data from cache special promo
     */
    private function getHomeSpecialPromo()
    {
        $promoSpecials = App::getCache(HOME_PC_PROMO_SPECIAL_CACHE);
        if ($promoSpecials === null) {
            $promoSpecials = new stdClass();

            // Danh sách block ưu đãi đặc biệt
            $resultPromoSpecial = Listing::GetSlider();
            if ($resultPromoSpecial->result) {
                $promoSpecials = $resultPromoSpecial->data;
            }

            App::setCache(HOME_PC_PROMO_SPECIAL_CACHE, json_encode($promoSpecials));
        } else {
            $promoSpecials = json_decode($promoSpecials);
        }
        return $promoSpecials;
    }
    
    /**
     * get infos neghborhood - pc
     */
    private function getInfoNeighborhood()
    {
        $neighborhoods = App::getCache(HOME_INFO_NEIGHBORHOOD_CACHE);
        if ($neighborhoods === null) {
            $neighborhoods = new stdClass();
            // Danh sách block thông tin tiện ích
            $responseNeighborhood = Listing::GetBannerNeighborhoodPC();
            
            if ($responseNeighborhood->result) {
                $neighborhoods = $responseNeighborhood->data;
            }

            App::setCache(HOME_INFO_NEIGHBORHOOD_CACHE, json_encode($neighborhoods));
        } else {
            $neighborhoods = json_decode($neighborhoods);
        }
        return $neighborhoods;
    }
    
    public function apartmentsInProjectAction($city, $district, $slug, $projectId, $page=1)
    {
        if(!is_numeric($projectId)) {
            return $this->page_404();
        }
        // thue - căn hộ chung cư - listingType = 2, propertyTypeId = 1
        $this->setPageCss('list-apartments.css');
        $project = Listing::GetDetailProject($projectId);
        if(empty($slug)){
            $correctUrl = App::renderLinkProject($project->data);
            $serverUrl = $_SERVER["REQUEST_URI"];

            if(App::contain($serverUrl, "?")) {
                $array_url = explode('?',$serverUrl);
                $serverUrl = $array_url[0];
            }
            if(App::contain($correctUrl, "#")) {
                $array_url = explode('#',$serverUrl);
                $serverUrl = $array_url[0];
            }
            if($serverUrl != $correctUrl) {
                return $this->response->redirect($correctUrl, true, 301);
            }
        }
        
        $listingType = RENT_TYPE_ID;
        if($this->cookies->has("listingTypeId")){
            $listingType = (intval($this->cookies->get("listingTypeId")->getValue()) == RENT_TYPE_ID ? RENT_TYPE_ID : BUY_TYPE_ID);
        }
        $this->view->requestForRent = ($listingType == RENT_TYPE_ID);
        $this->view->requestForSale = ($listingType == BUY_TYPE_ID);

        $sortText = $this->request->get("sapxep");
        $orderType = null;
        if(!empty($sortText)) {
            $_orderType = intval($sortText);
            if($_orderType > 0 && $_orderType < 9) {
                $orderType = $_orderType;
            }
        }

		$this->view->currentPage = $page;
        $limit = 12;
        if (IS_MOBILE) {
            $limit = 4;
        }
        $this->rentBuyForDetailProject($projectId, BUY_TYPE_ID, $limit, $this->view->requestForSale ? $this->view->currentPage : 1, $orderType);
        $this->rentBuyForDetailProject($projectId, RENT_TYPE_ID, $limit, $this->view->requestForRent ? $this->view->currentPage : 1, $orderType);

        $this->nearbyForDetailProject($projectId, 6);
		$this->view->project = $project->data;
		$this->view->listingType = $listingType;
		$this->view->defaultPhoto = array_shift(array_merge($this->view->project->photos, $this->view->project->photoInHouses, $this->view->project->photoModels));

		$listing = $project->data;
        $this->view->slugProjectName = $this->view->project->districtSlug;
        
        $pageInfo = array();
        $tags = $listing->metaTags;
        foreach ($tags as $key => $tag) {
            if(!empty($tag->metaContent))
            $pageInfo[$tag->metaName] = $tag->metaContent;

        }
        $pageInfo["photo"] = $listing->photos[0]->link;
        $this->view->pageInfo = (object)$pageInfo;
        
        // meta title
        if(!isset($pageInfo['title'])){
           $this->view->pageInfo->title = 'Bán và cho thuê dự án '.$this->view->project->projectName. ' '.$this->view->project->districtName.' '.$this->view->project->cityName;
        }
        // create meta description page detail project by rule
        if(!isset($pageInfo['description'])){
            $description = 'Dự án '.$this->view->project->projectName.' tại '.$this->view->project->address;
            $description.= '. Tổng cộng có ';
            if($this->view->project->numberOfListingForSale){
                $description.= $this->view->project->numberOfListingForSale.' BĐS được giao bán giá chỉ '.$this->view->project->formatPrice.',';
            }
            if($this->view->project->numberOfListingForRent){
                $description.= ' và '.$this->view->project->numberOfListingForRent.' BĐS cho thuê. ';
            }
            $description.= 'Nhà đầu tư '.$this->view->project->investorName;
            $description.= '. vietnamgroove mang đến thông tin đầy đủ về các dự án bất động sản mua bán và cho thuê đã kiểm duyệt với mức giá hấp dẫn, giúp bạn dễ dàng trong việc tìm kiếm và đầu tư nhà đất hiệu quả.';
            $this->view->pageInfo->description = $description;
        }
        
        $this->view->listingTypeIdSearch = 99;
            
        // Search desktop
        $this->renderSearchBar('99', $this->view->project->districtId, $this->view->project->wardId);
        $options = $this->getDefaultSearchOptions();
        $options->listingTypeList = '99';
        $options->propertyList = '99';
        $options->cityIds = strval($this->view->project->cityId);
        $options->districtIds = strval($this->view->project->districtId);
        $options->wardIds = strval($this->view->project->wardId);
        $options->streetIds = strval($this->view->project->streetId);
        $options->streetId = strval($this->view->project->streetId);
        $options->typePrice = 2;
        $this->view->options = $options;
        $this->view->textSizeShow = 'Diện tích';
        
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/list-apartments-min.js?v=".VERSION);
        } else {
            $this->assets->addJs("/assets/js/app/list-apartments-min.js?v=".VERSION);
        }
        // compare listing
        $this->view->compares = array();
        $this->view->compareIds = array();
        $listId= array();
        if(!empty($_COOKIE["mycompare"])){
            $myCompare = json_decode($_COOKIE["mycompare"]);
            $listId = array();
            if(!empty($myCompare)) {
                for ($i=0; $i < count($myCompare); $i++){
                    $listId[$i] = $myCompare[$i]->listingId;
                }
                $this->view->compares = $myCompare;
                $this->view->compareIds = $listId;
            }
        }
        // end compare
    }
    
    public function featureProjectsAction($listingType)
    {
        $this->setPageCss('du-an-noi-bat.css');
        
        $this->renderSearchBar(
            '99', 
            $this->view->pageInfo ? $this->view->pageInfo->districtId : null, 
            $this->view->pageInfo ? $this->view->pageInfo->wardId : null
        );
        $this->view->listingTypeIdSearch = '99';
        $options = $this->getDefaultSearchOptions();
        $options->listingTypeList = '99';
        $options->propertyList = '99';
        $options->cityIds = $this->view->pageInfo ? strval($this->view->pageInfo->cityId) : '';
        $options->districtIds = $this->view->pageInfo ? strval($this->view->pageInfo->districtId) : '';
        $options->wardIds = $this->view->pageInfo ? strval($this->view->pageInfo->wardId) : '';
        $options->typePrice = 2;
        $this->view->options = $options;
        $this->view->textSizeShow = 'Diện tích';
        // Latest news
        $latestNews = Listing::GetNewsPC(9999, 6);
        if ($latestNews->result) {
            $this->view->latestNews = $latestNews->data->list;
        }
		// Popular projects
        $this->view->popularProjects = $this->getPopularProjects(null, null, 6);
		
        // Load top projects
        $dataPost = new stdClass();
        $dataPost->filter = new stdClass();
        $dataPost->additional = new stdClass();
        $dataPost->additional->paging = new stdClass();
        $dataPost->additional->ordering = new stdClass();
        $dataPost->additional->paging->limit = 2;
        $dataPost->additional->paging->page = 1;
        $dataPost->additional->paging->subLimit = 6;
        $dataPost->additional->paging->subPage = 1;
        $dataPost->additional->ordering->name = null;
        $dataPost->additional->ordering->operator = null;
        // Order type is 10, that mean we are fetching the projects which have most listings.
        // This parameter's value is new in backend side.
        $dataPost->additional->ordering->orderType = 10;
        $topResult = Listing::GetHomeProjectListings($dataPost)->data;
        $this->view->topProjects = $topResult->list;
        $this->view->totalProjects = $topResult->totalItems;
        
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/du-an-noi-bat-min.js?v=".VERSION);
        } else {
            $this->assets->addJs("/assets/js/app/du-an-noi-bat-min.js?v=".VERSION);
        }
    }
    
    public function compareListingAction(){
        $this->setPageCss('so-sanh.css');
        
        $this->view->compares = array();
        $this->view->compareIds = array();
        $listId= array();
        if(!empty($_COOKIE["mycompare"])){
            $myCompare = json_decode($_COOKIE["mycompare"]);
            $listId = array();
            if(!empty($myCompare)) {
                for ($i=0; $i < count($myCompare); $i++){
                    $listId[$i] = $myCompare[$i]->listingId;
                }
                $this->view->compares = $myCompare;
                $this->view->compareIds = $listId;
            }
        }
        ///
        $this->view->compareLists = count($this->view->compareIds) > 0 ? Listing::ListDetail(array("rIds" => $this->view->compareIds))->data : array();
        $this->view->criteriaType = $this->view->compareLists[0]->listingTypeId;
        // liked listing
        $this->view->favLists = count($this->view->cartFav) > 0 ?  Listing::ListDetail(array("rIds" => $this->view->cartFav))->data : array();
        if(!is_array($this->view->favLists)){
            $this->view->favLists = [$this->view->favLists];
        }
        
        $this->view->arrDiffFav = array_diff($this->view->cartFav, $this->view->compareIds);
        
        // seen list
        $listseens = [];
        $seenSession = $this->view->seenListing;
        if(count($seenSession) > 0){
            $listseens = count($seenSession) > 0 ? Listing::ListDetail(array("rIds" => $seenSession))->data : array();
        }
        $this->view->listseens = $listseens;
        
        $this->view->arrDiffSeen = array_diff($seenSession, $this->view->compareIds);
        
        // chọn tiêu chí so sánh
        $criteria = $this->request->get("criteria");
        if(!empty($criteria)){
            $this->view->criteria = $criteria;
        } else{
            $this->view->criteria = null;
        }
        // suggest
        if(count($this->view->cartFav) == 0 && count($seenSession) == 0){
            // dont have list liked + viewed
            $this->view->suggestLists = Listing::ListSuggestCompare($this->view->compares[0]->listingtypeid,8, array("rIds" => $this->view->compareIds))->data;
        }
        
        //
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/so-sanh-min.js?v=".VERSION);
        } else {
            $this->assets->addJs("/assets/js/app/so-sanh-min.js?v=".VERSION);
        }
    }
    
    public function planningAction(){
        $this->setPageCss('quy-hoach.css');
        
        $photo = '/assets/modules/quy-hoach/images/planning.png';
		$this->view->pageInfo = (object) array(
			"title" => "Bản đồ kiểm tra quy hoạch và định giá tự động - vietnamgroove Map",
			"description" => "Tra cứu thông tin quy hoạch chính xác, nhanh chóng tại vietnamgroove với chức năng định giá tự động các tuyến đường, phân tích BĐS đang giao dịch để định giá ngay tức thì",
			"photo"     => $photo
		);
        
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/quy-hoach-min.js?v=".VERSION);
        } else {
            $this->assets->addJs("/assets/js/app/quy-hoach-min.js?v=".VERSION);
        }
    }
}