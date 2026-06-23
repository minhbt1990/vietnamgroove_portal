require("./config_js_desktop");
require("./config_js_mobile");


JS_DESKTOP_DEST = "./public/assets/js/app";
JS_MOBILE_DEST = "./public/assets/js/app/mobile";
const COMMONS_SCRIPTS = [
		// LOAD THƯ VIỆN BÊN NGOÀI
		'./public/assets/js/jquery.js',
        "./public/assets/plugins/moment/moment.js",
        "./public/assets/plugins/moment/moment-with-locales.js",
		'./public/assets/js/jquery.mask.js',
//		"./public/assets/js/common/dataLayer.js",
        "./public/assets/bootstrap/js/bootstrap.min.js",
        "./public/assets/plugins/bootstrapValidator/bootstrapValidator.js",
        "./public/assets/js/select2.min.js",
        "./public/assets/plugins/bxslider/jquery.bxslider.min.js",
        "./public/assets/plugins/owlcarousel2/owl.carousel.js",
        "./public/assets/js/common/imagesloaded.pkgd.min.js",
        "./public/assets/plugins/jquery.query/jquery.query.js",
        "./public/assets/plugins/slider/bootstrap-slider.min.js",
        "./public/assets/js/taggle.min.js",
        "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
        "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js",
        "./public/assets/bootstrap/js/bootstrap-timepicker.min.js",
        "./public/assets/js/common/message.js",
        "./public/assets/js/jquery.lazy.min.js",
        './public/assets/plugins/jquery-multiselect/jquery.multiselect.js',
        "./public/assets/js/common/script-pc.js",
        "./public/assets/js/common/script_owl-pc.js",
        "./public/assets/plugins/ion.rangeSlider-master/ion.rangeSlider.min.js",
        // LOAD vietnamgroove CODE
		"./public/assets/js/common/App.UI.js",
		'./public/assets/js/common/App.Feature.js',
        "./public/assets/js/common/Utils.js",
        "./public/assets/js/common/utils-desktop-v4.js",
        "./public/assets/js/common/Cart.js",
        "./public/assets/js/common/mycollection.js",
        "./public/assets/js/common/authen.js",
        "./public/assets/js/common/searchkeyword.js",
        "./public/assets/js/common/myuser.js"
];

const COMMONS_MOBILE_SCRIPTS = [
    // // LOAD THƯ VIỆN BÊN NGOÀI
    './public/assets/js/jquery.min.js',
//    "./public/assets/js/common/dataLayer.js",
    "./public/assets/plugins/moment/moment.js",
    './public/assets/js/jquery.mask.js',
    // "./public/assets/plugins/moment/moment-with-locales.js",
    "./public/assets/plugins/jquery.query/jquery.query.js",
    "./public/assets/js/common/message.js",
    "./public/assets/js/jquery.lazy.min.js",
    "./public/assets/bootstrap-mobile/js/bootstrap.min.js",
    "./public/assets/plugins/bootstrapValidator/bootstrapValidator.js",
    "./public/assets/plugins/owlcarousel2/owl.carousel.js",
    "./public/assets/js/common/imagesloaded.pkgd.min.js",
    "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
    "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js",
	"./public/assets/bootstrap/js/bootstrap-timepicker.min.js",
	'./public/assets/plugins/jquery-multiselect/jquery.multiselect.js',
    "./public/assets/js/common/script-mobile.js",
    "./public/assets/js/common/script_owl.js",
    "./public/assets/plugins/ion.rangeSlider-master/ion.rangeSlider.min.js",
    
    // LOAD vietnamgroove CODE
    "./public/assets/js/common/App.UI.js",
    './public/assets/js/common/App.Feature.js',
    "./public/assets/js/common/Utils.js",
    "./public/assets/js/common/Cart.js",
    "./public/assets/js/common/utils-v4.js",
    "./public/assets/js/common/mycollection.js",
    "./public/assets/js/common/authen.js",
    "./public/assets/js/common/searchkeyword.js",
    "./public/assets/js/common/myuser.js",
    "./public/assets/js/common/SearchBarMobileNew.js"
];


return CONFIG = {
	"JS_PAGES": {
        'commons': COMMONS_SCRIPTS,
        'commons_mobile': COMMONS_MOBILE_SCRIPTS,
		'desktop': DESKTOP_JS_PAGES,
		'mobile': MOBILE_JS_PAGES
	}
};