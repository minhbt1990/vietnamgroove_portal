var chart, options, heightMore = 250;
const LISTING_TYPE_1_BUY = 'buy';
const LISTING_TYPE_2_RENT = 'rent';
var calculatorLoan = function () {
    var calculatorPostData = {
        "listing": dataListingInfo,
        "bankInfo": dataLoan.bankInfo,
        "loanAmount": App.Feature.ExtractNumber($(".suggest-loan").val()),
        "maturity": $("#loan-year").val()
    };

    suggestLoan(calculatorPostData, dataListingInfo)
};

var renderLoanYear = function (years) {
    var str = "";
    $(years).each(function (idx, data) {
        str+= '<option value="' + data.value + '" '+ (data.isDefault ? "selected" : "") +'>';
            str+= data.name;
        str+= '</option>';
    });
    $("#loan-year").html(str);
};

var startApp = function () {
    $("a.scrollspy").on("click", function () {
        const target = $(this).attr("href");
        $(`.acordion-detail ${target}`).addClass("show");
        $(`.acordion-detail ${target} .tab-content`).css({"display": "block"});
    });

    // init date time
    $("#request-date").datepicker({
        locale: 'vi',
        format: 'dd/mm/yyyy',
        todayHighlight: true,
        autoclose: true,
        startDate: new Date(),
        endDate: new Date(new Date().getTime() + (13*86460*1000))
    }).on('hide', function(e) {
        e.stopPropagation();
    }).on('focus',function(){
        $(this).trigger('blur');
    });

    if($("#request-time").attr('type') == 'text'){
        $("#request-time").timepicker({
            minuteStep: 1,
            showSeconds: false,
            showMeridian: false,
            showInputs : false,
            defaultTime : new Date(moment() + (30 * 60 * 1000)),
        }).on('focus',function(){
            $(this).trigger('blur');
        });
    }

    //
    $(document).on('click', '.text-open-app-detail', function(){
        if(device_os == 'ios'){
            var link_open = link_open_diy + 'listing_detail?listingId='+ rlistingId + '&listingTypeId=' + listingTypeId + '&propertyTypeId=' + propertyTypeId;
        } else {
            var link_open = link_open_diy + '?listingId='+ rlistingId + '&listingTypeId=' + listingTypeId + '&propertyTypeId=' + propertyTypeId;
        }
        setTimeout(function () {
            window.location.replace(link_sam_redirect);
        }, 25);
        window.location = link_open;
    });
    //
     $.fn.bootstrapValidator.validators.checkPhone = {
        validate: function (validator, $field, options) {
            var phone = $field.val();
            if (phone && phone.length == 10 && $field.val().substr(0,1) != '0') {
                return false;
            }
            return true;
        }
    };

    $("#popup-schedule").on('shown.bs.modal', function (e) {
        $('#request-date').parents().find('.errors').text('');
    });
    
    $("#btnSendInfo").click(function () {
        $('#request-date').parents().find('.errors').text('');
        var curForm = $(this).closest(".form-info");
        if (!App.UI.checkValidForm(curForm)) {
            return false;
        }
        App.UI.showLoadding();
        var date = $("#request-date").val();
        var time = $("#request-time").val();
        if(date !== '' && time !== ''){
            var dateTime = moment(date + " " + time, "DD/MM/YYYY HH:mm").unix();
            if (!$.isNumeric(dateTime) || moment().unix() > dateTime) {
                App.UI.Error("Ngày giờ đặt lịch xem đã quá hạn. Xin vui lòng chọn ngày khác ");
                App.UI.hideLoadding();
                return false;
            }
        }
        postData.requestTypeIds = [3];
        //3(Đặt lịch xem)
        postData.form_type = 7;
        postData.formIdMailChimp = 1680;
        postData.date = null;
        if(date !== '' && time !== ''){
            postData.date = moment(date + " " + time, "DD/MM/YYYY HH:mm").unix() * 1000;
        } else {
            postData.date = null;
        }
        if($('#customer-name').length > 0 && $('#customer-name').val().trim() !== ''){
            postData.customerName = $('#customer-name').val().trim();
        }
        if($('#customer-phone').length > 0 && $('#customer-phone').val().trim() !== ''){
            postData.customerPhone = $('#customer-phone').val().trim();
        }
        if($('#customer-email').length > 0 && $('#customer-email').val() !== ''){
            postData.email = $('#customer-email').val().trim();
        }
        let visitedList = TrackUserRoute.getVisitedList();
        if(visitedList){
            postData.visitList = visitedList;
        }
        
        let gaSource = App.Feature.getCookie("gaSource");
        if(gaSource){
            postData.gaSource = gaSource;
        }
        let gaMedium = App.Feature.getCookie("gaMedium");
        if(gaMedium){
            postData.gaMedium = gaMedium;
        }
        let gaCampaign = App.Feature.getCookie("gaCampaign");
        if(gaCampaign){
            postData.gaCampaign = gaCampaign;
        }
        let gaId = App.Feature.getCookie("gaId");
        if(gaId){
            postData.gaId = gaId;
        }
        let gaReferrer = App.Feature.getCookie("gaReferrer");
        if(gaReferrer){
            postData.gaReferrer = decodeURIComponent(gaReferrer);
        }
        // source : direct if not exist source + ref
        if(gaSource == '' && gaReferrer == ''){
            postData.gaSource = 'direct';
        }
        
        // AT
        let campaignName = App.Feature.getCookie("_aff_network");
        let clickId = App.Feature.getCookie("_aff_sid");
        if(campaignName && clickId){
            postData.campaignName = campaignName;
            postData.campaign = {
                "campaignId": 1106,
                "clickId": clickId
            };
        }

        var params = {
            postData: postData,
            curForm: curForm
        };

        if (isLogin) {
            $('#popup-schedule').modal('hide');
            confirmedBookingOTPResult(params);
        } else {
            $('#popup-schedule').modal('hide');
            showConfirmPhoneOTPModal(postData.customerPhone, confirmedBookingOTPResult, params);
        }
    });
    
    $("#btnRequestInfo").click(function () {
        var curForm = $(".form-my-loans");
        if (!App.UI.checkValidForm(curForm)) {
            //App.UI.Error("Quý khách cần cung cấp đầy đủ thông tin để vietnamgroove có thể tư vấn tốt nhất cho Quý khách");
            return false;
        }
        var loanPostData = $.extend(requestPostData, {
            "loan": $(".suggest-loan").cleanVal(),
            "maturityYearId": parseInt($("#loan-year").val()),
            "paymentMethodId": parseInt($("#payment-method").val()),
            "ageRangeId": parseInt($("#ages").val()),
            "currentPositionId": parseInt($("#positions").val()),
            "monthlyIncomeId": parseInt($("#income").val()),
            "loanFromBankId": parseInt($("#select-bank").val()),
            "interestedRate": parseFloat($("#loanRate").val()),
            "name": $("#loan-name").val().trim(),
            "email": $("#loan-email").val().trim(),
            "phoneNumber": $("#loan-phone").val().trim()
        });

        $('.ajax-loading').show();
        App.Feature.Post("/api/tu-van-vay", loanPostData, function (response) {
            $('.ajax-loading').hide();
            $("#vayvonModal .btn-close").click();
            if (response.result) {
                App.Feature.AddIframe("/gui-yeu-cau-thanh-cong");
                App.UI.Done(messages.listingdetail_khanangvayvon_thanhcong);
                $(".form-my-loans input[type=text]").val('');
                curForm.data('bootstrapValidator').resetForm();
            } else {
				if (response.code == 405) {
					App.UI.Error(response.message);
				} else {
					App.UI.Error("Có lỗi xảy ra trong quá trình ghi nhận. Quý khách vui lòng liên hệ với chúng tôi để được tư vấn thêm");
				}
            }
        });
    });

    var url = window.location.href;
    $("#fb-like").click(function () {
        FB.ui({
            method: 'like',
            action_type: 'og.likes',
            action_properties: JSON.stringify({
                object: url
            })
        }, function (response) {
            console.log(response);
        });
    });

    $(".navigator-share").click(function () {
		if (navigator.share === undefined) {
			console.log('Error: Unsupported feature: navigator.share()');
			return;
		}

		if (navigator.share) {
			navigator.share({
				title: 'vietnamgroove.vn',
				text: 'vietnamgroove',
				url: url
			});
		}
    });

    $('.img-detail .owl-carousel .owl-dots').remove();

    $('.img-detail .owl-carousel').on('changed.owl.carousel', function (e) {
        if (!e.namespace || e.property.name !== 'position')
            return;
        $('#info-slide').text(e.relatedTarget.relative(e.item.index) + 1 + '/' + e.item.count);
    });

    var path = document.referrer;
    var lastUrl = path.split('/');
    if (lastUrl.length > 4) {
        var parts = lastUrl[4].split('-');
        var lastSegment = parts.pop();
        var stringId = lastSegment.substr(0, 2);
        if (stringId !== 'id' && App.UI.isMobile()) {
            App.Feature.setCookie("from_detail", 1);
            App.Feature.setCookie("path_search", path);
        }
    }
    //
    $('.btn-call').click(function(){
        $('.bl-call').show();

        return false;
    });
    $('.bl-call .a-close').click(function(){
        $('.bl-call').hide();

        return false;
    });
    
    $('.bl-360-thumpnail').on('click', function (e) {
        e.stopPropagation();
        $('#modal-show-360').modal('show');
    });

    const dataPostSamePriceListing = {
        listingId : dataListingInfo.listingId,
        listingTypeList : dataListingInfo.listingTypeId,
        propertyList : dataListingInfo.propertyTypeId,
        statusListing : dataListingInfo.stampType,
        cityIds : dataListingInfo.cityId,
        districtIds : dataListingInfo.districtId
    };
    
    setTimeout(function(){
        $.ajax({
            url: '/api/listing-same-price',
            method: 'POST',
            data: JSON.stringify(dataPostSamePriceListing),
            success: function(result) {
                $('.listings-same-price').html(result);
                $(".bl-status").mouseover(function () {
                    $(this).addClass("active");
                });
                $(".bl-status").mouseout(function () {
                    $(this).removeClass("active");
                });
                return false;
            },
            error: function (error) {
                console.error(error);
            }
        });
    },500);

    if (isProject) {
        const getTotalListingRent = $('.bl-same-project .tab-menu #' + LISTING_TYPE_2_RENT +  ' .get-total-listing').text();
        if (parseInt(getTotalListingRent) > 0) {
            changeProjectListingType(2, LISTING_TYPE_2_RENT);
        } else {
            changeProjectListingType(1, LISTING_TYPE_1_BUY);
        }
    }

    // add cart and redirect
    $('#main #btn-schedule').on('click', function(){
        $('#popup-schedule').modal();
    });
    // show maps
//    $("#show-map-listing").click(function(){
//        $('#popup-map-detail').modal();
//        myMap(listingGeo[1], listingGeo[0]);
//    });
    
    /**
     * Seller report
    */
    // kiểm tra nếu user click từ mail ra, mà chưa login thì bật popup login lên
    if(popup && !isLogin){
        $('#popup-login').modal();
    }
    // show modal cập nhật giá
    $("#update-price").click(function(){
        $('#popup-update-price').modal();
    });
    // show modal cập nhật hình ảnh + thông tin
    $("#update-image-infos").click(function(){
        $('#popup-update-image').modal();
    });
    // show modal hỗ trợ dịch vụ từ vietnamgroove
    $("#support-service").click(function(){
        $('#popup-support-service').modal();
    });
    
    //
    if (isOwner && listingTypeId == 1 && popup == 3) {
        $("#support-service").trigger( "click" );
        window.history.pushState('object', document.title, pathName);
    } else if (isOwner && listingTypeId == 1 && popup == 2) {
        $("#update-price").trigger( "click" );
        window.history.pushState('object', document.title, pathName);
    } else if (isOwner && listingTypeId == 1 && popup == 1) {
        $("#update-image-infos").trigger( "click" );
        window.history.pushState('object', document.title, pathName);
    }

    // uncheck remove note
    $('.other-service').click(function() {
        if(!$(this).prop('checked')) {
            $('.input-text-support-service').val('');
        }
    });

    // request service
    $("#btnRequestService").click(function () {
        let serviceDataPost = {
            serviceIds : [],
            otherNote : '',
            listingId : dataListingInfo.listingId,
            actionPage: 2
        };

        // check any checkbox 
        let isAnyChecked = false;
        $('.support-service-opt').map(item => {
            if ($($('.support-service-opt')[item]).prop('checked')) {
                isAnyChecked = true;
                serviceDataPost.serviceIds.push(parseInt($($('.support-service-opt')[item]).val()));
                if ($($('.support-service-opt')[item]).val() == 4) {
                    serviceDataPost.otherNote = $('.input-text-support-service').val();
                }
            }
        });
        
        if (!isAnyChecked) {
            $('#error-message-popup-service').text('Cần ít nhất chọn 1 yêu cầu');
            return ;
        }
        
        App.Feature.Post("/api/request-service", serviceDataPost, function (response) {
            if (response.result) {
                setTimeout(function() {
                    $('#popup-update-success .modal-header').text('Đăng kí dịch vụ hỗ trợ từ vietnamgroove');
                    $('.message-info').html("Yêu cầu dịch vụ của Quý khách đã được gửi đến bộ phận chịu trách nhiệm xác nhận, <br/> vietnamgroove sẽ liên hệ lại với Quý khách trong thời gian sớm nhất");
                    $('#popup-update-success').modal();
                }, 300);
            } else {
				if (response.code == 405) {
					App.UI.Error(response.message);
				} else {
					App.UI.Error("Có lỗi xảy ra trong quá trình ghi nhận. Quý khách vui lòng liên hệ với chúng tôi để được tư vấn thêm");
				}
            }
            $('#popup-support-service').modal('hide');
        });
    });
    if(isOwner){
        // popup price
        let $rangeSlidePopupPrice = $('#range-slide-popup-price');
        let minPrice = null;
        let maxPrice = null;
        let shortPrice = parseFloat((draftInfos.price/1000000000).toFixed(1)); // chia 1 tỷ
        let shortAvgPrice = parseFloat((dataListingInfo.avgPrice/1000000000).toFixed(1));  // chia 1 tỷ
        let marks = [shortPrice];   

        if (shortPrice > shortAvgPrice) {
            if (shortAvgPrice < 1) {
                minPrice = 0;
            } else {
                minPrice = parseFloat((shortAvgPrice - 1).toFixed(1));
            }
            maxPrice = parseFloat((shortPrice + 1).toFixed(1));
        } else if (shortAvgPrice > shortPrice) {
            if (shortPrice < 1) {
                minPrice = 0;
            } else {
                minPrice = parseFloat((shortPrice - 1).toFixed(1));
            }
            maxPrice = parseFloat((shortAvgPrice + 1).toFixed(1));
        } else if(shortPrice == shortAvgPrice){
            minPrice = parseFloat((shortPrice - 1).toFixed(1));
            maxPrice = parseFloat((shortPrice + 1).toFixed(1));
        }

        $rangeSlidePopupPrice.ionRangeSlider({
            type: "single",
            min: minPrice,
            max: maxPrice,
            step: 0.1,
            postfix: ' tỷ',
            from: shortAvgPrice,
            onStart: function (data) {
                addMarks(data.slider);
            },
            onChange: function (data) {
                let priceChanged = Math.round(((data.from*1000000000)/(dataListingInfo.size))/1000000);
                $('.price-changed-avg').text(priceChanged);
                $('#price-after-changed').val(data.from*1000000000);
                if((data.from*1000000000) > dataListingInfo.avgPrice){
                    $('.warning-price').show();
                } else {
                    $('.warning-price').hide();
                }
            }
        });
        
        function convertToPercent(num) {
            return (num - minPrice) / (maxPrice - minPrice) * 100;
        }

        function addMarks($slider) {
            var html = '';
            var left = 0;
            var left_p = "";
            var i;
            for (i = 0; i < marks.length; i++) {
                left = convertToPercent(marks[i]);
                left_p = left + "%";
                html += '<span class="showcase_mark_price" style="left: ' + left_p + '">';
                html += marks[i] + ' tỷ';
                html += '</span>';

                html += '<span class="showcase_mark_line" style="left: ' + left_p + '">';
                html += '</span>';

                html += '<span class="showcase_mark_text" style="left: ' + left_p + '">';
                html += 'Hiện tại';
                html += '</span>';
            }
            $slider.append(html);
        }
        // cập nhật hình ảnh + infos
        $('.upload-image').change(function(e){
            if($(this).attr('type')=='file') {
                uploadImageListing(this, e);
            }
        });
    }
    
    // thay đổi giá bán
    $('#btn-change-price').click(function(){
        let dataPost = {
            listingId : dataListingInfo.listingId,
            price: $('#price-after-changed').val(),
            actionPage: 2
        };
        App.Feature.Post("/api/update-infos-owner", dataPost, function (response) {
            if (response.result) {
                setTimeout(function() {
                    $('#popup-update-success .modal-header').text('GIÁ BÁN MONG MUỐN ĐIỀU CHỈNH');
                    $('.message-info').html("Giá bán Quý khách đề xuất đã được gửi đến bộ phận chịu trách nhiệm xác nhận,<br/>vietnamgroove sẽ thông báo đến Quý khách khi giá được cập nhật");
                    $('#popup-update-success').modal();
                }, 300);
            } else {
                App.UI.Error("Có lỗi xảy ra trong quá trình ghi nhận. Quý khách vui lòng liên hệ với chúng tôi để được tư vấn thêm");
            }
            $('#popup-update-price').modal('hide');
        });
    });
    
    // check vào hình đang hiển thị để xóa/khôi phục
    $('.span-status').click(function(){
        if($(this).parent().find('.item-image-showing').hasClass('check')){
            $(this).removeClass('check');
            $(this).parent().find('.item-image-showing').removeClass('check');
        } else {
            $(this).addClass('check');
            $(this).parent().find('.item-image-showing').addClass('check');
        }
    });
    // remove hình đang hiển thị
    $('#remove-img').click(function(){
        if($('.item-image-showing.check').length == 0){
            $('#error-images-showing').text('Cần chọn ít nhất 1 hình Quý khách muốn xóa');
            setTimeout(function(){
                $('#error-images-showing').text('');
            },3000);
            return false;
        }
        $.each($('.item-image-showing.check'), function(key, val){
            if(!$(val).hasClass('remove')){
                $(val).addClass('remove');
                $(val).parent().addClass('remove');
            }
        });
    });
    // khôi phục hình đã xóa
    $('#undo-remove').click(function(){
        if($('.item-image-showing.remove').length == 0){
            $('#error-images-showing').text('Chưa có hình nào Quý khách đang muốn xóa để khôi phục');
            setTimeout(function(){
                $('#error-images-showing').text('');
            },3000);
            return false;
        } else if($('.item-image-showing.check.remove').length == 0){
            $('#error-images-showing').text('Cần chọn ít nhất 1 hình Quý khách muốn khôi phục');
            setTimeout(function(){
                $('#error-images-showing').text('');
            },3000);
            return false;
        }
        $.each($('.item-image-showing.check.remove'), function(key, val){
            $(val).removeClass('remove');
            $(val).parent().removeClass('remove');
        });
    });
    // tiếp tục
    $('#continue-update-infos').click(function(){
        $('#block-images').hide();
        $('#block-infos').show();
        $('.back-step').show();
    });
    // quay về
    $('.back-step').click(function(){
        $('#block-infos').hide();
        $('.back-step').hide();
        $('#block-images').show();
    });
    // submit gửi thông tin
    $('#btn-submit-update').click(function(){
        let dataPost = {
            listingId: dataListingInfo.listingId,
            alleyWidth: $('#alley_width').val(),
            bedrooms: $('#bedRoom').val(),
            bathrooms: $('#bathRoom').val(),
            numberFloor: $('#numberFloor').val(),
            directionId : $('#direction').val(),
            others: $('#anymore').val(),
            actionPage: 2
        };
        let photo = [];
        $.each($('.item-new-image'), function(key, val){
            photo[key] = {
                'link': ($(this).attr('src')),
                'isPrivate':false,
                'source' : 'portal',
                'isNew' : true,
                'isDeleted' : false
            };
        });
        $.each($('.item-image-showing'), function(key, val){
            photo[$('.item-new-image').length + key] = {
                'link': ($(this).attr('src')),
                'isPrivate':false,
                'source' : 'portal',
                'isNew' : false,
                'isDeleted' : $(val).hasClass('remove') ? true : false
            };
        });

        dataPost.photos = photo;
        App.Feature.Post("/api/update-infos-owner", dataPost, function (response) {
            if (response.result) {
                setTimeout(function() {
                    $('#popup-update-success .modal-header').text('ĐIỀU CHỈNH THÔNG TIN');
                    $('.message-info').html("Thông tin Quý khách cập nhật đã được gửi đến bộ phận chịu trách nhiệm xác nhận,<br/> vietnamgroove sẽ thông báo đến Quý khách khi thông tin được cập nhật");
                    $('#popup-update-success').modal();
                }, 300);
            } else {
                App.UI.Error("Có lỗi xảy ra trong quá trình ghi nhận. Quý khách vui lòng liên hệ với chúng tôi để được tư vấn thêm");
            }
            $('#popup-update-image').modal('hide');
        });
    });
    
    // end seller report
    
    function myMap(long, lat) {
        var mapCanvas = document.getElementById('map');
        var myCenter = new google.maps.LatLng(lat, long);

        var mapOptions = {
            center: myCenter,
            zoom: 16
        };
        var map = new google.maps.Map(mapCanvas, mapOptions);
        var wellCircle = new google.maps.Circle({
            strokeColor: '#008BB2',
            fillColor: '#008BB2',
            map: map,
            center: new google.maps.LatLng(listingGeo[0], listingGeo[1]),
            radius: 200
        });
    };

    if (!isOwner) {
        // get suggest loan
        setTimeout(function(){
            suggestLoan(dataLoan, dataListingInfo);
        },2000);
    }

    // CTA
    $('#btn-more-advisor').click(function(){
        $('#popup-schedule').modal('hide');
        $('#popup-more-advisor').modal();
    });
    $('#btn-callback').click(function(){
        $('#popup-schedule').modal('hide');
        $('#popup-call-back').modal();
    });
    var checkValidFormCTA = function (form) {
        form.removeData('bootstrapValidator');
        form.bootstrapValidator({
            message: "Giá trị chưa đúng", excluded: [":hidden"], feedbackIcons: {
                valid: "glyphicon glyphicon-ok",
                invalid: "glyphicon glyphicon-remove",
                validating: "glyphicon glyphicon-refresh"
            },
            fields: {
                advisor_name: {
                    validators: {
                        notEmpty: {
                            message: 'Vui lòng nhập Họ và tên'
                        }
                    }
                },
                advisor_phone: {
                    validators: {
                        notEmpty: {
                            message: 'Vui lòng nhập số điện thoại'
                        },
                        stringLength: {
                            message: 'Vui lòng nhập số điện thoại hợp lệ',
                            min: 10,
                            max: 10
                        },
                        checkPhone : {
                            message: "Vui lòng nhập số điện thoại hợp lệ"
                        }
                    }
                },
                advisor_email: {
                    validators: {
                        emailAddress: {
                            message: 'Vui lòng nhập địa chỉ email hợp lệ'
                        }
                    }
                }
            }
        });
        var bootstrapValidator = form.data('bootstrapValidator');
        bootstrapValidator.validate();
        return bootstrapValidator.isValid();
    };
    // tư vấn thêm
    $('#submit-advisor').click(function(){
        var curForm = $(this).closest(".form-info-advisor");
        if (!checkValidFormCTA(curForm)) {
            return false;
        }
        let dataPostCTA = {};
        dataPostCTA.name = $('#advisor-name').val();
        dataPostCTA.phone = $('#advisor-phone').val();
        dataPostCTA.email = $('#advisor-email').val();
        dataPostCTA.url = window.location.href;
        App.Feature.Post('/api/phone-subscribe', dataPostCTA, function(response){
            $('#popup-more-advisor').modal('hide');
            if(response.result){
                $('#popup-thankyou').modal();
            } else{
                if (response.code == 405) {
                    App.UI.Error(response.message);
                } else {
                    App.UI.Error('Đã có lỗi xảy ra!');
                }
            }
        });
    });
    // gọi lại cho tôi
    $('#submit-callback').click(function(){
        var curForm = $(this).closest(".form-info-callback");
        if (!checkValidFormCTA(curForm)) {
            return false;
        }
        let dataPostCTA = {};
        dataPostCTA.name = $('#callback-name').val();
        dataPostCTA.phone = $('#callback-phone').val();
        dataPostCTA.url = window.location.href;
        App.Feature.Post('/api/phone-subscribe', dataPostCTA, function(response){
            $('#popup-call-back').modal('hide');
            if(response.result){
                $('#popup-thankyou').modal();
            } else{
                if (response.code == 405) {
                    App.UI.Error(response.message);
                } else {
                    App.UI.Error('Đã có lỗi xảy ra!');
                }
            }
        });
    });

    // Check element is in viewport or not.
    $.fn.isInViewport = function() {
        var elementTop = $(this).offset().top;
        var elementBottom = elementTop + $(this).outerHeight();

        var viewportTop = $(window).scrollTop() + 121;
        var viewportBottom = viewportTop + $(window).height();

        return elementBottom > viewportTop && elementTop < viewportBottom;
    };

    var onActives = $("*[on-active]").toArray();
    function toggleActive() {
        let flag = false;
        onActives.forEach((e) => {
            if (flag === false && $(e).isInViewport()) {
                insideViewport(e);
                flag = true;
            } else {
                outsideViewport(e);
            }
        });
    }
    $(window).on('resize scroll', function() {
        toggleActive();
    });
    setTimeout(() => {
        toggleActive();
    }, 500);


    // end cta
    setTimeout(function(){
        hj('trigger', 'vietnamgroove_detail');
    },7000);
    
    $('#next-listing').on('click', function(){
        const forSamePriceContainer = '.listings-same-price';

        // next link
        const firstItem = $(forSamePriceContainer + ' .bl-img .img').first();
        const pathNameNextLink = $(firstItem[0]).attr('href');
        
        if (pathNameNextLink) {
            window.location.href = window.location.origin + pathNameNextLink;
        } else {
            $(this).attr('href', 'javascript:void(0)');
        }
        
        return;
    });
    $(".bl-status-detail").mouseover(function () {
		$(this).addClass("active");
	});
	$(".bl-status-detail").mouseout(function () {
		$(this).removeClass("active");
	});
    // fb tracking event
    var availability = '';
    if(dataListingInfo.stampType == 1){
        availability = 'recently_sold';
    } else if((dataListingInfo.stampType == 6 || dataListingInfo.stampType == 5) && dataListingInfo.listingTypeId == 1){
        availability = 'for_sale';
    } else if((dataListingInfo.stampType == 6 || dataListingInfo.stampType == 5) && dataListingInfo.listingTypeId == 2){
        availability = 'for_rent';
    } else if(dataListingInfo.stampType == 7){
        availability = 'available_soon';
    }
    setTimeout(function(){
        fbq('track', 'ViewContent', {
            content_type: ["home_listing", "product"],
            content_ids: [rlistingId],
            value : parseInt(dataListingInfo.price),
            neighborhood : dataListingInfo.districtName,
            availability : availability,
            preferred_baths_range : [parseInt(dataListingInfo.bathRooms), parseInt(dataListingInfo.bathRooms)],
            preferred_beds_range : [parseInt(dataListingInfo.bedRooms), parseInt(dataListingInfo.bedRooms)],
            property_type : dataListingInfo.propertyTypeName
        });
    }, 3000);
};

