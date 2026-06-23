$(document).ready(function() {
    if(isLogin){
        Mycollection.init();
    }
    if (typeof link_diy_redirect != "undefined"){
        location.href = link_diy_redirect;
    }
    if (typeof link_open_diy != "undefined"){
        $(".text-open-app").click(function () {
            location.href = link_open_diy;
        });
    }
    
    $(".extend a").click(function(){
        $(".menufull").toggleClass("toggle");
    });
    $('#sidebar-wrapper ul a').each(function(){
        if($(this).attr('href')=='/'+url_active )
            $(this).parents().addClass('active');
    });
    
    if (typeof startApp === "function") {
        startApp();
    }
    
    $(document).on('click', '.change-image-acount', function(){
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
                            App.UI.Confirm("Đã có lỗi xảy ra !");
                        }
                    },true);
                }
            },'/api/upload?type=avatar'); 
        });
    });
    
    $(document).on('click', '.text-open-app', function(){
        setTimeout(function () {
            window.location.replace(link_sam_redirect);
        }, 25);
        window.location = link_open_diy;
    });
    /* function headerSingle() {
        $(window).scroll(function() {
            if ($(window).scrollTop() > 0)
                $('#header').addClass('sticky');
            else 
                $('#header').removeClass('sticky');
        });
    }
    headerSingle(); */
});

$(document).on("DOMContentLoaded resize", function(){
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
                onError: function(element) {
                    element.attr('src', '/assets/images/listing-no-image.png');
                }
            });
        }
    });
});

var loaded_css_lazy = false;
var loaded_fb_lazy = false;
$(document).on("mouseup mousedown mousemove touchstart", function(){
    loadCommonsModal();
    $(".lazy").each(function(){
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
            onError: function(element) {
                element.attr('src', '/assets/images/listing-no-image.png');
            }
        });
    });
	App.UI.inputAllowNumber([".otp-item"], false);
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
            if (typeof FB === 'undefined') {
                (function(d, s, id) {
                    var js, fjs = d.getElementsByTagName(s)[0];
                    if (d.getElementById(id)) return;
                    js = d.createElement(s);
                    js.id = id;
                    js.src = "//connect.facebook.net/vi_VN/sdk.js";
                    fjs.parentNode.insertBefore(js, fjs);
                }(document, 'script', 'facebook-jssdk'));
            }
        }, 1000);
        loaded_fb_lazy = true;
    }
    if(!loaded_css_lazy){
        setTimeout(function(){
            $("head").append('<link rel="stylesheet" type="text/css" href="/assets/css/svg-icons-lazy-mb.css?v='+ version +'" async>');
        }, 1000);
        loaded_css_lazy = true;
    }
});
var prevPageIndex = null;
var prevBlockId = null;
$(document).ready(function() {
	if (typeof blockId === 'undefined') {
		prevPageIndex = Number(App.Feature.getCookie2('pageIndex'));
		prevBlockId = App.Feature.getCookie2('blockId');
		if (typeof scrollIntoBlock === 'undefined') {
			App.Feature.clearCookie2('blockId');
		}
		if (typeof isSearch === 'undefined') {
			App.Feature.clearCookie2('pageIndex');
		}
		if (prevBlockId) {
			scrollIntoBlock(prevBlockId);
		}
	} else {
		App.Feature.setCookie2('blockId', blockId);
	}
});
function scrollIntoBlock(prevBlockId) {
	aTags = $('.block-listings').find('h4.title a.title');
	aTags.each(function() {
		$(this).attr('id', 'b' + $(this).attr('href').split('id')[1]);
	});
	if ($('#b' + prevBlockId)[0]) {
		$('#b' + prevBlockId)[0].scrollIntoView();
		window.scrollBy(0, -250);
	}
}