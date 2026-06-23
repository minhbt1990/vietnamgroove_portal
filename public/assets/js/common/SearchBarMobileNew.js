/*
* 0 : Số tầng
* 1 : Hướng
* 2 : Phòng ngủ
* 3 : Phòng tắm

* 4 : Mặt tiền // vị trí
* 5 : Hẻm // vị trí

* 6 : Đã thuê, Đã bán, Đã thẩm định, Đặc biệt // tinh trang
* 7 : ListingType
* 8 : Ward
* 9 : Yearbuild dự án
* 10 : TypePrice dự án
* 11 : Diện tích
* 12 : Đường
* 13 : Tiến độ dự án
* 14 : Đơn giá
*/
var priceSlug = false;
var unitPriceSlug = false;

var logicDisplayAdvancedFilter = {
    //Id bất động sản: [Số tầng, Hướng, Phòng ngủ, Phòng tắm, Mặt Tiền, Hẻm, Đã Thuê, ListingType, Ward, YearBuild, TypePrice, Diện tích, Đường, Tiến độ dự án, Đơn giá]
    
    "0": [true, true, true, true, true, true, true, true, true, false, false, true, true, false, false],


    "1": [true, true, true, true, true, true, true, false, true, false, false, true, false, false, true], // 1 : thuê chung cư căn hộ

    "2": [true, true, true, true, true, true, true, false, true, false, false, true, false, false, true], // 2: thuê nhà riêng

    
    "8": [true, true, true, true, true, true, true, false, true, false, false, true, false, false, true], // 8: mua chung cư căn hộ
    
    "9": [true, true, true, true, true, true, true, false, true, false, false, true, false, false, true], // 9: mua biet thu


    "3": [true, true, true, true, true, true, true, false, true, false, false, true, false, false, true], // 3: thuê nhà -> biệt thự

    /*
    * 0 : Số tầng
    * 1 : Hướng
    * 2 : Phòng ngủ
    * 3 : Phòng tắm

    * 4 : Mặt tiền // vị trí
    * 5 : Hẻm // vị trí

    * 6 : Đã thuê, Đã bán, Đã thẩm định, Đặc biệt // tinh trang
    * 7 : ListingType
    * 8 : Ward
    * 9 : Yearbuild dự án
    * 10 : TypePrice dự án
    * 11 : Diện tích
    * 12 : Đường
    * 13 : Tiến độ dự án
    * 14 : Đơn giá
    */

    "4": [false, false, false, false, false, false, true, false, false, false, false, true, false, false, false], //4 : thue văn phong -> văn phòng



    "10": [false, false, false, false, true, true, true, false, true, false, false, true, false, false, false], // 10: thue nha -> phong cho thue

    "25": [false, true, true, true, false, false, true, false, true, false, false, true, false, false, false], // 25: thue nha -> can ho dich vu

    "7": [false, false, false, false, false, false, true, false, false, false, false, true, false, false, false], // 7: thue nha -> mat bang


    "27": [false, true, true, true, true, true, true, false, false, false, false, true, false, false, false], // 27: thue dự án -> phong cho thue

    "28": [true, true, false, false, true, true, true, false, true, false, false, true, false, false, true], // 28: thue dự án -> studio

    "29": [true, true, true, true, true, true, true, false, true, false, false, true, false, false, true], // 29: thue dự án -> penthouse

    "30": [true, true, true, true, false, false, true, false, true, false, false, true, false, false, true], // 30: thue dự án -> duplex

    "32": [false, true, false, false, false, false, true, false, true, false, false, true, false, false, true], // 32: thue dự án -> shophouse

    "33": [false, true, false, false, false, false, true, false, true, false, false, true, false, false, true], // 33: thue dự án -> officetel

    "34": [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false], // 34: thue dự án -> can hp dich vu

    "35": [true, true, true, true, true, true, true, false, true, false, false, true, false, false, true], // 35: thue dự án -> biet thu

    "36": [true, true, true, true, true, true, true, false, true, false, false, true, false, false, true], // 36: thue dự án -> nha lien ke

    
    "37": [false, true, false, false, true, true, true, false, true, false, false, true, false, false, true], // 37: thue đất -> đất nền

    "38": [false, true, false, false, true, true, true, false, true, false, false, true, false, false, true], // 38: thue đất -> nhà xưởng nhà kho

    "39": [false, true, false, false, true, true, true, false, true, false, false, true, false, false, true], // 39: thue đất -> đất nông nghiệp

    "40": [false, true, false, false, false, false, true, false, true, false, false, true, false, false, true], //40: mua dư án shophouse chấn đế

    "41": [false, true, false, false, false, false, true, false, true, false, false, true, false, false, true], //41: thue dư án shophoyuse chấn đế

    "11": [true, true, true, true, true, true, true, false, true, false, false, true, false, false, true], // 11: mua nhà riêng
    
    
    
    /*
    * 0 : Số tầng
    * 1 : Hướng
    * 2 : Phòng ngủ
    * 3 : Phòng tắm

    * 4 : Mặt tiền // vị trí
    * 5 : Hẻm // vị trí

    * 6 : Đã thuê, Đã bán, Đã thẩm định, Đặc biệt // tinh trang
    * 7 : ListingType
    * 8 : Ward
    * 9 : Yearbuild dự án
    * 10 : TypePrice dự án
    * 11 : Diện tích
    * 12 : Đường
    * 13 : Tiến độ dự án
    * 14 : Đơn giá
    */

    "15": [true, true, false, false, true, true, true, false, true, false, false, true, false, false, true], // 15: mua -> du an -> studio

    "16": [true, true, true, true, true, true, true, false, true, false, false, true, false, false, true], // 16: mua -> du an -> penhouse

    "17": [true, true, true, true, false, false, true, false, true, false, false, true, false, false, true], // 17: mua -> du an -> duplex

    "18": [false, true, false, false, false, false, true, false, true, false, false, true, false, false, true], // 18: mua -> du an -> shophouse

    "20": [false, true, false, false, false, false, true, false, true, false, false, true, false, false, true], // 20: mua -> du an -> officetel

    "21": [true, true, true, true, true, true, true, false, true, false, false, true, false, false, true], // 21: mua -> du an -> biet thu

    "22": [true, true, true, true, true, true, true, false, true, false, false, true, false, false, true], // 22: mua -> du an -> nha lien ke

    "14": [false, true, false, false, true, true, true, false, true, false, false, true, false, false, true], // 14: mua -> mua đất nền dự án

    "13": [false, true, false, false, true, true, true, false, true, false, false, true, false, false, true], // 13: mua -> mua đất nền

    "23": [false, true, false, false, true, true, true, false, true, false, false, true, false, false, true], // 23: mua -> nha xuong - nha kho

    "24": [false, true, false, false, true, true, true, false, true, false, false, true, false, false, true], // 24: mua -> dat nong nghiep



	"99": [false, false, false, false, false, false, false, false, false, true, true, false, false, true, false], // 99 : tự đặt cho Dự án
	"100": [false, true, false, false, false, false, true, true, true, false, false, true, true, false, true], // 100: mua Multi bất động sản
	"101": [false, true, false, false, false, false, true, true, true, false, false, true, true, false, false] // 101: thuê Multi bất động sản
};

var logicRenderPropertySlug = {

    '1': {
        '0' : 'bat-dong-san',
		'8': 'can-ho',
		'11': 'nha',
		'13': 'dat-nen',
		'14': 'dat-nen-du-an',

        '9': 'biet-thu',
        '15': 'can-ho-studio',
        '16': 'can-ho-penthouse',

        '17': 'can-ho-duplex',

        '18': 'shophouse',

        '40': 'shophouse-chan-de',
        '20': 'can-ho-officetel',

        '21': 'biet-thu-du-an',
        '22': 'nha-lien-ke',
        '23': 'nha-xuong-nha-kho',
        '24': 'dat-nong-nghiep'
	},  


    '2': {
        '0' : 'bat-dong-san',
		'1': 'can-ho',
		'2': 'nha',
        '3': 'biet-thu',
        '4': 'van-phong',
        '10': 'phong-rieng',

        '25': 'can-ho-dich-vu',
        '7': 'mat-bang',
        '27': 'phong-chung-cu',

        '28': 'can-ho-studio',
        '29': 'can-ho-penthouse',
        '30': 'can-ho-duplex',

        '32': 'shophouse',
        '33': 'can-ho-officetel',
        
        '34': 'can-ho-dich-vu-du-an',

        '35': 'biet-thu-du-an',

        '36': 'nha-lien-ke',
        '37': 'dat-nen',
        '38': 'nha-xuong-nha-kho',
        '39': 'dat-nong-nghiep',
        '41': 'shophouse-chan-de'
	}

};

