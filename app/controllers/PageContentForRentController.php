
<?php

use Phalcon\Mvc\View;
class PageContentForRentController extends ControllerBase
{
    protected $pageViewServices = null;

    public function initialize() {
        parent::initialize();
        $this->pageViewServices = new PageViewServices($this);
    }

    public function rentAction()
    {
        if(IS_MOBILE){
			$dataPost = new stdClass();
			$dataPost->filter = new stdClass();
            $dataPost->additional = new stdClass();
            $dataPost->additional->paging = new stdClass();
			$dataPost->additional->ordering = new stdClass();
			
            $dataPost->filter->listingTypeList = 2;
            $dataPost->filter->propertyList = '1,2';
            $dataPost->filter->latitude = null;
            $dataPost->filter->longitude = null;
            $dataPost->additional->paging->limit = 10;
            $dataPost->additional->paging->page = 1;
            $dataPost->additional->ordering->name = null;
            $dataPost->additional->ordering->operator = null;
            $dataPost->additional->ordering->orderType = 5;

            $respones = Listing::GetHomeListings($dataPost);
            if($respones->result){
                $this->view->listings = $respones->data->list;
            }
        }
        
        $this->pageViewServices->pickView();
    }
    
    public function projectAction()
    {
        if(IS_MOBILE){
			$dataPost = new stdClass();
			$dataPost->filter = new stdClass();
            $dataPost->additional = new stdClass();
            $dataPost->additional->paging = new stdClass();
			$dataPost->additional->ordering = new stdClass();
			
            $dataPost->filter->listingTypeList = '1,2';
            $dataPost->filter->propertyList = '1,2,11,13,8,14';
            $dataPost->filter->latitude = null;
            $dataPost->filter->longitude = null;
            
            $dataPost->additional->paging->limit = 10;
            $dataPost->additional->paging->page = 1;
            $dataPost->additional->ordering->name = null;
            $dataPost->additional->ordering->operator = null;
            $dataPost->additional->ordering->orderType = null;
            
            $respones = Listing::GetHomeProjectListings($dataPost);
            if($respones->result){
                $this->view->listings = $respones->data->list;
            }
        }
        
        $this->pageViewServices->pickView();
    }

}    