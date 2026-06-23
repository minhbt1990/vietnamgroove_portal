
<?php

use Phalcon\Mvc\View;
class ListingByLocationController extends ControllerBase
{
    protected $pageViewServices = null;

    public function initialize() {
        parent::initialize();
        $this->pageViewServices = new PageViewServices($this);
    }
    // buy
    public function buyAction()
    {
        $dataPost = $this->request->getJsonRawBody(false);

        $dataPostListing = new stdClass();
        $dataPostListing->filter = new stdClass();
        $dataPostListing->additional = new stdClass();
        $dataPostListing->additional->paging = new stdClass();
        $dataPostListing->additional->ordering = new stdClass();

        $dataPostListing->filter->listingTypeList = 1;
        $dataPostListing->filter->propertyList = '11,13,8,14';
        $dataPostListing->filter->latitude = $dataPost->lat;
        $dataPostListing->filter->longitude = $dataPost->long;
        $dataPostListing->additional->paging->limit = 10;
        $dataPostListing->additional->paging->page = 1;
        $dataPostListing->additional->ordering->name = null;
        $dataPostListing->additional->ordering->operator = null;
        $dataPostListing->additional->ordering->orderType = 5;
        
        $respones = Listing::GetHomeListings($dataPostListing);
        if($respones->result){
            $this->view->listings = $respones->data->list;
        }
        
        $this->pageViewServices->pickView();
    }

    // rent
    public function rentAction()
    {
        $dataPost = $this->request->getJsonRawBody(false);

        $dataPostListing = new stdClass();
        $dataPostListing->filter = new stdClass();
        $dataPostListing->additional = new stdClass();
        $dataPostListing->additional->paging = new stdClass();
        $dataPostListing->additional->ordering = new stdClass();

        $dataPostListing->filter->listingTypeList = 2;
        $dataPostListing->filter->propertyList = '1,2';
        $dataPostListing->filter->latitude = $dataPost->lat;
        $dataPostListing->filter->longitude = $dataPost->long;
        $dataPostListing->additional->paging->limit = 10;
        $dataPostListing->additional->paging->page = 1;
        $dataPostListing->additional->ordering->name = null;
        $dataPostListing->additional->ordering->operator = null;
        $dataPostListing->additional->ordering->orderType = 5;
        
        $respones = Listing::GetHomeListings($dataPostListing);
        if($respones->result){
            $this->view->listings = $respones->data->list;
        }
        
        $this->pageViewServices->pickView();
    }
    
    // project
    public function projectAction()
    {
        $dataPost = $this->request->getJsonRawBody(false);
        
        $dataPostListing = new stdClass();
        $dataPostListing->filter = new stdClass();
        $dataPostListing->additional = new stdClass();
        $dataPostListing->additional->paging = new stdClass();
        $dataPostListing->additional->ordering = new stdClass();

        $dataPostListing->filter->listingTypeList = '1,2';
        $dataPostListing->filter->propertyList = '1,2,11,13,8,14';
        $dataPostListing->filter->latitude = $dataPost->lat;
        $dataPostListing->filter->longitude = $dataPost->long;
        
        $dataPostListing->additional->paging->limit = 10;
        $dataPostListing->additional->paging->page = 1;
        $dataPostListing->additional->ordering->name = null;
        $dataPostListing->additional->ordering->operator = null;
        $dataPostListing->additional->ordering->orderType = null;
        
        $respones = Listing::GetHomeProjectListings($dataPostListing);
        if($respones->result){
            $this->view->listings = $respones->data->list;
        }
        
        $this->pageViewServices->pickView();
    }

    public function bdsforrentAction()
    {
        $dataPost = $this->request->getJsonRawBody(false);
        $dataPostListing = new stdClass();
        $dataPostListing->latitude = $dataPost->lat;
        $dataPostListing->longitude = $dataPost->long;
        $dataPostListing->languageCode = 'vi';
        $this->view->rentHomesLocation = Listing::getDataRentHome($dataPostListing)->data;
        $this->pageViewServices->pickView();
    }

