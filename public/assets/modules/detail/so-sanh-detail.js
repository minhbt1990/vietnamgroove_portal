// js for compare listing - desktop - page detail
$(document).ready(function () {
    /* Set compare */
    $(document).on('click', '.compare', function (e) {

        e.preventDefault();
        var self = this;
        e.preventDefault();
        Compare.Add(this);
        $(".bl-compare-listing").show();

    });
    // close modal compare
    $('#close-modal-compare').click(function(){
        $('.bl-compare-listing').hide();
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