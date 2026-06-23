/*
* 0 : Số tầng
* 1 : Hướng
* 2 : Phòng ngủ
* 3 : Phòng tắm
* 4 : Mặt tiền
* 5 : Hẻm
* 6 : Đã thuê, Đã bán, Đã thẩm định, Đặc biệt
* 7 : ListingType
* 8 : Ward
* 9 : Yearbuild
* 10 : TypePrice,
* 11: Advantage
* 12 : Diện tích
* 13: Lọc nâng cao
* 14: đường
*/
var logicDisplayAdvancedFilter_sb = {
    //Id bất động sản: [Số tầng, Hướng, Phòng ngủ, Phòng tắm, Mặt Tiền, Hẻm, Đã Thuê, ListingType, Ward, YearBuild, TypePrice, Advantage, Diện tích, Lọc nâng cao, đường]
    "0": [true, true, true, true, true, true, true, true, true, false, false, false, true, true, true],
    "1": [false, true, true, true, false, false, true, true, true, false, false, false, true, true, true], // 1 : thuê chung cư căn hộ
    "2": [true, true, true, true, true, true, true, true, true, false, false, false, true, true, true], // 2: thuê nhà riêng
    "8": [false, true, true, true, false, false, true, true, true, false, false, false, true, true, true], // 8: mua chung cư căn hộ
    "11": [true, true, true, true, true, true, true, true, true, false, false, false, true, true, true], // 11: mua nhà riêng
    "13": [false, true, false, false, true, true, true, true, true, false, false, false, true, false, true], // 13: mua đất nền
    "14": [false, true, false, false, true, true, true, true, true, false, false, false, true, false, true], // 14: mua đất nền dự án
	"99": [false, false, false, false, false, false, false, false, false, true, true, false, false, false, false], // 99 : tự đặt cho Dự án
	"100": [false, true, false, false, false, false, true, true, true, false, false, false, true, false, true] // 100: Multi bất động sản
};

var priceSlug_sb = false;
var select_price_sb = false;

var logicRenderPropertySlug = {
    '1': {
		'8': 'can-ho',
		'11': 'nha',
		'13': 'dat-nen',
		'14': 'dat-nen-du-an'
	},
    '2': {
		'1': 'can-ho',
		'2': 'nha'
	}
};

var logic_sb = selectValuables[listingTypeId][0].propertyTypeId;
if (logic_sb !== null) {
    var currentLogicFilter_sb = logicDisplayAdvancedFilter_sb[logic_sb];
} else {
    var currentLogicFilter_sb = logicDisplayAdvancedFilter_sb[0];
}

if ((typeof options != "undefined" && typeof options.propertyList != "undefined")) {
    if(options.propertyList == '1,2,11,13,8,14' || options.propertyList == '1,2' || options.propertyList == '11,13,8,14'){
        currentLogicFilter_sb = logicDisplayAdvancedFilter_sb[99];
    } else {
        if (options.propertyList !== null) {
            currentLogicFilter_sb = logicDisplayAdvancedFilter_sb[options.propertyList];
        } else {
            currentLogicFilter_sb = logicDisplayAdvancedFilter_sb[0];
        }
    }
}

