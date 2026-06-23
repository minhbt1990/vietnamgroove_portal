/* 
* 0 : Phòng tắm
* 1 : Phòng ngủ
* 2 : Diện tích
* 3 : Tiến độ
* 4 : Năm xây dựng
* 5 : Vị trí
* 6 : Tình trạng
* 7 : Hướng
* 8 : Virtual 3D
*/
var priceSlug = false;

var logicDisplayAdvancedFilter = {
    // mua + thue + dự án: [Phòng tắm, phòng ngủ, diện tích, tiến độ, năm xây dựng, vị trí, tình trạng, hướng, virtual]
    "0": [true, true, true, true, true, true, true, true, true], // default

    "1": [true, true, true, false, false, false, false, false, false], // 1 : thuê dự án -> chung cư căn hộ

    "2": [false, false, true, false, false, true, false, true, false], // 2: thuê nhà riêng

    "3": [false, false, true, false, false, true, false, true, false], // 3: thuê nhà -> biệt thự

    "4": [false, false, true, false, false, false, true, false, true], //4 : thue văn phong -> văn phòng

    "10": [false, false, true, false, false, false, true, false, true], // 10: thue nha -> phong cho thue

    "25": [true, true, true, false, false, false, false, false, false], // 25: thue nha -> can ho dich vu

    "7": [false, false, true, false, false, false, true, false, true], // 7: thue nha -> mat bang

    "27": [false, false, true, false, false, false, true, false, true], // 27: thue dự án -> phong cho thue

    "28": [true, true, true, false, false, false, false, false, false], // 28: thue dự án -> studio

    "29": [true, true, true, false, false, false, false, false, false], // 29: thue dự án -> penthouse

    "30": [true, true, true, false, false, false, false, false, false], // 30: thue dự án -> duplex

    "32": [false, false, true, false, false, false, true, true, false], // 32: thue dự án -> shophouse

    "33": [false, false, true, false, false, false, true, false, true], // 33: thue dự án -> officetel

    "34": [true, true, true, false, false, false, false, false, false], // 34: thue dự án -> can hp dich vu

    "35": [false, false, true, false, false, true, false, true, false], // 35: thue dự án -> biet thu

    "36": [false, false, true, false, false, true, false, true, false], // 36: thue dự án -> nha lien ke

    "37": [false, false, true, false, false, true, false, true, false], // 37: thue đất -> đất nền

    "38": [false, false, true, false, false, true, false, true, false], // 38: thue đất -> nhà xưởng nhà kho

    "39": [false, false, true, false, false, true, false, true, false], // 39: thue đất -> đất nông nghiệp

    "40": [false, false, true, false, false, true, false, true, false], // 40: mua du an -> shophouse chân đế

    "41": [false, false, true, false, false, true, false, true, false], // 41: thue du an -> shophouse chân đế

    "8": [true, true, true, false, false, false, false, false, false], // 8: mua chung cư căn hộ

    "9": [false, false, true, false, false, true, false, true, false], // 9: mua nha -> biet thu

    "11": [false, false, true, false, false, true, false, true, false], // 11: mua nhà riêng

    "13": [false, false, true, false, false, true, false, true, false], // 13: mua đất nền

    "14": [false, false, true, false, false, true, false, true, false], // 14: mua đất nền dự án

    "15": [false, false, true, false, false, false, true, true, false], // 15: du an -> studio

    "16": [true, true, true, false, false, false, false, false, false], // 16: du an -> penhouse

    "17": [true, true, true, false, false, false, false, false, false], // 17: du an -> duplex

    "18": [false, false, true, false, false, false, true, true, false], // 18: du an -> shophouse

    "20": [false, false, true, false, false, false, true, true, false], // 20: du an -> officetel

    "21": [false, false, true, false, false, true, false, true, false], // 21: du an -> biet thu

    "22": [false, false, true, false, false, true, false, true, false], // 22: du an -> nha lien ke

    "23": [false, false, true, false, false, true, false, true, false], // 23: nha xuong - nha kho

    "24": [false, false, true, false, false, true, false, true, false], // 24: dat nong nghiep

    "98": [false, false, true, false, false, false, true, false, true], // thue măt bắng, văn phòng

    "99": [false, false, false, true, true, false, false, false, true], // 99 : tự đặt cho Dự án

    "100": [false, false, true, false, false, false, true, true, false] // 100: Multi bất động sản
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

//var logic = selectValuables[listingTypeId][0].propertyTypeId;
const logic = selectValuables[listingTypeId][0].propertyTypes[0].propertyTypeId;

//init show hide item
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

//
var render_slider_price = function (e) {
    e.each(function () {
        var $wslide = $(this),
            $range = $(this).find(".price-range-input"),
            $input = $(this).find(".price-input-1"),
            $input2 = $(this).find(".price-input-2"),
            $title_price = $("#title-price"),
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
        // for Mua bán / Cho thuê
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
            $title_price = $("#title-size"),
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
                    $title_price.text('Diện tích');
                } else if($input.val() == 0 && $input2.val() !== 0){
                    $title_price.html('0 ~ ' + $input2.val() + unit);
                } else if($input.val() !== 0 && $input2.val() == 0){
                    $title_price.html($input.val() + unit);
                } else if($input.val() !== 0 && $input2.val() !== 0){
                    $title_price.html($input.val() + ' ~ ' + $input2.val() + unit);
                } else {
                    $title_price.text('Diện tích');
                }
            }
        });

        instance = $range.data("ionRangeSlider");
    });
};
//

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
            property_type: 8,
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

        self.currentPropertyData.push(selectValuables[listingTypeId][0].propertyTypes);
        // page search có option, các page khác không có
        if ((typeof options != "undefined" && typeof options.propertyList != "undefined")) {
			self.currentPropertyData = [];
            $.each(selectValuables[listingTypeId], function (key, item) {
                if (options.propertyList.includes(item.propertyTypeId)) {
                    self.currentPropertyData.push(item);
                }
            });
        } else {
			self.currentPropertyData = [];
            // search từ các page khác - ko fai từ page search
            if(listingTypeId == 1){
                // default mua là tất cả
                //self.currentPropertyData.push(selectValuables[1][0]);
                //self.currentPropertyData = selectValuables[1][0].propertyTypes;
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
    };
    
    function eventInit() {
        $(document).ready(function () {
            App.UI.inputAllowNumber(["#price-from", "#price-to"], false);

            // change loại hình bđs
            $(".property_type").change(function (e) {
				setPropertype($(this));

				if (self.currentPropertyData.length > 0) {
                    
					currentLogicFilter = logicDisplayAdvancedFilter[self.currentPropertyData[0].propertyTypeId];
					propertyTypeIdSearchKeyword = self.currentPropertyData[0].propertyTypeId;
				}

                showHideItem();
            });
            
            $("#apply-search").click(function (e) {
                App.UI.showLoadding();
                appSearch(1);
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
                    listingTypeId = 1;
                    propertyTypeIdSearchKeyword = 100;
                    slugListingType = '/mua/';
                    currentLogicFilter = logicDisplayAdvancedFilter[100];
                    $('#select-property').html($('#select-property-buy').html());
                    
                    $('#select-property').show();
                    $('#select-type-price').hide();
                    $('.title-price-slide').text('Khoảng giá (tỷ)');
                    $('.status-rented-saled').text('Đã bán');
                    initVAR();
					
					//$('#select-property').val(['11']);
					$('#select-property').multiselect('reload');
					$('#select-property').hide();

					showHideItem();
                    render_slider_price($(".group-range-price"));
                    $('#search_text').attr('placeholder','Tìm theo tên Đường, Phường hoặc Quận');
                    changeUXPropertyType();
                } else if ($(this).data('value') == 2) {
                    listingTypeId = 2;
                    propertyTypeIdSearchKeyword = 100;
                    slugListingType = '/thue/';
                    currentLogicFilter = logicDisplayAdvancedFilter[100];
                    $('#select-property').html($('#select-property-rent').html());
                    
                    $('#select-property').show();
                    $('#select-type-price').hide();
                    
                    $('.title-price-slide').text('Khoảng giá (triệu)');
                    $('.status-rented-saled').text('Đã thuê');
                    initVAR();
					
					$('#select-property').multiselect('reload');
					$('#select-property').hide();
					
					showHideItem();
                    render_slider_price($(".group-range-price"));
                    $('#search_text').attr('placeholder','Tìm theo tên Đường, Phường hoặc Quận');
                    changeUXPropertyType();
                } else if ($(this).data('value') == 99) {
                    listingTypeId = 99;
                    propertyTypeIdSearchKeyword = 99;
                    slugListingType = '/du-an/';
                    currentLogicFilter = logicDisplayAdvancedFilter[99];
                    
                    $('#typeprice-rent').prop('checked',true);
                    $('.title-price-slide').text('Khoảng giá (triệu)');
                    $('#select-property').hide();
                    $('#select-type-price').show();
                    
                    initVAR();
					showHideItem();
					
					$('#select-property').next().hide();
                    render_slider_price($(".group-range-price"));
                    $('#search_text').attr('placeholder','Tìm theo Dự án hoặc Quận');
                }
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
            // show text khi click chọn phòng tắm
            $('.select-bathroom').change(function(){
                let bath = $(this).val();
                if(bath != ''){
                    if(bath < 5){
                        $('#dropdown_bathroom').text(bath + ' phòng tắm');
                    } else {
                        $('#dropdown_bathroom').text('5+ phòng tắm');
                    }
                } else {
                    $('#dropdown_bathroom').text('Phòng tắm');
                }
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
            // show text khi click chọn Loại 3D tour
            $('.select-virtual').change(function(){
                let virtual = $(this).val();
                if(virtual != ''){ 
                    $('#dropdown_virtual').text('Loại : '+ $(this).data('text'));
                } else {
                    $('#dropdown_virtual').text('Loại nội dung');
                }
            });
            // search advance
            $('#search-advance').click(function(){
                appSearch(3);
            });
            // giữ dropdow slide giá, diện tích trong khi kéo
            $('#form-search-buy .dropdown.chart').on('click', function (e) {
                if (!$(e.target).attr("aria-expanded") == true){
                    e.stopPropagation();
                }
            });
            // check all select
            // hướng
            $('.select-direction').click(function () {
                const mainItem = $('#select-direction');
                const lengthOfLi = mainItem.next().find('li:not(.optgroup)').length;
                const lengthOfLiSelected = mainItem.next().find('li.selected:not(.optgroup)').length;
                toggleSelectAll(mainItem, '.ms-selectall input', lengthOfLi, lengthOfLiSelected);

                return;
            });
            // giữ dropdow hướng, tiến độ, trạng thái trong khi chọn
            $('#form-search-buy .direction, #form-search-buy .progress, #form-search-buy .status').on('click', function (e) {
                if (!$(e.target).attr("aria-expanded") == true){
                    e.stopPropagation();
                }
            });
        });
    };
    
    function setPropertype(currentPropertypeId) {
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
        // mua + thue + dự án: [Phòng tắm, phòng ngủ, diện tích, tiến độ, năm xây dựng, vị trí, tình trạng, hướng]
		if(listingTypeId != '99'){
            var propertyTypes = $('#select-property').val();

            if (!propertyTypes || propertyTypes.length > 1) {
                currentLogicFilter = logicDisplayAdvancedFilter[100];
            }

            if (self.currentPropertyData.filter(i => i.propertyTypeId == 4 || i.propertyTypeId == 7).length == 2) {
                //case thue van phong, mat bang
                currentLogicFilter = logicDisplayAdvancedFilter[98];
            }
        }
        // Toggle Phòng tắm
        if (currentLogicFilter[0]) {
            $(".col-bath-container").show();
        } else {
            $(".col-bath-container").hide();
            $(".col-bath-container #bath-value").val("0").trigger('change');
        }
        
        // Toggle Phòng ngủ
        if (currentLogicFilter[1]) {
            $(".col-bed-container").show();
        } else {
            $(".col-bed-container").hide();
            $(".col-bed-container #bed-value").val("0").trigger('change');
        }
        
        // Toggle Diện tích
        if (currentLogicFilter && currentLogicFilter[2]) {
            $(".col-size").show();
        } else {
            $(".col-size").hide();
        }
        
        // Toggle Tiến độ dự án
        if (currentLogicFilter && currentLogicFilter[3]) {
            $(".col-progress-project").show();
        } else {
            $(".col-progress-project").hide();
        }
        
        // Toggle YearBuild
        if (currentLogicFilter && currentLogicFilter[4]) {
            $(".col-year-build").show();
        } else {
            $(".col-year-build").hide();
        }
        
        // Toggle Vị trí
        if (currentLogicFilter && currentLogicFilter[5]) {
            $(".col-position-search").show();
        } else {
            $(".col-position-search").hide();
        }
        
        // Toggle Tình trạng : Đã mua/Đã thuê/Đã thẩm định
        if (currentLogicFilter && currentLogicFilter[6]) {
            $(".col-rented-ccch").show();
        } else {
            $(".col-rented-ccch").hide();
        }
        
        // Toggle Hướng
        if (currentLogicFilter[7]) {
            $(".col-direction").show();
        } else {
            $(".col-direction").hide();
        }
        
        // Toggle Virtual 3D
        if (currentLogicFilter[8]) {
            $(".col-virtual").show();
        } else {
            $(".col-virtual").hide();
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
        //if (!currentPropertyData[0].propertyTypes.length || currentPropertyData[0].propertyTypes.length > 1) {
			// Nếu ko chọn bất động sản nào || số lượng bds chọn > 1 => multi bds
			slug += '/bat-dong-san/hcm';
		} else {
			// Nếu chỉ có 1 bds
			slug += '/' + logicRenderPropertySlug[listingTypeId][currentPropertyData[0].propertyTypeId] + '/hcm';
            //slug += '/bat-dong-san/hcm';
		}
	}
    // new logic
	renderParamsNew();
	var link = slug + decodeURIComponent($.query.toString());
	if(type == 1){
		location.href = link;
		return false;
	} else if(type == 3){
        // click Tìm kiếm nâng cao
        if($.query.toString() != ''){
            location.href = link + '&advance=1';
        } else {
            location.href = link + '?advance=1';
        }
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
				wardIds: formData.select_ward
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
	var dataForm = App.UI.objectifyForm($('#form-search-buy'));
    
	if (listingTypeId != 99 && currentPropertyData.length > 1) {
		// Nếu chọn 2 bds trở lên
        let getSelectedProperty = currentPropertyData.map(x => x.propertyTypeId).join(',')
        if (getSelectedProperty === "1,2") {
            getSelectedProperty = "2,1"
        }
		$.query = $.query.set('loai', getSelectedProperty);

	} else {
		$.query = $.query.remove('loai');
	}

    // price slug
    if(listingTypeId == 1){
        if($('#price-from').val() != ''){
            var priceFrom = parseInt($('#price-from').val())*1000000000;
        }
        if($('#price-to').val() != ''){
            var priceTo = parseInt($('#price-to').val())*1000000000;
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
    
    /* Tạo slug cho Phòng tắm */
    if (currentLogicFilter[0]) {
        $.query = (parseInt(dataForm.bath_value) > -1 && dataForm.bath_value != 0) ? $.query.set("phongtam", dataForm.bath_value) : $.query.remove("phongtam");
    } else {
        $.query = $.query.remove("phongtam");
    }
    
    /* Tạo slug cho Phòng ngủ */
    if (currentLogicFilter[1]) {
        $.query = (parseInt(dataForm.bed_value) > -1 && dataForm.bed_value != 0) ? $.query.set("phongngu", dataForm.bed_value) : $.query.remove("phongngu");
    } else {
        $.query = $.query.remove("phongngu");
    }
    
    // Tạo size slug
    if (currentLogicFilter[2]) {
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
    
    // Tạo slug cho keyword
    if ($('#search_text').val() != '') {
        $.query = $.query.set("keyword", $('#search_text').val());
    } else {
        $.query = $.query.remove("keyword");
    }
    
    /* Tạo slug cho Vị trí : Mặt tiền - Hẻm  : 0 - mặt tiền; 1 - hẻm*/
    if (currentLogicFilter[5]) {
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
    
    /* Tạo slug Tình trạng : đã bán, đã thuê, đã thẩm định */
    if (currentLogicFilter[6]) {
        if (typeof dataForm.status_listing != "undefined") {
            $.query = (typeof dataForm.status_listing != "undefined" && dataForm.status_listing.length != 0) ? $.query.set("statusListing", dataForm.status_listing.join(',')) : $.query.remove("statusListing");
        } else {
            $.query = $.query.remove("statusListing");
        }
    } else {
        $.query = $.query.remove("statusListing");
    }
    
    /* Tạo slug cho Hướng */
    if (currentLogicFilter[7]) {
        if (dataForm.direction && dataForm.direction.toString() === "1,2,3,4,5,6,7,8") {
            dataForm.direction = ["1", "2", "3", "8", "5", "6", "7", "4"]
        }
        $.query = (typeof dataForm.direction != "undefined" && dataForm.direction.length != 0 && dataForm.direction[0] != '') ? $.query.set("huong", dataForm.direction.join(',')) : $.query.remove("huong");
    } else {
        $.query = $.query.remove("huong");
    }
    
    // Tạo slug cho Năm xây dựng
    if (currentLogicFilter[4]) {
        if (typeof dataForm.select_year != "undefined") {
            $.query = $.query.set("year", dataForm.select_year);
        } else {
            $.query = $.query.remove("year");
        }
    } else {
        $.query = $.query.remove("year");
	}
	
    // Tạo slug cho 3D tour
    if (currentLogicFilter[8]) {
        if (typeof dataForm.virtual_touring != "undefined" && dataForm.virtual_touring === "1") {
            $.query = $.query.set("virtualtouring", 1);
        } else {
            $.query = $.query.remove("virtualtouring");
        }
    } else {
        $.query = $.query.remove("virtualtouring");
	}
    
	// Tạo slug cho loại giá - dự án : lấy logic 4 của năm xây dựng, vì only year có trong project
    if (currentLogicFilter[4]) {
        if ($('.typeprice:checked').val()) {
            $.query = $.query.set("loaigia", $('.typeprice:checked').val());
        } else {
            $.query = $.query.remove("loaigia");
        }
    } else{
		$.query = $.query.remove("loaigia");
	}
    
    // Tạo slug cho Tiến độ - dự án
    if (currentLogicFilter[3]) {
        if (typeof dataForm.progress != "undefined") {
            $.query = (typeof dataForm.progress != "undefined" && dataForm.progress.length != 0 && dataForm.progress[0] != '') ? $.query.set("tiendo", dataForm.progress.join(',')) : $.query.remove("tiendo");
        } else {
            $.query = $.query.remove("tiendo");
        }
    } else {
        $.query = $.query.remove("tiendo");
    }
    $.query = $.query.set("action", 1);
    
}

function renderParamsKeyword() {
	$.query = $.query.empty();

	var dataForm = App.UI.objectifyForm($('#form-search-buy'));
    
    if (listingTypeId != 99 && currentPropertyData.length > 1) {
		// Nếu chọn 2 bds trở lên
        let getSelectedProperty = currentPropertyData.map(x => x.propertyTypeId).join(',');
        if (getSelectedProperty === "1,2") {
            getSelectedProperty = "2,1"
        }
		$.query = $.query.set('loai', getSelectedProperty);
	} else {
		$.query = $.query.remove('loai');
	}

    // price slug
    if(listingTypeId == 1){
        if($('#price-from').val() != ''){
            var priceFrom = parseInt($('#price-from').val())*1000000000;
        }
        if($('#price-to').val() != ''){
            var priceTo = parseInt($('#price-to').val())*1000000000;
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
    
    /* Tạo slug cho Phòng tắm */
    if (currentLogicFilter[0]) {
        $.query = (parseInt(dataForm.bath_value) > -1 && dataForm.bath_value != 0) ? $.query.set("phongtam", dataForm.bath_value) : $.query.remove("phongtam");
    } else {
        $.query = $.query.remove("phongtam");
    }
    
    /* Tạo slug cho Phòng ngủ */
    if (currentLogicFilter[1]) {
        $.query = (parseInt(dataForm.bed_value) > -1 && dataForm.bed_value != 0) ? $.query.set("phongngu", dataForm.bed_value) : $.query.remove("phongngu");
    } else {
        $.query = $.query.remove("phongngu");
    }
    
    // Tạo size slug
    if (currentLogicFilter[2]) {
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
    
    // Tạo slug cho keyword
    if ($('#search_text').val() != '') {
        $.query = $.query.set("keyword", $('#search_text').val());
    } else {
        $.query = $.query.remove("keyword");
    }
    
    /* Tạo slug cho Vị trí : Mặt tiền - Hẻm  : 0 - mặt tiền; 1 - hẻm*/
    if (currentLogicFilter[5]) {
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
    
    /* Tạo slug Tình trạng : đã bán, đã thuê, đã thẩm định */
    if (currentLogicFilter[6]) {
        if (typeof dataForm.status_listing != "undefined") {
            $.query = (typeof dataForm.status_listing != "undefined" && dataForm.status_listing.length != 0) ? $.query.set("statusListing", dataForm.status_listing.join(',')) : $.query.remove("statusListing");
        } else {
            $.query = $.query.remove("statusListing");
        }
    } else {
        $.query = $.query.remove("statusListing");
    }
    
    /* Tạo slug cho Hướng */
    if (currentLogicFilter[7]) {
        if (dataForm.direction && dataForm.direction.toString() === "1,2,3,4,5,6,7,8") {
            dataForm.direction = ["1", "2", "3", "8", "5", "6", "7", "4"]
        }
        $.query = (typeof dataForm.direction != "undefined" && dataForm.direction.length != 0 && dataForm.direction[0] != '') ? $.query.set("huong", dataForm.direction.join(',')) : $.query.remove("huong");
    } else {
        $.query = $.query.remove("huong");
    }
    
    // Tạo slug cho Năm xây dựng
    if (currentLogicFilter[4]) {
        if (typeof dataForm.select_year != "undefined") {
            $.query = $.query.set("year", dataForm.select_year);
        } else {
            $.query = $.query.remove("year");
        }
    } else {
        $.query = $.query.remove("year");
	}
	
    // Tạo slug cho 3D tour
    if (currentLogicFilter[8]) {
        if (typeof dataForm.virtual_touring != "undefined" && dataForm.virtual_touring === "1") {
            $.query = $.query.set("virtualtouring", 1);
        } else {
            $.query = $.query.remove("virtualtouring");
        }
    } else {
        $.query = $.query.remove("virtualtouring");
	}
    
	// Tạo slug cho loại giá - dự án : lấy logic 4 của năm xây dựng, vì only year có trong project
    if (currentLogicFilter[4]) {
        if ($('.typeprice:checked').val()) {
            $.query = $.query.set("loaigia", $('.typeprice:checked').val());
        } else {
            $.query = $.query.remove("loaigia");
        }
    } else{
		$.query = $.query.remove("loaigia");
	}
    
    // Tạo slug cho Tiến độ - dự án
    if (currentLogicFilter[3]) {
        if (typeof dataForm.progress != "undefined") {
            $.query = (typeof dataForm.progress != "undefined" && dataForm.progress.length != 0 && dataForm.progress[0] != '') ? $.query.set("tiendo", dataForm.progress.join(',')) : $.query.remove("tiendo");
        } else {
            $.query = $.query.remove("tiendo");
        }
    } else {
        $.query = $.query.remove("tiendo");
    }
    
    $.query = $.query.set("action", 1);
}

function multiSelectOptions (ele, placeholder, selectAll = 'Tất cả') {
    ele.multiselect({
        //enableClickableOptGroups: true,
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
        showOptGroups: true,
        selectGroup: true,
		selectAll: true,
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
        },
        
	});
}

//
$(document).ready(function () {
    multiSelectOptions($('#select-property[multiple]'), 'Chọn loại BĐS');
    multiSelectOptions($('#select-direction'), 'Hướng');
    multiSelectOptions($('#dropdown_progress'), 'Tiến độ');
    multiSelectOptions($('#select-status'), 'Tình trạng');
    
    render_slider_price($(".group-range-price"));
    render_slider_size($(".group-range-price"));
    search_bar();
    $('input[name="search_text"]').searchKeyword({
        limit_item:10,
        height:50,
        data_default:function (dropdown_container) {
        },
        click_dropdown:function (dropdown,dropdown_container) {}
	});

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

    

    $("#ms-list-1").find('.ms-selectall').not(".global").click(function(e) {
        e.preventDefault();
        const optGroup = $(this);
        console.log(optGroup.next().find("input").val());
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
        $(this).find("i").remove();
        $(this).append('<i class="fa fa-angle-down arrow-float-right"></i>');
        $(this).next().hide();
    });

    $("#ms-list-1").find('.ms-selectall').not(".global").find('i').click(function(e) {
        e.preventDefault();
        e.stopPropagation();
        e.stopImmediatePropagation();

        //$("#ms-list-1").find('.ms-selectall').not(".global").find("span").empty();
        //$("#ms-list-1").find('.ms-selectall').not(".global").not(this).find('i').removeClass('fa-angle-up').addClass('fa-angle-down');

        if($(this).hasClass("fa-angle-down")) {

            $(this).parent().next().show();
            $(this).removeClass('fa-angle-down').addClass('fa-angle-up');

        } else {

            $(this).parent().next().hide();
            $(this).removeClass('fa-angle-up').addClass('fa-angle-down');

        }

        //$("#ms-list-1").find('.ms-selectall').not(".global").not($(this).parent()).next().hide();
        //$("#ms-list-1").find('.ms-selectall').not(".global").not($(this).parent()).find('i').not('.fa-minus').removeClass('fa-angle-up').addClass('fa-angle-down');

    });

}
