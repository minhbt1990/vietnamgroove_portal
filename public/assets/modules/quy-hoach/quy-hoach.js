$(document).ready(function() {
    // qui hoạch
    if(isLogin){
        // logined
        if(sessionToken == ''){
            App.Feature.Get('/api/render-token-maps-planning', function(response){
                if(response.result){
                    location.href = '/qui-hoach/'+response.data;
                }
            });
        } else {
            location.href = '/qui-hoach/'+ sessionToken;
        }
    } else {
        // not login
        App.UI.ShowFormMessage('#popup-login', 'Quý khách vui lòng đăng nhập để sử dụng tính năng này', App.UI.notiTypeError); 
        $("#popup-login").modal("show").find("#form-login").data("redirect","callBack").data("callBack",function () {
            if(this.code == 200){
                App.Feature.Get('/api/render-token-maps-planning', function(response){
                    if(response.result){
                        location.href = '/qui-hoach/'+response.data;
                    }
                });
            }
        });
        $('#popup-login').on('hidden.bs.modal', function () {
            $('.image-login').hide();
            $('.white-sign').show();
        });
    }
});