function renderPriceValue_sb(value) {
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
var render_slider_price_sb = function (e) {
    e.each(function () {
        var $wslide = $(this),
            $range = $(this).find(".price-range-input_sb"),
            $input = $(this).find(".price-input-1_sb"),
            $input2 = $(this).find(".price-input-2_sb"),
            $title_price = $("#title-price_sb"),
            instance,
            min = parseInt($range.data('min')),
            max = parseInt($range.data('max')),
            from = parseInt($range.data('from')),
            to = parseInt($range.data('to')),
            step = parseInt($range.data('step'));

        $range.ionRangeSlider({
            type: "double",
            //grid: true,			
            min: min,
            max: max,
            from: from,
            to: to,
            step: step,
            onStart: function (data) {
                // $input.prop("value", data.from);
                // $input2.prop('value', data.to);
            },
            onChange: function (data) {
                select_price_sb = false;
                if($('.search-type_sb.active').data('value') == 1){
                    max = 10;
                } else if($('.search-type_sb.active').data('value') == 2){
                    max = 30;
                } else {
                    if($wslide.find('.select_type_price_sb:checked').length > 0) {
                        max = parseInt($wslide.find('.select_type_price_sb:checked').data('max'));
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
                // update text Mức giá when kéo slide
                var unit = ' tỷ';
                if(max == 30){
                    unit = ' triệu';
                }
                if($input.val() == 0 && $input2.val() == 0){
                    $title_price.text('Mức giá');
                } else if($input.val() == 0 && $input2.val() !== 0){
                    $title_price.text('0 - ' + $input2.val() + unit);
                } else if($input.val() !== 0 && $input2.val() == 0){
                    $title_price.text($input.val() + unit);
                } else if($input.val() !== 0 && $input2.val() !== 0){
                    $title_price.text($input.val() + ' - ' + $input2.val() + unit);
                } else {
                    $title_price.text('Mức giá');
                }
            }
        });

        instance = $range.data("ionRangeSlider");

        //only du-an
        $wslide.find('.select_type_price_sb').on('change', function () {
            var min = $('.select_type_price_sb:checked').data('min'),
                max = $('.select_type_price_sb:checked').data('max'),
                step = $('.select_type_price_sb:checked').data('step');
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
        $('.search-type_sb').on('click', function () {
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
        });
        // End
        // chọn giá
        $('#select-price_sb li').on('click', function () {
            var minPrice = $(this).data('min-price');
            var maxPrice = $(this).data('max-price');
            select_price_sb = true;
            if(maxPrice != 0){
                var priceFrom = renderPriceValue(minPrice);
                var priceTo = renderPriceValue(maxPrice);
                // update text Mức giá when select
                var min_select = renderPriceNotUnit(minPrice);
                var max_select = renderPriceNotUnit(maxPrice);
                var unit = ' tỷ';
                if(maxPrice > 999999999 && (listingTypeId == 1 || listingTypeId == 99)){
                    unit = ' tỷ';
                } else {
                    unit = ' triệu';
                }
                if(min_select == 0 && max_select == 0){
                    $("#title-price_sb").text('Mức giá');
                } else if(min_select == 0 && max_select !== 0){
                    $("#title-price_sb").text('0 - ' + max_select + unit);
                } else if(min_select !== 0 && max_select == 0){
                    $("#title-price_sb").text(min_select + unit);
                } else if(min_select !== 0 && max_select !== 0){
                    if((min_select == 10 && max_select == 1000000) || (listingTypeId == 2 && maxPrice == 10000000000)){
                        // select Trên 10 tỷ | trên 30tr
                        $("#title-price_sb").text(min_select + unit);
                    } else{
                        $("#title-price_sb").text(min_select + ' - ' + max_select + unit);
                    }
                } else {
                    $("#title-price_sb").text('Mức giá');
                }
                //
                if(priceTo == '10ty' || priceTo == '1000000ty'){
                    priceSlug_sb = priceFrom;
                } else {
                    if(priceFrom.length != 0 && priceTo.length != 0){
                        priceSlug_sb = priceFrom + "-" + priceTo;
                    } else if(priceFrom.length == 0 && priceTo.length != 0){
                        priceSlug_sb = 0 + "-" + priceTo;
                    } else if(priceFrom.length != 0 && priceTo.length == 0){
                        priceSlug_sb = priceFrom;
                    }
                }
                if(priceSlug_sb){
                    priceSlug_sb = priceSlug_sb.replace("ty-", "-").replace("trieu-", "-").replace("ngan-", "-").trim();
                }
            } else {
                $("#title-price_sb").text('Mức giá');
                priceSlug_sb = false;
            }
            // update input, slide giá when select
            $('#price-from_sb').val(min_select);
            if(max_select == 1000000 || (listingTypeId == 2 && maxPrice == 10000000000)){
                $('#price-to_sb').val('Giá đến');
            } else {
                $('#price-to_sb').val(max_select);
            }

            instance.update({
                min: min,
                max: max,
                from: min,
                to: max,
                step: step
            });
            $('#price-from_sb').trigger('change');
            $('#price-to_sb').trigger('change');
            //
            $('.show-price_sb').hide();
        });
        // Giá từ
        $input.on("change keyup", function () {
            select_price_sb = false;
            var val = parseInt($(this).prop("value")),
                val2 = parseInt($input2.prop("value"));
            
            if($('.search-type_sb.active').data('value') == 1){
                max = 10;
            } else if($('.search-type_sb.active').data('value') == 2){
                max = 30;
            } else {
                // dự án
                if($wslide.find('.select_type_price_sb:checked').length > 0) {
                    max = parseInt($wslide.find('.select_type_price_sb:checked').data('max'));
                }
            }
            if(isNaN(val2)){
                val2 = max;
            }
            // validate
            if (val < min) {
                val = min;
                $(this).val(min);
            } else if (val > val2) {
                val = val2;
                $(this).val(val2);
            }
            instance.update({
                from: val
            });
            // update text Mức giá when change input Giá từ
            var min_select = parseInt($input.prop("value"));
            if(isNaN(min_select)){
                min_select = 0;
            }
            var max_select = val2;
            if(max_select > max){
                max_select = max;
            }
            if(max_select != 0 && !isNaN(max_select)){
                var unit = ' tỷ';
                if(max == 10 && (listingTypeId == 1 || listingTypeId == 99)){
                    unit = ' tỷ';
                } else {
                    unit = ' triệu';
                }
                //
                if(min_select == 0 && max_select == 0){
                    $("#title-price_sb").text('Mức giá');
                } else if(min_select == 0 && max_select !== 0){
                    $("#title-price_sb").text('0 - ' + max_select + unit);
                } else if(min_select !== 0 && max_select == 0){
                    $("#title-price_sb").text(min_select + unit);
                } else if(min_select !== 0 && max_select !== 0){
                    if((min_select == 10 && max_select == 10) || (listingTypeId == 2 && min_select == 30 && max_select == 30)){
                        // select Trên 10 tỷ | trên 30tr
                        $("#title-price_sb").text(min_select + unit);
                    } else{
                        $("#title-price_sb").text(min_select + ' - ' + max_select + unit);
                    }
                } else {
                    $("#title-price_sb").text('Mức giá');
                }
            } else {
                $("#title-price_sb").text('Mức giá');
            }
        });
        // giá đến
        $input2.on("change keyup", function () {
            select_price_sb = false;
            var val = parseInt($(this).prop("value")),
                val1 = parseInt($input.prop("value")),
                val2 = parseInt($input2.prop("value"));
            if($('.search-type_sb.active').data('value') == 1){
                max = 10;
            } else if($('.search-type_sb.active').data('value') == 2){
                max = 30;
            } else {
                if($wslide.find('.select_type_price_sb:checked').length > 0) {
                    max = parseInt($wslide.find('.select_type_price_sb:checked').data('max'));
                }
            }
            // validate
            if (val < val2) {
                val = val2;
                $(this).val(val2);
            } else if (val > max) {
                val = max;
                $(this).val(max);
            } else if(val2 < val1){
                val = val1;
                $(this).val(val);
            }
            instance.update({
                to: val
            });
            // update text Mức giá when change input Giá đến
            var min_select = parseInt($input.prop("value"));
            if(isNaN(min_select)){
                min_select = 0;
            }
            var max_select = val2;
            if(max_select > max){
                max_select = max;
            }
            if(min_select > max_select){
                max_select = min_select;
            }
            var unit = ' tỷ';
            if(max == 10 && (listingTypeId == 1 || listingTypeId == 99)){
                unit = ' tỷ';
            } else {
                unit = ' triệu';
            }
            if(max_select != 0 && !isNaN(max_select)){
                //
                if(min_select == 0 && max_select == 0){
                    $("#title-price_sb").text('Mức giá');
                } else if(min_select == 0 && max_select !== 0){
                    $("#title-price_sb").text('0 - ' + max_select + unit);
                } else if(min_select !== 0 && max_select == 0){
                    $("#title-price_sb").text(min_select + unit);
                } else if(min_select !== 0 && max_select !== 0){
                    if((min_select == 10 && max_select == 10) || (listingTypeId == 2 && min_select == 30 && max_select == 30)){
                        // select Trên 10 tỷ | trên 30tr
                        $("#title-price_sb").text(min_select + unit);
                    } else{
                        $("#title-price_sb").text(min_select + ' - ' + max_select + unit);
                    }
                } else {
                    $("#title-price_sb").text('Mức giá');
                }
            } else {
                if(min_select != 0 && isNaN(max_select)){
                    if((min_select == 10 && isNaN(max_select)) || (listingTypeId == 2 && min_select == 30 && isNaN(max_select))){
                        // select Trên 10 tỷ | trên 30tr
                        $("#title-price_sb").text(min_select + unit);
                    }
                } else {
                    $("#title-price_sb").text('Mức giá');
                }
            }
        });
    });
};
//
var search_bar_sb = function () {
    var self = this;
    function intit_sb() {
        initVAR_sb();
        eventInit_sb();
        showHideItem_sb();
    };

    function initVAR_sb() {
        self.dataSend = App.UI.objectifyForm($('#form-search-buy-sidebar'));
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
        } else {
			self.currentPropertyData = [];
            // search từ các page khác - ko fai từ page search
            if(listingTypeId == 1){
                self.currentPropertyData.push(selectValuables[1][1]);
            } else if(listingTypeId == 2){
                self.currentPropertyData.push(selectValuables[2][1]);
            }
		}
    };

    function eventInit_sb() {
        $(document).ready(function () {
            // change loại hình bđs
            App.UI.inputAllowNumber(["#price-from_sb", "#price-to_sb"], false);
            $(".property_type_sb").change(function (e) {
				setPropertype_sb($(this));
				if (self.currentPropertyData.length > 0) {
					currentLogicFilter_sb = logicDisplayAdvancedFilter_sb[self.currentPropertyData[0].propertyTypeId];
					propertyTypeIdSearchKeyword = self.currentPropertyData[0].propertyTypeId;
				}
                showHideItem_sb();
            });

            // district multiselect
            $('#select-district_sb').multiselect({
                columns: 1,  
                search   : true,
                selectAll: true,
                minHeight : 100,
                maxHeight: 200,
                texts: {
                  placeholder    :'Chọn quận',
                  search         :'',        // search input placeholder text
                  selectedOptions:' selected',     // selected suffix text
                  selectAll      :'Tất cả',    // select all text
                  unselectAll    :'unselectAll',  // unselect all text
                  noneSelected   :'None Selected'   // None selected text
                },
                onOptionClick: function( element, option ){
                    var parentDistricts = $('#select-district_sb');
                    var parentWards = $('#select-ward_sb');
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

                        setWard_sb(districtId, districtName, false);
                    } else {
                        // remove item, unmark selectall
                        $(parentDistricts).next().find('.ms-selectall input').prop('checked', false);

                        if (lengthOfLiSelected == 0) {
                            $("#select-street_sb").html('<option value="-1">Chọn đường</option>').prop('disabled', true);

                            $("#select-ward_sb").html('').prop('disabled', true);
                            $('#select-ward_sb').multiselect( 'reload' );
                            return ;
                        }

                        if (lengthOfLiSelected == 1) {
                            $("#select-street_sb").prop('disabled', false);
                        }

                        setWard_sb(districtId, districtName, true);
                    }
                    
                },
                onSelectAll: function (element, option) {
                   
                    $("#select-street_sb").html('<option value="-1">Chọn đường</option>').prop('disabled', true);
                    $("#select-ward_sb").html('').prop('disabled', true);
                    $('#select-ward_sb').multiselect( 'reload' );
                }
            });

            // ward multiselect
            $('#select-ward_sb').multiselect({
                columns: 1,  
                search   : true,
                minHeight : 100,
                maxHeight: 160,
                texts: {
                  placeholder    :'Chọn phường',
                  search         :'',        // search input placeholder text
                  selectedOptions:' selected',     // selected suffix text
                  selectAll      :'Tất cả',    // select all text
                  unselectAll    :'unselectAll',  // unselect all text
                  noneSelected   :'None Selected'   // None selected text
                },
                selectGroup: true,
                onOptionClick: function( element, option ){
                    var thisOpt = $(option);
                    var parentWards = $('#select-ward_sb');
                    var parentDistricts = $('#select-district_sb');
                    var currentWardId = $(parentWards).next().find('li.selected input').val();
            
                    // mark select all 
                    var lengthOfLi = $(parentWards).next().find('li:not(.optgroup)').length;
                    var lengthOfLiSelected = $(parentWards).next().find('li.selected:not(.optgroup)').length;
                    if (lengthOfLi == lengthOfLiSelected) {
                        $(parentWards).next().find('.ms-selectall input').prop('checked', true);
                    }

                    // remove select all
                    if (!thisOpt.prop('checked')) {
                        $(parentWards).next().find('.ms-selectall input').prop('checked', false);
                    }

                    // unmark select & set street 
                    if (!thisOpt.prop('checked')) { 
                        if ($(parentWards).next().find('li.selected').length == 1 && $(parentDistricts).next().find('li.selected').length == 1)  { 
                            setStreet_sb(currentWardId);
                        }
                    }

                    // set Street
                    if ($(parentWards).next().find('li.selected').length == 1 && $(parentDistricts).next().find('li.selected').length == 1)  {
                        setStreet_sb(currentWardId);
                    }  else {
                        $("#select-street_sb").html('<option value="-1">Chọn đường</option>').prop('disabled', true);
                    }

                },
                onSelectAll: function (element, option) {
                    $("#select-street_sb").html('<option value="-1">Chọn đường</option>').prop('disabled', true);
                },
            });

            $("#apply-search_sb").click(function (e) {
                App.UI.showLoadding();
                appSearch_sb(1);
            });
            // change listing type : Mua bán/Cho thuê/Dự án
            $('.search-type_sb').click(function () {
                $('.search-type_sb').removeClass('active');
                $(this).addClass('active');
                $('#title-price_sb').text('Mức giá');
                if ($(this).data('value') == 1) {
                    listingTypeId = 1;
                    propertyTypeIdSearchKeyword = 11;
                    slugListingType = '/mua/';
                    $('.status-rented-saled').text('Đã bán');
                    currentLogicFilter_sb = logicDisplayAdvancedFilter_sb[11];
                    $('#select-property_sb').html($('#select-property-buy').html());
                    // giá bán
                    $('#select-price_sb').html($('#select-price-buy').html());
                    
                    initVAR_sb();
					
					$('#select-property_sb').val(['11']);
                    $('#select-property_sb').multiselect('reload');
					$('#select-property_sb').hide();

                    showHideItem_sb();
                } else if ($(this).data('value') == 2) {
                    listingTypeId = 2;
                    propertyTypeIdSearchKeyword = 1;
                    slugListingType = '/thue/';
                    $('.status-rented-saled').text('Đã thuê');
                    currentLogicFilter_sb = logicDisplayAdvancedFilter_sb[1];
                    $('#select-property_sb').html($('#select-property-rent').html());
                    // giá thuê
                    $('#select-price_sb').html($('#select-price-rent').html());
                    
                    initVAR_sb();
					
					$('#select-property_sb').val(['1']);
                    $('#select-property_sb').multiselect('reload');
					$('#select-property_sb').hide();
					
                    showHideItem_sb();
                } else if ($(this).data('value') == 99) {
                    listingTypeId = 99;
                    propertyTypeIdSearchKeyword = 99;
                    slugListingType = '/du-an/';
                    currentLogicFilter_sb = logicDisplayAdvancedFilter_sb[99];
                    // giá bán
                    //$('#project-price-buy_sb').prop('checked',true);
                    $('#select-price_sb').html($('#select-price-buy').html());
                    $('#project-price-buy_sb').trigger('click');
                    $('#project-price-buy_sb').trigger('change');
                    initVAR_sb();
                    showHideItem_sb();
                    
                    $('#select-property_sb').next().hide();
                }
                render_slider_price_sb($(".group-range-price_sb"));
            });
            // change select_type_price_sb : only du-an
            $('.select_type_price_sb').change(function(){
                $('#title-price_sb').text('Mức giá');
                if($(this).val() == 1){
                    // giá bán
                    $('#select-price_sb').html($('#select-price-buy').html());
                } else {
                    // giá thuê
                    $('#select-price_sb').html($('#select-price-rent').html());
                }
                render_slider_price_sb($(".group-range-price_sb"));
            });
            
        });
    };

    function setWard_sb(districtId, districtName, isRemove) {
        $("#select-ward_sb").prop("disabled", false);
        var parentWards = $('#select-ward_sb');
        var liGroupWard =  $('#select-ward_sb').find('.optionGroup-'+districtId);
        var currentWardId = $('#select-ward_sb').val();

        if (isRemove) {
            $(liGroupWard).remove();

            
            $('#select-ward_sb').multiselect( 'reload' );
           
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
                $('#select-ward_sb').multiselect( 'reload' );

            }, true);
         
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
            $("#select-street_sb").html('<option value="-1">Chọn đường</option>').prop('disabled', true);
            if (streets.length != 0) {
                var ids = [];
                $("#select-street_sb").html("").prop('disabled', false);
                var html = "";
                $.each(streets, function (key, item) {
                    ids.push(item.streetId);
                    html += '<option value="' + item.streetId + '">' + item.streetName + '</option>';
                });
                html = '<option value="' + ids.join(',') + '">Tất cả</option>' + html;
                $("#select-street_sb").html(html);
            }
        });
    };
    
    function setPropertype_sb(currentPropertypeId) {
		var dataCurrentPropertype = selectValuables[listingTypeId];

		currentPropertyData = [];
        $(dataCurrentPropertype).each(function (index, item) {
			if (currentPropertypeId.val() && currentPropertypeId.val().length) {
				if (currentPropertypeId.val().includes(item.propertyTypeId.toString())) {
					currentPropertyData.push(item);
				}
			}
		});
        return currentPropertyData;
    };

    function showHideItem_sb() {
        if(listingTypeId != '99'){
            var propertyTypes = $('#select-property_sb').val();
            if (!propertyTypes || propertyTypes.length > 1) {
                currentLogicFilter_sb = logicDisplayAdvancedFilter_sb[100];
            }
        }

        // Toggle Số tầng
        if (currentLogicFilter_sb[0]) {
            $(".select-floor-container_sb").show();
        } else {
            $(".select-floor-container_sb").hide();
            $(".select-floor-container_sb #floor-value_sb").val("0").trigger('change');
        }

        // Toggle Hướng
        if (currentLogicFilter_sb[1]) {
            $(".select-direction-container_sb").show();
        } else {
            $(".select-direction-container_sb").hide();
        }

        // Toggle Phòng ngủ
        if (currentLogicFilter_sb[2]) {
            $(".select-bed-container_sb").show();
        } else {
            $(".select-bed-container_sb").hide();
            $(".select-bed-container_sb #bed-value_sb").val("0").trigger('change');
        }

        // Toggle Phòng tắm
        if (currentLogicFilter_sb[3]) {
            $(".select-bath-container_sb").show();
        } else {
            $(".select-bath-container_sb").hide();
            $(".select-bath-container_sb #bath-value_sb").val("0").trigger('change');
        }
        // Toggle Mặt tiền
        if (currentLogicFilter_sb && currentLogicFilter_sb[4]) {
            $(".col-position-search_sb").show();
        } else {
            $(".col-position-search_sb").hide();
            $(".col-position-search_sb .is_front_alley_sb").prop('checked', false).trigger("change");
        }
        // Toggle Hẻm
        if (currentLogicFilter_sb && currentLogicFilter_sb[5]) {
            $(".col-position-search_sb").show();
        } else {
            $(".col-position-search_sb").hide();
            $(".col-position-search_sb .is_front_alley_sb").prop('checked', false).trigger("change");
        }
        // Toggle Đã mua/Đã thuê/Đã thẩm định
        if (currentLogicFilter_sb && currentLogicFilter_sb[6]) {
            $(".col-rented-ccch_sb").show();
        } else {
            $(".col-rented-ccch_sb").hide();
        }
        // Toggle ListingType
        if (currentLogicFilter_sb && currentLogicFilter_sb[7]) {
            $(".col-listing-type_sb").show();
        } else {
            $(".col-listing-type_sb").hide();
        }
        // Toggle Ward
        if (currentLogicFilter_sb && currentLogicFilter_sb[8]) {
            $(".col-ward_sb").show();
        } else {
            $(".col-ward_sb").hide();
        }
        // Toggle YearBuild
        if (currentLogicFilter_sb && currentLogicFilter_sb[9]) {
            $(".col-year-build_sb").show();
        } else {
            $(".col-year-build_sb").hide();
        }
        // Toggle TypePrice
        if (currentLogicFilter_sb && currentLogicFilter_sb[10]) {
            $(".col-type-price_sb").show();
        } else {
            $(".col-type-price_sb").hide();
        }
        // Toggle Advantage
        if (currentLogicFilter_sb && currentLogicFilter_sb[11]) {
            $(".advantage-container_sb").show();
        } else {
            $(".advantage-container_sb").hide();
        }
        // Toggle Diện tích
        if (currentLogicFilter_sb && currentLogicFilter_sb[12]) {
            $(".col-size_sb").show();
        } else {
            $(".col-size_sb").hide();
        }
        // Toggle đường
        if (currentLogicFilter_sb && currentLogicFilter_sb[14]) {
            $(".col-street_sb").show();
        } else {
            $(".col-street_sb").hide();
        }
    };

    function appSearch_sb(type) {
        renderSlug_sb(type);
    };

    /* Khởi tạo */
    intit_sb();
};

