/* 
    code js xử lý riêng cho page home mobile
    Created on : Dec 26, 2019, 1:09:35 PM
    Author     : Minh Nguyen
 */

var startApp = function () {
    // if not check all, not check all child items
    if (typeof options != "undefined" && options.directionList === '1,2,3,4,5,6,7,8') {
        $('#direction-all').prop('checked', false);
        $('.direction-advance').prop('checked', false);
    }
    
    // tiến độ on top
    $("#select-all-progress").click(function () {
        $('.select-progress').not(this).prop('checked', this.checked);
    });
    $('.select-progress').click(function () {
        const mainItem = $('.col-progress-project .ul-check-radio');
        const lengthOfLi = mainItem.find('li.data-item').length;
        const lengthOfLiSelected = mainItem.find('li.data-item input:checked').length;
        toggleSelectAll(mainItem, '.all-data-item input', lengthOfLi, lengthOfLiSelected);

        return;
    });

    getUserLocation(function(position){
        let dataPost = {
            lat: position.lat,
            long: position.lng,
            listingTypeList: '1,2',
            propertyList: '11,13,8,14'
        };
        App.UI.showLoadding();
        $.ajax({
            type: "POST",
            url: '/api/render-listing-hot-home-mobile',
            data: JSON.stringify(dataPost)
        }).success(function (response) {
            $('#content-block-hot').html(response);
            App.UI.hideLoadding();
        }).fail(function (jqXHR, ajaxOptions, thrownError) {
            App.UI.hideLoadding();
        });
    }, function(err){
    });
    
    // block hot
    $('#btn-view-all-hot').click(function(){
        let url = $('.tab-block-hot.active').data('href');
        location.href = url;
    });
    
    $('.tab-block-hot').click(function(){
        $('.tab-block-hot').removeClass('active');
        $(this).addClass('active');
        if($(this).data('type') == 1){
            // nhà bán
            getUserLocation(function(position){
                let dataPost = {
                    lat: position.lat,
                    long: position.lng,
                    listingTypeList: '1',
                    propertyList: '11,13,8,14'
                };
                App.UI.showLoadding();
                $.ajax({
                    type: "POST",
                    url: '/api/render-listing-hot-home-mobile',
                    data: JSON.stringify(dataPost)
                }).success(function (response) {
                    $('#content-block-hot').html(response);
                    App.UI.hideLoadding();
                    reClickTooltip();
                }).fail(function (jqXHR, ajaxOptions, thrownError) {
                    App.UI.hideLoadding();
                });
            }, function(err){
                let dataPost = {
                    lat: null,
                    long: null,
                    listingTypeList: '1',
                    propertyList: '11,13,8,14'
                };
                App.UI.showLoadding();
                $.ajax({
                    type: "POST",
                    url: '/api/render-listing-hot-home-mobile',
                    data: JSON.stringify(dataPost)
                }).success(function (response) {
                    $('#content-block-hot').html(response);
                    App.UI.hideLoadding();
                    reClickTooltip();
                }).fail(function (jqXHR, ajaxOptions, thrownError) {
                    App.UI.hideLoadding();
                });
            });
        } else if($(this).data('type') == 2){
            // cho thuê
            getUserLocation(function(position){
                let dataPost = {
                    lat: position.lat,
                    long: position.lng,
                    listingTypeList: '2',
                    propertyList: '1,2'
                };
                App.UI.showLoadding();
                $.ajax({
                    type: "POST",
                    url: '/api/render-listing-hot-home-mobile',
                    data: JSON.stringify(dataPost)
                }).success(function (response) {
                    $('#content-block-hot').html(response);
                    App.UI.hideLoadding();
                    reClickTooltip();
                }).fail(function (jqXHR, ajaxOptions, thrownError) {
                    App.UI.hideLoadding();
                });
            }, function(err){
                let dataPost = {
                    lat: null,
                    long: null,
                    listingTypeList: '2',
                    propertyList: '1,2'
                };
                App.UI.showLoadding();
                $.ajax({
                    type: "POST",
                    url: '/api/render-listing-hot-home-mobile',
                    data: JSON.stringify(dataPost)
                }).success(function (response) {
                    $('#content-block-hot').html(response);
                    App.UI.hideLoadding();
                    reClickTooltip();
                }).fail(function (jqXHR, ajaxOptions, thrownError) {
                    App.UI.hideLoadding();
                });
            });
        }
    });
    //
    $('.dataType').click(function(){
        $('.dataType').removeClass('active');
        $(this).addClass('active');
        if($(this).data('type') == 1){
            // mua bán
            $('.search-buy').trigger('click');
        } else if($(this).data('type') == 2){
            // cho thuê
            $('.search-rent').trigger('click');
        }else if($(this).data('type') == 99){
            // dự án
            $('.search-project').trigger('click');
        }
    });
    
    // dream house
    $(document).on("click", '#search-buy-request', function(){
        $('#info-request').html('');
        $('#info-request').html($('#info-request-buy').html());
    });
    
    $(document).on("click", '#search-rent-request', function(){
        $('#info-request').html('');
        $('#info-request').html($('#info-request-rent').html());
    });
    //
    var checkValidFormNhuCau = function(form) {
        form.removeData('bootstrapValidator');
        form.bootstrapValidator( {
            message:"Giá trị chưa đúng", excluded:[":hidden"], feedbackIcons: {
                valid: "glyphicon glyphicon-ok", invalid: "glyphicon glyphicon-remove", validating: "glyphicon glyphicon-refresh"
            },
            fields: {
                name: {
                    validators: {
                        notEmpty: {
                            message: messages.home_nhucau_ten_empty
                        }
                    }
                },
                district: {
                    validators: {
                        notEmpty: {
                            message: messages.home_nhucau_quan_empty
                        }
                    }
                },
                phone: {
                    message: '',
                    validators: {
                        notEmpty: {
                            message: messages.home_nhucau_phone_empty
                        },
                        stringLength: {
                            message: messages.home_nhucau_phone_wrongformat, min: 10, max: 10
                        }
                    }
                },
                price: {
                    message: '',
                    validators: {
                        notEmpty: {
                            message: messages.home_nhucau_gia_empty
                        }
                    }
                },
                _request: {
                    message: '',
                    validators: {
                        notEmpty: {
                            message: messages.home_nhucau_nhucau_empty
                        }
                    }
                },
                email: {
                    validators: {
                        emailAddress: {
                            message: messages.home_nhucau_email_wrongformat
                        }
                    }
                }
            }
        });
        var bootstrapValidator = form.data('bootstrapValidator');
        bootstrapValidator.validate();
        return bootstrapValidator.isValid();
    };
    
    $(document).on("click", '#send-infos-popup', function (){
        App.UI.showLoadding();
        $(this).prop('disabled', true);
        var curForm = $(this).closest("#saveCusInfoPopup");
        if(!checkValidFormNhuCau(curForm)) {
            App.UI.hideLoadding();
            $('#send-infos-popup').prop('disabled', false);
            return false;
        }
        var districtIds = [];
        districtIds.push($('#info-district').val());
        
        var dataSend = {
            customerName : $('#info-name').val(),
            customerPhone : $('#info-phone').val(),
            email : $('#info-email').val(),
            listingTypeId : parseInt($('.type_listing:checked').val()),
            //propertyTypeId : parseInt($('#info-request').val()),
            propertyTypeId : parseInt($('input[name="propTypeVal"]:checked').val()),
            districtIds: districtIds,
            sourceId : 2,
            //requestText: $('#info-request option:selected').text()
            requestText: $('.ftc-info-request-val').val().trim()
        };
        
        let visitedList = TrackUserRoute.getVisitedList();
        if(visitedList){
            dataSend.visitList = visitedList;
        }
		console.log(dataSend);
		
		if (isLogin) {
			confirmedOTPResult(dataSend);
		} else {
			showConfirmPhoneOTPModal(dataSend.customerPhone, confirmedOTPResult, dataSend);
		}
    });
    $(document).ready(function(){
        $('.btn-search').click(function(){
            $('.btn-search input').blur();
		});
		
		App.UI.inputAllowNumber(['#info-phone'], false);
    });  
    $(function() { $.support.transition = false; });
    reClickTooltip();
    $.support.transition = false;
};

