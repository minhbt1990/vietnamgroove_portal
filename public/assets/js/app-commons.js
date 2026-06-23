/**
*	Những start up function làm chung cho cả desktop và mobile.
*/

var confirmPhoneNumber = '';
var callbackConfirmOTP;
var callbackConfirmOTPParams;
var countdownInterval;

$(document).ready(function(){
	TrackUserRoute.init();
	reloadAssets(version);
    App.UI.inputAllowNumber([".otp-item"], false);
	initConfirmPhoneOTP();
	initSortingFunction();

	$('#dropdown-property-request').click(()=>{$('.dropdown-menu-property').show();});
    $('#ftc-buy-request,#search-buy-request').click(()=>{
        setTimeout(function() {
            $('#dropdown-property-purchase').click(()=>{$('.dropdown-menu-property').show();});
            $('.property-type-radio').unbind().click(function() {
                $('.property-type-radio').children('input').prop("checked", false);
                $(this).children('input').prop("checked", true);
                $('#dropdown-property-purchase').html($(this).text());
				$('.ftc-info-request-val').val($(this).text());
				$("#ftc-info-request").next().hide();
            });
			$('._propTypeVal11buy').click();
			$($('._propTypeVal11buy')[0]).prop("checked", true);
        },100);
    });

    $('#ftc-rent-request,#search-rent-request').click(()=>{
        setTimeout(function() {
            $('#dropdown-property-rent').click(()=>{$('.dropdown-menu-property').show();});
            $('.property-type-radio').unbind().click(function() {
                $('.property-type-radio').children('input').prop("checked", false);
                $(this).children('input').prop("checked", true);
                $('#dropdown-property-rent').html($(this).text());
				$('.ftc-info-request-val').val($(this).text());
				$("#ftc-info-request").next().hide();
            });
			$('.propTypeVal1rent').click();
			$($('.propTypeVal1rent')[0]).prop("checked", true);
        },100);
    });

    $('body').click((evt) => {
        if(evt.target.id == "dropdown-property-request" || evt.target.className.indexOf("propTypeHead") == 0 || evt.target.id == "dropdown-property-purchase" || evt.target.id == "dropdown-property-rent") {
            return;
        }
        $('.dropdown-menu-property').hide();              
    });

    $('.property-type-radio').click(function() {
        $('.property-type-radio').children('input').prop("checked", false);
        $(this).children('input').prop("checked", true);
        $('#dropdown-property-request').html($(this).text());
		$('.ftc-info-request-val').val($(this).text());
		$("#ftc-info-request").next().hide();
    });

	$(function() { $.support.transition = false; })
	
	$('.propTypeVal11buy').click();
	$('.propTypeVal11buy').prop("checked", true);

	setTimeout(function(){$("a[href$='collapse3'],a[href$='collapse_3'],a[href$='collapse18']").click()}, 1000);

});

function initConfirmPhoneOTP() {
	$('.otp-item').focus(function(e) {
		$(this).get(0).select();
	});
	$('.otp-item').bind('change paste keyup', function(e) {
		var current = $(this).val().trim();
		if (current.length == 6 && Number(current)) {
			for (var i = 1; i < 7; i++) {
				$('input[name="otp_' + i + '"]').val(current.charAt(i - 1));
			}
			$('input[name="otp_1"]').focus();
		}
	});
    
	$('.otp-item').keyup(function(e) {
		if ($(this).val().trim().length == 1) {
			$(this).next('.otp-item').focus();
		}
	});
       
	$('#confirm-otp').click(function(){
		App.UI.showLoadding();
		if ($(this).hasClass('register')) {
			App.UI.hideLoadding();
			return;
		}

		var code = [];
		code.push($('input[name="otp_1"]').val().trim());
		code.push($('input[name="otp_2"]').val().trim());
		code.push($('input[name="otp_3"]').val().trim());
		code.push($('input[name="otp_4"]').val().trim());
		code.push($('input[name="otp_5"]').val().trim());
		code.push($('input[name="otp_6"]').val().trim());
		code = code.join('');

		App.UI.hideLoadding();
		if (code.length != 6) {
			App.UI.Error('Mã không đúng');
			return false;
		}
		if (confirmPhoneNumber.length == 0 || !Number(confirmPhoneNumber)) {
			App.UI.Error('Thông tin số điện thoại nhận mã không đúng');
		} else {
			callbackConfirmOTPParams.verifyCode = code;
			callbackConfirmOTP(callbackConfirmOTPParams);
		}
	});

	$('#resend-otp').click(function(e) {	
		var defaultSend = {
			phone: confirmPhoneNumber
		};
		App.Feature.Post('/api/resend-otp-v4', defaultSend, function(response) {
			App.UI.hideLoadding();
            if (response.result) {
                $('#modal-confirm-otp').modal({backdrop: 'static', keyboard: false});
                resetCountdown();
            } else {
                if (response.code != 9999) {
                    $('#modal-confirm-otp').modal({backdrop: 'static', keyboard: false});
                } else {
					clearInterval(countdownInterval);
					$('#timeout').hide();
					$('#resend-otp').removeAttr('disabled');
				}
                App.UI.Error(response.message);
            }
        },true);
		console.log(defaultSend);
		resetCountdown();
	});

	$('#modal-confirm-otp .close').click(function() {
		clearInterval(countdownInterval);
		$('#timeout').hide();
	});
}