function insideViewport(e) {
    $("*[active-key=\"" + $(e).attr("on-active") + "\"]").addClass("active");
}

function outsideViewport(e) {
    $("*[active-key=\"" + $(e).attr("on-active") + "\"]").removeClass("active");
}

// slide
/* $('.bl-zoom').click(function () {
    $.fancybox.open(propertyImages, {}, $('.project-detail-feature .owl-dot').index($('.project-detail-feature .owl-dot.active')));
});

$('.project-detail-feature .owl-carousel .item').click(function () {
    if(!$(this).hasClass('bl-360-thumpnail')){
        $.fancybox.open(propertyImages, {}, $('.project-detail-feature .owl-dot').index($('.project-detail-feature .owl-dot.active')));
    }
}); */

/**
 * event click show map
 * */
$(document).off('click', '.bl-img-slider #show-map-listing').on('click','.bl-img-slider #show-map-listing' ,function (e) {
    e.preventDefault();
    $('.bl-img-slider').css({"display": "none"});
    $('.bl-map-listing').css({"display": "block"});
    return false;
});
$(document).off('click', '.bl-map-listing #show-slider-listing').on('click','.bl-map-listing #show-slider-listing' ,function (e) {
    e.preventDefault();
    $('.bl-img-slider').css({"display": "block"});
    $('.bl-map-listing').css({"display": "none"});
    return false;
});

