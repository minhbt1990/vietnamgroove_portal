<?php
use Phalcon\Mvc\View;
class PricingController extends ControllerBase {

    public function initialize() {
        parent::initialize();
    }
    
    public function cityAction($city)
    {
        $photo = '/assets/modules/landingpages-mkt/pricing/pc/images/share.jpg';
		$this->view->pageInfo = (object) array(
			"title" => "Dữ Liệu Giá Nhà Đất Tp Hồ Chí Minh Cập Nhật Tháng ". date('m/Y'),
			"description" => "Theo dõi và so sánh giá nhà đất Tp Hồ Chí Minh với hệ thống dữ liệu lớn nhất Việt Nam. Giúp đưa quyết định đầu tư và mua bán bđs chính xác",
			"photo"     => $photo
		);
        $params = $this->dispatcher->getParams();
        $pageInfo = Listing::GetChartInfo($params)->data;
        $this->view->pageSEO = $pageInfo;
        $this->view->haveResultData = 1;
        // List BĐS nổi bật
        $dataPostListingHot = new stdClass();
        $dataPostListingHot->cityId = $pageInfo->cityId;
        $dataPostListingHot->listingTypeId = 1;
        // response hot listing
        $listingsHot = Listing::GetHotListingPricingChart($dataPostListingHot,1,8);
        if($listingsHot->result){
            $this->view->listingsHot = $listingsHot->data->list;
        }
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
			
        //
        $this->view->setLayout('pricing/city');
        $this->view->pick('pricing/city');
        if (IS_MOBILE) {
            $this->view->device = 'page-mobile';
            if (IS_IPAD){
                $this->view->device = 'page-ipad';
            }
            $this->view->setLayout('pricing/city_mb');
        } else {
            $this->view->device='page-desktop';
        }

		$this->assets->addJs('/assets/modules/landingpages-mkt/pricing/pc/js/pricing-pc-city.js?v='.VERSION);
	}
    
    public function citySlugAction($city, $slug, $page = 1)
    {
        $photo = '/assets/modules/landingpages-mkt/pricing/pc/images/share.jpg';
		
        $params = $this->dispatcher->getParams();
        $pageInfo = Listing::GetChartInfo($params)->data;
        $this->view->pageSEO = $pageInfo;
        
        //streetsHaveMostListingsInDistrict, districtLatitude, districtLongitude
        
        // get all streets by district
        $s_wards = Listing::GetStreetsPricingChart($pageInfo->districtId);
		$this->view->s_wards = $s_wards->data;
				
		$channelsByType = Listing::GetChannelsByType('chart');
		if ($channelsByType->result) {
			$this->view->channelsByType = $channelsByType->data->list;
		}
        
        // List BĐS nổi bật
        $dataPostListingHot = new stdClass();
        $dataPostListingHot->cityId = $pageInfo->cityId;
        $dataPostListingHot->listingTypeId = 1;
        
        // kiểm tra xem slug là district hay street
        if($pageInfo->streetIds){
            // street
            $this->view->pageInfo = (object) array(
                "title" => "Dữ Liệu Giá Nhà Đất $pageInfo->streetName Cập Nhật Tháng ". date('m/Y'),
                "description" => "Theo dõi và so sánh giá nhà đất $pageInfo->streetName với hệ thống dữ liệu lớn nhất Việt Nam. Giúp đưa quyết định đầu tư và mua bán bđs chính xác",
                "photo"     => $photo
            );
            $this->view->setLayout('pricing/street');
            $this->view->pick('pricing/street');
            //Hot street
            $dataPostListingHot->districtId = $pageInfo->districtId;
            $dataPostListingHot->streetIds = implode(',', explode('_', $pageInfo->streetIds));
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
            //
            
            $this->assets->addJs('/assets/modules/landingpages-mkt/pricing/pc/js/pricing-pc-street.js?v='.VERSION);
        } else {
            // district
            $this->view->pageInfo = (object) array(
                "title" => "Dữ Liệu Giá Nhà Đất $pageInfo->districtName Cập Nhật Tháng ". date('m/Y'),
                "description" => "Theo dõi và so sánh giá nhà đất $pageInfo->districtName với hệ thống dữ liệu lớn nhất Việt Nam. Giúp đưa quyết định đầu tư và mua bán bđs chính xác",
                "photo"     => $photo
			);
			
            $this->view->setLayout('pricing/district');
            $this->view->pick('pricing/district');
            // Hot district
			$dataPostListingHot->districtId = $pageInfo->districtId;
			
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
        // response hot listing
        $listingsHot = Listing::GetHotListingPricingChart($dataPostListingHot,1,8);
        if($listingsHot->result){
            $this->view->listingsHot = $listingsHot->data->list;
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
                $this->view->setLayout('pricing/street_mb');
                $this->view->pick('pricing/street_mb');
            } else {
                // district
                $this->view->setLayout('pricing/district_mb');
                $this->view->pick('pricing/district_mb');
            }
        } else {
            $this->view->device='page-desktop';
        }
	}
    
    public function utilityAction(){
        $this->view->pageInfo = (object) array(
            "title" => "Đánh Giá Điểm Tiện Ích Khu Vực - Công Cụ Độc Quyền Của vietnamgroove",
            "description" => "Công cụ cho phép người dùng có cái nhìn chuyên sâu hơn về các tiện ích xung quanh của mỗi BĐS. Giúp đưa ra quyết định sáng suốt hơn khi tìm mua / thuê nhà"
        );
        $this->view->setLayout('utility/utility');
        $this->view->pick('utility/utility');
    }
    
    public function appCityAction($city)
    {
        $params = $this->dispatcher->getParams();
        $pageInfo = Listing::GetChartInfo($params)->data;
        $this->view->pageSEO = $pageInfo;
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
	}
    
    public function appCitySlugAction($city, $slug, $page = 1)
    {
        $params = $this->dispatcher->getParams();
        $pageInfo = Listing::GetChartInfo($params)->data;
        $this->view->pageSEO = $pageInfo;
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
            //
            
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
    
    public function appScoreCitySlugAction($city, $slug, $page = 1)
    {
        $params = $this->dispatcher->getParams();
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
	}
}