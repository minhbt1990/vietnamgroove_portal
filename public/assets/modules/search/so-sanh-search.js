// js for compare listing - desktop - page search
$(document).ready(function () {
    // click button so sánh on right (neo bên phải)
    $('#btn-compare').click(function(){
        if($(this).hasClass("close")) {
            $(this).removeClass("close");
            $(".bl-compare-listing").hide();
            $.each($(".item-listing.item-compare"), function (key, item) {
                $(item).removeClass('compare');
            });
            $(this).html($(this).html().replace("Hủy", "So sánh"));
        } else {
            $(this).addClass("close");
            $(this).html($(this).html().replace("So sánh", "Hủy"));
            $.each($(".item-listing.item-compare"), function (key, item) {
                $(item).addClass('compare');
            });
            let numCompare = Compare.getCompare().length;
            if(numCompare > 0){
                $(".bl-compare-listing").show();
            } else {
                $(".bl-compare-listing").hide();
            }
        }
    });
    // close modal compare
    $('#close-modal-compare').click(function(){
        $('#btn-compare').trigger('click');
    });
    
    /* Set compare hoặc unset compare */
    $(document).on('click', '.compare', function (e) {
        e.preventDefault();
        var self = this;
        if ($(this).hasClass("actived")){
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
        }else{
            e.preventDefault();
            Compare.Add(this);
        }
        return false;
    });
    /* go to page compare */
    $('#btn-go-compare').click(function(){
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
        $('#modal-lists-compare').html('');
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
        Compare.renderHtmlItem(infoAdd);
        $('#popup-warning-compare').modal('hide');
    });
});