$(document).ready(function(){
    NumberInputUtil.numberToLabel(".money-format");
});
var onChangeInput = function(event) {
    let name = event.target.name;
    NumberInputUtil.numberToLabel("#" + name);
};

function confirmedBookingOTPResult(params) {
	postData = params.postData;
	postData.verifyCode = params.verifyCode;
	curForm = params.curForm;
    
    // fb tracking event
    var availability = '';
    if(dataListingInfo.stampType == 1){
        availability = 'recently_sold';
    } else if((dataListingInfo.stampType == 6 || dataListingInfo.stampType == 5) && dataListingInfo.listingTypeId == 1){
        availability = 'for_sale';
    } else if((dataListingInfo.stampType == 6 || dataListingInfo.stampType == 5) && dataListingInfo.listingTypeId == 2){
        availability = 'for_rent';
    } else if(dataListingInfo.stampType == 7){
        availability = 'available_soon';
    }
    fbq('track', 'Purchase', {
        content_type: ["home_listing", "product"],
        content_ids: [rlistingId],
        value : parseInt(dataListingInfo.price),
        neighborhood : dataListingInfo.districtName,
        availability : availability,
        preferred_baths_range : [parseInt(dataListingInfo.bathRooms), parseInt(dataListingInfo.bathRooms)],
        preferred_beds_range : [parseInt(dataListingInfo.bedRooms), parseInt(dataListingInfo.bedRooms)],
        property_type : dataListingInfo.propertyTypeName
    });
	App.Feature.Post("/api/dat-lich-xem", postData, function (response) {
		App.UI.hideLoadding();
        if ($("#register-collection").length > 0) {
            $("#register-collection").modal("hide");
        }
        
		if(response.code == 410 ) {
			// là moi gioi can login
			App.UI.ShowFormMessage('#popup-login', 'Số điện thoại đã tồn tại trong hệ thống, Quý khách vui lòng đăng nhập', App.UI.notiTypeError);
			$("#popup-login").modal("show");
		} else if(response.code == 200) {
			if (response.result) {
				$('#modal-confirm-otp .close').click();
				$(".bl-info-customer input[type=text]").val('');

				curForm.data('bootstrapValidator').resetForm();

				window.location.href = '/thank-you?from=dlx';
			} else {
				App.UI.Error("Có lỗi xảy ra trong quá trình ghi nhận. Quý khách vui lòng liên hệ với chúng tôi để được tư vấn thêm");
			}
		} else {
			if (response.code == 9999) {
				$('#modal-confirm-otp .close').click();
			}
			
			$('.otp-item').val('');
			App.UI.Error(response.message);
		}
	}, true);
}
function suggestLoan(loanObj, listingInfo) {
    $.ajax({
        url: '/api/get-suggest-loan',
        method: 'POST',
        data: JSON.stringify(loanObj),
        success: function(result) {
            $('#tab-loan .tab-content').html(result);

            initLoanForm();
            
            /*** CHART ***/
            // check listing type is Buy, and NOT isower
            if ($('#chart').length > 0 && listingTypeId == 1 && !listingInfo.isOwner) {
                const payAsBegin = parseInt($('.bl-chart .total-chart .payAsBegin .display-none').text())
                const originalPay = parseInt($('.bl-chart .total-chart .originalPay .display-none').text())
                const interestPay = parseInt($('.bl-chart .total-chart .interestPay .display-none').text())
                const payData = [
                    ['name', 'value'],
                    ['Cần trả trước', payAsBegin],
                    ['Gốc cần trả', originalPay],
                    ['Lãi cần trả', interestPay]
                ]
                google.charts.load("current", {packages: ["corechart"]});
                google.charts.setOnLoadCallback(drawChart);
                function drawChart() {
                    var data = google.visualization.arrayToDataTable(payData);
                    options = {
                        slices: [{color: '#fb7533'}, {color: '#173e69'}, {color: '#00ADBB'}],
                        legend: 'none',
                        pieHole: 0.8,
                        width: 220,
                        height: 190,
                        pieSliceText: "none",
                        animation: {
                            duration: 1000,
                            easing: 'out'
                        },
                        backgroundColor: 'transparent',
                    };

                    chart = new google.visualization.PieChart(document.getElementById('chart'));
                    chart.draw(data, options);
                }
            }
        },
        error: function (error) {
            console.error(error);
        }
    });
}

