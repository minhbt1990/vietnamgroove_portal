// js for compare listing - mobile - page search
$(document).ready(function () {
     // click button so sánh on right (neo bên phải)
    $('.btn-compare').click(function(){
        //off
        if($(this).hasClass("close")) {
            $(this).removeClass("close");

            $.each($(".item-listing.listing-card"), function (key, item) {
                $(item).removeClass('compare');
            });
            $(".bl-compare-listing").hide();
            $(this).html($(this).html().replace("Hủy", "So sánh"));
        }
        //on
        else {
            $(this).addClass("close");
            $.each($(".item-listing.listing-card"), function (key, item) {
                $(item).addClass('compare');
            });
            $(this).html($(this).html().replace("So sánh", "Hủy"));
            let numCompare = Compare.getCompare().length;
            if(numCompare > 0) {
                $(".bl-compare-listing").show();
            } else {
                $(".bl-compare-listing").hide();
            }
        }
    });

    /* Set compare hoặc unset compare */
    $('.item-listing.listing-card').click(function(e){
        if($(this).hasClass('compare')){
            e.preventDefault();
            if($(this).hasClass("actived")) {
                // đã actived, click lại -> remove actived + modal, list mycompare
                if (Compare.getCompare().length >= 0) {
                    var idDelete = parseInt($(this).data("id"));
                    if(idDelete) {
                        // 1. remove id trong cookie
                        Compare.removeItemCompare(idDelete);
                        // 2. uncheck actived trong từng item bên ngoài
                        $('.item-listing[data-id="'+ idDelete +'"]').removeClass("actived");
                        // 3. remove id này trong modal compare
                        $('.bl-c-listing[data-listingid="'+ idDelete +'"]').remove();
                    }
                }
            } else {
                Compare.Add(this);
            }
            return false;
        }
    });

    /* go to page compare */
    $('.btn-compare-d').click(function(){
        if (Compare.getCompare().length >= 2){
            location.href = '/so-sanh-bat-dong-san';
        } else{
            $('.warning').text('Chọn từ 2 BĐS trở lên để bắt đầu so sánh');
            return false;
        }
    });

    /* modal đen : xóa list compare, add listingId vừa mới click vào */
    $('#remove-list-compare').click(function(){
        $('.item-listing.listing-card').removeClass("actived");
        // 1. xóa list compare
        Compare.updateCompare([]);
        $('.bl-info-compare').html('');
        // 2. add listingId vừa mới click vào list compare
        var infoAdd = {};
        infoAdd.listingId = parseInt($(this).data("id"));
        infoAdd.listingtypeid = parseInt($(this).data("listingtypeid"));
        infoAdd.img = encodeURIComponent($(this).data("img"));
        infoAdd.price = encodeURIComponent($(this).data("price"));
        infoAdd.address = encodeURIComponent($(this).data("address"));
        infoAdd.bathroom = parseInt($(this).data("bathroom"));
        infoAdd.bedroom = parseInt($(this).data("bedroom"));
        infoAdd.size = encodeURIComponent($(this).data("size"));
        infoAdd.projectname = encodeURIComponent($(this).data("projectname"));
        infoAdd.projectlink = encodeURIComponent($(this).data("projectlink"));

        var compare = Compare.getCompare();
        compare.push(infoAdd);

        $('.item-listing[data-id="'+ infoAdd.listingId +'"]').addClass("actived");
        Compare.updateCompare(compare);
        Compare.renderHtmlMobileItem(infoAdd);
        $('#popup-warning-compare').modal('hide');
    });

});

var clickMore = function(){
    $('.item-listing.listing-card').click(function(e){
        if($(this).hasClass('compare')){
            e.preventDefault();
            if($(this).hasClass("actived")) {
                // đã actived, click lại -> remove actived + modal, list mycompare
                if (Compare.getCompare().length >= 0) {
                    var idDelete = parseInt($(this).data("id"));
                    if(idDelete) {
                        // 1. remove id trong cookie
                        Compare.removeItemCompare(idDelete);
                        // 2. uncheck actived trong từng item bên ngoài
                        $('.item-listing[data-id="'+ idDelete +'"]').removeClass("actived");
                        // 3. remove id này trong modal compare
                        $('.bl-c-listing[data-listingid="'+ idDelete +'"]').remove();
                    }
                }
            } else {
                Compare.Add(this);
            }
            return false;
        }
    });
};