let logic = null;
if ((typeof options != "undefined" && typeof options.propertyList != "undefined")){
    //logic = selectValuables[listingTypeId][0].propertyTypeId;
    logic = listingTypeId != "99" ? selectValuables[listingTypeId][0].propertyTypes[0].propertyTypeId : null;
} else {
    //logic = selectValuables[listingTypeId][0] && selectValuables[listingTypeId][0].propertyTypeId || null;
    logic = selectValuables[listingTypeId][0].propertyTypes[0].propertyTypeId && selectValuables[listingTypeId][0].propertyTypes[0].propertyTypeId || null;
}

let currentLogicFilter = null;
if (logic) {
    currentLogicFilter = logicDisplayAdvancedFilter[logic];
} else {
    currentLogicFilter = logicDisplayAdvancedFilter[0];
}

if ((typeof options != "undefined" && typeof options.propertyList != "undefined")) {
    if(options.propertyList == '1,2,11,13,8,14' || options.propertyList == '1,2' || options.propertyList == '8,11,13,14'){
        currentLogicFilter = logicDisplayAdvancedFilter[99];
    } else {
        if (options.propertyList !== null) {
            currentLogicFilter = logicDisplayAdvancedFilter[options.propertyList];
        } else {
            currentLogicFilter = logicDisplayAdvancedFilter[0];
        }
    }
}

function renderPriceValue(value) {
    var unit;
    if (value > 999999999) {
        unit = "ty";
        value = value / 1000000000;
    } else if (value > 999999) {
        unit = "trieu";
        value = value / 1000000;
    } else if(value == 0){
        return 0;
    }
    return value + unit;
};
var renderPriceNotUnit = function(value){
    if(value > 999999999) {
        value = value / 1000000000;
    }
    else if(value > 999999) {
        value = value / 1000000;
    }
    else if(value == 0){
        return 0;
    }

    if(value)
        return value;
    return false;
};
//
var render_slider_price = function (e) {
    e.each(function () {
        var $wslide = $(this),
            //init for price
            $range = $(this).find(".price-range-input"),
            $input = $(this).find(".price-input-1"),
            $input2 = $(this).find(".price-input-2"),
            $title_price = $("#title-price"),
            instance,
            min = parseInt($range.data('min')),
            max = parseInt($range.data('max')),
            from = parseInt($range.data('from')),
            to = parseInt($range.data('to')),
            step = $range.data('step'),
            //init for unit price
            $unitPriceRange = $(this).find(".unit-price-range-input"),
            $unitPriceFromInput = $(this).find("#unit-price-from"),
            $unitPriceToInput = $(this).find("#unit-price-to"),
            $title_unit_price = $("#title-unit-price"),
            unitPriceInstance,
            unitPriceMin = parseInt($unitPriceRange.data('min')),
            unitPriceMax = parseInt($unitPriceRange.data('max')),
            unitPriceFrom = parseInt($unitPriceRange.data('from')),
            unitPriceTo = parseInt($unitPriceRange.data('to')),
            unitPriceStep = $unitPriceRange.data('step');

        $range.ionRangeSlider({
            type: "double",
            grid: true,
            grid_num : 5,
            min: min,
            max: max,
            from: from,
            to: to,
            step: step,
            prettify: function (n) {
                if (n == 150) {
                    return "150+";
                } else if (n == 15 && $('input.typeprice:checked').val() != 2){
                    if ($('.search-type').data('value') == 2) {
                        return "15+";
                    }
                }

                return n;
            },
            onStart: function (data) {
                
            },
            onChange: function (data) {
                if($('.search-type.active').data('value') == 1){
                    max = 15;
                } else if($('.search-type.active').data('value') == 2){
                    max = 150;
                } else {
                    if($wslide.find('.typeprice:checked').length > 0) {
                        max = parseInt($wslide.find('.typeprice:checked').data('max'));
                    }
                }
                
                if (data.from <= min) {
                    data.from = '';
                }
                if(data.to >= max){
                    data.to = '';
                }
                $input.prop("value", data.from);
                $input2.prop('value', ((data.to == max) ? max : data.to));
                // update text Khoảng giá when kéo slide
                var unit = ' tỷ';
                if(max == 150){
                    unit = ' triệu';
                }
                if($input.val() == 0 && $input2.val() == 0){
                    $title_price.text('Khoảng giá');
                } else if($input.val() == 0 && $input2.val() !== 0){
                    $title_price.text('0 ~ ' + $input2.val() + unit);
                } else if($input.val() !== 0 && $input2.val() == 0){
                    $title_price.text($input.val() + unit);
                } else if($input.val() !== 0 && $input2.val() !== 0){
                    $title_price.text($input.val() + ' ~ ' + $input2.val() + unit);
                } else {
                    $title_price.text('Khoảng giá');
                }
            }
        });

        instance = $range.data("ionRangeSlider");
        
        $unitPriceRange.ionRangeSlider({
            type: "double",
            grid: true,
            grid_num : 5,
            min: unitPriceMin,
            max: unitPriceMax,
            from: unitPriceFrom,
            to: unitPriceTo,
            step: unitPriceStep,
            max_postfix: '+',
            onChange: function (data) {
                if (data.from <= unitPriceMin) {
                    data.from = '';
                }
                if(data.to >= unitPriceMax){
                    data.to = '';
                }
                $unitPriceFromInput.prop("value", data.from);
                $unitPriceToInput.prop('value', ((data.to == unitPriceMax) ? unitPriceMax : data.to));
                // update text Khoảng giá when kéo slide
                const unit = ' triệu';
                if($unitPriceFromInput.val() == 0 && $unitPriceToInput.val() == 0){
                    $title_unit_price.text('Đơn giá');
                } else if($unitPriceFromInput.val() == 0 && $unitPriceToInput.val() !== 0){
                    $title_unit_price.text('0 ~ ' + $unitPriceToInput.val() + unit);
                } else if($unitPriceFromInput.val() !== 0 && $unitPriceToInput.val() == 0){
                    $title_unit_price.text($unitPriceFromInput.val() + unit);
                } else if($unitPriceFromInput.val() !== 0 && $unitPriceToInput.val() !== 0){
                    $title_unit_price.text($unitPriceFromInput.val() + ' ~ ' + $unitPriceToInput.val() + unit);
                } else {
                    $title_unit_price.text('Đơn giá');
                }
            }
        });

        unitPriceInstance = $unitPriceRange.data("ionRangeSlider");

        //only du-an
        $wslide.find('.typeprice').on('change', function () {
            var min = $('.typeprice:checked').data('min'),
                max = $('.typeprice:checked').data('max'),
                step = $('.typeprice:checked').data('step');
            $input.val('');
            $input2.val('');
            $range.attr('data-min', min);
            $range.attr('data-max', max);

            instance.update({
                min: min,
                max: max,
                from: min,
                to: max,
                step: step
            });
        });
        // for Mua bán / Cho thuê : slice
        $('.search-type').on('click', function () {
            if($(this).data('value') == 1){
                var min = $('#price_for_buy').data('min'),
                    max = $('#price_for_buy').data('max'),
                    step = $('#price_for_buy').data('step'),
                    text = $('#price_for_buy').data('text');
                $input.val('');
                $input2.val('');
                $range.attr('data-min', min);
                $range.attr('data-max', max);

                instance.update({
                    min: min,
                    max: max,
                    from: min,
                    to: max,
                    step: step
                });
                //changeUXPropertyType();
            } else if($(this).data('value') == 2){
                var min = $('#price_for_rent').data('min'),
                    max = $('#price_for_rent').data('max'),
                    step = $('#price_for_rent').data('step'),
                    text = $('#price_for_rent').data('text');
                $input.val('');
                $input2.val('');
                $range.attr('data-min', min);
                $range.attr('data-max', max);
                
                instance.update({
                    min: min,
                    max: max,
                    from: min,
                    to: max,
                    step: step
                });
                //changeUXPropertyType();
            }
            else {
                var min = $('#price_for_rent').data('min'),
                    max = $('#price_for_rent').data('max'),
                    step = $('#price_for_rent').data('step'),
                    text = $('#price_for_rent').data('text');
                $input.val('');
                $input2.val('');
                $range.attr('data-min', min);
                $range.attr('data-max', max);

                instance.update({
                    min: min,
                    max: max,
                    from: min,
                    to: max,
                    step: step
                });
            }
        });
        // End
    });
};

