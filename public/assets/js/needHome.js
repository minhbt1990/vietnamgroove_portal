var NeedHome = (function(){
    var date = new Date();
    var minutes = 1;
    date.setTime(date.getTime() + (minutes * 60 * 1000));
    
    var close = App.Feature.getCookie("close_request");
        
    setTimeout(function(){
        if (document.cookie.indexOf(close)==0 || close == 'false') {
            $('.bl-btn-need').trigger('click');
        }
    },45000);
    
    setInterval(function(){
        App.Feature.setCookie("close_request", 'false', 0.5);
        if (document.cookie.indexOf(close)==0 || close == 'false') {
            $('.bl-btn-need').trigger('click');
        }
    },1200000);
    
    $(document).on("click", '#popup-need-home .close, #popup-need-home .btn-close', function(){
        $('#my-needed').show();
        App.Feature.setCookie("close_request", 'true', 0.5);
    });
    
    
})();
