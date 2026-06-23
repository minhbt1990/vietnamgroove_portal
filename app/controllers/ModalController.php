<?php

class ModalController extends ControllerBase {

    public function initialize() {
        parent::initialize();
        $this->view->setLayout(null);
        if (IS_MOBILE) {
            $this->view->device = 'page-mobile';
            if (IS_IPAD)
                $this->view->device = 'page-ipad';
            if (file_exists(APP_PATH . "/views/modal/mobile/" . $this->router->getActionName() . ".volt")) {
                $this->view->pick("modal/mobile/" . $this->router->getActionName());
            }
        } else {
            $this->view->device='page-desktop';
        }
    }

    public function needHomeAction(){
    }

    public function commonsAction(){
        
    }
}