var render_slider_size = function (e) {
    e.each(function () {
        var $wslide = $(this),
            $range = $(this).find(".size-range-input"),
            $input = $(this).find(".size-input-1"),
            $input2 = $(this).find(".size-input-2"),
            $title_size = $("#title-size"),
            instance,
            min = parseInt($range.data('min')),
            max = parseInt($range.data('max')),
            from = parseInt($range.data('from')),
            to = parseInt($range.data('to')),
            step = $range.data('step');

        $range.ionRangeSlider({
            type: "double",
            grid: true,
            grid_num : 5,
            min: min,
            max: max,
            from: from,
            to: to,
            step: step,
            prettify: function (n) {
                if (n == 500) {
                    return "500+";
                }
                return n;
            },
            onStart: function (data) {
                
            },
            onChange: function (data) {
                if (data.from <= min) {
                    data.from = '';
                }
                if(data.to >= max){
                    data.to = '';
                }
                $input.prop("value", data.from);
                $input2.prop('value', ((data.to == max) ? max : data.to));
                // update text Khoảng giá when kéo slide
                var unit = ' m<sup>2</sup>';
                
                if($input.val() == 0 && $input2.val() == 0){
                    $title_size.text('Diện tích');
                } else if($input.val() == 0 && $input2.val() !== 0){
                    $title_size.html('0 ~ ' + $input2.val() + unit);
                } else if($input.val() !== 0 && $input2.val() == 0){
                    $title_size.html($input.val() + unit);
                } else if($input.val() !== 0 && $input2.val() !== 0){
                    $title_size.html($input.val() + ' ~ ' + $input2.val() + unit);
                } else {
                    $title_size.text('Diện tích');
                }
            }
        });

        instance = $range.data("ionRangeSlider");
    });
};

