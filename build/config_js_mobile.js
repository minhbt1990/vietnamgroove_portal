return MOBILE_JS_PAGES = {
    'home_page' : {
		output: 'home',
		pageScripts: [
			'./public/assets/modules/mobile-home/homemobile-v4.js',
			'./public/assets/js/BuyRentProjectContentLoader.js'
		],
        excludeScripts: [
            './public/assets/js/common/mycollection.js',
            './public/assets/js/common/myuser.js',
            "./public/assets/plugins/moment/moment.js",
            './public/assets/js/jquery.mask.js',
            "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-timepicker.min.js"
        ]
    },
    'home_page_logined' : {
		output: 'home-logined',
		pageScripts: [
			'./public/assets/modules/mobile-home/homemobile-v4.js',
			'./public/assets/js/BuyRentProjectContentLoader.js'
		],
        excludeScripts: [
            './public/assets/js/common/myuser.js',
            "./public/assets/plugins/moment/moment.js",
            './public/assets/js/jquery.mask.js',
            "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-timepicker.min.js"
        ]
    },
    'listing_detail': {
        output: 'listing-detail',
        pageScripts: [
            "./public/assets/js/common/compare-new.js",
            "./public/assets/plugins/fancybox/jquery.fancybox.min.js",
            './public/assets/js/ListingByLocationLoader.js',
            "./public/assets/modules/mobile-detail/detailmobile-v4.js",
            "./public/assets/modules/mobile-detail/improve-pricing.js",
            "./public/assets/modules/mobile-detail/so-sanh-detail.js",
            './public/assets/bootstrap/js/bootstrap-datepicker.min.js',
            './public/assets/bootstrap/js/bootstrap-timepicker.min.js'
        ],
        excludeScripts: [
            './public/assets/js/common/myuser.js',
            './public/assets/js/common/mycollection.js',
            //'./public/assets/plugins/moment/moment.js',
            "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js"
        ]
    },
    'listing_detail_pricing': {
		output: 'listing-detail-pricing',
		pageScripts: [
            "./public/assets/js/common/compare-new.js",
            "./public/assets/modules/landingpages-mkt/pricing/pc/js/chart.js",
			"./public/assets/plugins/fancybox/jquery.fancybox.min.js",
            //'./public/assets/plugins/moment/moment.js',
			'./public/assets/js/ListingByLocationLoader.js',
			"./public/assets/modules/mobile-detail/detailmobile-v4.js",
            "./public/assets/modules/mobile-detail/improve-pricing.js",
            "./public/assets/modules/mobile-detail/so-sanh-detail.js",
            './public/assets/bootstrap/js/bootstrap-datepicker.min.js',
            './public/assets/bootstrap/js/bootstrap-timepicker.min.js'
        ],
        excludeScripts: [
            './public/assets/js/common/myuser.js',
            './public/assets/js/common/mycollection.js',
            "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js"
        ]
	},
    'listing_detail_logined': {
		output: 'listing-detail-logined',
		pageScripts: [
            "./public/assets/js/common/compare-new.js",
            "./public/assets/modules/landingpages-mkt/pricing/pc/js/chart.js",
			"./public/assets/plugins/fancybox/jquery.fancybox.min.js",
			'./public/assets/js/ListingByLocationLoader.js',
			"./public/assets/modules/mobile-detail/detailmobile-v4.js",
            "./public/assets/modules/mobile-detail/improve-pricing.js",
            "./public/assets/modules/mobile-detail/so-sanh-detail.js"
        ],
        excludeScripts: [
            './public/assets/js/common/myuser.js',
            "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js"
        ]
	},
    'search': {
		output: 'search',
		pageScripts:[
            "./public/assets/modules/mobile-search/searchmobile-v4.js"
        ]
	},
    'search-listing-city': {
		output: 'search-listing-city',
		pageScripts:[
            "./public/assets/js/common/compare-new.js",
            "./public/assets/modules/mobile-search/search-listing-city.js",
            "./public/assets/modules/mobile-search/so-sanh-search.js"
        ],
        excludeScripts: [
            // "./public/assets/js/common/script_owl.js",
            // './public/assets/plugins/owlcarousel2/owl.carousel.js',
            "./public/assets/plugins/moment/moment.js",
            //'./public/assets/js/jquery.mask.js',
            "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-timepicker.min.js"
        ]
	},
    'search-listing-city-slug': {
		output: 'search-listing-city-slug',
		pageScripts:[
            "./public/assets/js/common/compare-new.js",
            "./public/assets/modules/mobile-search/search-listing-city-slug.js",
            "./public/assets/modules/mobile-search/so-sanh-search.js"
        ],
        excludeScripts: [
            // "./public/assets/js/common/script_owl.js",
            // './public/assets/plugins/owlcarousel2/owl.carousel.js',
            "./public/assets/plugins/moment/moment.js",
            //'./public/assets/js/jquery.mask.js',
            "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-timepicker.min.js"
        ]
	},
    'search-project-city': {
		output: 'search-project-city',
		pageScripts:[
            "./public/assets/modules/mobile-search/search-project-city.js"
        ],
        excludeScripts: [
            "./public/assets/plugins/moment/moment.js",
            //'./public/assets/js/jquery.mask.js',
            "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-timepicker.min.js"
        ]
	},
    'search-project-city-district': {
		output: 'search-project-city-district',
		pageScripts:[
            "./public/assets/modules/mobile-search/search-project-city-district.js"
        ],
        excludeScripts: [
            "./public/assets/plugins/moment/moment.js",
            //'./public/assets/js/jquery.mask.js',
            "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-timepicker.min.js"
        ]
    },
    'du-an': {
		output: 'du-an',
		pageScripts: [
			"./public/assets/plugins/fancybox/jquery.fancybox.min.js",
			'./public/assets/js/ListingDetailProject.js',
            "./public/assets/modules/du-an/mobile-du-an-v4.js"
        ],
        excludeScripts: [
            "./public/assets/plugins/moment/moment.js",
            './public/assets/js/jquery.mask.js',
            "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-timepicker.min.js"
        ]
    },
    'loai-du-an' : {
		output: 'loai-du-an',
		pageScripts: [
			'./public/assets/modules/type-project/type-project-mobile.js'
        ],
        excludeScripts: [
            "./public/assets/plugins/moment/moment.js",
            './public/assets/js/jquery.mask.js',
            "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-timepicker.min.js"
        ]
    },
    'yeu-thich': {
		output: 'yeu-thich',
		pageScripts: [
            "./public/assets/modules/mobile-yeuthich/yeu-thich-v4.js"
        ],
        excludeScripts: [
            './public/assets/js/jquery.mask.js',
            "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js"
        ]
	},
    'dang-tin-ban-nha': {
		output: 'dang-tin-ban-nha',
		pageScripts: [
            "./public/assets/plugins/autocomplete/jquery.auto-complete.min.js",
            "./public/assets/modules/mobile-dang-tin/mobile-dang-tin-ban-nha.js"
        ],
        excludeScripts: [
            "./public/assets/plugins/moment/moment.js",
            "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-timepicker.min.js"
        ]
	},
	'confirm_acount': {
		output: 'confirm_acount',
		pageScripts: [
			'./public/assets/modules/authen/confirm_acount.js'
			],
		version: '1.0'
	},
	'confirm_otp': {
		output: 'confirm_otp',
		pageScripts: [
			'./public/assets/modules/authen/confirm_otp.js'
		]
	},
    'landing': {
		output: 'landing',
		pageScripts: [
            "./public/assets/plugins/template7/template7.min.js",
            "./public/assets/modules/mobile-landing/landingmobile.js"
        ]
	},
    'ban': {
		output: 'sale',
		pageScripts: [
			"./public/assets/modules/mobile-sale/salemobile.js"
		],
		version: '1.0'
	},
    'moi_gioi': {
		output: 'moi-gioi',
		pageScripts: [
			"./public/assets/modules/mobile-moigioi/mobile-moi-gioi.js"
		]
	},
	'services': {
		output: 'services',
		pageScripts: [
			"./public/assets/modules/mobile-dichvu/dich-vu.js"
		]
	},
    'lien-he': {
		output: 'lien-he',
		pageScripts: [
			"./public/assets/modules/lien-he/lien-he.js"
		]
	},
    'diem-giao-dich': {
		output: 'trade-center',
		pageScripts: [
			'./public/assets/modules/trade-center/trade-center-mobile.js'
		]
	},
    'gioi-thieu': {
		output: 'gioi-thieu',
		pageScripts: [
            './public/assets/js/readmore.min.js',
            './public/assets/modules/mobile-about/about.js'
        ]
	},
    'nghe-nghiep': {
		output: 'nghe-nghiep',
		pageScripts: [
			"./public/assets/modules/mobile-nghenghiep/nghe-nghiep.js"
		]
	},
    'tro-giup': {
		output: 'tro-giup',
		pageScripts: [
			'./public/assets/modules/mobile-trogiup/mobile-trogiup.js'
		]
	},
    'reset-pass': {
		output: 'reset-pass',
		pageScripts: [
			'./public/assets/modules/reset-pass/reset-pass-mobile.js'
			
		]
	},
    'training': {
		output: 'training',
		pageScripts: [
            "./public/assets/modules/training/training-mobile.js"
        ]
	},
    'tai-khoan': {
		output: 'my-account',
		pageScripts: [
            "./public/assets/plugins/selectize.js/dist/js/standalone/selectize.min.js",
            "./public/assets/modules/myaccount/my-account-mobile.js"
        ]
	},
    'tin-dang': {
		output: 'mylisting',
		pageScripts: [
			'./public/assets/modules/mylisting/mylisting-mobile.js'
		]
	},
    'bo-suu-tap': {
		output: 'mycollection',
		pageScripts: [
            './public/assets/bootstrap/js/bootstrap-datepicker.min.js',
            './public/assets/bootstrap/js/bootstrap-timepicker.min.js',
			'./public/assets/modules/mycollection/mobile/mycollection-mobile.js'
		]
	},
    'chinh-sach-bao-mat': {
		output: 'chinh-sach-bao-mat',
		pageScripts: [
			"./public/assets/modules/mobile-moigioi/mobile-moi-gioi.js"
		]
	},
    'landingpage': {
		output: 'landingpage',
		pageScripts: [
			"./public/assets/modules/mobile-landingpage/landingpage.js"
		]
	},
    'airport': {
		output: 'airport',
		pageScripts: [
			"./public/assets/modules/nha-gan-san-bay/js/airport.mobile.js"
		]
	},
    'vietnamgrooveeasy': {
		output: 'vietnamgrooveeasy',
		pageScripts: [
			"./public/assets/modules/vietnamgrooveeasy/vietnamgrooveeasy.js"
		]
	},
    'toplisting': {
		output: 'toplisting',
		pageScripts: [
            "./public/assets/plugins/fancybox/jquery.fancybox.min.js",
            "./public/assets/modules/landingpages-mkt/toplisting/toplisting.js"
        ]
	},
    'uudai': {
		output: 'uudai',
		pageScripts: [
			"./public/assets/modules/landingpages-mkt/uudai/uudai.js"
		]
	},
	'manageCutomer': {
		output: 'manage-cutomer',
		pageScripts: [
            "./public/assets/modules/managecustomer/loader.js",
            "./public/assets/modules/managecustomer/managecustomer.js"
        ]
	},
    'thank-you': {
		output: 'thank-you',
		pageScripts: [
			"./public/assets/modules/mobile-thankyou/thankyou-v4.js"
		]
	},
    'chi-tiet-bo-suu-tap': {
		output: 'chi-tiet-bo-suu-tap',
		pageScripts: [
            './public/assets/modules/mycollection/mobile/detail.js'
        ]
	},
    'bdsdq': {
		output: 'bdsdq',
		pageScripts: [
            "./public/assets/js/readmore.min.js",
            './public/assets/modules/landingpages-mkt/real_estate_private/mobile-docquyen.js'
        ]
	},
    'no-script': {
		output: 'no-script',
		pageScripts: []
	},
    'dieu-khoan': {
		output: 'dieu-khoan',
		pageScripts: [
			'./public/assets/modules/mobile-moigioi/mobile-moi-gioi.js'
		]
	},
    'chinh-sua-tin-dang': {
		output: 'chinh-sua-tin-dang',
		pageScripts: [
            "./public/assets/plugins/autocomplete/jquery.auto-complete.min.js",
            './public/assets/modules/mylisting/editlisting-mobile.js'
        ]
	},
    'chinh-sua-tin-dang-chu-nha': {
		output: 'chinh-sua-tin-dang-chu-nha',
		pageScripts: [
            "./public/assets/plugins/autocomplete/jquery.auto-complete.min.js",
            './public/assets/modules/mylisting/editlistingowner-mobile.js'
        ]
	},
    'bds2019': {
		output: 'bds2019',
		pageScripts: [
            './public/assets/modules/landingpages-mkt/bds2019/bds2019.js'
        ]
	},
    'tap': {
		output: 'tap',
		pageScripts: [
            "./public/assets/modules/landingpages-mkt/tap/mobile-tap.js"
        ]
	},
    'bo-tim-kiem' : {
		output: 'bo-tim-kiem',
		pageScripts: [
			'./public/assets/modules/bo-tim-kiem/bo-tim-kiem-mobile.js'
		]
	},
    'share' : {
		output: 'share',
		pageScripts: [
			'./public/assets/modules/share/share-mobile.js'
		]
	},
    'setting-noti': {
		output: 'setting-noti',
		pageScripts: [
            "./public/assets/modules/setting-noti/setting-noti-mobile.js"
        ]
	},
    'list-apartments': {
		output: 'list-apartments',
		pageScripts: [
            "./public/assets/js/common/compare-new.js",
			"./public/assets/plugins/fancybox/jquery.fancybox.min.js",
			'./public/assets/js/ListingDetailProject.js',
            "./public/assets/modules/list-apartments/list-apartments-mobile.js",
            "./public/assets/modules/mobile-search/so-sanh-search.js"
        ],
        excludeScripts: [
            "./public/assets/plugins/moment/moment.js",
            './public/assets/js/jquery.mask.js',
            "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-timepicker.min.js"
        ]
    },
    'du-an-noi-bat': {
		output: 'du-an-noi-bat',
		pageScripts: [
			"./public/assets/plugins/fancybox/jquery.fancybox.min.js",
            "./public/assets/modules/du-an-noi-bat/du-an-noi-bat-mobile.js"
        ],
        excludeScripts: [
            "./public/assets/plugins/moment/moment.js",
            './public/assets/js/jquery.mask.js',
            "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-timepicker.min.js"
        ]
    },
    'so-sanh': {
		output: 'so-sanh',
		pageScripts: [
            "./public/assets/js/common/compare-new.js",
            "./public/assets/modules/so-sanh/so-sanh-mobile.js"
        ],
        excludeScripts: [
            "./public/assets/plugins/moment/moment.js",
            './public/assets/js/jquery.mask.js',
            "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-timepicker.min.js"
        ]
    },
    'quy-hoach': {
		output: 'quy-hoach',
		pageScripts: [
            "./public/assets/modules/quy-hoach/quy-hoach-mobile.js"
        ],
        excludeScripts: [
            "./public/assets/plugins/moment/moment.js",
            './public/assets/js/jquery.mask.js',
            "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-timepicker.min.js"
        ]
    }
};