    // same price listings
    public function samepriceAction()
    {
        $dataPost = $this->request->getJsonRawBody(false);
        
        $dataPostListing = new stdClass();
        $dataPostListing->filter = new stdClass();
        $dataPostListing->additional = new stdClass();
        $dataPostListing->additional->paging = new stdClass();
        $dataPostListing->additional->ordering = new stdClass();

        $dataPostListing->filter->listingId = $dataPost->listingId;
        $dataPostListing->filter->listingTypeList = $dataPost->listingTypeList;
        $dataPostListing->filter->propertyList = $dataPost->propertyList;

        $dataPostListing->filter->statusListing = $dataPost->statusListing;
        $dataPostListing->filter->cityIds = $dataPost->cityIds;
        $dataPostListing->filter->districtIds = $dataPost->districtIds;

        $dataPostListing->additional->paging->limit = 8;
        $dataPostListing->additional->paging->page = 1;

        $dataPostListing->additional->ordering->name = null;
        $dataPostListing->additional->ordering->operator = null;
        $dataPostListing->additional->ordering->orderType = 1;
        
        $respones = Listing::GetSamePriceListings($dataPostListing);
       
        if($respones->result){
            $this->view->listings = $respones->data->list;
        }
        
        $this->pageViewServices->pickView();
    }

    // same project listings
    public function sameprojectAction()
    {
        $dataPost = $this->request->getJsonRawBody(false);
        
        $dataPostListing = new stdClass();
        $dataPostListing->filter = new stdClass();
        $dataPostListing->additional = new stdClass();
        $dataPostListing->additional->paging = new stdClass();
        $dataPostListing->additional->ordering = new stdClass();

        $dataPostListing->filter->listingId = $dataPost->listingId;
        $dataPostListing->filter->listingTypeList = $dataPost->listingTypeList;
        $dataPostListing->filter->propertyList = $dataPost->propertyList;
        $dataPostListing->filter->projectId = $dataPost->projectId;

        $dataPostListing->additional->paging->limit = 8;
        $dataPostListing->additional->paging->page = 1;

        $dataPostListing->additional->ordering->name = null;
        $dataPostListing->additional->ordering->operator = null;
        $dataPostListing->additional->ordering->orderType = 1;
        
        $respones = Listing::GetSameProjectListings($dataPostListing);
      
        if($respones->result){
            $this->view->listings = $respones->data->list;
        }
        
        $this->pageViewServices->pickView();
    }

    // rent buy listings for detail project 
    public function rentBuyForDetailProjectAction($projectId, $listingTypeId)
    {
        if(IS_MOBILE){
            $respones = Listing::GetRentBuyListingsForDetailProject($projectId, $listingTypeId, 1, 3);
        } else {
            $respones = Listing::GetRentBuyListingsForDetailProject($projectId, $listingTypeId, 1, 12);
        }
        if($respones->result){
            $this->view->listings = $respones->data->list;
        }
        
        $this->pageViewServices->pickView();
    }

    // nearby listings for detail project
    public function nearbyForDetailProjectAction()
    {
        $dataPost = $this->request->getJsonRawBody(false);

        $dataPostListing = new stdClass();
        $dataPostListing->filter = new stdClass();
        $dataPostListing->additional = new stdClass();
        $dataPostListing->additional->paging = new stdClass();
        $dataPostListing->additional->ordering = new stdClass();        

        $dataPostListing->filter->projectId = $dataPost->projectId;

        $dataPostListing->additional->paging->limit = 3;
        $dataPostListing->additional->paging->page = 1;

        $dataPostListing->additional->ordering->name = null;
        $dataPostListing->additional->ordering->operator = null;
        $dataPostListing->additional->ordering->orderType = 5;

        $respones = Listing::GetNearbyListingsForDetailProject($dataPostListing);
        
        if($respones->result) {
            $this->view->listings = $respones->data->list;
        }
        
        $this->pageViewServices->pickView();
    }

    public function moreFeatureProjectsAction($page) {
        $listingTypeId = 99;
        $limit = 2;
        $dataPost = new stdClass();
        $dataPost->filter = new stdClass();
        $dataPost->additional = new stdClass();
        $dataPost->additional->paging = new stdClass();
        $dataPost->additional->ordering = new stdClass();
        $dataPost->additional->paging->subLimit = 6;
        $dataPost->additional->paging->subPage = 1;
        $dataPost->additional->paging->limit = $limit;
        $dataPost->additional->paging->page = $page;
        $dataPost->additional->ordering->name = null;
        $dataPost->additional->ordering->operator = null;
        // Order type is 10, that mean we are fetching the projects which have most listings.
        // This parameter's value is new in backend side.
        $dataPost->additional->ordering->orderType = 10;
        
        $this->view->dataPost = $dataPost;
        $result =  Listing::GetHomeProjectListings($dataPost)->data;
        $this->view->projects = $result->list;
        $this->view->totalPages = $result->totalPages;
        $this->view->total = $result->totalItems;
        $this->view->listingTypeId = $listingTypeId;
        $this->view->listingTypeIdSearch = $listingTypeId;
        $this->view->propertyTypeIdSearchKeyword = 99;
        $this->pageViewServices->pickView();
    }
}    