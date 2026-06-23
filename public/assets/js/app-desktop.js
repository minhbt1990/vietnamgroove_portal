/**
*	Những start up function làm chung cho tất cả các page desktop
*/
$('#header .menu-top-header li a').each(function(){
	if($(this).attr('href') == '/'+url_active ){
        $(this).parents('li').addClass('active');
        $(this).parents('p').addClass('active');
    }
});

$(document).ready(function(){
    if(isLogin){
        Mycollection.init();
    }
    initSpanEyes();
    $("#menu-toggle").click(function(e) {
		e.preventDefault();
        $('body').addClass('scroll-page');
		$("#wrapper").toggleClass("toggled");
	});
    var loaded_fb_lazy = false;
    $(window).on("DOMContentLoaded load resize scroll mousemove touchstart touchend touchmove", function(){
        $(".lazy").each(function(){
            if(isElementInViewport(this)){
                $(this).Lazy({
                    effect: "fadeIn",
                    chainable: false,
                    delay: 0,
                    afterLoad: function(element) {
                        element.removeClass("lazy");
                    },
                    onFinishedAll: function() {
                        if( !this.config("autoDestroy") )
                            this.destroy();
                    },

                    // called whenever an element could not be handled
                    onError: function(element) {
                        var imageSrc = element.data('src');
                        //console.log('image "' + imageSrc + '" could not be loaded');
                        element.attr('src', '/assets/images/listing-no-image.png');
                    }
                });
            }
        });
        if(!loaded_fb_lazy){
            setTimeout(function(){
                window.fbAsyncInit = function() {
                    FB.init({
                        appId: '535618670209689',
                        cookie: true,
                        xfbml: true,
                        version: 'v3.1'
                    });
                };
                if(typeof FB === 'undefined') {
                    (function(d, s, id) {
                        var js, fjs = d.getElementsByTagName(s)[0];
                        if (d.getElementById(id)) return;
                        js = d.createElement(s); js.id = id;
                        js.src = "//connect.facebook.net/vi_VN/sdk.js";
                        fjs.parentNode.insertBefore(js, fjs);
                    }(document, 'script', 'facebook-jssdk'));
                }
            }, 1000);
            loaded_fb_lazy = true;
        }
	});
        
    var loaded_css_lazy = false;
    $(document).on("mouseup mousedown mousemove touchstart", function(){
        if(!loaded_css_lazy){
            setTimeout(function(){
                $("head").append('<link rel="stylesheet" type="text/css" href="/assets/css/svg-icons-lazy-pc.css?v='+ version +'" async>');
            }, 1000);
            loaded_css_lazy = true;
        }
    });
	// sidebar nav
	$('#sidebar-wrapper ul a').each(function(){
		if($(this).attr('href')=='/'+url_active){
            $(this).parents('li').addClass('active');
            $(this).parent('.p-li').addClass('active');
        }
        if($('.sub-menu').children().hasClass('active')){
            $('.sub-menu').parent().removeClass('active');
        }
	});

	$(".change-image-acount").click(function(){
		$("input[name='file-image-acount']").trigger('click');
		$("input[name='file-image-acount']").unbind("change").change(function (e) {
			App.Feature.uploadImage($("input[name='file-image-acount']"),e,function (response) {
				$(".text-img").addClass("hidden");
				if(response){
					$(".change-image-acount").find(".bl-img").css({"background":'url(' + response.link + ')'});
					$('#form-my-acount').find('input[name="image"]').val(response.link);
					var dataSend = {
						photo:response.link
					};
					App.Feature.Post('/api/update-avatar',dataSend,function (response) {
						if(response.result){
							$("#button-bl-post img").attr("src",dataSend.photo);
							App.UI.Done("Cập nhật hình ảnh thành công",function(){
								console.log(response);
							});
						}else{
							App.UI.Error("Đã có lỗi xảy ra !");
						}
					},true);
					
				}
			},'/api/upload?type=avatar');
		});
	});

	//  Begin footer modal dream house
	// Prefix: ftc - Footer Contact
	$(document).on('click', '#ftc-buy-request', function() {
		$('#ftc-info-request').html('');
		$('#ftc-info-request').html($('#ftc-info-request-buy').html());
	});

	$(document).on('click', '#ftc-rent-request', function() {
		$('#ftc-info-request').html('');
		$('#ftc-info-request').html($('#ftc-info-request-rent').html());
	});
	
	var checkValidFormNhuCau = function(form) {
		form.removeData('bootstrapValidator');
		form.bootstrapValidator({
			message: 'Giá trị chưa đúng',
			excluded: [':hidden'],
			feedbackIcons: {
				valid: 'glyphicon glyphicon-ok',
				invalid: 'glyphicon glyphicon-remove',
				validating: 'glyphicon glyphicon-refresh'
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
							message: messages.home_nhucau_phone_wrongformat,
							min: 10,
							max: 10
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

	let checkValidFormSubscribeEmail = function(form) {
		form.removeData('bootstrapValidator');
		form.bootstrapValidator({
			message: 'Giá trị chưa đúng',
			excluded: [':hidden'],
			feedbackIcons: {
				valid: 'glyphicon glyphicon-ok',
				invalid: 'glyphicon glyphicon-remove',
				validating: 'glyphicon glyphicon-refresh'
			},
			fields: {
				email: {
					validators: {
						notEmpty: {
							message: messages.home_nhucau_email_empty
						},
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

	$(document).on('click', '#ftc-send-infos-popup', function() {
		App.UI.showLoadding();
		// $(this).prop('disabled', true);
		var curForm = $(this).closest('#contactModal');
		if (!checkValidFormNhuCau(curForm)) {
			App.UI.hideLoadding();
			$('#ftc-send-infos-popup').prop('disabled', false);
			return false;
		}
		
		var districtIds = [];
		districtIds.push($('#ftc-info-district').val());
		var dataSend = {
			customerName: $('#ftc-info-name').val(),
			customerPhone: $('#ftc-info-phone').val(),
			email: $('#ftc-info-email').val(),
			listingTypeId: parseInt($('.ftc_type_listing:checked').val()),
			//propertyTypeId: parseInt($('#ftc-info-request').val()),
			propertyTypeId: parseInt($('input[name="propTypeVal"]:checked').val()),
			districtIds: districtIds,
			sourceId: 2,
			//requestText: $('#ftc-info-request option:selected').text(),
			requestText: $('.ftc-info-request-val').val() ? $('.ftc-info-request-val').val().trim() : '',
            formIdMailChimp: 1679
		};
		let visitedList = TrackUserRoute.getVisitedList();
		if (visitedList) {
			dataSend.visitList = visitedList;
		}

		if (isLogin) {
			confirmedOTPResult(dataSend);
		} else {
			showConfirmPhoneOTPModal(dataSend.customerPhone, confirmedOTPResult, dataSend);
		}
	});

	$('.btnSubscribeEmail').click(function() {
		let currentForm = $(this).closest('#email-subcribe');
		if (checkValidFormSubscribeEmail(currentForm)) {
			var emailContent = $('#email-subcribe .textinput').val();
            var formEmailElm = $('.vietnamgroove-newsletter');
            var postData = {
                email: emailContent,
                formIdMailChimp: 1666
            };

            formEmailElm.addClass('show-text');
            formEmailElm.text('Vui lòng chờ...');

            App.Feature.Post('/api/subcribe-email-news', postData, function(response){
                if(response.result){
                    // success
                    formEmailElm.addClass('show-text');
                    formEmailElm.text('Đăng ký email thành công.');
                    setTimeout(function(){
                        formEmailElm.removeClass('show-text').animate({duration:500});
                        $('#email-subcribe .textinput').val('');
                    }, 5000);
                } else{
                    // fail
                    formEmailElm.addClass('show-text');
                    formEmailElm.text('Đã có lỗi xảy ra, bạn vui lòng thử lại');
                    setTimeout(function(){
                        formEmailElm.removeClass('show-text').animate({duration:500});
                    }, 5000);
                    console.log('error', thrownError);
                    console.log('error xhr', xhr);
                }
            });
		}
	});
    
    if (typeof startApp === "function") {
        startApp();
    }
});

function stickyElement(ele, selectedBlock = "#detail-tab") {
    const item = $(ele);
	
	if (item.length) {
		const itemWidth = item.outerWidth();
		const itemHeight = item.outerHeight();
		const sticky = item.offset().top;
		
		// get the height of header
		const headerEle = $("#header").outerHeight() + 6 // set more space between 2 items
		
		$(window).scroll(function() {
			// get the height and offset of selected block 
			const blockDetailTab = $(selectedBlock);
			const blockDetailTabOffset = blockDetailTab.offset().top;
			const getBlockDetailTabPosition = blockDetailTabOffset + blockDetailTab.outerHeight();

			// set sticky
			if (window.pageYOffset > sticky - headerEle) {
				item.addClass("sticky-item").css({ "top": headerEle, "width": itemWidth });

				// if scroll out the selected block, then set offset to sticky
				if (window.pageYOffset > getBlockDetailTabPosition - itemHeight - headerEle - 25) {
					item.css({ "top": getBlockDetailTabPosition - itemHeight - window.pageYOffset - 25 })
				}
			} else {
				item.removeClass("sticky-item").css({ "top": "unset", "width": "unset" });;
			}

			return false;
		});
	}
}

function confirmedOTPResult(result) {
	dataSend = result;
	App.Feature.Post('/api/request-find-home', dataSend, function(response) {
		$('#contactModal').children('.overlay').click();
		$('body').removeClass('showModal');
		App.UI.hideLoadding();
		if (response.code == 200) {
			$('#modal-confirm-otp .close').click();

			//$('#contactModal').find('input').val(null);
			$('#contactModal').find('input').not(".ftc_type_listing").not("input[name='propTypeVal']").val(null);

			$('#contactModal').find('#ftc-info-district').val(null);
			$("#dropdown-property-request").html("Loại BDS");
			$("input[name='propTypeVal']").prop("checked", false);

			App.UI.Done(messages.home_nhucau_success);
			$('#ftc-send-infos-popup').prop('disabled', false);
		} else {
			if (response.code == 410) {
				// là moi gioi can login
				App.UI.ShowFormMessage('#popup-login','Số điện thoại đã tồn tại trong hệ thống, bạn vui lòng đăng nhập',App.UI.notiTypeError);
				$('#popup-login').modal('show');
			} else {
				if (response.code == 9999) {
					$('#modal-confirm-otp .close').click();
				}
				
				$('.otp-item').val('');
				App.UI.Error(response.message);
				$('#ftc-send-infos-popup').prop('disabled', false);
			}
		}
	});
}