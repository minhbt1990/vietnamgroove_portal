<?php

class MyuserController extends ControllerBase {
    public function initialize() {
        parent::initialize();
        // if (IS_MOBILE || IS_IPAD) {
        if (IS_MOBILE) {
            $this->view->device = 'page-mobile';
            if (IS_IPAD)
                $this->view->device = 'page-ipad';
            $this->view->setLayout('mobile');
            if (file_exists(APP_PATH . "/views/myuser/mobile/" . $this->router->getActionName() . ".volt")) {
                $this->view->pick("myuser/mobile/" . $this->router->getActionName());
            }
        }else{
            $this->view->setLayout("index");
            $this->view->pick("myuser/".$this->router->getActionName());
        }
    }

    public function mycollectionAction($page =1)
    {
        $this->setPageCss('mycollection.css');
        $item = 9;
        if(IS_MOBILE || IS_IPAD)
            $item = 8;
        $result = Myuser::getList(1,30)->data;
        $this->view->totalPages = $result->totalPages;
        $this->view->totalItems = $result->totalItems;
        $this->view->list = $result;
        //
        $this->view->currentPageFav = $page;
        $this->view->totalPagesFav = ceil(count($this->view->cartFav)/$item);
        $this->view->totalItemsFav = count($this->view->cartFav);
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
        $dataPost = new stdClass();
        $dataPost->sortType = $this->view->sortType;
        $dataPost->rIds = $this->view->cartFav;
        
        $this->view->favList = count($this->view->cartFav) > 0 ?  Listing::ListDetail($dataPost)->data : array();
        if(count($this->view->cartFav) > 0){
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
            $this->assets->addJs("/assets/js/app/mobile/mycollection-min.js?v=".VERSION);
        } else {
            // Desktop
            $this->assets->addJs("/assets/js/app/mycollection-min.js?v=".VERSION);
        }
    }