const toggleSelectAll = function (itemContainer, selectAllEle, notSelectedLength, selectedLength) {
    // toggle select all 
    let isChecked = false;
    if (notSelectedLength == selectedLength) {
        isChecked = true;
    } else {
        isChecked = false;
    }
    itemContainer.next().find(selectAllEle).prop('checked', isChecked);

    return;
};
const toggleSelectAllAdvance = function (itemContainer, selectAllEle, notSelectedLength, selectedLength) {
    // toggle select all 
    let isChecked = false;
    if (notSelectedLength == selectedLength) {
        isChecked = true;
    } else {
        isChecked = false;
    }
    itemContainer.find(selectAllEle).prop('checked', isChecked);

    return;
};
//
var search_bar = function () {
    var self = this;
    function intit() {
        initVAR();
        eventInit();
        showHideItem();
    };

    function initVAR() {
        self.dataSend = App.UI.objectifyForm($('#form-search-buy'));
        self.isSearchPage = $('body').hasClass('search');
        self.dataDefault = {
            select_district: '1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24',
            select_ward: '1,2,3,4,5,6,7,8,9,10',
            property_type: 11,
            price_from: "",
            price_to: "",
            size_from: "",
            size_to: "",
            bed_value: "0",
            bath_value: "0",
            floor_value: "0",
            virtual_touring: '0'
        };
		self.currentPropertyData = [];
        self.currentPropertyData.push(selectValuables[listingTypeId][0]);
        // page search có option, các page khác không có
        if ((typeof options != "undefined" && typeof options.propertyList != "undefined")) {
			self.currentPropertyData = [];
            $.each(selectValuables[listingTypeId], function (key, item) {
                if (options.propertyList.includes(item.propertyTypeId)) {
                    self.currentPropertyData.push(item);
                }
            });
            if(self.currentPropertyData.length == 0){
                if(listingTypeId == 1){
                    // default mua là tất cả
                    //self.currentPropertyData.push(selectValuables[1][0]);
                   // self.currentPropertyData = selectValuables[1][0].propertyTypes;
                   self.currentPropertyData.push({
                        "propertyTypeId": 0,
                        "propertyTypeName": "Tất cả",
                        "propertyTypeSlug": "bat-dong-san",
                    });
                } else if(listingTypeId == 2){
                    // default thuê là tất cả
                    //self.currentPropertyData.push(selectValuables[2][0]);
                    //self.currentPropertyData = selectValuables[2][0].propertyTypes;
                    self.currentPropertyData.push({
                        "propertyTypeId": 0,
                        "propertyTypeName": "Tất cả",
                        "propertyTypeSlug": "bat-dong-san",
                    });
                }
            }
        } else {
			self.currentPropertyData = [];
            // search từ các page khác - ko fai từ page search
            if(listingTypeId == 1){
                // default mua là tất cả
                //self.currentPropertyData.push(selectValuables[1][0]);
                self.currentPropertyData = selectValuables[1][0].propertyTypes;
            } else if(listingTypeId == 2){
                // default thuê là tất cả
                //self.currentPropertyData.push(selectValuables[2][0]);
                self.currentPropertyData = selectValuables[2][0].propertyTypes;
            }
        }
    };

    function eventInit() {
        App.UI.inputAllowNumber(["#price-from", "#price-to"], false);
        $(".property_type").change(function (e) {
            setPropertype($(this));
            if (self.currentPropertyData.length > 0) {
                currentLogicFilter = logicDisplayAdvancedFilter[self.currentPropertyData[0].propertyTypeId];
                propertyTypeIdSearchKeyword = self.currentPropertyData[0].propertyTypeId;
            }
            showHideItem();
        });
        
        // district multiselect
        $('#select-district').multiselect({
            columns: 1,  
            search   : true,
            selectAll: true,
            minHeight : 100,
            maxHeight: 200,
            texts: {
                placeholder    :'Quận/Huyện',
                search         :'',        // search input placeholder text
                selectedOptions:' selected',     // selected suffix text
                selectAll      :'Tất cả',    // select all text
                unselectAll    :'Bỏ tất cả',  // unselect all text
                noneSelected   :'Không chọn cái nào'   // None selected text
            },
            onOptionClick: function( element, option ){
                var parentDistricts = $('#select-district');
                var parentWards = $('#select-ward');
                var currentWardId = $(parentWards).next().find('li.selected input').val();
                var thisOpt = $(option);
    
                var districtId = thisOpt.val();
                var districtName = thisOpt.attr('title');

                // mark select all 
                var lengthOfLi = $(parentDistricts).next().find('li:not(.optgroup)').length;
                var lengthOfLiSelected = $(parentDistricts).next().find('li.selected:not(.optgroup)').length;
                
                if (lengthOfLi == lengthOfLiSelected) {
                    $(parentDistricts).next().find('.ms-selectall input').prop('checked', true);
                }
    
                if (lengthOfLiSelected >= 2) {
                    $("#select-street_sb").prop('disabled', true);
                }

                // unmark & set street again 
                if (!thisOpt.prop('checked')) {
                    if ($(parentWards).next().find('li.selected').length == 1 && $(parentDistricts).next().find('li.selected').length == 1)  { 
                        setStreet_sb(currentWardId);
                    }
                }

                if (thisOpt.prop('checked')) {
                    // add
                    if (lengthOfLi == lengthOfLiSelected) {
                        $(parentDistricts).next().find('.ms-selectall input').prop('checked', true);
                    }
    
                    setWard(districtId, districtName, false, false);
                } else {
                    // remove item, unmark selectall
                    $(parentDistricts).next().find('.ms-selectall input').prop('checked', false);
    
                    if (lengthOfLiSelected == 0) {
                        $("#select-street_sb").html('<option value="-1">Đường</option>').prop('disabled', true);
    
                        $("#select-ward").html('').prop('disabled', true);
                        $('#select-ward').multiselect( 'reload' );
                        return ;
                    }
    
                    if (lengthOfLiSelected == 1) {
                        $("#select-street_sb").prop('disabled', false);
                    }
    
                    setWard(districtId, districtName, true, false);
                }                
            },
            onSelectAll: function (element, option) {
                $("#select-street_sb").html('<option value="-1">Đường</option>').prop('disabled', true);
                $("#select-ward").html('').prop('disabled', true);
                $('#select-ward').multiselect( 'reload' );
            }
        });

        // ward multiselect
        $('#select-ward').multiselect({
            columns: 1,  
            search   : true,
            minHeight : 100,
            maxHeight: 200,
            texts: {
                placeholder    :'Phường/Xã',
                search         :'',        // search input placeholder text
                selectedOptions:' selected',     // selected suffix text
                selectAll      :'Tất cả',    // select all text
                unselectAll    :'unselectAll',  // unselect all text
                noneSelected   :'None Selected'   // None selected text
            },
            selectGroup: true,
            onOptionClick: function( element, option ){
                const thisOpt = $(option);
                const parentWards = $('#select-ward');
                const parentDistricts = $('#select-district');
                const parentStreet = $('#select-street_sb');
                const currentWardId = $(parentWards).next().find('li.selected input').val();
        
                // get list options in current group
                const optGroupCurrent = thisOpt.parents('li.optgroup');
                const lengthOfLi = optGroupCurrent.find('li').length;
                const lengthOfLiSelected = optGroupCurrent.find('li.selected').length;
                toggleSelectAllAdvance(optGroupCurrent, '.ms-selectall input', lengthOfLi, lengthOfLiSelected);

                // unmark select & set street 
                let disabledStreet = false;
                if (!optGroupCurrent.find('.ms-selectall input').prop('checked')) { 
                    if (parentWards.next().find('li.selected').length == 1 && parentDistricts.next().find('li.selected').length == 1)  { 
                        setStreet_sb(currentWardId);
                    } else {
                        disabledStreet = true;
                    }
                } else {
                    disabledStreet = true;
                }
                parentStreet.html('<option value="-1">Đường</option>').prop('disabled', disabledStreet);
            },
            onSelectAll: function (element, option) {
                $("#select-street_sb").html('<option value="-1">Đường</option>').prop('disabled', true);
            }
        });

        $("#apply-search").click(function (e) {
            App.UI.showLoadding();
            appSearch(1);
            return false;
        });
        // change listing type : Mua bán/Cho thuê/Dự án
        $('.search-type').click(function () {
            $('#title-price').text('Khoảng giá');
            
            if ($(this).data('value') == 1) {
                listingTypeId = 1;
                propertyTypeIdSearchKeyword = 100;
                slugListingType = '/mua/';
                $('.status-rented-saled').text('Đã bán');
                currentLogicFilter = logicDisplayAdvancedFilter[100];
                $('#select-property').html($('#select-property-buy').html());
                $('#select-property').show();
                $('#select-type-price').hide();
                $('.title-price-slide').text('Khoảng giá (tỷ)');
                
                initVAR();
                
                //$('#select-property').val(['8']);
                $('#select-property').multiselect('reload');
                
                showHideItem();
                $('#search_text').attr('placeholder','Tìm theo tên Đường, Phường hoặc Quận');
                changeUXPropertyType();
            } else if ($(this).data('value') == 2) {
                listingTypeId = 2;
                propertyTypeIdSearchKeyword = 101;
                slugListingType = '/thue/';
                $('.status-rented-saled').text('Đã thuê');
                currentLogicFilter = logicDisplayAdvancedFilter[101];
                $('#select-property').html($('#select-property-rent').html());
                $('#select-property').show();
                $('#select-type-price').hide();
                $('.title-price-slide').text('Khoảng giá (triệu)');
                
                initVAR();
                
                //$('#select-property').val(['1']);
                $('#select-property').multiselect('reload');

                showHideItem();
                $('#search_text').attr('placeholder','Tìm theo tên Đường, Phường hoặc Quận');
                changeUXPropertyType();
            } else if ($(this).data('value') == 99) {
                listingTypeId = 99;
                propertyTypeIdSearchKeyword = 99;
                slugListingType = '/du-an/';
                currentLogicFilter = logicDisplayAdvancedFilter[99];
                $('#typeprice-rent').prop('checked',true);
                $('#select-property').hide();
                $('#select-type-price').show();
                $('.title-price-slide').text('Khoảng giá (triệu)');
                $('#dropdow_typeprice').text('Cho thuê');
                
                initVAR();
                showHideItem();
                $('#select-property').next().hide();
                $('#search_text').attr('placeholder','Tìm theo Dự án hoặc Quận');
            }
            render_slider_price($(".group-range-price"));
        });
        // change giá bán/ giá thuê của dự án
        $('.typeprice').change(function(e){
            $('#title-price').text('Khoảng giá');
            $('#dropdow_typeprice').text($(this).data('text'));
            if($(this).val() == 1){
                $('.title-price-slide').text('Khoảng giá (tỷ)');
            } else {
                $('.title-price-slide').text('Khoảng giá (triệu)');
            }
            render_slider_price($(".group-range-price"));
        });
        // lưu bộ search
        $('#save-apply-search').click(function(){
            if(isLogin){
                App.UI.showLoadding();
                // đã đăng nhập
                var title = $('#name-search').val().trim();
                if(title == ''){
                    alert('Vui lòng nhập tên bộ tìm kiếm');
                    return false;
                }
                appSearch(2);
            } else {
                // chưa đăng nhập
                $('body').toggleClass('showModal');
                $('.modalSearch').removeClass('active');
                $("#popup-login").modal("show");
            }
        });
        // Chọn lại searchBar
        $('button.btn-reset').on("click", function(){
            // reset thanh search on Top
            $('#dropdown_location').text('Vị trí'); // vị trí
            $('.select-position').attr('checked',false); // vị trí
            $('.select-direction').attr('checked',false); // hướng
            $('.select-bedroom').attr('checked',false); // phòng ngủ
            $('#dropdown_bedroom').text('Phòng ngủ'); // title phòng ngủ
            $('.select-progress').attr('checked',false); // tiến độ
            $('.select-year').attr('checked',false); // năm xây dựng
            $('#dropdown_year').text('Năm xây dựng');
            // reset advance block
            $("#form-search-buy option:selected").prop("selected", false);
            $("#form-search-buy input:checkbox").attr('checked',false);
            $("#form-search-buy input:radio").attr('checked',false);
            $("#form-search-buy input:text").val('');
            $('#select-district').multiselect('reload');
            $('#select-ward').multiselect('reload');
            $('#select-ward').attr('disabled','disabled');
            $('#select-street_sb').attr("disabled", true);
        });
        // check all select
        // Tình trạng
        $('#status_listing-all').click(function () {
            $('.status_listing').not(this).prop('checked', this.checked);

            return;
        });
        $('.status_listing').click(function () {
            const mainItem = $('.col-rented-ccch');
            const lengthOfLi = mainItem.find('input.status_listing:not(#status_listing-all)').length;
            const lengthOfLiSelected = mainItem.find('input.status_listing:checked:not(#status_listing-all)').length;
            toggleSelectAllAdvance(mainItem, '#status_listing-all', lengthOfLi, lengthOfLiSelected);
            
            return;
        });
        // hướng
        $('#direction-all').click(function () {
            $('.direction-advance').not(this).prop('checked', this.checked);
        });
        $('.direction-advance').click(function () {
            const mainItem = $('.col-direction');
            const lengthOfLi = mainItem.find('input.direction-advance:not(#direction-all)').length;
            const lengthOfLiSelected = mainItem.find('input.direction-advance:checked:not(#direction-all)').length;
            toggleSelectAllAdvance(mainItem, '#direction-all', lengthOfLi, lengthOfLiSelected);

            return;
        });
        // tiến độ on top
        $("#select-all-progress").click(function () {
            $('.select-progress').not(this).prop('checked', this.checked);
        });
        $('.select-progress').click(function () {
            const mainItem = $('.col-progress-project');
            const lengthOfLi = mainItem.find('input.select-progress').length;
            const lengthOfLiSelected = mainItem.find('input.select-progress:checked').length;
            toggleSelectAllAdvance(mainItem, '#select-all-progress', lengthOfLi, lengthOfLiSelected);

            return;
        });
        // click tag li Năm xây dựng
        $('#select-year .li-year').click(function(){
            var id_li = $(this).data('id');
            $('.select-year').prop('checked',false);
            $('#'+id_li).prop('checked',true);
            // show text khi click chọn Năm xây dựng
            let year = $(this).data('val');
            if(year != ''){
                $('#dropdown_year').text('Năm : '+ $(this).data('text'));
            } else {
                $('#dropdown_year').text('Năm');
            }
        });
    };

    function setWard(districtId, districtName, isRemove, showLoad=true) {
        $("#select-ward").prop("disabled", false);
        var parentWards = $('#select-ward');
        var liGroupWard =  $('#select-ward').find('.optionGroup-'+districtId);

        if (isRemove) {
            $(liGroupWard).remove();
            $('#select-ward').multiselect( 'reload' );
        } else {
            App.Feature.Get("/api/get-wards-by-district/" + districtId, function (wards) {
                if (wards.length != 0) {

                    var ids = [];
                    var html = "";

                    $.each(wards, function (key, item) {
                        ids.push(item.wardId);
                        html += '<option value="' + item.wardId + '">' + item.wardName + '</option>';
                    });
                    html = `<optgroup class="optionGroup-${districtId}" label="${districtName}" >` + html + '</optgroup>';
                    $(parentWards).append($(html));
                }
                $('#select-ward').multiselect( 'reload' );

            }, showLoad);
        }
    }
    
    function setStreet_sb(wardId) {
        $("#select-street_sb").html("");
        if ((wardId === "")) {
            $("#select-street_sb").attr("disabled", "disabled");
            return;
        } else {
            $("#select-street_sb").prop("disabled", false);
        }

        App.Feature.Get("/api/get-streets-by-ward/" + wardId, function (streets) {
            if (streets.length != 0) {
                var ids = [];
                $("#select-street_sb").html("").prop('disabled', false);
                var html = "";
                $.each(streets, function (key, item) {
                    ids.push(item.streetId);
                    html += '<option value="' + item.streetId + '">' + item.streetName + '</option>';
                });
                html = '<option value="' + ids.join(',') + '">Đường</option>' + html;
                $("#select-street_sb").html(html);
            }
        });
    };
    
    function setPropertype(currentPropertypeId) {
		var dataCurrentPropertype = selectValuables[listingTypeId];
		
		// currentPropertyData = [];
        // $(dataCurrentPropertype).each(function (index, item) {
		// 	if (currentPropertypeId.val() && currentPropertypeId.val().length) {
		// 		if (currentPropertypeId.val().includes(item.propertyTypeId.toString())) {
		// 			currentPropertyData.push(item);
		// 		}
		// 	}
        // });

		currentPropertyData = [];
        $(dataCurrentPropertype).each(function (index, itemCat) {
            $(itemCat.propertyTypes).each(function (idx, propType) {
                if (currentPropertypeId.val() && currentPropertypeId.val().length) {
                    if (currentPropertypeId.val().includes(propType.propertyTypeId.toString())) {
                        currentPropertyData.push(propType);
                    }
                }
            });
        });


        return currentPropertyData;
    };

    function showHideItem() {
        if(listingTypeId != '99'){
            var propertyTypes = $('#select-property').val();
            if (!propertyTypes || propertyTypes.length > 1) {
                currentLogicFilter = listingTypeId == 1 ? logicDisplayAdvancedFilter[100] : logicDisplayAdvancedFilter[101];
            }
        }
		
        // Toggle Số tầng
        if (currentLogicFilter[0]) {
            $(".col-floor-container").show();
        } else {
            $(".col-floor-container").hide();
        }

        // Toggle Hướng
        if (currentLogicFilter[1]) {
            $(".col-direction").show();
        } else {
            $(".col-direction").hide();
        }

        // Toggle Phòng ngủ
        if (currentLogicFilter[2]) {
            $(".col-bed-container").show();
        } else {
            $(".col-bed-container").hide();
        }

        // Toggle Phòng tắm
        if (currentLogicFilter[3]) {
            $(".col-bath-container").show();
        } else {
            $(".col-bath-container").hide();
        }
        // Toggle Mặt tiền
        if (currentLogicFilter && currentLogicFilter[4]) {
            $(".col-position-search").show();
        } else {
            $(".col-position-search").hide();
            $(".col-position-search .is_front_alley").prop('checked', false).trigger("change");
        }
        // Toggle Hẻm
        if (currentLogicFilter && currentLogicFilter[5]) {
            $(".col-position-search").show();
        } else {
            $(".col-position-search").hide();
            $(".col-position-search .is_front_alley").prop('checked', false).trigger("change");
        }
        // Tình trạng : Toggle Đã mua/Đã thuê/Đã thẩm định
        if (currentLogicFilter && currentLogicFilter[6]) {
            $(".col-rented-ccch").show();
        } else {
            $(".col-rented-ccch").hide();
        }
        // Toggle Ward
        if (currentLogicFilter && currentLogicFilter[8]) {
            $(".col-ward").show();
        } else {
            $(".col-ward").hide();
        }
        // Toggle YearBuild
        if (currentLogicFilter && currentLogicFilter[9]) {
            $(".col-year-build").show();
            $('.col-price').removeClass('col-6').addClass('col-9');
        } else {
            $(".col-year-build").hide();
            $('.col-price').removeClass('col-9').addClass('col-6');
        }
        // Toggle Diện tích
        if (currentLogicFilter && currentLogicFilter[11]) {
            $(".col-size").show();
        } else {
            $(".col-size").hide();
        }
        // Toggle Đường
        if (currentLogicFilter && currentLogicFilter[12]) {
            $(".col-street").show();
        } else {
            $(".col-street").hide();
        }
        // Toggle Tiến độ dự án
        if (currentLogicFilter && currentLogicFilter[13]) {
            $(".col-progress-project").show();
        } else {
            $(".col-progress-project").hide();
        }
        
        // Toggle Tiến độ dự án
        if (currentLogicFilter && currentLogicFilter[14]) {
            $(".col-unit-price").show();
        } else {
            $(".col-unit-price").hide();
        }
    };

    function appSearch(type) {
		renderSlug(type);
    };

    /* Khởi tạo */
    intit();
};

