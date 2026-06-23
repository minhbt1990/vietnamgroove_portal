<?php
use Phalcon\Mvc\View;
use Phalcon\Session\Factory;

class AuthenController extends ControllerBase {

    public function initialize() {
        parent::initialize();
        // if (IS_MOBILE || IS_IPAD) {
        if (IS_MOBILE) {
            $this->view->device = 'page-mobile';
            if (IS_IPAD)
                $this->view->device = 'page-ipad';
            $this->view->setLayout('mobile');
            if (file_exists(APP_PATH . "/views/authen/mobile/" . $this->router->getActionName() . ".volt")) {
                $this->view->pick("authen/mobile/" . $this->router->getActionName());
            }
        }else{
            $this->view->setLayout("index");
            $this->view->pick("authen/".$this->router->getActionName());
        }
    }

    public function nologinAction(){
        $this->setPageCss('tac-vu-nguoi-dung.css');
        if($this->view->user)
            return $this->response->redirect('/', true, 301);
        $this->view->setLayout("mobile");
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/reset-pass-min.js?v=".VERSION);
        }
        
        $this->view->pick("authen/mobile/actionnologin");
    }

    public function registerUser(){
        Authen::register();
    }
    public function checkAcountAction(){

    }

    public function confirmAcountAction(){
        $this->setPageCss('confirm_acount.css');
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/confirm_acount-min.js?v=".VERSION);
        } else {
            // Desktop
            $this->assets->addJs("/assets/js/app/confirm_acount-min.js?v=".VERSION);
        }
    }

    public function confirmAcountEmailAction($token){
        $this->setPageCss('confirm_acount.css');
        $response = Authen::comfirmMail($token);
        if($response->result){
            if($response->data->notYetActivePhone){
                // Chưa xác nhận OTP
                $info_active = (object)[
                    'phone' =>$response->data->phone,
                    'email' =>$response->data->email
                ];
                $this->saveSession('info_active',$info_active);
                $this->response->redirect('/xac-nhan-tai-khoan',true);
            }else{
                $this->response->redirect('/#login',true);
            }
        } else{
            $this->view->data = $response;
        }
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/confirm_acount-min.js?v=".VERSION);
        } else {
            // Desktop
            $this->assets->addJs("/assets/js/app/confirm_acount-min.js?v=".VERSION);
        }
    }

    public function logoutAction(){
        if($this->infoUser){
            $this->session->remove('user');
        }
        if($this->sessionToken){
            $this->session->remove('sessionToken');
        }
        $this->response->redirect('/');
    }

    public function postOtpAction(){
        if ($this->request->isPost()) {
            $post = $this->request->getJsonRawBody(false);
            $response = Authen::confirmOtp($post);
            if($response->result ){
                $infoRegister = $this->session->get("info_active");
                $this->destroySession('info_active');
                if($infoRegister->userTypeId==4){
                    $this->response->redirect('/lich-huan-luyen');
                } else if($infoRegister->userTypeId==3){
                    $this->response->redirect('/#login');
                }
                return $this->setJsonResponse($response);
            }
        }
        $this->response->redirect('/');
    }

    public function confirmOtpAction(){
        $this->setPageCss('confirm_otp.css');
        if($this->session->has("info_active")){
            $this->view->info_active = json_encode($this->session->get('info_active'));
        }else{
            $this->response->redirect('/');
        }
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/confirm_otp-min.js?v=".VERSION);
        } else {
            // Desktop
            $this->assets->addJs("/assets/js/app/confirm_otp-min.js?v=".VERSION);
        }
    }

    public function resetpassAction($code){
        $this->setPageCss('reset-pass.css');
        $this->view->code = $code;
        if(IS_MOBILE){
            $this->assets->addJs("/assets/js/app/mobile/reset-pass-min.js?v=".VERSION);
        } else {
            $this->assets->addJs("/assets/js/app/reset-pass-min.js?v=".VERSION);
        }
    }


}