function initLoanForm() {
    $("#khoan-vay .btnModal").click(function (e) {
        e.preventDefault();
        var id = $(this).data('modal');
        var pr = $(this).parents('.myModal');
        $('body').toggleClass('showModal');
        if(pr.length>0) {
            pr.removeClass('active');
        }else {
            $('div#'+id).toggleClass('active');
        }
    });
    
    // close popup remove overflow css
    $('.myModal .btn-close').click(function(){
        $('body').removeClass('showModal');
    });
    
    $(".money-format").on("input", function () {
        var value = parseInt(App.Feature.ExtractNumber($(this).val()));
        if (value > maxLoan) {
            //value = $('.money-format').masked(maxLoan);
            $(this).val(maxLoan);
        }
    });

    $('.money-format').mask('#.##0', {reverse: true});


    $(document).on("change", "#loan-year", function () {
        calculatorLoan();
    });

    $(".money-format").change(function () {
        var value = parseInt($(this).cleanVal() || 0);
        if ((!!value && value > maxLoan) || !value) {
            //$(this).val($(this).masked(maxLoan));
            $(this).val(maxLoan);
        }
        calculatorLoan();
    });
    $("#select-bank").change(function () {
        var rate = parseFloat($(this).find("option:selected").attr("rate"));
        $("#loanRate").val(rate + "%");
        var yearData = JSON.parse($(this).find("option:selected").attr("years"));
        renderLoanYear(yearData);
        calculatorLoan();
        return false;
    });

    App.UI.checkAlpha(["#request-name", "#loan-name"]);
    App.UI.inputAllowNumber(["#loan-phone", "#request-phone"], false);
    App.UI.removeCheckSuccess("#my-loans, .form-info", ['email']);

    $(".form-my-loans, .form-info").bootstrapValidator({
        message: "Giá trị chưa đúng", excluded: [":hidden"], feedbackIcons: {
            valid: "glyphicon glyphicon-ok", invalid: "glyphicon glyphicon-remove", validating: "glyphicon glyphicon-refresh"
        }
        , fields: {
            name: {
                validators: {
                    notEmpty: {
                        message: messages.listingdetail_datlichxem_name_empty
                    }
                }
            },
            phone: {
                validators: {
                    notEmpty: {
                        message: messages.listingdetail_datlichxem_phone_empty
                    }
                    , stringLength: {
                        message: messages.listingdetail_datlichxem_phone_wrongformat, min: 10, max: 10
                    }
                }
            },
            email: {
                validators: {
                    emailAddress: {
                        message: messages.listingdetail_datlichxem_email_wrongformat
                    }
                }
            }
        }
    });
}

