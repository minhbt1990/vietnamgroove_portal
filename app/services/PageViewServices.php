<?php
class PageViewServices{
    
    private $controller = null;
    private $router = null;
    private $view;
    private $viewName = "";
    private $viewPath = "";

    public function __construct($controller){
        $this->controller = $controller;
        $this->router = $controller->router;
        $this->view = $controller->view;
        $this->initViewPath();
        $this->viewName = $this->router->getActionName();
    }

    private function initViewPath(){
        $this->viewPath = $this->router->getControllerName()."/";
        if(IS_MOBILE){
            $this->viewPath .= "mobile/";
        }
    }

    public function setViewName($viewName){
        $this->viewName = $viewName;
        return $this;
    }

    public function setViewPath($path){
        $this->viewPath = $path;
        return $this;
    }

    public function pickView(){
        if(IS_MOBILE){
            $this->view->device='page-mobile';
        }else{
            if(IS_IPAD){
                $this->view->device='page-ipad';
            }
        }
        $this->view->pick($this->viewPath.$this->viewName);
    }


}