function renderSlug_sb(type) {
	var slug = '';

	if(listingTypeId == 1){
		slug += '/mua';
	} else if(listingTypeId == 2){
		slug += '/thue';
	} else {
		slug += '/du-an/hcm';
	}

	var districtIds = $('#select-district_sb').val();
	var districtTexts = $('#select-district_sb option:selected').toArray().map(item => item.text);
	var wardIds = $('#select-ward_sb').val();
	var wardTexts = $('#select-ward_sb option:selected').toArray().map(item => item.text);
	var streetId = $('#select-street_sb').val();
	var streetText = $('#select-street_sb option:selected').text();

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

	if (districtIds && districtIds.length === 1) {
		// Nếu chỉ chọn 1 quận
		slug += '/' + App.Feature.strToUrl(districtTexts[0]);

		if (listingTypeId != 99 && wardIds && wardIds.length === 1) {
			// Khi không phải là dự án và chỉ chọn 1 phường
			slug += '-' + App.Feature.strToUrl(wardTexts[0]);

			if (streetId && streetId.split(',').length === 1) {
				// Nếu chỉ chọn 1 đường
				slug += '-' + App.Feature.strToUrl(streetText);
			}
		}
	}

	renderParamsNew_sb();

	var link = slug + decodeURIComponent($.query.toString());
	if(type == 1){
		location.href = link;
	}
	return link;
}