function renderSlug(type) {
	var slug = '';

	if(listingTypeId == 1){
		slug += '/mua';
	} else if(listingTypeId == 2){
		slug += '/thue';
	} else {
		slug += '/du-an/hcm';
	}

	if (listingTypeId != 99) {
		// Khi không phải là dự án
		if (!currentPropertyData.length || currentPropertyData.length > 1) {
			// Nếu ko chọn bất động sản nào || số lượng bds chọn > 1 => multi bds
			slug += '/bat-dong-san/hcm';
		} else {
			// Nếu chỉ có 1 bds
			slug += '/' + logicRenderPropertySlug[listingTypeId][currentPropertyData[0].propertyTypeId] + '/hcm';
		}
	}
		
	const districtIds = $('#select-district').val();
	const districtTexts = $('#select-district option:selected').toArray().map(item => item.text);
	const wardIds = $('#select-ward').val();
	const wardTexts = $('#select-ward option:selected').toArray().map(item => item.text);
	const streetId = $('#select-street_sb').val();
	const streetText = $('#select-street_sb option:selected').text();
    if (districtIds) {
        $.query = $.query.remove('quan');
        $.query = $.query.remove('phuong');

		// Nếu chọn ALL quận
        if (districtIds.length === $('#select-district option').length){
            $.query = $.query.remove('quan');
        } else {
            // Nếu chỉ chọn 1 quận
            if (districtIds.length === 1) {
                slug += '/' + App.Feature.strToUrl(districtTexts[0]);
    
                // Khi không phải là dự án và chỉ chọn 1 phường
                if (listingTypeId != 99 && wardIds) {
                    if (wardIds.length === 1) {
                        slug += '-' + App.Feature.strToUrl(wardTexts[0]);

                        // Nếu chỉ chọn 1 đường
                        if (streetId && streetId.split(',').length === 1) {
                            slug += '-' + App.Feature.strToUrl(streetText)
                        }
                    } else {
                        $.query = $.query.set('phuong', wardIds.join(','))
                    }
                }
            // Nếu chọn 2 quận trở lên và số quận đang chọn nhỏ hơn tổng số quận đang có
            } else {
                $.query = $.query.set('quan', districtIds.join(','));
    
                // nếu chọn nhiều phường
                if (wardIds && wardIds.length > 0) {
                    $.query = $.query.set('phuong', wardIds.join(','));
                } else {
                    $.query = $.query.remove('phuong');
                }
            } 
        }
	} else {
        $.query = $.query.remove('quan');
    }

	renderParamsNew();

	var link = slug + decodeURIComponent($.query.toString());
	if(type == 1){
		location.href = link;
	} else {
		var title = $('#name-search').val().trim();
		var formData = App.UI.objectifyForm($('#form-search-buy'));
		var filterCommon = {
			filter: {
				listingTypeList : $('.search-type.active').data('value'),
				propertyList : formData.property_type ? formData.property_type.toString() : '',
				directionList : formData.direction ? formData.direction.toString() : '',
				minSize : formData.size_from,
				maxSize: formData.size_to,
				maxBedroom: formData.bed_value,
				maxBathroom: formData.bath_value,
				maxNumberFloor: formData.floor_value,
				minPrice: formData.price_from,
				maxPrice: formData.price_to,
				position: formData.is_front_alley,
				maxYearBuilt: formData.year_build ? formData.year_build : null,
				statusListing : formData.status_listing ? formData.status_listing.toString() : '',
				cityIds: formData.select_city,
				districtIds: formData.select_district,
				wardIds: formData.select_ward,
                streetIds : formData.select_street_sb,
                statusIds : formData.progress
			}
		};
		
		var dataPost = {
			criteriaName : title,
			linkSearch: link,
			filterCommon: filterCommon
		};
		console.log(dataPost);
		App.Feature.Post("/api/save-search", dataPost, function (response) {
			if (response.result) {
				location.href = link;
			}
		});
	}
}

