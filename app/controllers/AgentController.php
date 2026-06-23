<?php
use Phalcon\Mvc\View;
class AgentController extends ControllerBase {

    public function initialize() {
        parent::initialize();
        // if (IS_MOBILE || IS_IPAD) {
        if (IS_MOBILE) {
            $this->view->device = 'page-mobile';
            if (IS_IPAD)
                $this->view->device = 'page-ipad';
            $this->view->setLayout("agent/mobile/" . $this->router->getActionName());
        } else {
            $this->view->setLayout("agent/".$this->router->getActionName());
        }
    }
    // Bán - chung cư căn hộ
    public function sellapartmentAction(){
        
    }
    // Bán - nhà riêng
    public function sellhomeAction(){
        
    }
    // Bán - đất nền : sellground
    public function sellgroundAction(){
        
    }
    // Thuê - để ở - chung cư căn hộ : rent_stay_apartment
    public function rentstayapartmentAction(){
        
    }
    // Thuê - để ở - nhà riêng : rent_stay_home
    public function rentstayhomeAction(){
        
    }
    // Thuê - để ở - biệt thự : rent_stay_villa
    public function rentstayvillaAction(){
        
    }
    // Thuê - để ở - phòng cho thuê : rent_stay_motel
    public function rentstaymotelAction(){
        
    }
    // Thuê - thương mại - văn phòng : rent_trade_office
    public function renttradeofficeAction(){
        
    }
    // Thuê - thương mại - mặt bằng : rent_trade_ground
    public function renttradegroundAction(){
        
    }
    // Thuê - thương mại - biệt thự : rent_trade_villa
    public function renttradevillaAction(){
        
    }
    // Thuê - thương mại - nhà riêng : rent_trade_home
    public function renttradehomeAction(){
        
    }
    //
}
