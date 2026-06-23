$(document).ready(function () {
    $('.c-carousel1-js .owl-carousel').owlCarousel({
        loop: true,
        //autoplay: true,
        autoSpeed: 5000,
        margin: 30,
        items: 1,
        nav: true,
        dots: false,
        lazyLoad: true,
        navText: ['<i class="iconmoon iconmoon-prev" aria-hidden="true"></i>',
            '<i class="iconmoon iconmoon-next" aria-hidden="true"></i>'],
        navClass: ['c-arrow1 c-arrow1--left', 'c-arrow1 c-arrow1--right'],
        responsive: {
            576: {
                items: 2
            },
            768: {
                items: 2
            },
            992: {
                items: 3
            },
            1200: {
                items: 4
            }
        }
    });
    
    $('.btnSubscribeEmail').click(function () {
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

			$.ajax({
				type: 'POST',
				url: '/api/subcribe-email-news',
				dataType: 'json',
				contentType: 'application/json;charset=utf-8',
				data: JSON.stringify(postData),
				async: true,
				success: function (response) {
					if (response.result) {
						// success
						formEmailElm.addClass('show-text');
						formEmailElm.text('Đăng ký email thành công.');
						setTimeout(function () {
							formEmailElm.removeClass('show-text').animate({ duration: 500 });
							$('#email-subcribe .textinput').val('');
						}, 5000);
					} else {
						// fail
						formEmailElm.addClass('show-text');
						formEmailElm.text('Đã có lỗi xảy ra, bạn vui lòng thử lại');
						setTimeout(function () {
							formEmailElm.removeClass('show-text').animate({ duration: 500 });
						}, 5000);
						console.log('error', thrownError);
						console.log('error xhr', xhr);
					}
				},
				error: function (xhr, ajaxOptions, thrownError) {
					console.log(xhr);
					App.UI.hideLoadding();
					App.UI.Error('Đã có lỗi xảy ra');
				}
			});
		}
	});
});

const checkValidFormSubscribeEmail = function (form) {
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
						message: 'Vui lòng nhập địa chỉ email hợp lệ'
					},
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