function renderParamsNew() {
	if (listingTypeId != 99 && currentPropertyData.length > 1) {
		// Nếu chọn 2 bds trở lên
		$.query = $.query.set('loai', currentPropertyData.map(x => x.propertyTypeId).join(','));
	} else {
		$.query = $.query.remove('loai');
	}

	var dataForm = App.UI.objectifyForm($('#form-search-buy'));
        
    // price slug
    if(listingTypeId == 1){
        if($('#price-from').val() != ''){
            var priceFrom = parseInt($('#price-from').val())*1000000000;
        }
        if($('#price-to').val() != ''){
            var priceTo = parseInt($('#price-to').val())*1000000000;
        }
        if($('#unit-price-from').val() != ''){
            var unitPriceFrom = parseInt($('#unit-price-from').val())*1000000;
        }
        if($('#unit-price-to').val() != ''){
            var unitPriceTo = parseInt($('#unit-price-to').val())*1000000;
        }
    } else if (listingTypeId == 2){
        if($('#price-from').val() != ''){
            var priceFrom = parseInt($('#price-from').val())*1000000;
        }
        if($('#price-to').val() != ''){
            var priceTo = parseInt($('#price-to').val())*1000000;
        }
    } else {
        // dự án
        if($('.typeprice:checked').val() == 1){
            // chọn Giá mua
            if($('#price-from').val() != ''){
                var priceFrom = parseInt($('#price-from').val())*1000000000;
            }
            if($('#price-to').val() != ''){
                var priceTo = parseInt($('#price-to').val())*1000000000;
            }
        } else if($('.typeprice:checked').val() == 2){
            // chọn Giá thuê
            if($('#price-from').val() != ''){
                var priceFrom = parseInt($('#price-from').val())*1000000;
            }
            if($('#price-to').val() != ''){
                var priceTo = parseInt($('#price-to').val())*1000000;
            }
        }
    }
    if(priceFrom){
        priceFrom = renderPriceValue(priceFrom);
    }
    if(priceTo){
        priceTo = renderPriceValue(priceTo);
    }
    if(priceFrom || priceTo){
        if (priceFrom && priceTo) {
            priceSlug = priceFrom + "-" + priceTo;
        } else if (priceTo) {
            priceSlug = 0 + "-" + priceTo;
        } else if (priceFrom) {
            priceSlug = priceFrom;
        }
    }
    
    if(priceSlug){
        priceSlug = priceSlug.replace("ty-", "-").replace("trieu-", "-").replace("ngan-", "-").trim();
    }
    $.query = priceSlug ? $.query.set("gia", priceSlug) : $.query.remove("gia");
    
    if(unitPriceFrom){
        unitPriceFrom = renderPriceValue(unitPriceFrom);
    }
    if(unitPriceTo){
        unitPriceTo = renderPriceValue(unitPriceTo);
    }
    if(unitPriceFrom || unitPriceTo){
        if (unitPriceFrom && unitPriceTo) {
            unitPriceSlug = unitPriceFrom + "-" + unitPriceTo;
        } else if (unitPriceTo) {
            unitPriceSlug = 0 + "-" + unitPriceTo;
        } else if (unitPriceFrom) {
            unitPriceSlug = unitPriceFrom;
        }
    }
    if(unitPriceSlug){
        unitPriceSlug = unitPriceSlug.replace("trieu-", "-").trim();
    }
    $.query = unitPriceSlug ? $.query.set("dongia", unitPriceSlug) : $.query.remove("dongia");

    // Tạo size slug
    if (currentLogicFilter[11]) {
        var sizeSlug = false;
        var sizeFrom = $('#size-from').val();
        var sizeTo = $('#size-to').val();

        if(sizeFrom.length!=0 && sizeTo.length!=0){
            sizeSlug = sizeFrom + "-" + sizeTo;
        } else if(sizeFrom.length==0 && sizeTo.length!=0){
            sizeSlug = 0 + "-" + sizeTo;
        } else if(sizeFrom.length!=0 && sizeTo.length==0){
            sizeSlug = sizeFrom;
        }
        $.query = sizeSlug ? $.query.set("dientich", sizeSlug) : $.query.remove("dientich");
    } else {
        $.query = $.query.remove("dientich");
    }
    
    /* Tạo slug cho Tầng */
    if (currentLogicFilter[0]) {
        $.query = (parseInt(dataForm.floor_value) > -1 && dataForm.floor_value != 0) ? $.query.set("tang", dataForm.floor_value) : $.query.remove("tang");
    } else {
        $.query = $.query.remove("tang");
    }

    /* Tạo slug cho Hướng */
    if (currentLogicFilter[1]) {
        if (dataForm.direction && dataForm.direction.toString() === "1,2,3,4,5,6,7,8") {
            dataForm.direction = ["1", "2", "3", "8", "5", "6", "7", "4"];
        }
        $.query = (typeof dataForm.direction != "undefined" && dataForm.direction.length != 0 && dataForm.direction[0] != '') ? $.query.set("huong", dataForm.direction.join(',')) : $.query.remove("huong");
    } else {
        $.query = $.query.remove("huong");
    }

    /* Tạo slug cho Phòng ngủ */
    if (currentLogicFilter[2]) {
        $.query = (parseInt(dataForm.bed_value) > -1 && dataForm.bed_value != 0) ? $.query.set("phongngu", dataForm.bed_value) : $.query.remove("phongngu");
    } else {
        $.query = $.query.remove("phongngu");
    }

    /* Tạo slug cho Phòng tắm */
    if (currentLogicFilter[3]) {
        $.query = (parseInt(dataForm.bath_value) > -1 && dataForm.bath_value != 0) ? $.query.set("phongtam", dataForm.bath_value) : $.query.remove("phongtam");
    } else {
        $.query = $.query.remove("phongtam");
    }

    /* Tạo slug đã bán, đã thuê, đã thẩm định */
    if (currentLogicFilter[6]) {
        if (typeof dataForm.status_listing != "undefined") {
            $.query = (typeof dataForm.status_listing != "undefined" && dataForm.status_listing.length != 0 && dataForm.status_listing[0] != '') ? $.query.set("statusListing", dataForm.status_listing.join(',')) : $.query.remove("statusListing");
        } else {
            $.query = $.query.remove("statusListing");
        }
    } else {
        $.query = $.query.remove("statusListing");
    }

    /* Tạo slug cho Mặt tiền - Hẻm  : 0 - mặt tiền; 1 - hẻm*/
    if (currentLogicFilter[4]) {
        if (typeof dataForm.is_front_alley != "undefined" && dataForm.is_front_alley === "0") {
            $.query = $.query.set("isRoadFront", 1);
        } else {
            $.query = $.query.remove("isRoadFront");
        }
    } else {
        $.query = $.query.remove("isRoadFront");
    }
    
    // hẻm
    if (currentLogicFilter[5]) {
        if (typeof dataForm.is_front_alley != "undefined" && dataForm.is_front_alley === "1") {
            $.query = $.query.set("isAlley", 1);
        } else {
            $.query = $.query.remove("isAlley");
        }
    } else {
        $.query = $.query.remove("isAlley");
    }
    
    // độ rộng hẻm
    if (currentLogicFilter[5]) {
        if (dataForm.is_front_alley == 1 && typeof dataForm.alley != "undefined" && dataForm.alley != '') {
            $.query = $.query.set("alley", dataForm.alley);
        } else {
            $.query = $.query.remove("alley");
        }
    } else {
        $.query = $.query.remove("alley");
    }
    // Tạo slug cho keyword
    if ($('#search_text').val() != '') {
        $.query = $.query.set("keyword", $('#search_text').val());
    } else {
        $.query = $.query.remove("keyword");
    }
    // Tạo slug cho Năm xây dựng, loại giá - dự án
    if (currentLogicFilter[9]) {
        if (typeof dataForm.select_year != "undefined") {
            $.query = $.query.set("year", dataForm.select_year);
        } else {
            $.query = $.query.remove("year");
		}
    } else {
        $.query = $.query.remove("year");
	}
    
    // Tạo slug cho loại giá - dự án
    if (currentLogicFilter[10]) {
        if ($('.typeprice:checked').val()) {
            $.query = $.query.set("loaigia", $('.typeprice:checked').val());
        } else {
            $.query = $.query.remove("loaigia");
        }
    } else{
		$.query = $.query.remove("loaigia");
	}
    
    // Tạo slug cho Tiến độ - dự án
    if (currentLogicFilter[13]) {
        if (typeof dataForm.progress != "undefined") {
            $.query = (typeof dataForm.progress != "undefined" && dataForm.progress.length != 0 && dataForm.progress[0] != '') ? $.query.set("tiendo", dataForm.progress.join(',')) : $.query.remove("tiendo");
        } else {
            $.query = $.query.remove("tiendo");
        }
    } else {
        $.query = $.query.remove("tiendo");
    }
    
    // Tạo slug cho 3D tour
    if (typeof dataForm.virtual_touring != "undefined" && dataForm.virtual_touring === "1") {
        $.query = $.query.set("virtualtouring", 1);
    } else {
        $.query = $.query.remove("virtualtouring");
    }
    
    $.query = $.query.set("action", 1);
}

