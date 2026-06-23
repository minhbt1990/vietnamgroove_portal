return DESKTOP_JS_PAGES = {
	'home_page' : {
		output: 'home',
		pageScripts: [
            "./public/assets/js/common/SearchBarDesktopHome.js",
			'./public/assets/modules/homepage/homepage-v4.js'
        ],
        excludeScripts: [
            './public/assets/js/common/mycollection.js',
            './public/assets/js/common/myuser.js',
            "./public/assets/plugins/moment/moment.js",
            "./public/assets/plugins/moment/moment-with-locales.js",
            './public/assets/js/jquery.mask.js',
            "./public/assets/js/select2.min.js",
            "./public/assets/plugins/bxslider/jquery.bxslider.min.js",
            "./public/assets/plugins/slider/bootstrap-slider.min.js",
            "./public/assets/js/taggle.min.js",
            "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-timepicker.min.js"
        ]
	},
    'home_page_logined' : {
		output: 'home-logined',
		pageScripts: [
            "./public/assets/js/common/SearchBarDesktopHome.js",
			'./public/assets/modules/homepage/homepage-v4.js'
        ],
        excludeScripts: [
            './public/assets/js/common/myuser.js',
            "./public/assets/plugins/moment/moment.js",
            "./public/assets/plugins/moment/moment-with-locales.js",
            './public/assets/js/jquery.mask.js',
            "./public/assets/js/select2.min.js",
            "./public/assets/plugins/bxslider/jquery.bxslider.min.js",
            "./public/assets/plugins/slider/bootstrap-slider.min.js",
            "./public/assets/js/taggle.min.js",
            "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-timepicker.min.js"
        ]
	},

    'listing_detail_pricing': {
		output: 'listing-detail-pricing',
		pageScripts: [
            "./public/assets/js/common/compare-new.js",
            "./public/assets/modules/landingpages-mkt/pricing/pc/js/chart.js",
            "./public/assets/plugins/fancybox/jquery.fancybox.min.js",
            './public/assets/js/ListingByLocationLoader.js',
            "./public/assets/modules/detail/detail-v4.js",
            "./public/assets/modules/detail/improve-pricing.js",
            "./public/assets/modules/detail/so-sanh-detail.js"
        ],
        excludeScripts: [
            //'./public/assets/js/jquery.mask.js',
            "./public/assets/js/select2.min.js",
            "./public/assets/plugins/bxslider/jquery.bxslider.min.js",
            "./public/assets/plugins/slider/bootstrap-slider.min.js",
            "./public/assets/js/taggle.min.js",
            "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-timepicker.min.js"
        ]
    },

    'listing_detail': {
		output: 'listing-detail',
		pageScripts: [
            "./public/assets/js/common/compare-new.js",
            "./public/assets/plugins/fancybox/jquery.fancybox.min.js",
            './public/assets/js/ListingByLocationLoader.js',
            "./public/assets/modules/detail/detail-v4.js",
            "./public/assets/modules/detail/improve-pricing.js",
            "./public/assets/modules/detail/so-sanh-detail.js",
            "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-timepicker.min.js"
        ],
        excludeScripts: [
            //'./public/assets/js/jquery.mask.js',
            "./public/assets/js/select2.min.js",
            "./public/assets/plugins/bxslider/jquery.bxslider.min.js",
            "./public/assets/plugins/slider/bootstrap-slider.min.js",
            "./public/assets/js/taggle.min.js"
        ]
	},
    'search-listing-city': {
		output: 'search-listing-city',
		pageScripts:[
            "./public/assets/js/common/SearchBarPC.js",
            "./public/assets/js/common/compare-new.js",
            "./public/assets/modules/search/search-listing-city.js",
            "./public/assets/modules/search/so-sanh-search.js"
        ],
        excludeScripts: [
            // "./public/assets/js/common/script_owl-pc.js",
            // './public/assets/plugins/owlcarousel2/owl.carousel.js',
            "./public/assets/plugins/moment/moment.js",
            "./public/assets/plugins/moment/moment-with-locales.js",
            //'./public/assets/js/jquery.mask.js',
            "./public/assets/js/select2.min.js",
            "./public/assets/plugins/bxslider/jquery.bxslider.min.js",
            "./public/assets/plugins/slider/bootstrap-slider.min.js",
            "./public/assets/js/taggle.min.js",
            "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-timepicker.min.js"
        ]
	},
    'search-listing-city-slug': {
		output: 'search-listing-city-slug',
		pageScripts:[
            "./public/assets/js/common/SearchBarPC.js",
            "./public/assets/js/common/compare-new.js",
            "./public/assets/modules/search/search-listing-city-slug.js",
            "./public/assets/modules/search/so-sanh-search.js"
        ],
        excludeScripts: [
            // "./public/assets/js/common/script_owl-pc.js",
            // './public/assets/plugins/owlcarousel2/owl.carousel.js',
            "./public/assets/plugins/moment/moment.js",
            "./public/assets/plugins/moment/moment-with-locales.js",
            //'./public/assets/js/jquery.mask.js',
            "./public/assets/js/select2.min.js",
            "./public/assets/plugins/bxslider/jquery.bxslider.min.js",
            "./public/assets/plugins/slider/bootstrap-slider.min.js",
            "./public/assets/js/taggle.min.js",
            "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-timepicker.min.js"
        ]
	},
    'search-project-city': {
		output: 'search-project-city',
		pageScripts:[
            "./public/assets/js/common/SearchBarPC.js",
            "./public/assets/modules/search/search-project-city.js",
            "./public/assets/modules/search/so-sanh-search.js"
        ],
        excludeScripts: [
            "./public/assets/plugins/moment/moment.js",
            "./public/assets/plugins/moment/moment-with-locales.js",
            //'./public/assets/js/jquery.mask.js',
            "./public/assets/js/select2.min.js",
            "./public/assets/plugins/bxslider/jquery.bxslider.min.js",
            "./public/assets/plugins/slider/bootstrap-slider.min.js",
            "./public/assets/js/taggle.min.js",
            "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-timepicker.min.js"
        ]
	},
    'search-project-city-district': {
		output: 'search-project-city-district',
		pageScripts:[
            "./public/assets/js/common/SearchBarPC.js",
            "./public/assets/modules/search/search-project-city-district.js",
            "./public/assets/modules/search/so-sanh-search.js"
        ],
        excludeScripts: [
            "./public/assets/plugins/moment/moment.js",
            "./public/assets/plugins/moment/moment-with-locales.js",
            //'./public/assets/js/jquery.mask.js',
            "./public/assets/js/select2.min.js",
            "./public/assets/plugins/bxslider/jquery.bxslider.min.js",
            "./public/assets/plugins/slider/bootstrap-slider.min.js",
            "./public/assets/js/taggle.min.js",
            "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-timepicker.min.js"
        ]
	},
    'yeu-thich': {
		output: 'yeu-thich',
		pageScripts: [
            "./public/assets/modules/yeu-thich/yeu-thich-v4.js"
        ],
        excludeScripts: [
            './public/assets/js/jquery.mask.js',
            "./public/assets/js/select2.min.js",
            "./public/assets/plugins/bxslider/jquery.bxslider.min.js",
            "./public/assets/plugins/slider/bootstrap-slider.min.js",
            "./public/assets/js/taggle.min.js",
            "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-timepicker.min.js"
        ]
	},
    'du-an': {
		output: 'du-an',
		pageScripts: [
            "./public/assets/plugins/fancybox/jquery.fancybox.min.js",
            './public/assets/modules/du-an/du-an-v4.js',
            './public/assets/js/ListingDetailProject.js'
        ],
        excludeScripts: [
            "./public/assets/plugins/moment/moment.js",
            "./public/assets/plugins/moment/moment-with-locales.js",
            './public/assets/js/jquery.mask.js',
            "./public/assets/js/select2.min.js",
            "./public/assets/plugins/bxslider/jquery.bxslider.min.js",
            "./public/assets/plugins/slider/bootstrap-slider.min.js",
            "./public/assets/js/taggle.min.js",
            "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-timepicker.min.js"
        ]
	},
    'loai-du-an' : {
		output: 'loai-du-an',
		pageScripts: [
			'./public/assets/modules/type-project/type-project.js'
		],
        excludeScripts: [
            "./public/assets/plugins/moment/moment.js",
            "./public/assets/plugins/moment/moment-with-locales.js",
            './public/assets/js/jquery.mask.js',
            "./public/assets/js/select2.min.js",
            "./public/assets/plugins/bxslider/jquery.bxslider.min.js",
            "./public/assets/plugins/slider/bootstrap-slider.min.js",
            "./public/assets/js/taggle.min.js",
            "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-timepicker.min.js"
        ]
	},
    'dang-tin-ban-nha': {
		output: 'dang-tin-ban-nha',
		pageScripts: [
            "./public/assets/plugins/autocomplete/jquery.auto-complete.min.js",
            './public/assets/modules/dang-tin/dang-tin-ban-nha.js'
        ],
        excludeScripts: [
            //'./public/assets/js/common/imagesloaded.pkgd.min.js',
            "./public/assets/plugins/moment/moment.js",
            "./public/assets/plugins/moment/moment-with-locales.js",
            "./public/assets/js/select2.min.js",
            "./public/assets/plugins/bxslider/jquery.bxslider.min.js",
            "./public/assets/plugins/slider/bootstrap-slider.min.js",
            "./public/assets/js/taggle.min.js",
            "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-timepicker.min.js"
        ]
	},
    'bo-tim-kiem' : {
		output: 'bo-tim-kiem',
		pageScripts: [
			'./public/assets/modules/bo-tim-kiem/bo-tim-kiem.js'
		]
	},
    'share' : {
		output: 'share',
		pageScripts: [
			'./public/assets/modules/share/share.js'
		]
	},
	'manage-account' : {
		output: 'manage-account',
		pageScripts: [
			'./public/assets/modules/manage-account/manage-account-v4.js'
		]
	},
	'landing': {
		output: 'landing',
		pageScripts: [
            "./public/assets/js/LandingPage.js",
            "./public/assets/modules/landing/landing.js"
        ]
	},
	'moi_gioi': {
		output: 'moi-gioi',
		pageScripts: [
			"./public/assets/modules/moi-gioi/moi-gioi.js"
		]
	},
	'services': {
		output: 'services',
		pageScripts: [
			"./public/assets/modules/dich-vu/dich-vu.js"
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
			'./public/assets/modules/trade-center/trade-center.js'
		]
	},
    'gioi-thieu': {
		output: 'gioi-thieu',
		pageScripts: [
			'./public/assets/modules/gioi-thieu/gioi-thieu.js'
		]
	},
    'nghe-nghiep': {
		output: 'nghe-nghiep',
		pageScripts: [
            "./public/assets/modules/nghe-nghiep/nghe-nghiep.js"
        ]
	},
    'tro-giup': {
		output: 'tro-giup',
		pageScripts: [
			'./public/assets/modules/tro-giup/tro-giup.js'
		]
	},
    'confirm_acount': {
		output: 'confirm_acount',
		pageScripts: [
			'./public/assets/modules/authen/confirm_acount.js'
		]
	},
    'confirm_otp': {
		output: 'confirm_otp',
		pageScripts: [
			'./public/assets/modules/authen/confirm_otp.js'
		]
	},
    'reset-pass': {
		output: 'reset-pass',
		pageScripts: [
			'./public/assets/modules/reset-pass/reset-pass.js'
		]
	},
    'training': {
		output: 'training',
		pageScripts: [
            "./public/assets/plugins/autocomplete/jquery.auto-complete.min.js",
            "./public/assets/modules/training/training.js"
        ]
	},
    'tai-khoan': {
		output: 'my-account',
		pageScripts: [
            "./public/assets/plugins/autocomplete/jquery.auto-complete.min.js",
            "./public/assets/plugins/selectize.js/dist/js/standalone/selectize.min.js",
            "./public/assets/modules/myaccount/my-account.js"
        ] 
	},
    'tin-dang': {
		output: 'mylisting',
		pageScripts: [
			'./public/assets/modules/mylisting/mylisting.js'
		]
	},
    'bo-suu-tap': {
		output: 'mycollection',
		pageScripts: [
            "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
			'./public/assets/modules/mycollection/mycollection.js'
		]
	},
    'chinh-sach-bao-mat': {
		output: 'chinh-sach-bao-mat',
		pageScripts: [
		]
	},
    'ban': {
		output: 'sale',
		pageScripts: [
			"./public/assets/modules/sale/sale.js"
		]
	},
    'landingpage': {
		output: 'landingpage',
		pageScripts: [
			"./public/assets/modules/landingpage/landingpage.js"
		]
	},
    'airport': {
		output: 'airport',
		pageScripts: [
			"./public/assets/modules/nha-gan-san-bay/js/airport.js"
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
			"./public/assets/modules/thankyou/thankyou-v4.js"
		]
	},
    'chi-tiet-bo-suu-tap': {
		output: 'chi-tiet-bo-suu-tap',
		pageScripts: [
            './public/assets/modules/mycollection/detail.js'
        ]
	},
    'no-script': {
		output: 'no-script',
		pageScripts: [
		]
	},
    'bdsdq': {
		output: 'bdsdq',
		pageScripts: [
			'./public/assets/modules/landingpages-mkt/real_estate_private/script.js'
		]
	},
    'chinh-sua-tin-dang': {
		output: 'chinh-sua-tin-dang',
		pageScripts: [
            "./public/assets/plugins/autocomplete/jquery.auto-complete.min.js",
            './public/assets/modules/mylisting/editlisting.js'
        ]
	},
    'chinh-sua-tin-dang-chu-nha': {
		output: 'chinh-sua-tin-dang-chu-nha',
		pageScripts: [
            "./public/assets/plugins/autocomplete/jquery.auto-complete.min.js",
            './public/assets/modules/mylisting/editlistingowner.js'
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
            './public/assets/modules/landingpages-mkt/tap/tap.js'
        ]
	},
    'setting-noti': {
		output: 'setting-noti',
		pageScripts: [
            "./public/assets/modules/setting-noti/setting-noti.js"
        ] 
	},
    'list-apartments': {
		output: 'list-apartments',
		pageScripts: [
            "./public/assets/js/common/SearchBarPC.js",
            "./public/assets/plugins/fancybox/jquery.fancybox.min.js",
            './public/assets/modules/list-apartments/list-apartments.js',
            './public/assets/js/ListingDetailProject.js',
            "./public/assets/js/common/compare-new.js",
            "./public/assets/modules/search/so-sanh-search.js"
        ],
        excludeScripts: [
            "./public/assets/plugins/moment/moment.js",
            "./public/assets/plugins/moment/moment-with-locales.js",
            './public/assets/js/jquery.mask.js',
            "./public/assets/js/select2.min.js",
            "./public/assets/plugins/bxslider/jquery.bxslider.min.js",
            "./public/assets/plugins/slider/bootstrap-slider.min.js",
            "./public/assets/js/taggle.min.js",
            "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-timepicker.min.js"
        ]
	},
    'du-an-noi-bat': {
		output: 'du-an-noi-bat',
		pageScripts: [
            "./public/assets/js/common/SearchBarPC.js",
            "./public/assets/plugins/fancybox/jquery.fancybox.min.js",
            './public/assets/modules/du-an-noi-bat/du-an-noi-bat.js'
        ],
        excludeScripts: [
            "./public/assets/plugins/moment/moment.js",
            "./public/assets/plugins/moment/moment-with-locales.js",
            './public/assets/js/jquery.mask.js',
            "./public/assets/js/select2.min.js",
            "./public/assets/plugins/bxslider/jquery.bxslider.min.js",
            "./public/assets/plugins/slider/bootstrap-slider.min.js",
            "./public/assets/js/taggle.min.js",
            "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-timepicker.min.js"
        ]
	},
    'so-sanh': {
		output: 'so-sanh',
		pageScripts: [
            "./public/assets/js/common/compare-new.js",
            './public/assets/modules/so-sanh/so-sanh.js'
        ],
        excludeScripts: [
            "./public/assets/plugins/moment/moment.js",
            "./public/assets/plugins/moment/moment-with-locales.js",
            './public/assets/js/jquery.mask.js',
            "./public/assets/js/select2.min.js",
            "./public/assets/plugins/bxslider/jquery.bxslider.min.js",
            "./public/assets/plugins/slider/bootstrap-slider.min.js",
            "./public/assets/js/taggle.min.js",
            "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-timepicker.min.js"
        ]
    },
    'quy-hoach': {
		output: 'quy-hoach',
		pageScripts: [
            './public/assets/modules/quy-hoach/quy-hoach.js'
        ],
        excludeScripts: [
            "./public/assets/plugins/moment/moment.js",
            "./public/assets/plugins/moment/moment-with-locales.js",
            './public/assets/js/jquery.mask.js',
            "./public/assets/js/select2.min.js",
            "./public/assets/plugins/bxslider/jquery.bxslider.min.js",
            "./public/assets/plugins/slider/bootstrap-slider.min.js",
            "./public/assets/js/taggle.min.js",
            "./public/assets/bootstrap/js/bootstrap-datepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-datetimepicker.min.js",
            "./public/assets/bootstrap/js/bootstrap-timepicker.min.js"
        ]
	}
};