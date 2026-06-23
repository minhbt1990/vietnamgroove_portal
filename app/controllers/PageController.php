<?php

class PageController extends ControllerBase {

    public function initialize() {
        parent::initialize();
        // if (IS_MOBILE || IS_IPAD) {
        if (IS_MOBILE) {
            $this->view->device = 'page-mobile';
            if (IS_IPAD)
                $this->view->device = 'page-ipad';
            $this->view->setLayout('mobile');
            if (file_exists(APP_PATH . "/views/mobile/" . $this->router->getActionName() . ".volt")) {

                $this->view->pick("mobile/" . $this->router->getActionName());
            }
        } else {
            $this->view->device='page-desktop';
        }
        $this->view->type_mak = false;
        if(App::contain($_SERVER['REQUEST_URI'],"utm_source"))
            $this->view->type_mak = !empty($_GET['utm_source']) ? $_GET['utm_source']: false;
        if(App::contain($_SERVER['REQUEST_URI'],"gclid"))
            $this->view->type_mak = 'gclid';
    }

    public function indexAction() {
        
    }

    public function dieukhoanAction() {
        $this->setPageCss('dieu-khoan.css');
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/no-script-min.js?v=".VERSION);
        } else {
            // Desktop
            $this->assets->addJs("/assets/js/app/no-script-min.js?v=".VERSION);
        }
    }

    public function trogiupAction() {
        $this->setPageCss('tro-giup.css');
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/tro-giup-min.js?v=".VERSION);
        } else {
            // Desktop
            $this->assets->addJs("/assets/js/app/tro-giup-min.js?v=".VERSION);
        }
    }

    public function lienheAction() {
        $this->setPageCss('lien-he.css');
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/lien-he-min.js?v=".VERSION);
        } else {
            // Desktop
            $this->assets->addJs("/assets/js/app/lien-he-min.js?v=".VERSION);
        }
    }

    public function saleAction() {
        return $this->response->redirect('/mua/nha/hcm', true, 301);
        $this->setPageCss('sale.css');
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/sale-min.js?v=".VERSION);
        } else {
            // Desktop
            $this->assets->addJs("/assets/js/app/sale-min.js?v=".VERSION);
        }
    }

    public function gioithieuAction() {
        $this->setPageCss('gioi-thieu.css');
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/gioi-thieu-min.js?v=".VERSION);
        } else {
            // Desktop
            $this->assets->addJs("/assets/js/app/gioi-thieu-min.js?v=".VERSION);
        }
    }

    public function moigioiAction() {
        $this->setPageCss('moi_gioi.css');
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/moi-gioi-min.js?v=".VERSION);
        } else {
            // Desktop
            $this->assets->addJs("/assets/js/app/moi-gioi-min.js?v=".VERSION);
        }
    }

    public function chinhsachbaomatAction() {
        $this->setPageCss('chinh-sach-bao-mat.css');
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/chinh-sach-bao-mat-min.js?v=".VERSION);
        } else {
            // Desktop
            $this->assets->addJs("/assets/js/app/chinh-sach-bao-mat-min.js?v=".VERSION);
        }
    }

    public function datlichthanhcongAction() {
        
    }

    public function guiyeucauthanhcongAction() {
        $this->view->isNotIndex = true;
    }

    public function yeuthichthanhcongAction() {
        
    }

    public function dangtinthanhcongAction() {
        
    }

    public function nghenghiepAction()
    {
        $this->setPageCss('nghe-nghiep.css');
        $this->view->isDisplayCreateListing = false;
        $allItems = Common::GetTuyenDung()->data ?? array();
        $total = count($allItems);
        $this->view->total = $total;
        $this->view->listings = $allItems;
        //
        $pos = $this->request->get("vitri");
        $arrPos = explode('-', $pos);
        $idPos = end($arrPos);
        $this->view->pos = '';
        if($idPos != null){
            $this->view->pos = $idPos;
        }
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/nghe-nghiep-min.js?v=".VERSION);
        } else {
            // Desktop
            $this->assets->addJs("/assets/js/app/nghe-nghiep-min.js?v=".VERSION);
        }
    }
    
    public function landingpageAction($slug)
    {
        $this->setPageCss('landingpages.css');
        if(IS_MOBILE || IS_IPAD){
            $device = 'mobile';
        }
        else {
            $device = 'desktop';
        }

        $listingLandingpage = false;
        if(!$listingLandingpage){
            $listingLandingpage =  Common::GetDataLandingpage($slug, $device)->data;
            if(!$listingLandingpage){
                return $this->page_404();
                //return $this->response->redirect("/", true, 301);
            }
            $code =  Common::GetDataLandingpage($slug, $device)->code;
        }
        $ids = explode(',', $listingLandingpage->infos);
        
        if($listingLandingpage->source == 1 && $listingLandingpage->infos !== ''){// get from DB
            $listings = Listing::ListSeen(array("rIds" => $ids))->data;
            $arr = array();
            foreach($listings as $key => $item)
            {
               $arr[$item->districtNameBreadCrumb][$key] = $item;
            }
            ksort($arr, SORT_NUMERIC);
            $this->view->listings = $arr;
        }
        
        $this->view->dataMain = $listingLandingpage;
        $dataObjects = $listingLandingpage->data;
        // resort order by row
        foreach ($dataObjects as $dataObject)
        {
            // usort : sort orderByRow
            usort($dataObject->data, function($a, $b) { //Sort the array using a user defined function
                return $a->orderByRow > $b->orderByRow ? 1 : -1; //Compare the orderByRow
            });
            // usort : sort orderByMod
            foreach ($dataObject->data as $data)
            {
                usort($data->rowData, function($a, $b) { //Sort the array using a user defined function
                    return $a->orderByMod > $b->orderByMod ? 1 : -1; //Compare the orderByMod
                });
            }
        }
        
        $this->view->dataObjects = $dataObjects;
        //
        $imgShare = $listingLandingpage->bannerImageShared;
        
        if(empty($imgShare) || ($imgShare == NULL))
            $imgShare = "https://vietnamgroove.vn/assets/images/image-shared.jpg";
        //
        $expired = 0;
        
        if(($code==404)) {
            return $this->page_404();
        }
        if($listingLandingpage->data!=NULL){
            if($listingLandingpage->isActived==false||(time()*1000 > $listingLandingpage->endDate)) {
                $expired = 1;
            }
            if($listingLandingpage->isActived==false||(time()*1000 < $listingLandingpage->startDate)) {
                $expired = 2;
            }
        }
        
        $this->view->pageInfo = (object) array(
            "title" => $listingLandingpage->title,
            "description" => $listingLandingpage->metaDescription,
            "keywords"  => $listingLandingpage->metaKeyword,
            "photo"     => str_replace("https://", "http://", $imgShare),
            "expired" => $expired
        );
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/landingpage-min.js?v=".VERSION);
        } else {
            // Desktop
            $this->assets->addJs("/assets/js/app/landingpage-min.js?v=".VERSION);
        }
    }
       
    public function thankyouAction()
    {
        if(!isset($_GET['from']) || (isset($_GET['from']) && $_GET['from'] != 'dlx')){
            return $this->response->redirect('/', true, 301);
        }
        
        $this->setPageCss('thank-you.css');
        if(IS_MOBILE){
			$this->view->closeAppThankYou = $_COOKIE['close-app-thank-you'] ?? false;

            $this->assets->addJs("/assets/js/app/mobile/thank-you-min.js?v=".VERSION);
        } else {
			// Desktop
			$this->assets->addJs("/assets/js/app/thank-you-min.js?v=".VERSION);
        }
    }
    
    public function thankyoubanAction()
    {
        $this->setPageCss('thank-you-ban.css');
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/thank-you-min.js?v=".VERSION);
        } else {
            // Desktop
            $this->assets->addJs("/assets/js/app/thank-you-min.js?v=".VERSION);
        }
    }
    
    public function tradecenterAction($page =1)
    {
        $this->setPageCss('trade-center.css');
        $this->view->isTradeCenter = true;
        $this->view->currentPage = $page;
        $item = 10;
        // if(IS_MOBILE || IS_IPAD)
        if(IS_MOBILE)
            $item = 5;
        
        $dataPost['districtIds'] = null;
        $dataPost['numberItem'] = $item;
        $dataPost["page"] = $this->view->currentPage;
        $dataPost['isPagination'] = true;
        
        $tradeCenters = Common::getTradeCenter($dataPost)->data;
        $this->view->tradeCenters = $tradeCenters->list;
        $this->view->totalPages = $tradeCenters->totalPages ?? 0;
        $this->view->totalItems = $tradeCenters->totalItems ?? 0;
        //
        $tcDistricts = Common::getDistrictTc()->data;
        $this->view->tcDistricts = $tcDistricts;
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/trade-center-min.js?v=".VERSION);
        } else {
            // Desktop
            $this->assets->addJs("/assets/js/app/trade-center-min.js?v=".VERSION);
        }
    }
}