/* Upload image */
var uploadImageListing = function (input, e, callback="") {
    let lengthNewImages = $('.item-new-image').length;
    if(lengthNewImages >= 10){
        // chỉ cho phép tối đa 10 ảnh mới
        $('#add-more-image').hide();
        return false;
    } else {
        $('#add-more-image').show();
    }
    files = e.target.files;
    $.each(files, function(k,v){
        if(k+lengthNewImages >= 10){
            $('#add-more-image').hide();
            return false;
        }
        var data = new FormData();
        var obj;
        data.append('file', v);
        if(typeof v !== "undefined") {
            $.ajax({
                url: '/api/upload?type=listing',
                type: 'POST',
                data: data,
                cache: false,
                dataType: 'json',
                async: false,
                processData: false, // Don't process the files
                contentType: false, // Set content type to false as jQuery will tell the server its a query string request
                // Image loading
                beforeSend: function () {
//                    var img_load = new Image();
//                    img_load.src = '/assets/images/kloader.gif';
//                    $($(input).data('target')).parent().append($(img_load).addClass("image-loadding"));
//                    $($(input).data('target')).parent().css({'position': 'relativie'});
                },
                success: function (result, textStatus, jqXHR) {
                    if (typeof result === 'object') {
                        obj = result;
                    } else {
                        obj = JSON.parse(result);
                    }

                    if (obj.result) {
                        src_img = obj.data.link;
                        var html = '';
                        html+= '<div class="bl-img bl-item-new-image">';
                            html+= '<img class="img-listing item-new-image" src="'+src_img+'" alt="vietnamgroove"/>';
                            html+= '<span class="span-status remove remove-item-new" onclick="removeInput(this);"></span>';
                        html+= '</div>';
                        $('#add-more-image').before(html);
    
                        var callback = $($(input).data('target')).data('callback');
                        if ($.isFunction(callback)) {
                            callback($($(input).data('target')));
                        }
                    } else {
                        alert(obj.message);
                    }
                },
                error: function (jqXHR, textStatus, errorThrown) {
                    alert(textStatus);
                }
            });
        }
    });
};

