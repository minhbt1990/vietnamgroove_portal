$(document).ready(function(){

    // show live chat
//    $('.item-chat').click(function(){
//        $('.lz_overlay_wm_button').trigger('click');
//    });

    $('#popup-login .closes').click(function(){
        $('body').removeClass('showModal');
    });

    // close popup remove overflow css
    $('.myModal .btn-close').click(function(){
        $('body').removeClass('showModal');
    });
    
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
    
    // subcribe email
    $('#btnSubscribeEmail').on('click', function(e) {
        e.preventDefault();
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
                        formEmailElm.removeClass('show-text');
                        $('#email-subcribe .textinput').val('');
                    }, 5000);
                } else{
                    // fail
                    formEmailElm.addClass('show-text');
                    formEmailElm.text('Đã có lỗi xảy ra, bạn vui lòng thử lại');
                    setTimeout(function(){
                        formEmailElm.removeClass('show-text');
                    }, 5000);
                    console.log('error', thrownError);
                    console.log('error xhr', xhr);
                }
            });
        }
    });

    // bind btn require popup login & register
    $('#btnTriggerLogin').click(function(){
        $('#btnRequireLogin').click();
        $('#popup-login').modal();
    });
    $('#btnTriggerRegister').click(function(){
        $('#btnRequireLogin').click();
        $('#popup-signup').modal();
    });

});


