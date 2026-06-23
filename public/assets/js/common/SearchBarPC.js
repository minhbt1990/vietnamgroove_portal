/*
* 0 : Số tầng
* 1 : Hướng top
* 2 : Phòng ngủ top
* 3 : Phòng tắm advance
* 4 : Mặt tiền top
* 5 : Hẻm  top
* 6 : Đã thuê, Đã bán, Đã thẩm định, Đặc biệt // tình trạng
* 7 : ListingType
* 8 : Yearbuild
* 9 : TypePrice
* 10 : Diện tích
* 11 : ward

* 12 : Tiến độ dự án
* 13 : Đường

* 14 : Loại nội dung on Top for only Dự án
* 15 : Loại nội dung on advance (ngoại trừ dự án)
* 16 : Đơn giá
* 17 : direction advance
* 18 : position advance
* 19 : bedroom advance
* 20 : tinh trang top bar
*/
var priceSlug = false;
var unitPriceSlug = false;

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

var logicDisplayAdvancedFilter = {
    //Id bất động sản: [0.Số tầng, 1.Hướng, 2.Phòng ngủ, 3.Phòng tắm, 4.Mặt Tiền, 5.Hẻm, 6.Đã Thuê, 7.ListingType, 8.YearBuild, 9.TypePrice, 10.Diện tích, 11.ward, 12.tiến độ, 13.đường, 14.Loại nội dung on Top for only Dự án, 15.Loại nội dung on advance (ngoại trừ dự án), 16.unit price, 17.direction advance, 18.position advance, 19.bedroom advance]
    "0": [true, true, true, true, true, true, true, true, false, false, true, true, false, true, false, true, false, false, false, false],
    
    "1": [false, false, true, true, false, false, true, true, false, false, true, true, false, true, false, true, false, true, false, false], // 1 : thuê chung cư căn hộ
    
    "2": [true, false, false, true, true, true, true, true, false, false, true, true, false, true, false, true, false, true, false, true], // 2: thuê nhà riêng

    "3": [true, false, false, true, true, true, true, true, false, false, true, true, false, true, false, true, false, true, false, true],
    
    //[0.Số tầng, 1.Hướng, 2.Phòng ngủ, 3.Phòng tắm, 4.Mặt Tiền, 5.Hẻm, 6.Đã Thuê, 7.ListingType, 8.YearBuild, 9.TypePrice, 10.Diện tích, 11.ward, 12.tiến độ, 13.đường, 14.Loại nội dung on Top for only Dự án, 15.Loại nội dung on advance (ngoại trừ dự án), 16.unit price, 17.direction advance, 18.position advance, 19.bedroom advance]
    
    "4": [false, false, false, false, false, false, false, false, false, false, true, true, false, true, false, true, false, false, false, false, true], // 2: thuê văn phòng
    
    "8": [false, false, false, true, false, false, true, false, false, false, true, true, false, true, false, true, true, true, false, true], // 8: mua chung cư căn hộ

    "7": [false, false, false, false, false, false, false, false, false, false, true, true, false, true, false, true, false, false, false, false, true], 
    
    
    "9": [true, false, false, true, false, false, true, false, false, false, true, true, false, true, false, true, true, true, true, true], // 9: mua biet thu
                                                                            
    "10": [false, false, false, false, false, false, false, false, false, true, true, true, false, true, false, true, false, false, false, false, true ], // 10: thue nha -> phong cho thue

    "11": [true, false, false, true, false, false, true, false, false, false, true, true, false, true, false, true, true, true, true, true], // 11: mua nhà riêng


    
    
    "14": [false, false, false, false, false, false, true, false, false, false, true, true, false, true, false, true, true, true, true, false], // 14: mua đất nền dự án
	
    "15": [false, false, false, false, false, false, true, false, false, false, true, true, false, true, false, true, true, true, false, false], // 15: du an studio



    "16": [false, false, false, true, false, false, true, false, false, false, true, true, false, true, false, true, true, true, false, true], // 16: penhouse

    "17": [false, false, false, true, false, false, true, false, false, false, true, true, false, true, false, true, true, true, false, true], // 17: duplex
    
    //[0.Số tầng, 1.Hướng, 2.Phòng ngủ, 3.Phòng tắm, 4.Mặt Tiền, 5.Hẻm, 6.Đã Thuê, 7.ListingType, 8.YearBuild, 9.TypePrice, 10.Diện tích, 11.ward, 12.tiến độ, 13.đường, 14.Loại nội dung on Top for only Dự án, 15.Loại nội dung on advance (ngoại trừ dự án), 16.unit price, 17.direction advance, 18.position advance, 19.bedroom advance]
    "18": [false, false, false, false, false, false, true, false, false, false, true, true, false, true, false, true, true, true, false, false], // 18: shophouse


    "20": [false, false, false, false, false, false, true, false, false, false, true, true, false, true, false, true, true, true, false, false], // 20: officetel

    "21": [true, false, false, true, false, false, true, false, false, false, true, true, false, true, false, true, true, true, true, true], // 21: du an biet thu

    "22": [true, false, false, true, false, false, true, false, false, false, true, true, false, true, false, true, true, true, true, true], // 22: nha lien ke

    "27": [false, false, true, true, false, false, true, true, false, false, true, true, false, true, false, true, false, false, false, false], // 22: thuê dự án -> phòng cho thuê

    "29": [false, false, true, true, false, false, true, true, false, false, true, true, false, true, false, true, false, true, false, false], // 22: thuê dự án -> penhouse

    "28": [false, false, true, true, false, false, true, true, false, false, true, true, false, true, false, true, false, true, false, false], // 28: thuê dự án -> studio

    "30": [false, false, true, true, false, false, true, true, false, false, true, true, false, true, false, true, false, true, false, false], // 22: thuê dự án -> penhouse

    "32": [false, true, false, false, false, false, true, true, false, false, true, true, false, true, false, true, false, false, false, false], // 32: thuê dự án -> shophouse

    //[0.Số tầng, 1.Hướng, 2.Phòng ngủ, 3.Phòng tắm, 4.Mặt Tiền, 5.Hẻm, 6.Đã Thuê, 7.ListingType, 8.YearBuild, 9.TypePrice, 10.Diện tích, 11.ward, 12.tiến độ, 13.đường, 14.Loại nội dung on Top for only Dự án, 15.Loại nội dung on advance (ngoại trừ dự án), 16.unit price, 17.direction advance, 18.position advance, 19.bedroom advance]
    "33": [false, true, false, false, false, false, true, true, false, false, true, true, false, true, false, true, false, false, false, false], // 33: thuê dự án -> officetel

    "34": [false, false, true, true, false, false, true, true, false, false, true, true, false, true, false, true, false, false, false, false], // 34: thuê dự án -> can ho dich vu

    "25": [false, false, true, true, false, false, true, true, false, false, true, true, false, true, false, true, false, false, false, false], // 34: thuê nha -> can ho dich vu
    
    "35": [true, false, false, true, true, true, true, true, false, false, true, true, false, true, false, true, false, true, false, true], // 35: thuê dự án -> biet thu

    "36": [true, false, false, true, true, true, true, true, false, false, true, true, false, true, false, true, false, true, false, true], // 36: thuê dự án -> nha lien ke

    
    /*
        * 0 : Số tầng
        * 1 : Hướng top
        * 2 : Phòng ngủ top
        * 3 : Phòng tắm advance
        * 4 : Mặt tiền top // vị trí
        * 5 : Hẻm  top // vị trí
        * 6 : Đã thuê, Đã bán, Đã thẩm định, Đặc biệt // tình trạng
        * 7 : ListingType
        * 8 : Yearbuild
        * 9 : TypePrice // đơn giá
        * 10 : Diện tích
        * 11 : ward
        * 12 : Tiến độ dự án
        * 13 : Đường
        * 14 : Loại nội dung on Top for only Dự án
        * 15 : Loại nội dung on advance (ngoại trừ dự án)
        * 16 : Đơn giá
        * 17 : direction advance
        * 18 : position advance
        * 19 : bedroom advance
    */


    
    "37": [false, false, false, false, true, true, true, false, false, false, true, true, false, true, false, true, false, true, false, false], // 37: thuê dự án -> đất nền

    "38": [false, false, false, false, true, true, true, false, false, false, true, true, false, true, false, true, false, true, false, false], // 38: thuê dự án -> nha xưởng - nhà kho

    "39": [false, false, false, false, true, true, true, false, false, false, true, true, false, true, false, true, false, true, false, false], // 39: thuê dự án -> đất nông nghiệp

    "40": [false, false, false, false, false, false, true, false, false, false, true, true, false, true, false, true, true, true, false, false], // 40: mua dự án -> shophouse chân đế
    
    "41": [false, true, false, false, false, false, true, false, false, false, true, true, false, true, false, true, false, false, false, false], // 41: thue dự án -> shophouse chân đế
    
    "13": [false, false, false, false, false, false, true, false, false, false, true, true, false, true, false, true, true, true, true, false], // 13: mua đất nền

    "23": [false, false, false, false, false, false, true, false, false, false, true, true, false, true, false, true, true, true, true, false], // 23: nha xuong - nha kho

    "24": [false, false, false, false, false, false, true, false, false, false, true, true, false, true, false, true, true, true, true, false], // 24: dat nong nghiep

    
    "99": [false, false, false, false, false, false, false, false, true, true, false, false, true, false, true, false, false, false, false, false], // 99 : tự đặt cho Dự án
	
    "100": [false, false, false, false, false, false, true, false, false, false, true, true, false, true, false, true, true, true, false, false], // 100: mua Multi bất động sản	
	
    "101": [false, true, false, false, false, false, true, false, false, false, true, true, false, true, false, true, false, false, false, false] // 101: thuê Multi bất động sản	
};
//var logic = selectValuables[listingTypeId][0].propertyTypeId;
const logic = listingTypeId == "99" ? selectValuables[listingTypeId][0].propertyTypeId : selectValuables[listingTypeId][0].propertyTypes[0].propertyTypeId;
if (logic !== null) {
    var currentLogicFilter = logicDisplayAdvancedFilter[logic];
} else {
    var currentLogicFilter = logicDisplayAdvancedFilter[0];
}