function renderParamsNew_sb() {
	var districtIds = $('#select-district_sb').val();
	var wardIds = $('#select-ward_sb').val();

	if (listingTypeId != 99 && currentPropertyData.length > 1) {
		// Nếu chọn 2 bds trở lên
		$.query = $.query.set('loai', currentPropertyData.map(x => x.propertyTypeId).join(','));
	} else {
		$.query = $.query.remove('loai');
	}

	if (districtIds) {
		if (districtIds.length > 1 && districtIds.length < $('#select-district_sb option').length) {
			// Nếu chọn 2 quận trở lên và số quận đang chọn nhỏ hơn tổng số quận đang có
			$.query = $.query.set('quan', districtIds.join(','));
		} else {
			$.query = $.query.remove('quan');
		}

		// Không dc để phường ngoài block quận vì phải chọn quận mới có phường
		if (listingTypeId != 99 && wardIds && wardIds.length && wardIds.length < $('#select-ward_sb option').length) {
			// Nếu số phường đang chọn nhỏ hơn tổng số phường đang có

			if (districtIds.length > 1 || wardIds.length > 1) {
				// Nếu số quận hoặc số phường chọn > 1
				$.query = $.query.set('phuong', wardIds.join(','));
			} else {
				$.query = $.query.remove('phuong');	
			}
		} else {
			$.query = $.query.remove('phuong');
		}
	}

    var dataForm = App.UI.objectifyForm($('#form-search-buy-sidebar'));
    
    // price slug
    // slide cũ
    if(!select_price_sb){
        if(listingTypeId == 1){
            if($('#price-from_sb').val() != ''){
                var priceFrom = parseInt($('#price-from_sb').val())*1000000000;
            }
            if($('#price-to_sb').val() != ''){
                var priceTo = parseInt($('#price-to_sb').val())*1000000000;
            }
        } else if (listingTypeId == 2){
            if($('#price-from_sb').val() != ''){
                var priceFrom = parseInt($('#price-from_sb').val())*1000000;
            }
            if($('#price-to_sb').val() != ''){
                var priceTo = parseInt($('#price-to_sb').val())*1000000;
            }
        } else {
            // dự án
            if(dataForm.selectprice_sb == 1){
                // chọn Giá mua
                if($('#price-from_sb').val() != ''){
                    var priceFrom = parseInt($('#price-from_sb').val())*1000000000;
                }
                if($('#price-to_sb').val() != ''){
                    var priceTo = parseInt($('#price-to_sb').val())*1000000000;
                }
            } else if(dataForm.selectprice_sb == 2){
                // chọn Giá thuê
                if($('#price-from_sb').val() != ''){
                    var priceFrom = parseInt($('#price-from_sb').val())*1000000;
                }
                if($('#price-to_sb').val() != ''){
                    var priceTo = parseInt($('#price-to_sb').val())*1000000;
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
                priceSlug_sb = priceFrom + "-" + priceTo;
            } else if (priceTo) {
                priceSlug_sb = 0 + "-" + priceTo;
            } else if (priceFrom) {
                priceSlug_sb = priceFrom;
            }
        }
    }
    
    if(priceSlug_sb){
        priceSlug_sb = priceSlug_sb.replace("ty-", "-").replace("trieu-", "-").replace("ngan-", "-").trim();
    }
    $.query = priceSlug_sb ? $.query.set("gia", priceSlug_sb) : $.query.remove("gia");
    // end slide cũ
    
    // Tạo size slug
    if (currentLogicFilter_sb[12] && $('#select-size_sb option:selected').data('max-size') != 0) {
        var sizeSlug = false;
        var sizeFrom = ($('#select-size_sb option:selected').data('min-size'));
        var sizeTo = ($('#select-size_sb option:selected').data('max-size'));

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
    if (currentLogicFilter_sb[0]) {
        $.query = (parseInt(dataForm.floor_value_sb) > -1 && dataForm.floor_value_sb != 0) ? $.query.set("tang", dataForm.floor_value_sb) : $.query.remove("tang");
    } else {
        $.query = $.query.remove("tang");
    }

    /* Tạo slug cho Hướng */
    if (currentLogicFilter_sb[1]) {
        $.query = (typeof dataForm.direction_sb != "undefined" && dataForm.direction_sb.length != 0 && dataForm.direction_sb[0] != '') ? $.query.set("huong", dataForm.direction_sb.join(',')) : $.query.remove("huong");
    } else {
        $.query = $.query.remove("huong");
    }

    /* Tạo slug cho Phòng ngủ */
    if (currentLogicFilter_sb[2]) {
        $.query = (parseInt(dataForm.bed_value_sb) > -1 && dataForm.bed_value_sb != 0) ? $.query.set("phongngu", dataForm.bed_value_sb) : $.query.remove("phongngu");
    } else {
        $.query = $.query.remove("phongngu");
    }

    /* Tạo slug cho Phòng tắm */
    if (currentLogicFilter_sb[3]) {
        $.query = (parseInt(dataForm.bath_value_sb) > -1 && dataForm.bath_value_sb != 0) ? $.query.set("phongtam", dataForm.bath_value_sb) : $.query.remove("phongtam");
    } else {
        $.query = $.query.remove("phongtam");
    }

    /* Tạo slug đã bán, đã thuê, đã thẩm định */
    if (currentLogicFilter_sb[6]) {
        if (typeof dataForm.status_listing_sb != "undefined") {
            $.query = (typeof dataForm.status_listing_sb != "undefined" && dataForm.status_listing_sb.length != 0) ? $.query.set("statusListing", dataForm.status_listing_sb.join(',')) : $.query.remove("statusListing");
        } else {
            $.query = $.query.remove("statusListing");
        }
    } else {
        $.query = $.query.remove("statusListing");
    }
    
    /* Là độc quyền */
    if (typeof dataForm.monopoly_listing_sb != "undefined") {
        $.query = $.query.set("isGuaranteed", 1);
    } else {
        $.query = $.query.remove("isGuaranteed");
    }

    /* Tạo slug cho Mặt tiền - Hẻm  : 0 - mặt tiền; 1 - hẻm*/
    if (currentLogicFilter_sb[4]) {
        if (typeof dataForm.is_front_alley_sb != "undefined" && dataForm.is_front_alley_sb === "0") {
            $.query = $.query.set("isRoadFront", 1);
        } else {
            $.query = $.query.remove("isRoadFront");
        }
    } else {
        $.query = $.query.remove("isRoadFront");
    }
    
    // hẻm
    if (currentLogicFilter_sb[5]) {
        if (typeof dataForm.is_front_alley_sb != "undefined" && dataForm.is_front_alley_sb === "1") {
            $.query = $.query.set("isAlley", 1);
        } else {
            $.query = $.query.remove("isAlley");
        }
    } else {
        $.query = $.query.remove("isAlley");
    }
    
    // độ rộng hẻm
    if (currentLogicFilter_sb[5]) {
        if (dataForm.is_front_alley_sb == 1 && typeof dataForm.alley_sb != "undefined" && dataForm.alley_sb != '') {
            $.query = $.query.set("alley", dataForm.alley_sb);
        } else {
            $.query = $.query.remove("alley");
        }
    } else {
        $.query = $.query.remove("alley");
    }
    // Tạo slug cho keyword
    if ($('#search_text').val() != "") {
        $.query = $.query.set("keyword", $('#search_text').val());
    } else {
        $.query = $.query.remove("keyword");
    }
    // Tạo slug cho Năm xây dựng, loai gia - du an
    if (currentLogicFilter_sb[9]) {
        if (typeof dataForm.select_year_sb != "undefined") {
            $.query = $.query.set("year", dataForm.select_year_sb);
        } else {
            $.query = $.query.remove("year");
		}
		
		if ($('#select-type-price').val() && priceSlug_sb) {
            $.query = $.query.set("loaigia", $('#select-type-price').val());
        } else {
            $.query = $.query.remove("loaigia");
        }
    } else {
		$.query = $.query.remove("year");
		$.query = $.query.remove("loaigia");
    }
    // Tạo slug cho 3D tour
    if (typeof dataForm.virtual_touring_sb != "undefined" && dataForm.virtual_touring_sb === "1") {
        $.query = $.query.set("virtualtouring", 1);
    } else {
        $.query = $.query.remove("virtualtouring");
    }
};

//
$(document).ready(function () {
	$('#select-property_sb').multiselect({
		columns: 1,
		search: true,
		texts: {
			placeholder: 'Chọn loại BĐS',
			search: '', // search input placeholder text
			selectedOptions: ' loại', // selected suffix text
			selectAll: 'Tất cả', // select all text
			unselectAll: 'Bỏ chọn tất cả', // unselect all text
			noneSelected: 'Không chọn cái nào' // None selected text
		},
		showCheckbox: true,
		selectAll: true
	});
    if(listingTypeId == "2"){
        $('.type-listing_sb .search-rent').trigger('change');
        if(options.maxPrice > 0 && options.maxPrice < 100000000){
            // có chọn giá
            if(options.minPrice != 0){
                $('#price-from_sb').val(renderPriceNotUnit(options.minPrice));
            }
            $('#price-to_sb').val(renderPriceNotUnit(options.maxPrice));
            $('#range-slide-price_sb').attr('data-from', renderPriceNotUnit(options.minPrice));
            $('#range-slide-price_sb').attr('data-to', renderPriceNotUnit(options.maxPrice));
        }
        $('#range-slide-price_sb').attr('data-min', 0);
        $('#range-slide-price_sb').attr('data-max', 30);
    }
    render_slider_price_sb($(".group-range-price_sb"));
    
	search_bar_sb();
	
	var propertyTypes = $('#select-property_sb').val();
	if (propertyTypes) {
		if (propertyTypes.length === $('#select-property_sb option').length) {
			$('#select-property_sb option').removeAttr('selected');
			$('#select-property_sb').multiselect('reload');
			$('#select-property_sb').next().children().first().children().first().html('Tất cả');

			$.query = $.query.remove('loai');
			var newUrl =
				location.href.split('?')[0] +
				decodeURIComponent($.query.toString());
			history.replaceState({ path: newUrl }, '', newUrl);
		}
	} else {
		$('#select-property_sb').next().children().first().children().first().html('Tất cả');
	}
    // hide price when click outside
    $('#wrapper').on('click',function(e) {
        if(e.target.id != 'title-price_sb' 
            && e.target.className != 'irs-line' 
            && e.target.className != 'irs irs--flat js-irs-0'
            && e.target.className != 'irs-handle from type_last' 
            && e.target.className != 'irs-handle to type_last' 
            && e.target.className != 'tab-content show-price' 
            && e.target.className != 'irs'
            && e.target.id != 'price-from_sb' 
            && e.target.id != 'price-to_sb')
        {
            $('.show-price_sb').hide();
        }
    });
});