function reClickTooltip(){
    $(".bl-status").mouseover(function () {
		$(this).addClass("active");
	});
	$(".bl-status").mouseout(function () {
		$(this).removeClass("active");
	});
}

function confirmedOTPResult(result) {
	dataSend = result;
	App.Feature.Post('/api/request-find-home', dataSend, function(response){
		if(response.code == 200) {
			$('#modal-confirm-otp .close').click();
			$("#saveCusInfoPopup").find("input").val(null);
			$("#saveCusInfoPopup").find("#info-district").val(null);
			App.UI.hideLoadding();
			$('body').toggleClass('showModal');
			$('#tuvanModal').removeClass('active');
			App.UI.Done(messages.home_nhucau_success);
			$('#send-infos-popup').prop('disabled', false);
			App.Feature.setCookie("cinfo", '{"name":"' + dataSend.customerName + '","phone":"' + dataSend.customerPhone + '","email":"' + dataSend.email + '"}');
		} else {
			App.UI.hideLoadding();
			if(response.code == 410 ) {
				// là moi gioi can login
				App.UI.ShowFormMessage('#popup-login', 'Số điện thoại đã tồn tại trong hệ thống, bạn vui lòng đăng nhập', App.UI.notiTypeError);
				$("#popup-login").modal("show");
			} else {
				if (response.code == 9999) {
					$('#modal-confirm-otp .close').click();
				}

				$('.otp-item').val('');
				App.UI.Error(response.message);
				$('#send-infos-popup').prop('disabled', false);
			}
		}
	});
}