var removeInput = function(element){
    $(element).parent().remove();
    let lengthNewImages = $('.item-new-image').length;
    if(lengthNewImages < 10){
        $('#add-more-image').show();
    }
};


function renderCarouselImages(start) {
    let html = '<div class="bl-img">';
    
    html += '<div class="row row-listing owl-carousel s-loop owl-per s-dots s-auto s-nav owl-loaded owl-drag" data-start="'+start+'">';
    $.each(dataListingInfo.photos, function(k, image ) {
        html += '<img itemprop="image" src="' + image.link + '" alt="' + image.caption + '" onerror="this.src=\'/assets/images/Property_Default.jpg\'" />';
    });
    html += '</div>';

    html += '</div>';

    return html;
}
function renderImages360() {
    const html = '<iframe class="iframe-show-360" allowfullscreen frameborder="0" src="' + img360 + '"></iframe>';

    return html;
}
/* function render3DTour() {
    const html = '<iframe class="iframe-show-3d" allowfullscreen frameborder="0" src="' + dataListingInfo.vrLink + '"></iframe>'

    return html
} */
function renderTabMap() {
    myMapCustom(listingGeo[1], listingGeo[0]);
}

function changeModalContent(container, type, start) {
    const clsActivedTab = '.' + type;
    $(container + ' .modal-header ' + clsActivedTab).addClass('active').siblings().removeClass('active');

    let bodyContent = '';
    switch (type) {
        case "tab-images":
            bodyContent = renderCarouselImages(start);
            break
        case "tab-images360":
            bodyContent = renderImages360();
            break
        /* case "tab-3Dtour":
            bodyContent = render3DTour()
            break */
        case "tab-map":
            bodyContent = renderTabMap();
            break

        default:
            break
    }

    $(container + ' .modal-body ' + clsActivedTab).html(bodyContent);
    $(container + ' .modal-body ' + clsActivedTab).addClass('active').siblings().removeClass('active');
    if (type === "tab-images") {
        ResOwlSlider();

        const idTimeout = setTimeout(() => {
            window.dispatchEvent(new Event('resize'));

            clearTimeout(idTimeout);
        }, 200);
    }

    return false;
}
// open Modal
function openModal(id, activedTab, start) {
    if(id == '#popup-shared-detail'){
        // fb tracking event
        var availability = '';
        if(dataListingInfo.stampType == 1){
            availability = 'recently_sold';
        } else if((dataListingInfo.stampType == 6 || dataListingInfo.stampType == 5) && dataListingInfo.listingTypeId == 1){
            availability = 'for_sale';
        } else if((dataListingInfo.stampType == 6 || dataListingInfo.stampType == 5) && dataListingInfo.listingTypeId == 2){
            availability = 'for_rent';
        } else if(dataListingInfo.stampType == 7){
            availability = 'available_soon';
        }
        fbq('track', 'InitiateCheckout', {
            content_type: ["home_listing", "product"],
            content_ids: [rlistingId],
            value : parseInt(dataListingInfo.price),
            neighborhood : dataListingInfo.districtName,
            availability : availability,
            preferred_baths_range : [parseInt(dataListingInfo.bathRooms), parseInt(dataListingInfo.bathRooms)],
            preferred_beds_range : [parseInt(dataListingInfo.bedRooms), parseInt(dataListingInfo.bedRooms)],
            property_type : dataListingInfo.propertyTypeName
        });
    }
    // switch active element
    if (activedTab) {
        changeModalContent('.popup-images-detail', activedTab, start);
    }

    $(id).modal();
}