function renderParamsKeyword() {
    $.query = $.query.empty();
    
	if (listingTypeId != 99 && currentPropertyData.length > 1) {
		// Nếu chọn 2 bds trở lên
		$.query = $.query.set('loai', currentPropertyData.map(x => x.propertyTypeId).join(','));
	} else {
		$.query = $.query.remove('loai');
	}

	var dataForm = App.UI.objectifyForm($('#form-search-buy'));
        
    // price slug
    if(listingTypeId == 1){
        if($('#price-from').val() != ''){
            var priceFrom = parseInt($('#price-from').val())*1000000000;
        }
        if($('#price-to').val() != ''){
            var priceTo = parseInt($('#price-to').val())*1000000000;
        }
        if($('#unit-price-from').val() != ''){
            var unitPriceFrom = parseInt($('#unit-price-from').val())*1000000;
        }
        if($('#unit-price-to').val() != ''){
            var unitPriceTo = parseInt($('#unit-price-to').val())*1000000;
        }
    } else if (listingTypeId == 2){
        if($('#price-from').val() != ''){
            var priceFrom = parseInt($('#price-from').val())*1000000;
        }
        if($('#price-to').val() != ''){
            var priceTo = parseInt($('#price-to').val())*1000000;
        }
    } else {
        // dự án
        if($('.typeprice:checked').val() == 1){
            // chọn Giá mua
            if($('#price-from').val() != ''){
                var priceFrom = parseInt($('#price-from').val())*1000000000;
            }
            if($('#price-to').val() != ''){
                var priceTo = parseInt($('#price-to').val())*1000000000;
            }
        } else if($('.typeprice:checked').val() == 2){
            // chọn Giá thuê
            if($('#price-from').val() != ''){
                var priceFrom = parseInt($('#price-from').val())*1000000;
            }
            if($('#price-to').val() != ''){
                var priceTo = parseInt($('#price-to').val())*1000000;
            }
        }
    }
    if(priceFrom){
        priceFrom = renderPriceValue(priceFrom);
    }
    if(priceTo){
        priceTo = renderPriceValue(priceTo);
    }
    if(priceFrom || priceTo){
        if (priceFrom && priceTo) {
            priceSlug = priceFrom + "-" + priceTo;
        } else if (priceTo) {
            priceSlug = 0 + "-" + priceTo;
        } else if (priceFrom) {
            priceSlug = priceFrom;
        }
    }
    
    if(priceSlug){
        priceSlug = priceSlug.replace("ty-", "-").replace("trieu-", "-").replace("ngan-", "-").trim();
    }
    $.query = priceSlug ? $.query.set("gia", priceSlug) : $.query.remove("gia");
    
    if(unitPriceFrom){
        unitPriceFrom = renderPriceValue(unitPriceFrom);
    }
    if(unitPriceTo){
        unitPriceTo = renderPriceValue(unitPriceTo);
    }
    if(unitPriceFrom || unitPriceTo){
        if (unitPriceFrom && unitPriceTo) {
            unitPriceSlug = unitPriceFrom + "-" + unitPriceTo;
        } else if (unitPriceTo) {
            unitPriceSlug = 0 + "-" + unitPriceTo;
        } else if (unitPriceFrom) {
            unitPriceSlug = unitPriceFrom;
        }
    }
    if(unitPriceSlug){
        unitPriceSlug = unitPriceSlug.replace("trieu-", "-").trim();
    }
    $.query = unitPriceSlug ? $.query.set("dongia", unitPriceSlug) : $.query.remove("dongia");

    // Tạo size slug
    if (currentLogicFilter[11]) {
        var sizeSlug = false;
        var sizeFrom = $('#size-from').val();
        var sizeTo = $('#size-to').val();

        if(sizeFrom.length!=0 && sizeTo.length!=0){
            sizeSlug = sizeFrom + "-" + sizeTo;
        } else if(sizeFrom.length==0 && sizeTo.length!=0){
            sizeSlug = 0 + "-" + sizeTo;
        } else if(sizeFrom.length!=0 && sizeTo.length==0){
            sizeSlug = sizeFrom;
        }
        $.query = sizeSlug ? $.query.set("dientich", sizeSlug) : $.query.remove("dientich");
    } else {
        $.query = $.query.remove("dientich");
    }
    
    /* Tạo slug cho Tầng */
    if (currentLogicFilter[0]) {
        $.query = (parseInt(dataForm.floor_value) > -1 && dataForm.floor_value != 0) ? $.query.set("tang", dataForm.floor_value) : $.query.remove("tang");
    } else {
        $.query = $.query.remove("tang");
    }

    /* Tạo slug cho Hướng */
    if (currentLogicFilter[1]) {
        if (dataForm.direction && dataForm.direction.toString() === "1,2,3,4,5,6,7,8") {
            dataForm.direction = ["1", "2", "3", "8", "5", "6", "7", "4"];
        }
        $.query = (typeof dataForm.direction != "undefined" && dataForm.direction.length != 0 && dataForm.direction[0] != '') ? $.query.set("huong", dataForm.direction.join(',')) : $.query.remove("huong");
    } else {
        $.query = $.query.remove("huong");
    }

    /* Tạo slug cho Phòng ngủ */
    if (currentLogicFilter[2]) {
        $.query = (parseInt(dataForm.bed_value) > -1 && dataForm.bed_value != 0) ? $.query.set("phongngu", dataForm.bed_value) : $.query.remove("phongngu");
    } else {
        $.query = $.query.remove("phongngu");
    }

    /* Tạo slug cho Phòng tắm */
    if (currentLogicFilter[3]) {
        $.query = (parseInt(dataForm.bath_value) > -1 && dataForm.bath_value != 0) ? $.query.set("phongtam", dataForm.bath_value) : $.query.remove("phongtam");
    } else {
        $.query = $.query.remove("phongtam");
    }

    /* Tạo slug đã bán, đã thuê, đã thẩm định */
    if (currentLogicFilter[6]) {
        if (typeof dataForm.status_listing != "undefined") {
            $.query = (typeof dataForm.status_listing != "undefined" && dataForm.status_listing.length != 0 && dataForm.status_listing[0] != '') ? $.query.set("statusListing", dataForm.status_listing.join(',')) : $.query.remove("statusListing");
        } else {
            $.query = $.query.remove("statusListing");
        }
    } else {
        $.query = $.query.remove("statusListing");
    }

    /* Tạo slug cho Mặt tiền - Hẻm  : 0 - mặt tiền; 1 - hẻm*/
    if (currentLogicFilter[4]) {
        if (typeof dataForm.is_front_alley != "undefined" && dataForm.is_front_alley === "0") {
            $.query = $.query.set("isRoadFront", 1);
        } else {
            $.query = $.query.remove("isRoadFront");
        }
    } else {
        $.query = $.query.remove("isRoadFront");
    }
    
    // hẻm
    if (currentLogicFilter[5]) {
        if (typeof dataForm.is_front_alley != "undefined" && dataForm.is_front_alley === "1") {
            $.query = $.query.set("isAlley", 1);
        } else {
            $.query = $.query.remove("isAlley");
        }
    } else {
        $.query = $.query.remove("isAlley");
    }
    
    // độ rộng hẻm
    if (currentLogicFilter[5]) {
        if (dataForm.is_front_alley == 1 && typeof dataForm.alley != "undefined" && dataForm.alley != '') {
            $.query = $.query.set("alley", dataForm.alley);
        } else {
            $.query = $.query.remove("alley");
        }
    } else {
        $.query = $.query.remove("alley");
    }
    // Tạo slug cho keyword
    if ($('#search_text').val() != '') {
        $.query = $.query.set("keyword", $('#search_text').val());
    } else {
        $.query = $.query.remove("keyword");
    }
    // Tạo slug cho Năm xây dựng, loại giá - dự án
    if (currentLogicFilter[9]) {
        if (typeof dataForm.select_year != "undefined") {
            $.query = $.query.set("year", dataForm.select_year);
        } else {
            $.query = $.query.remove("year");
		}
    } else {
        $.query = $.query.remove("year");
	}
    
    // Tạo slug cho loại giá - dự án
    if (currentLogicFilter[10]) {
        if ($('.typeprice:checked').val()) {
            $.query = $.query.set("loaigia", $('.typeprice:checked').val());
        } else {
            $.query = $.query.remove("loaigia");
        }
    } else{
		$.query = $.query.remove("loaigia");
	}
    
    // Tạo slug cho Tiến độ - dự án
    if (currentLogicFilter[13]) {
        if (typeof dataForm.progress != "undefined") {
            $.query = (typeof dataForm.progress != "undefined" && dataForm.progress.length != 0 && dataForm.progress[0] != '') ? $.query.set("tiendo", dataForm.progress.join(',')) : $.query.remove("tiendo");
        } else {
            $.query = $.query.remove("tiendo");
        }
    } else {
        $.query = $.query.remove("tiendo");
    }
    
    // Tạo slug cho 3D tour
    if (typeof dataForm.virtual_touring != "undefined" && dataForm.virtual_touring === "1") {
        $.query = $.query.set("virtualtouring", 1);
    } else {
        $.query = $.query.remove("virtualtouring");
    }
    
    $.query = $.query.set("action", 1);
}