var TrackUserRoute = (function(){
	var init = function(){
		let visitedList = getVisitedList();
		let visitedItem = {
			url: window.location.href,
			visitedDate: Date.now()
		};
		visitedList.push(visitedItem);
		setVisitedList(visitedList);
        if(visitedList[visitedList.length - 1].visitedDate - visitedList[0].visitedDate >= (24*60*60*1000)){
            window.sessionStorage.setItem("visitedList", []);
        }
	};

	var getVisitedList = function(){
		let visitedList = window.sessionStorage.getItem("visitedList");
		if(!visitedList){
			visitedList = [];
		}else{
			visitedList = JSON.parse(visitedList);
		}
		return visitedList;
	};

	var setVisitedList = function(list){
		list = JSON.stringify(list);
		window.sessionStorage.setItem("visitedList", list);
	};

	var clearVisitedList = function(){
		window.sessionStorage.setItem("visitedList", []);
	};
	
	return {
		init: init,
		getVisitedList: getVisitedList,
		setVisitedList: setVisitedList,
		clearVisitedList: clearVisitedList
	};
	
})();

function showConfirmPhoneOTPModal(phoneNumber, callback, params = null) {
	App.UI.hideLoadding();
	$('#contactModal .btn-close').click();

	confirmPhoneNumber = phoneNumber;
	callbackConfirmOTP = callback;
	callbackConfirmOTPParams = params;
    
	if (App.UI.isMobile()) {
		initConfirmPhoneOTP();
	}

	$('#receive_phone_number').html(confirmPhoneNumber);
	$('#resend-otp').click();
}

function resetCountdown() {
	if ($('#timeout').is(':hidden')) {
		$('#resend-otp').attr('disabled', true);
		$('#timeout').show();
		$('.otp-item').val('');
		$('.otp-item:eq(0)').focus();
	
		var countdown = 60;
		$('#modal-confirm-otp #timeout').show();
		$('#modal-confirm-otp #timeout').html('sau 01:00');
	
		countdownInterval = setInterval(() => {
			$('#modal-confirm-otp #timeout').html('sau 00:' + ('0' + (--countdown)).slice(-2));
			if (countdown < 1) {
				clearInterval(countdownInterval);
				$('#timeout').hide();
				$('#resend-otp').removeAttr('disabled');
			}
		}, 1000);
	}
}



// Process sorting function
var initSortingFunction = function () {
	var currentOrder = $.query.get("sapxep") ? parseInt($.query.get("sapxep")) : 0;
	$(".sort input[name=\"sort\"]").each((i, e) => {
        const checked = parseInt($(e).attr("value")) == currentOrder;
        $(e).prop("checked", checked);
        checked && !App.UI.isMobile() && $("#dropdown-sort-menu").text($(e).data("text"));
    });
	$(".sort input[name=\"sort\"]").change(function () {
		var value = parseInt($(this).val());
        var url = window.location.pathname;
        if (/\/p\d+/.test(url)) {
            url = url.replace(/\/p\d+/, '');
        }
		if (value > 0 && value < 9) {
            $.query = $.query.set("sapxep", value);
			window.location.href = `${url}${$.query.toString()}`;
		} else {
			$.query = $.query.remove("sapxep");
			if ($.query.toString().length == 0) {
                window.location.href = `${url}`;
			} else {
				window.location.href = `${url}${$.query.toString()}`
			}
		}
	});
}