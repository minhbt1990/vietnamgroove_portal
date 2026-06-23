<?php
use Phalcon\Mvc\View;
class PromotionController extends ControllerBase {

    public function initialize() {
        parent::initialize();
    }
    public function promoAction()
    {
        $photo = '/assets/landing-pages/promo/images/og.jpg';
		$this->view->pageInfo = (object) array(
			"title" => "Quay số trúng thưởng cùng vietnamgroove, thuê nhà một năm miễn phí",
			"description" => "Đăng ký chương trình quay số trúng thưởng tại vietnamgroove, nhận ngay thông tin 10 căn hộ phù hợp với bạn. Và có cơ hội trúng thưởng 12 tháng thuê nhà miễn phí.",
			"photo"     => $photo
		);
        $this->view->setLayout('promo/promo');
        $this->view->pick('promo/promo');
        if (IS_MOBILE) {
            $this->view->device = 'page-mobile';
            if (IS_IPAD){
                $this->view->device = 'page-ipad';
            }
            $this->view->setLayout('promo/promo_mobile');
        }
	}
	
	public function thankyouAction()
    {
        $photo = '/assets/landing-pages/promo/images/og.jpg';
		$this->view->pageInfo = (object) array(
			"title" => "Quay số trúng thưởng cùng vietnamgroove, thuê nhà một năm miễn phí",
			"description" => "Đăng ký chương trình quay số trúng thưởng tại vietnamgroove, nhận ngay thông tin 10 căn hộ phù hợp với bạn. Và có cơ hội trúng thưởng 12 tháng thuê nhà miễn phí.",
			"photo"     => $photo
		);
        $this->view->setLayout('promo/thankyou');
		$this->view->pick('promo/thankyou');
        if (IS_MOBILE) {
            $this->view->device = 'page-mobile';
            if (IS_IPAD)
                $this->view->device = 'page-ipad';
            $this->view->setLayout('promo/thankyou');
        }
    }
    
    public function appAction()
    {
        $photo = '/assets/landing-pages/promo/images/og.jpg';
		$this->view->pageInfo = (object) array(
			"title" => "Quay số trúng thưởng cùng vietnamgroove, thuê nhà một năm miễn phí",
			"description" => "Đăng ký chương trình quay số trúng thưởng tại vietnamgroove, nhận ngay thông tin 10 căn hộ phù hợp với bạn. Và có cơ hội trúng thưởng 12 tháng thuê nhà miễn phí.",
			"photo"     => $photo
		);
        if (IS_MOBILE) {
            $this->view->device = 'page-mobile';
            if (IS_IPAD){
                $this->view->device = 'page-ipad';
            }
            $this->view->setLayout('promo/promo_app');
        }
	}
    
    public function juridicalAction(){
        $this->setPageCss('dich_vu.css');
        if (IS_MOBILE) {
            $this->view->device = 'page-mobile';
            if (IS_IPAD){
                $this->view->device = 'page-ipad';
            }
            $this->view->setLayout('promo/juridical');
        }
    }
    
    public function zoningAction(){
        $this->setPageCss('dich_vu.css');
        if (IS_MOBILE) {
            $this->view->device = 'page-mobile';
            if (IS_IPAD){
                $this->view->device = 'page-ipad';
            }
            $this->view->setLayout('promo/zoning');
        }
    }
    
    public function loanAction(){
        $this->setPageCss('dich_vu.css');
        if (IS_MOBILE) {
            $this->view->device = 'page-mobile';
            if (IS_IPAD){
                $this->view->device = 'page-ipad';
            }
            $this->view->setLayout('promo/loan');
        }
    }
    
    public function payAction(){
        $this->setPageCss('dich_vu.css');
        if (IS_MOBILE) {
            $this->view->device = 'page-mobile';
            if (IS_IPAD){
                $this->view->device = 'page-ipad';
            }
            $this->view->setLayout('promo/pay');
        }
    }
}