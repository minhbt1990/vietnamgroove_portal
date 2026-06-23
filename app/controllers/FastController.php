<?php

use Phalcon\Mvc\View;

class FastController extends ControllerBase
{

	public function initialize()
	{
		parent::initialize();
	}
	public function fastAction()
	{
		$photo = '/assets/landing-pages/fast/images/leasing.jpg';
		$this->view->pageInfo = (object) array(
			"title" => "Thuê nhà nhanh siêu tốc TPHCM - Cam kết 10 nhà trong 48 giờ",
			"description" => "Cho thuê nhà nguyên căn tại 24 quận huyện TPHCM. 16.000 nhà riêng, căn hộ, chung cư chính chủ đang sẵn sàng giao dịch.Cam kết tìm được nhà thuê nhanh và an toàn",
			"photo"     => $photo
		);
		$this->view->setLayout('fast/fast');
		$this->view->pick('fast/fast');
		if (IS_MOBILE) {
			$this->view->device = 'page-mobile';
			if (IS_IPAD)
				$this->view->device = 'page-ipad';
			$this->view->setLayout('fast/fast-mobile');
        } else {
            $this->view->device = 'page-desktop';
        }

		$options = $this->getDefaultSearchOptions();
        
        $district = $this->request->get("quan");
        if(!empty($district)){
            $options->districtIds = $district;
        } else {
            $options->districtIds = '1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24';
        }
        //
        $type = $this->request->get("loai");
        if(!empty($type)){
            // if($type == 'nha-rieng'){
            //     $options->propertyList = '2';
            // } else {
            //     $options->propertyList = '1';
            // }
            $options->propertyList = $type;
        } else {
            $options->propertyList = '2';
        }
        // Lấy thông tin sắp xếp
        $sortText = $this->request->get("sapxep");
        $this->view->orderType = 1;
        if(!empty($sortText)) {
            preg_match_all("/[\d]/", $sortText, $matches);
            $sortText = join("", $matches[0]);
            if(!empty($sortText)) {
                if(!empty($sortText) && intval($sortText) > 0 && intval($sortText) < 9) {
                    $this->view->orderType = intval($sortText);
                }
            }
        }
        
        //
        $priceText = $this->request->get("gia");
        if(!empty($priceText)) {
            $base = NUMBER_THOUSAND; // Mặc định là 1 ngàn
            if(App::contain($priceText, "ty")) {
                $base = NUMBER_BILLION; // Chuyển sang mặc định là 1 tỷ
            } else if(App::contain($priceText, "trieu")) {
                $base = NUMBER_MILLION; // Chuyển sang mặc định là 1 triệu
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
        
		$options->listingTypeList = '2';
        $options->statusListing = '5,6,7';
        
		$dataPost = new stdClass();
		$dataPost->filter = $options;
		$dataPost->additional = new stdClass();
		$dataPost->additional->paging = new stdClass();
		$dataPost->additional->paging->limit = 48;
		$dataPost->additional->paging->page = 1;
		$dataPost->additional->ordering = new stdClass();
		$dataPost->additional->ordering->name = null;
		$dataPost->additional->ordering->operator = null;
		$dataPost->additional->ordering->orderType = $this->view->orderType;
        
		$result = Listing::SearchListing($dataPost)->data;
		$this->view->listings = $result->list;
		$this->view->total = $result->totalItems;
        //
        if(($options->districtIds) == '1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24'){
            $options->districtIds = '';
        }
        $districtName = 'Hồ Chí Minh';
        foreach ($this->view->districtspop as $key => $val){
            if($options->districtIds == $val->districtId){
                $districtName = $val->districtName;
                break;
            }
        }
        $this->view->districtName = $districtName;
        $this->view->options = $options;
	}
    
    public function buyAction()
	{
		$photo = '/assets/modules/landingpages-mkt/buy/images/share-social.jpg';
		$this->view->pageInfo = (object) array(
			"title" => "Mua Nhà Như Ý - An Toàn - Nhanh Chóng Và Dễ Dàng Với vietnamgroove",
			"description" => "Hơn 16.000 nhà riêng, căn hộ, chung cư đã được thẩm định, thông tin pháp lý rõ ràng và sẵn sàng giao dịch tại vietnamgroove. Xem Ngay",
			"photo"     => $photo
		);
		$this->view->setLayout('fast/buy');
		$this->view->pick('fast/buy');
		if (IS_MOBILE) {
			$this->view->device = 'page-mobile';
			if (IS_IPAD)
				$this->view->device = 'page-ipad';
			$this->view->setLayout('fast/buy-mobile');
		}

		$options = $this->getDefaultSearchOptions();
        
        $district = $this->request->get("quan");
        if(!empty($district)){
            $options->districtIds = $district;
        } else {
            $options->districtIds = '1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24';
        }
        //
        $type = $this->request->get("loai");
        if(!empty($type)){
            // if($type == 'nha-rieng'){
            //     $options->propertyList = '11';
            // } else {
            //     $options->propertyList = '8';
            // }
            $options->propertyList = $type;

        } else {
            $options->propertyList = '11';
        }
        // Lấy thông tin sắp xếp
        $sortText = $this->request->get("sapxep");
        $this->view->orderType = 1;
        if(!empty($sortText)) {
            preg_match_all("/[\d]/", $sortText, $matches);
            $sortText = join("", $matches[0]);
            if(!empty($sortText)) {
                if(!empty($sortText) && intval($sortText) > 0 && intval($sortText) < 9) {
                    $this->view->orderType = intval($sortText);
                }
            }
        }
        
        //
        $priceText = $this->request->get("gia");
        if(!empty($priceText)) {
            $base = NUMBER_THOUSAND; // Mặc định là 1 ngàn
            if(App::contain($priceText, "ty")) {
                $base = NUMBER_BILLION; // Chuyển sang mặc định là 1 tỷ
            } else if(App::contain($priceText, "trieu")) {
                $base = NUMBER_MILLION; // Chuyển sang mặc định là 1 triệu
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
        
		$options->listingTypeList = '1';
        
		$dataPost = new stdClass();
		$dataPost->filter = $options;
		$dataPost->additional = new stdClass();
		$dataPost->additional->paging = new stdClass();
		$dataPost->additional->paging->limit = 48;
		$dataPost->additional->paging->page = 1;
		$dataPost->additional->ordering = new stdClass();
		$dataPost->additional->ordering->name = null;
		$dataPost->additional->ordering->operator = null;
		$dataPost->additional->ordering->orderType = $this->view->orderType;
        
		$result = Listing::SearchListing($dataPost)->data;
		$this->view->listings = $result->list;
		$this->view->total = $result->totalItems;
        //
        if(($options->districtIds) == '1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24'){
            $options->districtIds = '';
        }
        $districtName = 'Hồ Chí Minh';
        foreach ($this->view->districtspop as $key => $val){
            if($options->districtIds == $val->districtId){
                $districtName = $val->districtName;
                break;
            }
        }
        $this->view->districtName = $districtName;
        $this->view->options = $options;
	}

	public function thankyouAction()
    {
        if(strpos($_SERVER['HTTP_REFERER'], '/thue-nha-sieu-toc') == false){
            return $this->page_404();
        }
        
        $photo = '/assets/landing-pages/fast/images/leasing.jpg';
		$this->view->pageInfo = (object) array(
			"title" => "Cho Thuê Nhà Riêng - Nhà Nguyên Căn Tp.HCM Vị Trí Đẹp Giá Tốt",
			"description" => "Danh sách 16.000 nhà riêng, nhà nguyên căn, chung cư đang cho thuê tại TpHcm. Nhiều diện tích, mức giá để lựa chọn. Dễ dàng tìm được nhà ưng ý trong 48h",
			"photo"     => $photo
		);
        $this->view->setLayout('fast/thankyou');
		$this->view->pick('fast/thankyou');
        if (IS_MOBILE) {
            $this->view->device = 'page-mobile';
            if (IS_IPAD)
                $this->view->device = 'page-ipad';
            $this->view->setLayout('fast/thankyou');
        }
    }
    
    public function thankyoubuyAction()
    {
        if($_SERVER['HTTP_REFERER'] != 'https://vietnamgroove.vn/mua-nha-nhu-y'){
            return $this->page_404();
        }
        
        $photo = '/assets/modules/landingpages-mkt/buy/images/share-social.jpg';
		$this->view->pageInfo = (object) array(
			"title" => "Mua Nhà Như Ý - An Toàn - Nhanh Chóng Và Dễ Dàng Với vietnamgroove",
			"description" => "Hơn 16.000 nhà riêng, căn hộ, chung cư đã được thẩm định, thông tin pháp lý rõ ràng và sẵn sàng giao dịch tại vietnamgroove. Xem Ngay",
			"photo"     => $photo
		);
        $this->view->setLayout('fast/thankyoubuy');
		$this->view->pick('fast/thankyoubuy');
        if (IS_MOBILE) {
            $this->view->device = 'page-mobile';
            if (IS_IPAD)
                $this->view->device = 'page-ipad';
            $this->view->setLayout('fast/thankyoubuy');
        }
    }
    
    public function appAction()
	{
		if (IS_MOBILE) {
			$this->view->device = 'page-mobile';
			if (IS_IPAD)
				$this->view->device = 'page-ipad';
			$this->view->setLayout('fast/fast-app');
		}
	}
}