    public function trainingAction()
    {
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

        $tcList = Common::getTc(['districtIds' =>[(int) $currentDistrcit]])->data->list ?? false;

        $data_reponse =  Myuser::getCourse($dataPost,1,100)->data;

        $this->view->listCourse = $data_reponse->list;
        $this->view->districts = $slugDistricts;
        $this->view->tcList = $tcList;
        $this->view->dataPost = $dataPost;
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/training-min.js?v=".VERSION);
        } else {
            // Desktop
        }
    }

    public function mylistingAction()
    {
        $this->setPageCss('tin-dang.css');
        $pageIndex = 1;
        $numberItem = 5;
        $dataPost["listingTypeIds"] = null;

        $myListings = Common::getMyListings($pageIndex, $numberItem, $dataPost)->data;
        $this->view->totalPages = $myListings->totalPages ?? 0;
        $this->view->totalItems = $myListings->totalItems ?? 0;
        $this->view->pageIndex = $pageIndex;
        $this->view->numberItem = $numberItem;
        $this->view->myListings = $myListings->list;
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/mylisting-min.js?v=".VERSION);
        } else {
			$this->assets->addJs("/assets/js/app/mylisting-min.js?v=".VERSION);
        }
    }

    public function myaccountAction()
    {
        $this->setPageCss('tai-khoan.css');
        $cityId = 1;
        $accountInfo = Common::getMyAccount()->data;
        $this->view->cityId = $cityId;
        $this->view->districtsList = $this->view->districtspop;
        $this->view->accountInfo = $accountInfo;
        
        if($accountInfo->userTypeId == 4){
            $this->view->currentDistricts = $accountInfo->districtIds;
            $banks = Common::getListBanks()->data;
            $this->view->banks = $banks->list;
            if(count($accountInfo->agentBankInfos) > 0){
                $branchs = Common::getBranchByBank($accountInfo->agentBankInfos[0]->bankId)->data;
                $this->view->branchs = $branchs->list;
            } else {
                $this->view->branchs = [];
            }
        }
        
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/my-account-min.js?v=".VERSION);
        } else {
            $this->assets->addJs("/assets/js/app/my-account-min.js?v=".VERSION);
        }
    }
    
    public function managecustomerAction($page =1)
    {
        $this->setPageCss('manage-cutomer.css');
        if($this->view->user['type_user'] == 3 || $this->view->user['type_user'] == 2){
            return $this->response->redirect('/', true, 301);
        }
        $this->view->currentPage = $page;
        $item = 10;
        if(IS_MOBILE || IS_IPAD)
            $item = 5;
        
        $dataPost["fromDate"] = null;
        $dataPost["toDate"] = null;
        $dataPost['customerName'] = null;
        $dataPost['statusIds'] = null;
        //
        $buyer_lists = Common::getBuyerList($this->view->currentPage, $item, $dataPost)->data;
        $this->view->totalPages = $buyer_lists->totalPages ?? 0;
        $this->view->totalItems = $buyer_lists->totalItems ?? 0;
        $this->view->buyerLists = $buyer_lists->list;
        //
        $dataSend["fromDate"] = null;
        $dataSend["toDate"] = null;
        $dataSend['customerName'] = null;
        $dataSend['statusIds'] = null;
        $buyer_chart = Common::getBuyerChart($dataSend)->data;
        $chartData=[];
        foreach($buyer_chart->list as $chartItem){
            $chartData[$chartItem->code]= $chartItem;
        }
        $this->view->chart = $chartData;
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/manage-cutomer-min.js?v=".VERSION);
        } else {
            $this->assets->addJs("/assets/js/app/manage-cutomer-min.js?v=".VERSION);
        }
    }

    public function manageaccountAction()
    {
        $this->setPageCss('quan-ly-tai-khoan.css');
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/no-script-min.js?v=".VERSION);
        } else {
            $this->assets->addJs("/assets/js/app/manage-account-min.js?v=".VERSION);
        }
    }
    
    public function mysearchsAction()
    {
        $this->setPageCss('bo-tim-kiem.css');
        $dataPost = new stdClass();
        $respones = Listing::GetCollectionSearch($dataPost);
        if($respones->result){
            $this->view->listings = $respones->data->list;
        }
        
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/bo-tim-kiem-min.js?v=".VERSION);
        } else {
			$dataPost = new stdClass();
			$response = Listing::GetCollectionSearch($dataPost);
			if($response->result){
				$this->view->listings = $response->data->list;
			}

			$this->assets->addJs("/assets/js/app/bo-tim-kiem-min.js?v=".VERSION);
        }
    }

    public function myaccountagentAction(){

    }
    
    public function editlistingAction($id)
    {
        if($this->view->user['type_user'] == 3 || $this->view->user['type_user'] == 2)
            return $this->response->redirect('/chinh-sua-tin-dang-chu-nha/'.$id, true, 301);
        $this->setPageCss('chinh-sua-tin-dang.css');
        $detailListing = Listing::GetDetailListing($id);
        if($detailListing->code == 200){
            $this->view->listing = $detailListing->data;
        } else if($detailListing->code == 404){
            $this->view->listing = 404;
        }
        
        $this->view->cities = BasicInfo::GetCities()->data;
        /* Get district by city is first */
        $this->view->districts = BasicInfo::DistrictsFromCity($this->view->cities[0]->cityId)->data;
        $this->view->wards = BasicInfo::WardsFromDistrict($this->view->listing->districtId)->data;
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/chinh-sua-tin-dang-min.js?v=".VERSION);
        } else {
            // Desktop
            $this->assets->addJs("/assets/js/app/chinh-sua-tin-dang-min.js?v=".VERSION);
        }
    }
    
    public function editlistingownerAction($id)
    {
        if($this->view->user['type_user'] == 4)
            return $this->response->redirect('/chinh-sua-tin-dang/'.$id, true, 301);
        $this->setPageCss('chinh-sua-tin-dang-chu-nha.css');
        $detailListing = Listing::GetDetailListing($id);
        if($detailListing->code == 200){
            $this->view->listing = $detailListing->data;
        } else if($detailListing->code == 404){
            $this->view->listing = 404;
        }
        
        $this->view->cities = BasicInfo::GetCities()->data;
        /* Get district by city is first */
        $this->view->districts = BasicInfo::DistrictsFromCity($this->view->cities[0]->cityId)->data;
        $this->view->wards = BasicInfo::WardsFromDistrict($this->view->listing->districtId)->data;
        $this->view->types = Listing::RequestType()->data;
        $customerServiceConsults = $this->view->listing->customerServiceConsults;
        $arrays = [];
        foreach ($customerServiceConsults as $val){
            array_push($arrays, $val->id->typeId);
        }
        $this->view->customerServiceConsults = $arrays;
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/chinh-sua-tin-dang-chu-nha-min.js?v=".VERSION);
        } else {
            // Desktop
            $this->assets->addJs("/assets/js/app/chinh-sua-tin-dang-chu-nha-min.js?v=".VERSION);
        }
    }
    
    public function mysettingAction()
    {
        $this->setPageCss('setting-noti.css');     
        $infoSettingNoti = Authen::GetSettingNoti();
        $this->view->infoSettingNotis = $infoSettingNoti;
        
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/setting-noti-min.js?v=".VERSION);
        } else {
            $this->assets->addJs("/assets/js/app/setting-noti-min.js?v=".VERSION);
        }
    }
}