function multiSelectOptions (ele, placeholder, selectAll = 'Tất cả') {
    ele.multiselect({
		columns: 1,
		search: true,
		texts: {
			placeholder,
			search: '', // search input placeholder text
			selectedOptions: ' loại', // selected suffix text
			selectAll, // select all text
			unselectAll: 'Bỏ tất cả', // unselect all text
			noneSelected: 'Không chọn cái nào' // None selected text
		},
		showCheckbox: true,
		selectAll: true,
        selectGroup: true,
        onOptionClick: function( element, option ){
            // toggle select all 
            const lengthOfLi = ele.next().find('li:not(.optgroup)').length;
            const lengthOfLiSelected = ele.next().find('li.selected:not(.optgroup)').length;
            toggleSelectAll(ele, '.ms-selectall.global input', lengthOfLi, lengthOfLiSelected);


            //toggle select group
            let isChecked = true;
            let _elm = null;
            let arrChecked = [];
            $(option).parent().parent().parent().children().each(function(idx, elm) {
                _elm = $(elm);
                if(!$(elm).hasClass("selected")) {
                    _elm.parent().prev().not(".global").children("span").html("<i class='fa fa-minus'></i>");
                    isChecked = false;
                    arrChecked.push(isChecked);
                    //return false;
                } else {
                    isChecked = true;
                    arrChecked.push(isChecked);
                }
            });
            if(arrChecked.every(item => item === false)) {
                _elm.parent().prev().children("span").empty();
            }
            _elm.parent().prev().children("input").prop("checked", arrChecked.every(item => item === true));
            return;
        }
	});
}

//
$(document).ready(function () {
    multiSelectOptions($('#select-property'), 'Chọn loại BĐS');

    // toggle select all for property
    const toggleCheckallProperty = $("#select-property");
    toggleSelectAll(toggleCheckallProperty, '.ms-selectall input', toggleCheckallProperty.next().find('li:not(.optgroup)').length, toggleCheckallProperty.next().find('li.selected:not(.optgroup)').length);

    render_slider_price($(".group-range-price"));
    render_slider_size($(".group-range-price"));
    
//    if(listingTypeId == "2"){
//        $('.modalSearch .search-rent').trigger('click');
//    }

    // if not check all, not check all child items
    if (typeof options != "undefined" && options.directionList === '1,2,3,4,5,6,7,8') {
        $('#direction-all').prop('checked', false);
        $('.direction-advance').prop('checked', false);
    }
    search_bar();
    $('input[name="search_text"]').searchKeyword({
        limit_item:10,
        height:50,
        data_default:function (dropdown_container) {
        },
        click_dropdown:function (dropdown,dropdown_container) {
        }
	});
	
	if (listingTypeId == 99) {
		$('#select-property').next().hide();
	}

	/* var propertyTypes = $('#select-property').val();
	if (propertyTypes) {
		if (propertyTypes.length === $('#select-property option').length) {
			$('#select-property option').removeAttr('selected');
			$('#select-property').multiselect('reload');
			$('#select-property').next().children().first().children().first().html('Tất cả');

			$.query = $.query.remove('loai');
			var newUrl =
				location.href.split('?')[0] +
				decodeURIComponent($.query.toString());
			history.replaceState({ path: newUrl }, '', newUrl);
		}
	} else {
		$('#select-property').next().children().first().children().first().html('Tất cả');
	} */
    changeUXPropertyType();

    

});

function changeUXPropertyType() {

    $("#ms-list-1").find('.ms-selectall').not(".global").each(function(idx, elm) {
        $(elm).html($(elm).html().replace('Tất cả',$(elm).prev().html()));
        $(elm).prev().remove();
    });

    $("#ms-list-1").find('.ms-selectall.global').click(function() {
        if($(this).find("input").prop("checked")) {
            //opt group switch to false
            $("#ms-list-1").find('.ms-selectall').not(".global").find("input").prop("checked", false);
            $("#ms-list-1").find('.ms-selectall').not(".global").find("span").empty();
        } else {
            //opt group switch to true
            $("#ms-list-1").find('.ms-selectall').not(".global").find("input").prop("checked", true);
            $("#ms-list-1").find('.ms-selectall').not(".global").find("span").empty();
        }
    });

    let checkedAllArr = [];
    $("#ms-list-1").find('.ms-selectall').not(".global").each(function(idx, elm){
        let checkedArr = [];
        $(this).next().find("input").each(function(idx2, elm2) {
            //3 cases
            checkedArr.push($(elm2).prop("checked"));
            checkedAllArr.push($(elm2).prop("checked"));
        });
        if (checkedArr.every(v => v === true)) {
            $(this).find("input").prop("checked", true);
        }
        else if (checkedArr.every(v => v === false)) {
            $(this).find("span").empty();
        } else {
            $(this).find("span").html("<i class='fa fa-minus'></i>");
        }
    });
    //toggle select all
    if (checkedAllArr.every(v => v === true)) {
        $("#ms-list-1").find('.ms-selectall.global').find("input").prop("checked", true);
        checkedAllArr = [];
    }

    $("#ms-list-1").find('.ms-selectall').not(".global").unbind("click").click(function(e) {
        e.preventDefault();
        const optGroup = $(this);
        if(!optGroup.find("input").prop("checked")) {
            optGroup.children("span").empty();
            //$(this).next().show();
            //$(this).find("i").removeClass('fa-angle-down').addClass('fa-angle-up');
        } else {
            optGroup.children("span").empty();
            //$(this).next().hide();
            //$(this).find("i").removeClass('fa-angle-up').addClass('fa-angle-down');
        }
        setTimeout(function() {
            if (optGroup.next().find("input").val() == 4 && optGroup.next().find("input").prop("checked")) {
                optGroup.find("input").prop("checked", true);
                optGroup.children("span").empty();
                //$(this).next().show();
                //$(this).find("i").removeClass('fa-angle-down').addClass('fa-angle-up');
            }
            const lengthOfLi = $('#select-property[multiple]').next().find('li:not(.optgroup)').length;
            const lengthOfLiSelected = $('#select-property[multiple]').next().find('li.selected:not(.optgroup)').length;
            toggleSelectAll($('#select-property[multiple]'), '.ms-selectall.global input', lengthOfLi, lengthOfLiSelected);
        }, 1)
    });

    $("#ms-list-1").find('.ms-selectall').not(".global").each(function(idx, elm){
        $(this).css({"width": "100%"});
        $(this).append('<i class="fa fa-angle-down arrow-float-right"></i>');
        $(this).next().hide();
    });

    

    $("#ms-list-1").find('.ms-selectall').not(".global").find('i').click(function(e) {
        e.preventDefault();
        e.stopPropagation();
        e.stopImmediatePropagation();
        if($(this).hasClass("fa-angle-down")) {

            $(this).parent().next().show();
            $(this).removeClass('fa-angle-down').addClass('fa-angle-up');

        } else {

            $(this).parent().next().hide();
            $(this).removeClass('fa-angle-up').addClass('fa-angle-down');

        }
        $("#ms-list-1").find('.ms-selectall').not(".global").not($(this).parent()).next().hide();
        $("#ms-list-1").find('.ms-selectall').not(".global").not($(this).parent()).find('i').not('.fa-minus').removeClass('fa-angle-up').addClass('fa-angle-down');
    });

    

}
