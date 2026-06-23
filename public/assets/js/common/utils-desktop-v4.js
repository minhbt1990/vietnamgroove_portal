$(document).ready(function(){   
    // bind btn require popup login & register
    $('#btnTriggerLogin').click(function(){
        $('#btnRequireLogin').click();
        $('#popup-login').modal();
    });
    $('#btnTriggerRegister').click(function(){
        $('#btnRequireLogin').click();
        $('#popup-signup').modal();
    });

    // close popup remove overflow css
    $('.myModal .btn-close').click(function(){
        $('body').removeClass('showModal');
    });
    
});


