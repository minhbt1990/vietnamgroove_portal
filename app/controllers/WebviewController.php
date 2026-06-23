<?php
use Phalcon\Mvc\View;
class WebviewController extends ControllerBase {

    public function initialize() {
        parent::initialize();
    }
    
    public function sellerReportAction($listingid)
    {
        if (IS_MOBILE) {
            $this->view->device = 'page-mobile';
        } else if (IS_IPAD){
            $this->view->device = 'page-ipad';
        } else {
            $this->view->device = 'page-desktop';
        }
        
        $this->view->setLayout('webview/seller_report');
    }
}