if ((typeof options != "undefined" && typeof options.propertyList != "undefined")) {
    if(options.propertyList == '1,2,11,13,8,14' || options.propertyList == '1,2' || options.propertyList == '11,13,8,14'){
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

var render_slider_price = function (e) {
    e.each(function () {
        var $wslide = $(this),
        //init for price
        $range = $(this).find(".price-range-input"),
        $input = $(this).find(".price-input-1"),
        $input2 = $(this).find(".price-input-2"),
        $title_price = $("#title-price"),
        min = parseInt($range.data('min')),
        max = parseInt($range.data('max')),
        from = parseInt($range.data('from')),
        to = parseInt($range.data('to')),
        step = $range.data('step'),
        instance,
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
            max_postfix: '+',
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
    let isChecked = false
    if (notSelectedLength == selectedLength) {
        isChecked = true
    } else {
        isChecked = false
    }
    itemContainer.next().find(selectAllEle).prop('checked', isChecked);

    return
}
const toggleSelectAllAdvance = function (itemContainer, selectAllEle, notSelectedLength, selectedLength) {
    // toggle select all 
    let isChecked = false
    if (notSelectedLength == selectedLength) {
        isChecked = true
    } else {
        isChecked = false
    }
    itemContainer.find(selectAllEle).prop('checked', isChecked);

    return
}

var search_bar = function () {
    var self = this;
    function intit() {
        initVAR();
        eventInit();
        showHideItem();
    };
            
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
        onOptionClick: function( ele, option ){
            const thisOpt = $(option);
            const parentWards = $('#select-ward');
            const parentDistricts = $('#select-district');
            const parentStreet = $('#select-street_sb');
            const currentWardId = $(parentWards).next().find('li.selected input').val();
    
            // get list options in current group
            const optGroupCurrent = thisOpt.parents('li.optgroup')
            const lengthOfLi = optGroupCurrent.find('li').length
            const lengthOfLiSelected = optGroupCurrent.find('li.selected').length;
            toggleSelectAllAdvance(optGroupCurrent, '.ms-selectall input', lengthOfLi, lengthOfLiSelected)

            // unmark select & set street 
            let disabledStreet = false
            if (!optGroupCurrent.find('.ms-selectall input').prop('checked')) { 
                if (parentWards.next().find('li.selected').length == 1 && parentDistricts.next().find('li.selected').length == 1)  { 
                    setStreet_sb(currentWardId);
                } else {
                    disabledStreet = true
                }
            } else {
                disabledStreet = true
            }
            parentStreet.html('<option value="-1">Đường</option>').prop('disabled', disabledStreet);
        },
        onSelectAll: function (element, option) {
            $("#select-street_sb").html('<option value="-1">Đường</option>').prop('disabled', true);
        },
    });

    function initVAR() {
        multiSelectOptions($('#select-property'), 'Chọn loại BĐS')
        multiSelectOptions($('#select-direction'), 'Hướng')
        multiSelectOptions($('#select-status'), 'Tình trạng')
        multiSelectOptions($('#select-progress'), 'Tiến độ')
        multiSelectOptions($('#select-district'), 'Quận/Huyện')

        // toggle select all for property
        const toggleCheckallProperty = $("#select-property")
        toggleSelectAll(toggleCheckallProperty, '.ms-selectall input', toggleCheckallProperty.next().find('li:not(.optgroup)').length, toggleCheckallProperty.next().find('li.selected:not(.optgroup)').length)

        // toggle select all for direction
        const toggleCheckallDirection = $('#select-direction')
        toggleSelectAll(toggleCheckallDirection, '.ms-selectall input', toggleCheckallDirection.next().find('li:not(.optgroup)').length, toggleCheckallDirection.next().find('li.selected:not(.optgroup)').length)

        // toggle select all for status
        const toggleCheckallStatus = $('#select-status')
        toggleSelectAll(toggleCheckallStatus, '.ms-selectall input', toggleCheckallStatus.next().find('li:not(.optgroup)').length, toggleCheckallStatus.next().find('li.selected:not(.optgroup)').length)

        // toggle select all for progress
        const toggleCheckallProgress = $('#select-progress')
        toggleSelectAll(toggleCheckallProgress, '.ms-selectall input', toggleCheckallProgress.next().find('li:not(.optgroup)').length, toggleCheckallProgress.next().find('li.selected:not(.optgroup)').length)

        self.dataSend = App.UI.objectifyForm($('#form-search-buy'));
        self.isSearchPage = $('body').hasClass('search');
        self.dataDefault = {
            select_district: '1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24',
            select_ward: '1,2,3,4,5,6,7,8,9,10',
            property_type: 8,
            price_from: "",
            price_to: "",
            size_from: "",
            size_to: "",
            bed_value: "0",
            bath_value: "0",
            floor_value: "0",
            virtual_touring: '0',
            position_value: "0",
        };
        self.currentPropertyData = [];
        self.currentPropertyData.push(selectValuables[listingTypeId][0]);
        // page search có option, các page khác không có
        if ((typeof options != "undefined" && typeof options.propertyList != "undefined")) {
			self.currentPropertyData = [];
            $.each(selectValuables[listingTypeId], function (key, item) {
                $.each(item.propertyTypes, function(key2, item2) {
                    const toArray = options.propertyList.split(',')
                    if (toArray.indexOf(String(item2.propertyTypeId)) > -1) {
                        self.currentPropertyData.push(item2);
                    }
                });
                
            });
            if(self.currentPropertyData.length == 0){
                if(listingTypeId == 1){
                    // default mua là chung cư căn hộ
                    self.currentPropertyData.push(selectValuables[1][0]);
                } else if(listingTypeId == 2){
                    // default thuê là chung cư căn hộ
                    self.currentPropertyData.push(selectValuables[2][0]);
                }
            }
        } else {
			self.currentPropertyData = [];
            // search từ các page khác - ko fai từ page search
            if(listingTypeId == 1){
                // default mua là chung cư căn hộ
                self.currentPropertyData.push(selectValuables[1][0]);
            } else if(listingTypeId == 2){
                // default thuê là chung cư căn hộ
                self.currentPropertyData.push(selectValuables[2][0]);
            }
        }
    };
    
    // event action
    function eventInit() {
        const blAdvanceSearch = $('.bl-advance-searching .filter-house')
        const advanceSearchBtn = $('#advance-searching')
        let checkStatusAdvanceSearchBtn = false
        const directionTopContainer = $('.col-direction')
        const progressContainer = $('.col-progress-project')
        const yearBuildContainer = $('.col-year-build')
        const propertyContainer = $('.col-property')
        const priceContainer = $('.col-price')
        const sizeContainer = $('.col-size')
        const typeContainer = $('.col-bds')
        const bedTopContainer = $('.col-bed-container')
        const positionAdvance = $('.col-position-advance')
        const positionTopContainer = $('.col-position-search')
        const selectOptionsActive = 'ms-active'
        const radioOptionsActive = 'open'
        $(document).mouseup(e => {
            if (!blAdvanceSearch.is(e.target) // if the target of the click isn't the container...
                && blAdvanceSearch.has(e.target).length === 0) // ... nor a descendant of the container
            {
                if (advanceSearchBtn.hasClass('active')) {
                    checkStatusAdvanceSearchBtn = true
                    advanceSearchBtn.removeClass('active');
                } else {
                    checkStatusAdvanceSearchBtn = false
                }
                blAdvanceSearch.parents('.bl-advance-searching').hide();
            }
            if (!directionTopContainer.is(e.target) // if the target of the click isn't the container...
                && directionTopContainer.has(e.target).length === 0) // ... nor a descendant of the container
            {
                directionTopContainer.find('.' + selectOptionsActive).removeClass(selectOptionsActive)
            }
            if (!propertyContainer.is(e.target) // if the target of the click isn't the container...
                && propertyContainer.has(e.target).length === 0) // ... nor a descendant of the container
            {
                propertyContainer.find('.' + selectOptionsActive).removeClass(selectOptionsActive)
            }
            if (!progressContainer.is(e.target) // if the target of the click isn't the container...
                && progressContainer.has(e.target).length === 0) // ... nor a descendant of the container
            {
                progressContainer.find('.' + selectOptionsActive).removeClass(selectOptionsActive)
            }
            if (!yearBuildContainer.is(e.target) // if the target of the click isn't the container...
                && yearBuildContainer.has(e.target).length === 0) // ... nor a descendant of the container
            {
                yearBuildContainer.find('.' + radioOptionsActive).removeClass(radioOptionsActive)
            }
            if (!priceContainer.is(e.target) // if the target of the click isn't the container...
                && priceContainer.has(e.target).length === 0) // ... nor a descendant of the container
            {
                priceContainer.find('.' + radioOptionsActive).removeClass(radioOptionsActive)
            }
            if (!sizeContainer.is(e.target) // if the target of the click isn't the container...
                && sizeContainer.has(e.target).length === 0) // ... nor a descendant of the container
            {
                sizeContainer.find('.' + radioOptionsActive).removeClass(radioOptionsActive)
            }
        });
        $(document).ready(function () {
            App.UI.inputAllowNumber(["#price-from", "#price-to"], false);
            App.UI.inputAllowNumber(["#unit-price-from", "#unit-price-to"], false);
            // change loại hình bđs
            $(".property_type").change(function (e) {
                setPropertype($(this));
				if (self.currentPropertyData.length > 0) {
					currentLogicFilter = logicDisplayAdvancedFilter[self.currentPropertyData[0].propertyTypeId];
					propertyTypeIdSearchKeyword = self.currentPropertyData[0].propertyTypeId;
				}
                showHideItem();
            });

            $("#apply-search, #apply-search-bottom").click(function (e) {
                e.preventDefault();
                App.UI.showLoadding();
                appSearch(1);
                return false;
            });
            // input search enter event
            $("#search_text").on('keyup', function (e) {
                if (e.keyCode === 13) {
                    App.UI.showLoadding();
                    appSearch(1);
                    e.preventDefault();
                }
            });
            // change listing type : Mua bán/Cho thuê/Dự án
            $('.search-type').on('click', function () {
				$('.search-type').removeClass('active');
                $(this).addClass('active');
                $('#title-price').text('Khoảng giá');
                
                if ($(this).data('value') == 1) {
                    // mua
                    listingTypeId = 1;
                    propertyTypeIdSearchKeyword = 100;
                    slugListingType = '/mua/';
                    $('#dropdow_listingtype').text('Mua');
                    $('.status-rented-saled').text('Đã bán');
                    currentLogicFilter = logicDisplayAdvancedFilter[100]; // default is mua all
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
                    // thuê
                    listingTypeId = 2;
                    propertyTypeIdSearchKeyword = 100;
                    slugListingType = '/thue/';
                    $('#dropdow_listingtype').text('Thuê');
                    $('.status-rented-saled').text('Đã thuê');
                    currentLogicFilter = logicDisplayAdvancedFilter[100];  // default is thuê all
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
                    // dự án
                    listingTypeId = 99;
                    propertyTypeIdSearchKeyword = 99;
                    slugListingType = '/du-an/';
                    $('#dropdow_listingtype').text('Dự án');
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
                        App.UI.hideLoadding();
                        return false;
                    }
                    appSearch(2);
                } else {
                    // chưa đăng nhập
                    $("#popup-login").modal("show");
                }
            });
            // show/hide advance search page search
            advanceSearchBtn.click(function(){
                // if click second
                if (checkStatusAdvanceSearchBtn) {
                    $('.bl-advance-searching').hide(200);

                    // reset status advance search btn
                    checkStatusAdvanceSearchBtn = false

                    return false
                }
                propertyContainer.find('.listing.' + selectOptionsActive).removeClass(selectOptionsActive);
                propertyContainer.find('.project.' + radioOptionsActive).removeClass(radioOptionsActive);
                sizeContainer.find('.' + radioOptionsActive).removeClass(radioOptionsActive);
                priceContainer.find('.' + radioOptionsActive).removeClass(radioOptionsActive);
                sizeContainer.find('.' + radioOptionsActive).removeClass(radioOptionsActive);
                typeContainer.find('.' + radioOptionsActive).removeClass(radioOptionsActive);
                bedTopContainer.find('.' + radioOptionsActive).removeClass(radioOptionsActive);
                positionTopContainer.find('.' + radioOptionsActive).removeClass(radioOptionsActive);
                positionAdvance.find('.' + radioOptionsActive).removeClass(radioOptionsActive);
                // if click first
                advanceSearchBtn.toggleClass('active')
                $('.bl-advance-searching').slideToggle(200);

                return false;
            });
            // show text khi click chọn phòng ngủ
            $('.select-bedroom').change(function(){
                let bed = $(this).val();
                if(bed != ''){
                    if(bed < 5){
                        $('#dropdown_bedroom').text(bed + ' phòng ngủ');
                    } else {
                        $('#dropdown_bedroom').text('5+ phòng ngủ');
                    }
                } else {
                    $('#dropdown_bedroom').text('Phòng ngủ');
                }
            });
            // show text khi click chọn vị trí : mặt tiền/hẻm
            $('.select-position').change(function(){
                let position = $(this).val();
                if(position != ''){
                    $('#dropdown_location').text('Vị trí : '+ $(this).data('text'));
                } else {
                    $('#dropdown_location').text('Vị trí');
                }
            });
            // show text khi click chọn Năm xây dựng
            $('.select-year').change(function(){
                let year = $(this).val();
                if(year != ''){
                    $('#dropdown_year').text('Năm : '+ $(this).data('text'));
                } else {
                    $('#dropdown_year').text('Năm');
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
                setTimeout(function(){
                    $('#select-district option:selected').attr('selected', false);
                },300);
            });
            // giữ dropdow slide giá, diện tích trong khi kéo
            $('#form-search-buy-top .dropdown-chart').on('click', function (e) {
                if (!$(e.target).attr("aria-expanded") == true){
                    e.stopPropagation();
                }
            });
            // check all select
            // Tình trạng
            $('#status_listing-all').click(function () {
                $('.status_listing').not(this).prop('checked', this.checked);

                return
            });
            $('.status_listing').click(function () {
                const mainItem = $('.col-rented-ccch')
                const lengthOfLi = mainItem.find('input.status_listing:not(#status_listing-all)').length;
                const lengthOfLiSelected = mainItem.find('input.status_listing:checked:not(#status_listing-all)').length;
                toggleSelectAllAdvance(mainItem, '#status_listing-all', lengthOfLi, lengthOfLiSelected)
                
                return
            });
            // hướng advance
            $('#direction-all').click(function () {
                $('.direction-advance').not(this).prop('checked', this.checked);

                return
            });
            $('.direction-advance').click(function () {
                const mainItem = $('.col-direction-advance')
                const lengthOfLi = mainItem.find('input.direction-advance:not(#direction-all)').length;
                const lengthOfLiSelected = mainItem.find('input.direction-advance:checked:not(#direction-all)').length;
                toggleSelectAllAdvance(mainItem, '#direction-all', lengthOfLi, lengthOfLiSelected)

                return
            });

            // hướng on top
            $('#direction-all-top').click(function () {
                $('.select-direction').not(this).prop('checked', this.checked);
            });
            $('.select-direction').click(function () {
                const mainItem = $('.col-direction .ul-check-radio')
                const lengthOfLi = mainItem.find('li.data-item').length;
                const lengthOfLiSelected = mainItem.find('li.data-item input:checked').length;
                toggleSelectAll(mainItem, '.all-data-item input', lengthOfLi, lengthOfLiSelected)

                return
            });
            // tiến độ on top
            $("#select-all-progress").click(function () {
                $('.select-progress').not(this).prop('checked', this.checked);
            });
            $('.select-progress').click(function () {
                const mainItem = $('.col-progress-project .ul-check-radio')
                const lengthOfLi = mainItem.find('li.data-item').length;
                const lengthOfLiSelected = mainItem.find('li.data-item input:checked').length;
                toggleSelectAll(mainItem, '.all-data-item input', lengthOfLi, lengthOfLiSelected)

                return
            });
            // giữ dropdow hướng, tiến độ trong khi chọn
            $('#form-search-buy-top .direction, #form-search-buy-top .progress').on('click', function (e) {
                if (!$(e.target).attr("aria-expanded") == true){
                    e.stopPropagation();
                }
            });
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
            $("#select-street_sb").html('<option value="-1">Đường</option>').prop('disabled', true);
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

        // var dataCurrentPropertype = selectValuables[listingTypeId];
		// currentPropertyData = [];
        // $(dataCurrentPropertype).each(function (index, item) {
		// 	if (currentPropertypeId.val() && currentPropertypeId.val().length) {
		// 		if (currentPropertypeId.val().includes(item.propertyTypeId.toString())) {
		// 			currentPropertyData.push(item);
		// 		}
		// 	}
        // });
        //return currentPropertyData;

        var dataCurrentPropertype = selectValuables[listingTypeId];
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

		if(!currentLogicFilter)
            return;

        // Toggle Số tầng
        if (currentLogicFilter[0]) {
            $(".col-floor-container").show();
        } else {
            $(".col-floor-container").hide();
        }

        // Toggle Hướng trên thanh searchBar Top
        // multi hoặc bỏ chọn tất cả
        if (currentLogicFilter[1] ) {
            $(".col-direction").show();
        } else {
            $(".col-direction").hide();
        }
        
        // Toggle Hướng trên advance
        if (currentLogicFilter[17]){
            $(".col-direction-advance").show();
        } else {
            $(".col-direction-advance").hide();
        }
        
        // Toggle Phòng ngủ trên thanh search on Top
        if (currentLogicFilter[2]) {
            $(".col-bed-container").show();
        } else {
            $(".col-bed-container").hide();
        }

        // Toggle Phòng ngủ trên advance
        if (currentLogicFilter[19]) {
            $(".col-bed-container-advance").show();
        } else {
            $(".col-bed-container-advance").hide();
        }

        // Toggle Phòng tắm advance
        if (currentLogicFilter[3]) {
            $(".col-bath-container").show();
        } else {
            $(".col-bath-container").hide();
        }
        
        // Toggle Mặt tiền top
        if (currentLogicFilter[4]) {
            $(".col-position-search").show();
        } else {
            $(".col-position-search").hide();
            $(".col-position-search .is_front_alley").prop('checked', false).trigger("change");
        }

        // Toggle Hẻm top
        if (currentLogicFilter[5]) {
            $(".col-position-search").show();
        } else {
            $(".col-position-search").hide();
            $(".col-position-search .is_front_alley").prop('checked', false).trigger("change");
        }
        
        // Toggle position on advance
        if (currentLogicFilter[18]) {
            $(".col-position-advance").show();
        } else {
            $(".col-position-advance").hide();
        }

        // Toggle Tình trạng : Đã mua/Đã thuê/Đã thẩm định
        if (currentLogicFilter && currentLogicFilter[6]) {
            $(".col-rented-ccch").show();
        } else {
            $(".col-rented-ccch").hide();
        }
        // Toggle ListingType
        if (currentLogicFilter && currentLogicFilter[7]) {
            $(".col-listing-type").show();
        } else {
            $(".col-listing-type").hide();
        }
        // Toggle YearBuild
        if (currentLogicFilter && currentLogicFilter[8]) {
            $(".col-year-build").show();
        } else {
            $(".col-year-build").hide();
        }

        // Toggle Diện tích on search on top
        if (currentLogicFilter && currentLogicFilter[10]) {
            $(".col-size").show();
        } else {
            $(".col-size").hide();
        }

        // Toggle Ward
        if (currentLogicFilter && currentLogicFilter[11]) {
            $(".col-ward").show();
        } else {
            $(".col-ward").hide();
        }

        // Toggle Tiến độ dự án
        if (currentLogicFilter && currentLogicFilter[12]) {
            $(".col-progress-project").show();
        } else {
            $(".col-progress-project").hide();
        }

        // Toggle Đường
        if (currentLogicFilter && currentLogicFilter[13]) {
            $(".col-street").show();
        } else {
            $(".col-street").hide();
        }

        // Toggle Loại nội dung on Top for only Dự án
        if (currentLogicFilter && currentLogicFilter[14]) {
            $(".col-3d-touring-top").show();
        } else {
            $(".col-3d-touring-top").hide();
        }

        // Toggle Loại nội dung on Advance
        if (currentLogicFilter && currentLogicFilter[15]) {
            $(".col-3d-touring").show();
        } else {
            $(".col-3d-touring").hide();
        }

        // Toggle Unit price
        if (currentLogicFilter && currentLogicFilter[16]) {
            $("#unit-price-toggle").show();
        } else {
            $("#unit-price-toggle").hide();
        }

        // Toggle tinh trang on top
        if (currentLogicFilter && currentLogicFilter[20]) {
            $(".col-status").show();
        } else {
            $(".col-status").hide();
        }

    };

    function appSearch(type) {
        renderSlug(type);
        return false;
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
                $.query = $.query.set('quan', districtIds.join(','))
    
                // nếu chọn nhiều phường
                if (wardIds && wardIds.length > 0) {
                    $.query = $.query.set('phuong', wardIds.join(','))
                } else {
                    $.query = $.query.remove('phuong')
                }
            } 
        }
	} else {
        $.query = $.query.remove('quan');
    }

	renderParamsNew()

	var link = slug + decodeURIComponent($.query.toString());
	if(type == 1){
		location.href = link;
		return false;
	} else {
		var title = $('#name-search').val().trim();
		var formData = App.UI.objectifyForm($('#form-search-buy'));
		var listingTypeList = $('.search-type.active').data('value');
		var propertyList = 99;
		if(listingTypeList == 1 || listingTypeList == 2){
            propertyList = $('#select-property').val() ? $('#select-property').val().toString() : '';
		}
		var filterCommon = {
			filter: {
				listingTypeList : listingTypeList,
				propertyList : propertyList,
				directionList : formData.direction ? formData.direction.toString() : '',
				minSize : $('#select-size option:selected').data('min-size'),
				maxSize: $('#select-size option:selected').data('max-size'),
				maxBedroom: formData.bed_value,
				maxBathroom: formData.bath_value,
				maxNumberFloor: formData.floor_value,
				minPrice: $('#select-price option:selected').data('min-price'),
				maxPrice: $('#select-price option:selected').data('max-price'),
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
		App.Feature.Post("/api/save-search", dataPost, function (response) {
			if (response.result) {
				location.href = link;
			} else {
				alert(response.message);
				App.UI.hideLoadding();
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
    
    var dataFormOnTop = App.UI.objectifyForm($('#form-search-buy-top'));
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
    if (currentLogicFilter[10]) {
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

    /* Tạo slug cho Hướng on Top searchBar */
    var checkNotGoDirection = true;
    if (currentLogicFilter[1]) {
        if (dataFormOnTop.direction && dataFormOnTop.direction.toString() === "1,2,3,4,5,6,7,8") {
            dataFormOnTop.direction = ["1", "2", "3", "8", "5", "6", "7", "4"];
        }
        $.query = (typeof dataFormOnTop.direction != "undefined" && dataFormOnTop.direction.length != 0 && dataFormOnTop.direction[0] != '') ? $.query.set("huong", dataFormOnTop.direction.join(',')) : $.query.remove("huong");
        checkNotGoDirection = false;
    } else {
        $.query = $.query.remove("huong");
        checkNotGoDirection = false;
    }
    /* Tạo slug cho Hướng on Advance */
    if (currentLogicFilter[17]) {
        if (dataForm.direction_advance && dataForm.direction_advance.toString() === "1,2,3,4,5,6,7,8") {
            dataForm.direction_advance = ["1", "2", "3", "8", "5", "6", "7", "4"];
        }
        $.query = (typeof dataForm.direction_advance != "undefined" && dataForm.direction_advance.length != 0 && dataForm.direction_advance[0] != '') ? $.query.set("huong", dataForm.direction_advance.join(',')) : $.query.remove("huong");
    } else if(checkNotGoDirection) {
        $.query = $.query.remove("huong");
    }

    
    /////////////////////////////////////////////////////////////////////
    /* Tạo slug cho Phòng ngủ trên thanh search Top : mua/thuê ccch */
    var checkNotGoBedroom = true;
    if (currentLogicFilter[2]) {
        $.query = (parseInt(dataFormOnTop.bed_value) > -1 && dataFormOnTop.bed_value != 0) ? $.query.set("phongngu", dataFormOnTop.bed_value) : $.query.remove("phongngu");
        checkNotGoBedroom = false;
    } else {
        $.query = $.query.remove("phongngu");
        checkNotGoBedroom = false;
    }
    /* Tạo slug cho Phòng ngủ trên Advance : Mua/Thuê nhà riêng */
    if (currentLogicFilter[19]) {
        $.query = (parseInt(dataForm.bed_value_advance) > -1 && dataForm.bed_value_advance != 0) ? $.query.set("phongngu", dataForm.bed_value_advance) : $.query.remove("phongngu");
    } else if(checkNotGoBedroom) {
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

    if (currentLogicFilter[20]) {
        if (typeof dataFormOnTop.status_listing != "undefined") {
            $.query = (typeof dataFormOnTop.status_listing != "undefined" && dataFormOnTop.status_listing.length != 0 && dataFormOnTop.status_listing[0] != '') ? $.query.set("statusListing", dataFormOnTop.status_listing.join(',')) : $.query.remove("statusListing");
        } else {
            $.query = $.query.remove("statusListing");
        }
    } else {
        $.query = $.query.remove("statusListing");
    }

    /* Tạo slug cho Vị trí : Mặt tiền - Hẻm  : 0 - mặt tiền; 1 - hẻm : vị trí luôn nằm trên search Top */
    if (currentLogicFilter[4]) {
        if (typeof dataFormOnTop.is_front_alley != "undefined" && dataFormOnTop.is_front_alley === "0") {
            $.query = $.query.set("isRoadFront", 1);
        } else {
            $.query = $.query.remove("isRoadFront");
        }
    } else {
        $.query = $.query.remove("isRoadFront");
    }
    
    // hẻm
    if (currentLogicFilter[5]) {
        if (typeof dataFormOnTop.is_front_alley != "undefined" && dataFormOnTop.is_front_alley === "1") {
            $.query = $.query.set("isAlley", 1);
        } else {
            $.query = $.query.remove("isAlley");
        }
    } else {
        $.query = $.query.remove("isAlley");
    }

    //postion advance
    if (currentLogicFilter[18]) {
        if (dataForm.position_value_advance == 1) {
            $.query = $.query.set("isRoadFront", 1);
            $.query = $.query.remove("isAlley");
        } else if (dataForm.position_value_advance == 2){
            $.query = $.query.set("isAlley", 1);
            $.query = $.query.remove("isRoadFront");
        } else{
            $.query = $.query.remove("isAlley");
            $.query = $.query.remove("isRoadFront");
        }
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
    // Tạo slug cho Năm xây dựng : Năm xd luôn nằm trên Top searchBar
    if (currentLogicFilter[8]) {
        if (typeof dataFormOnTop.select_year != "undefined") {
            $.query = $.query.set("year", dataFormOnTop.select_year);
        } else {
            $.query = $.query.remove("year");
        }
    } else {
        $.query = $.query.remove("year");
	}
    
    // Tạo slug cho Tiến độ - dự án
    if (currentLogicFilter[12]) {
        if (typeof dataFormOnTop.progress != "undefined") {
            if (dataFormOnTop.progress && dataFormOnTop.progress.toString() === "43,44") {
                dataFormOnTop.progress = ["44", "43"];
            }
            $.query = (dataFormOnTop.progress.length != 0) ? $.query.set("tiendo", dataFormOnTop.progress.join(',')) : $.query.remove("tiendo");
        } else {
            $.query = $.query.remove("tiendo");
        }
    } else {
        $.query = $.query.remove("tiendo");
    }
	
	// Tạo slug cho loại giá - dự án
    if (currentLogicFilter[9]) {
        if ($('.typeprice:checked').val()) {
            $.query = $.query.set("loaigia", $('.typeprice:checked').val());
        } else {
            $.query = $.query.remove("loaigia");
        }
    } else{
		$.query = $.query.remove("loaigia");
	}
    
    // Tạo slug cho 3D tour on advance
    var checkNotGoVirtual = true;
    if (typeof dataForm.virtual_touring != "undefined" && dataForm.virtual_touring === "1" && listingTypeId != 99) {
        $.query = $.query.set("virtualtouring", 1);
        checkNotGoVirtual = false;
    } else {
        $.query = $.query.remove("virtualtouring");
        checkNotGoVirtual = false;
    }
    // Tạo slug cho 3D tour on Top : only for dự án
    if (typeof dataForm.virtual_touring_top != "undefined" && dataForm.virtual_touring_top === "1" && listingTypeId == 99) {
        $.query = $.query.set("virtualtouring", 1);
    } else if(checkNotGoVirtual)  {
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
    
    var dataFormOnTop = App.UI.objectifyForm($('#form-search-buy-top'));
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
    if (currentLogicFilter[10]) {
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

    /* Tạo slug cho Hướng on Top searchBar */
    var checkNotGoDirection = true;
    if (currentLogicFilter[1]) {
        if (dataFormOnTop.direction && dataFormOnTop.direction.toString() === "1,2,3,4,5,6,7,8") {
            dataFormOnTop.direction = ["1", "2", "3", "8", "5", "6", "7", "4"];
        }
        $.query = (typeof dataFormOnTop.direction != "undefined" && dataFormOnTop.direction.length != 0 && dataFormOnTop.direction[0] != '') ? $.query.set("huong", dataFormOnTop.direction.join(',')) : $.query.remove("huong");
        checkNotGoDirection = false;
    } else {
        $.query = $.query.remove("huong");
        checkNotGoDirection = false;
    }
    /* Tạo slug cho Hướng on Advance */
    if (currentLogicFilter[17]) {
        if (dataForm.direction_advance && dataForm.direction_advance.toString() === "1,2,3,4,5,6,7,8") {
            dataForm.direction_advance = ["1", "2", "3", "8", "5", "6", "7", "4"];
        }
        $.query = (typeof dataForm.direction_advance != "undefined" && dataForm.direction_advance.length != 0 && dataForm.direction_advance[0] != '') ? $.query.set("huong", dataForm.direction_advance.join(',')) : $.query.remove("huong");
    } else if(checkNotGoDirection) {
        $.query = $.query.remove("huong");
    }

    
    /////////////////////////////////////////////////////////////////////
    /* Tạo slug cho Phòng ngủ trên thanh search Top : mua/thuê ccch */
    var checkNotGoBedroom = true;
    if (currentLogicFilter[2]) {
        $.query = (parseInt(dataFormOnTop.bed_value) > -1 && dataFormOnTop.bed_value != 0) ? $.query.set("phongngu", dataFormOnTop.bed_value) : $.query.remove("phongngu");
        checkNotGoBedroom = false;
    } else {
        $.query = $.query.remove("phongngu");
        checkNotGoBedroom = false;
    }
    /* Tạo slug cho Phòng ngủ trên Advance : Mua/Thuê nhà riêng */
    if (currentLogicFilter[19]) {
        $.query = (parseInt(dataForm.bed_value_advance) > -1 && dataForm.bed_value_advance != 0) ? $.query.set("phongngu", dataForm.bed_value_advance) : $.query.remove("phongngu");
    } else if(checkNotGoBedroom) {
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

    if (currentLogicFilter[20]) {
        if (typeof dataFormOnTop.status_listing != "undefined") {
            $.query = (typeof dataFormOnTop.status_listing != "undefined" && dataFormOnTop.status_listing.length != 0 && dataFormOnTop.status_listing[0] != '') ? $.query.set("statusListing", dataFormOnTop.status_listing.join(',')) : $.query.remove("statusListing");
        } else {
            $.query = $.query.remove("statusListing");
        }
    } else {
        $.query = $.query.remove("statusListing");
    }

    /* Tạo slug cho Vị trí : Mặt tiền - Hẻm  : 0 - mặt tiền; 1 - hẻm : vị trí luôn nằm trên search Top */
    if (currentLogicFilter[4]) {
        if (typeof dataFormOnTop.is_front_alley != "undefined" && dataFormOnTop.is_front_alley === "0") {
            $.query = $.query.set("isRoadFront", 1);
        } else {
            $.query = $.query.remove("isRoadFront");
        }
    } else {
        $.query = $.query.remove("isRoadFront");
    }
    
    // hẻm
    if (currentLogicFilter[5]) {
        if (typeof dataFormOnTop.is_front_alley != "undefined" && dataFormOnTop.is_front_alley === "1") {
            $.query = $.query.set("isAlley", 1);
        } else {
            $.query = $.query.remove("isAlley");
        }
    } else {
        $.query = $.query.remove("isAlley");
    }

    //postion advance
    if (currentLogicFilter[18]) {
        if (dataForm.position_value_advance == 1) {
            $.query = $.query.set("isRoadFront", 1);
            $.query = $.query.remove("isAlley");
        } else if (dataForm.position_value_advance == 2){
            $.query = $.query.set("isAlley", 1);
            $.query = $.query.remove("isRoadFront");
        } else{
            $.query = $.query.remove("isAlley");
            $.query = $.query.remove("isRoadFront");
        }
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
    // Tạo slug cho Năm xây dựng : Năm xd luôn nằm trên Top searchBar
    if (currentLogicFilter[8]) {
        if (typeof dataFormOnTop.select_year != "undefined") {
            $.query = $.query.set("year", dataFormOnTop.select_year);
        } else {
            $.query = $.query.remove("year");
        }
    } else {
        $.query = $.query.remove("year");
	}
    
    // Tạo slug cho Tiến độ - dự án
    if (currentLogicFilter[12]) {
        if (typeof dataFormOnTop.progress != "undefined") {
            if (dataFormOnTop.progress && dataFormOnTop.progress.toString() === "43,44") {
                dataFormOnTop.progress = ["44", "43"];
            }
            $.query = (dataFormOnTop.progress.length != 0) ? $.query.set("tiendo", dataFormOnTop.progress.join(',')) : $.query.remove("tiendo");
        } else {
            $.query = $.query.remove("tiendo");
        }
    } else {
        $.query = $.query.remove("tiendo");
    }
	
	// Tạo slug cho loại giá - dự án
    if (currentLogicFilter[9]) {
        if ($('.typeprice:checked').val()) {
            $.query = $.query.set("loaigia", $('.typeprice:checked').val());
        } else {
            $.query = $.query.remove("loaigia");
        }
    } else{
		$.query = $.query.remove("loaigia");
	}
    
    // Tạo slug cho 3D tour on advance
    var checkNotGoVirtual = true;
    if (typeof dataForm.virtual_touring != "undefined" && dataForm.virtual_touring === "1" && listingTypeId != 99) {
        $.query = $.query.set("virtualtouring", 1);
        checkNotGoVirtual = false;
    } else {
        $.query = $.query.remove("virtualtouring");
        checkNotGoVirtual = false;
    }
    // Tạo slug cho 3D tour on Top : only for dự án
    if (typeof dataForm.virtual_touring_top != "undefined" && dataForm.virtual_touring_top === "1" && listingTypeId == 99) {
        $.query = $.query.set("virtualtouring", 1);
    } else if(checkNotGoVirtual)  {
        $.query = $.query.remove("virtualtouring");
    }
    
    $.query = $.query.set("action", 1);
}

function multiSelectOptions (ele, placeholder, selectAll = 'Tất cả') {
    ele.multiselect({
		columns: 1,
        minHeight : 100,
        maxHeight: 200,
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
            toggleSelectAll(ele, '.ms-selectall.global input', lengthOfLi, lengthOfLiSelected)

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
    if(listingTypeId == "2"){
        $('.filter-house-subpage .search-rent').trigger('change');
        if(options.maxPrice > 0 && options.maxPrice < 150000000){
            // có chọn giá
            if(options.minPrice != 0){
                $('#price-from').val(renderPriceNotUnit(options.minPrice));
            }
            $('#price-to').val(renderPriceNotUnit(options.maxPrice));
            $('#range-slide-price').attr('data-from', renderPriceNotUnit(options.minPrice));
            $('#range-slide-price').attr('data-to', renderPriceNotUnit(options.maxPrice));
        }
        $('#range-slide-price').attr('data-min', 0);
        $('#range-slide-price').attr('data-max', 150);
    }
    render_slider_price($(".group-range-price"));
    render_slider_size($(".group-range-price"));
    //
    search_bar();
    
    $('input[name="search_text"]').searchKeyword({
        limit_item:10,
        height:40,
        data_default:function (dropdown_container) {
        },
        click_dropdown:function (dropdown,dropdown_container) {
        }
	});
	
	if (listingTypeId == 99) {
		$('#select-property').next().hide();
	}

    $("#ms-list-3").find('.ms-selectall').not(".global").each(function(idx, elm) {
        $(elm).html($(elm).html().replace('Tất cả',$(elm).prev().html()));
        $(elm).prev().remove();
    });
    
    // auto show advance if click tìm kiếm nâng cao from Homepage
    if(advance == 1){
        $('#advance-searching').toggleClass('active');
        $('.bl-advance-searching').slideToggle(200);
        changeUXPropertyType();
        return false;
    }


    changeUXPropertyType();


});

function changeUXPropertyType() {

    $("#ms-list-3").find('.ms-selectall').not(".global").each(function(idx, elm) {
        $(elm).html($(elm).html().replace('Tất cả',$(elm).prev().html()));
        $(elm).prev().remove();
    });

    $("#ms-list-3").find('.ms-selectall.global').click(function() {
        if($(this).find("input").prop("checked")) {
            //opt group switch to false
            $("#ms-list-3").find('.ms-selectall').not(".global").find("input").prop("checked", false);
            $("#ms-list-3").find('.ms-selectall').not(".global").find("span").empty();
        } else {
            //opt group switch to true
            $("#ms-list-3").find('.ms-selectall').not(".global").find("input").prop("checked", true);
            $("#ms-list-3").find('.ms-selectall').not(".global").find("span").empty();
        }
    });

    

    $("#ms-list-3").find('.ms-selectall').not(".global").click(function(e) {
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

    

    $("#ms-list-3").find('.ms-selectall').not(".global").each(function(idx, elm){
        $(this).find("i").remove();
        $(this).append('<i class="fa fa-angle-down arrow-float-right"></i>');
        $(this).next().hide();
    });

    let checkedAllArr = [];
    $("#ms-list-3").find('.ms-selectall').not(".global").each(function(idx, elm){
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
        $("#ms-list-3").find('.ms-selectall.global').find("input").prop("checked", true);
        checkedAllArr = [];
    }

    $("#ms-list-3").find('.ms-selectall').not(".global").find('i').click(function(e) {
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

        //$("#ms-list-3").find('.ms-selectall').not(".global").not($(this).parent()).next().hide();
        //$("#ms-list-3").find('.ms-selectall').not(".global").not($(this).parent()).find('i').not('.fa-minus').removeClass('fa-angle-up').addClass('fa-angle-down');

    });

}