function myMapCustom(long, lat) {
    var mapCanvas = document.getElementById('map-custom');
    var myCenter = new google.maps.LatLng(lat, long);

    var mapOptions = {
        center: myCenter,
        zoom: 16
    };
    var map = new google.maps.Map(mapCanvas, mapOptions);
    // do something only the first time the map is loaded
    new google.maps.Circle({
        strokeColor: '#008BB2',
        fillColor: '#008BB2',
        map: map,
        center: myCenter,
        radius: 300
    });
};

let listingInProjectbuy = null;
let listingInProjectrent = null;
const dataPostSameProject = {
    districtName: dataListingInfo.districtName,
    listingTypeId: dataListingInfo.listingTypeId,
    numberItem: 8,
    page: 1,
    projectId: dataListingInfo.projectId,
    projectName: dataListingInfo.projectName,
    listingId : dataListingInfo.listingId
};
function changeProjectListingType(listingType, listingTypeSlug) {
    dataPostSameProject.listingTypeId = listingType;
    dataPostSameProject.listingTypeSlug = listingTypeSlug;
    // set cookie to identify activated tab in Apartments in Project page
    App.Feature.setCookie('listingTypeId', listingType);

    const tabMenu = '.bl-same-project .tab-menu #' + listingTypeSlug;
    const tabContent = '.bl-same-project .tab-content #' + listingTypeSlug;
    $(tabMenu).addClass('active').siblings().removeClass('active');
    $(tabContent).addClass('active').siblings().removeClass('active');

    // check if have Listing same Project list, not call api
    if (listingInProjectbuy && listingInProjectrent) {
        if (listingTypeSlug === LISTING_TYPE_1_BUY) {
            $(tabContent + " .tab-inner").html(listingInProjectbuy);
        }
        if (listingTypeSlug === LISTING_TYPE_2_RENT) {
            $(tabContent + " .tab-inner").html(listingInProjectrent);
        }
        
        $(".bl-status").mouseover(function () {
            $(this).addClass("active");
        });
        $(".bl-status").mouseout(function () {
            $(this).removeClass("active");
        });
        return false;
    }

    $.ajax({
        url: '/api/listing-in-project',
        method: 'POST',
        data: JSON.stringify(dataPostSameProject),
        success: function(result) {
            if (listingTypeSlug === LISTING_TYPE_1_BUY) {
                listingInProjectbuy = result
            }
            if (listingTypeSlug === LISTING_TYPE_2_RENT) {
                listingInProjectrent = result
            }

            $(tabContent + " .tab-inner").html(result);

            return false;
        },
        error: function (error) {
            console.error(error);
        }
    });
}
