require("./config_css_page");

CSS_DESKTOP_DEST = "./public/assets/css/app";
CSS_MOBILE_DEST = "./public/assets/css/app/mobile";

const COMMON_SCRIPTS = [
    // LOAD THƯ VIỆN BÊN NGOÀI
    './public/assets/css/google-font.css',
    './public/assets/css/font-awesome.min.css',
    './public/assets/css/select2.min.css'
];

const COMMON_SCRIPTS_FULL = [
    // LOAD THƯ VIỆN BÊN NGOÀI
    './public/assets/bootstrap/css/bootstrap.min.css',
    './public/assets/bootstrap/css/bootstrap-datepicker.min.css',
    './public/assets/bootstrap/css/bootstrap-datetimepicker.min.css',
    './public/assets/plugins/owlcarousel2/owl.theme.default.min.css',
    './public/assets/plugins/owlcarousel2/owl.carousel.min.css',
    './public/assets/plugins/bxslider/jquery.bxslider.min.css'

];

const COMMON_DESKTOP = [
    './public/assets/bootstrap/css/bootstrap-datepicker.min.css',
    './public/assets/bootstrap/css/bootstrap-datetimepicker.min.css',
    './public/assets/plugins/bxslider/jquery.bxslider.min.css',
    './public/assets/css/bootstrap-slider.min.css',
    './public/assets/plugins/jquery-multiselect/jquery.multiselect.css',
    // LOAD vietnamgroove CODE
    './public/assets/css/modal-popup.css',
    './public/assets/css/simple-sidebar.css',
    './public/assets/css/taggle.min.css',
    './public/assets/plugins/ion.rangeSlider-master/ion.rangeSlider.min.css',
    './public/assets/css/main-pc.css',
    './public/assets/css/modal-popup-rewrite-mango.css',
    './public/assets/css/header-footer-desktop-v4.css'
];

const COMMON_MOBILE = [
    // LOAD THƯ VIỆN BÊN NGOÀI
    './public/assets/modules/mobile-search-results/search-results-mobile.css',
    './public/assets/css/bl-listing-mobile.css',
    './public/assets/css/bl-listing-mobile-new.css',
    './public/assets/css/header-footer-mobile-v4.css',
    './public/assets/css/simple-sidebar-mobile.css',
    './public/assets/css/jquery.mmenu.all.css',
    './public/assets/css/taggle.min.css',
    './public/assets/css/modal-popup-mobile.css',
    './public/assets/bootstrap/css/bootstrap-timepicker.min.css',
	'./public/assets/plugins/ion.rangeSlider-master/ion.rangeSlider.min.css',
	'./public/assets/plugins/jquery-multiselect/jquery.multiselect.css',
    './public/assets/css/main-mobile.css',
    './public/assets/css/modal-popup-mango.css'
];


return CSS_CONFIG = {
    "CSS_PAGES": {
        'COMMONS': COMMON_SCRIPTS,
        'COMMONS_FULL': COMMON_SCRIPTS_FULL,
        'COMMON_DESKTOP': COMMON_DESKTOP,
        'COMMON_MOBILE': COMMON_MOBILE,
        'PAGES': CSS_PAGES
    }
};