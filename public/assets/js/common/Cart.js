var data_ecomerce;
var Cart = {
    updateCartNumber: function () {
        var cart = Cart.getCart();
       
        if (cart.fav.length > 9) {
            $('#footer .item-like i').addClass('icon-like1');
            $(".number-cart").text(cart.fav.length);
        } else {
            $('#footer .item-like i').removeClass('icon-like1');
            $(".number-cart").text(cart.fav.length);
            if (cart.fav.length == 0) {
                // $(".number-cart").hide();
            } else {
                $(".number-cart").show();
            }
        }
    },
    getCart: function () {
        var cart = App.Feature.getCookie("mycart");
        if (!cart || !App.Feature.checkValidJson(cart)) {
            cart = '{"fav":[], "scheduled":[]}';
        }
        cart = JSON.parse(cart);

        return cart;
    },
    getCinfo: function () {
        var cinfo = App.Feature.getCookie("cinfo");
        if (!cinfo || !App.Feature.checkValidJson(cinfo)) {
            cinfo = '{}';
        }
        cinfo = JSON.parse(cinfo);
        return cinfo;
    },
    removeScheduleListing: function (listingid, target) {
        var cart = Cart.getCart();
        index = 0;
        schedules = $.grep(cart.scheduled, function (e, idx) {
            if (parseInt(e.id) === parseInt(listingid)) {
                index = idx;
                return true;
            }

            return false;
        });

        if (schedules.length > 0) {
            cart.scheduled.splice(index, 1);
        }

        Cart.updateCart(cart);
    },
    removeFavListing: function (listingId, target) {
        var cart = Cart.getCart();
        index = 0;
        var fav = $.grep(cart.fav, function (e, idx) {
            if (parseInt(e.id) === parseInt(listingId)) {
                index = idx;
                return true;
            }
            return false;
        });

        if (fav.length > 0) {
            cart.fav.splice(index, 1);
            $(".save-listing-" + listingId).removeClass("active");
            
            if ($(".save-listing-" + listingId).is(".desktop")) {
                $(".save-listing-" + listingId).text("Lưu tin");
            } else {
                // sử dụng span cho css
                if($(".page-desktop .out-like.save-listing-" + listingId).parent().hasClass('wbtn')){
                    $(".page-desktop .out-like.save-listing-" + listingId).text().indexOf('Đã lưu') > -1 ? 
                    $(".page-desktop .out-like.save-listing-" + listingId).html('<i class="ic ic-like"></i>Lưu tin') : '';
                }
            }
            Cart.updateCart(cart);
            return true;
        }else{
            return false;
        }
    },
    updateCart: function (cart) {
        App.Feature.setCookie("mycart", JSON.stringify(cart));
        Cart.updateCartNumber();
    }
};

var infoSave;
var addcart = function (self,collection) {
    var cart = Cart.getCart();

    if(!collection){
        // Show popup require login
        if (cart.fav.length >= 3) {
            $('#btnRequireLogin').click();
            return false;
        } 
    }
    
    var cinfo = Cart.getCinfo();
    listingId = $(self).attr("listingid");
    // fb tracking event
    var listingTypeIdLike = parseInt($(self).attr("listingtypeid"));
    var availability = '';
    var stamType = $(self).attr("stamptype");
    if(stamType == 1){
        availability = 'recently_sold';
    } else if((stamType == 6 || stamType == 5) && listingTypeIdLike == 1){
        availability = 'for_sale';
    } else if((stamType == 6 || stamType == 5) && listingTypeIdLike == 2){
        availability = 'for_rent';
    } else if(stamType == 7){
        availability = 'available_soon';
    }
    fbq('track', 'InitiateCheckout', {
        content_type: ["home_listing", "product"],
        content_ids: [listingId],
        availability : availability,
        value : parseInt($(self).attr("price")),
        preferred_baths_range: [parseInt($(self).attr("bathroom")), parseInt($(self).attr("bathroom"))],
        preferred_beds_range : [parseInt($(self).attr("bedroom")), parseInt($(self).attr("bedroom"))],
        neighborhood : $(self).attr("neighborhood"),
        property_type : $(self).attr("propertytypename")
    });
    link = $(self).attr("link");
    cart.fav.push(JSON.parse($(self).attr("object")));

    $(".save-listing-" + listingId).addClass("active");
    $('body').addClass('showlike');
    setTimeout(function() { 
        $('body').removeClass('showlike');
    }, 5000);
    
    // sử dụng span cho css
    if($(".page-desktop .out-like.save-listing-" + listingId).parent().hasClass('wbtn')){
        $(".page-desktop .out-like.save-listing-" + listingId).text().indexOf('Lưu tin') > -1 ?
        $(".page-desktop .out-like.save-listing-" + listingId).html('<i class="ic ic-like"></i>Đã lưu') : '';
    }
    
    Cart.updateCart(cart);
};
$(function () {
    App.UI.inputAllowNumber('#cinfo-phone',false);
    if ($(".save-listing").size() > 0 || $("body").hasClass("yeuthich")) {
        $(document).on('click','.save-listing',function (e) {
            e.preventDefault();
            var listingId = parseInt($(this).attr("listingid"));
            var removeCart = Cart.removeFavListing(listingId,this);
            if(!removeCart) {
                !isLogin ? addcart(this) : Mycollection.addCollection(listingId);
            }
        });
    }
});
