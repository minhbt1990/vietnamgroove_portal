var maxCompare = 6;
var popupCompare;
var dev  = true;
var Compare = {
    selectedItems: [],
    init:function () {
        popupCompare = $("#popup-compare-new");
        this.toogleCompare();
    },
    Add:function (self) {
        var compare = Compare.getCompare();
        if(compare.length > 0 && ($(self).data("listingtypeid")) != compare[0].listingtypeid){
            $('#remove-list-compare').data('listingtypeid',($(self).data("listingtypeid")));
            $('#remove-list-compare').data('id',($(self).data("id")));
            $('#remove-list-compare').data('img',($(self).data("img")));
            $('#remove-list-compare').data('price',($(self).data("price")));
            $('#remove-list-compare').data('address',($(self).data("address")));
            $('#remove-list-compare').data('bathroom',($(self).data("bathroom")));
            $('#remove-list-compare').data('bedroom',($(self).data("bedroom")));
            $('#remove-list-compare').data('size',($(self).data("size")));
            $('#remove-list-compare').data('projectname',($(self).data("projectname")));
            $('#remove-list-compare').data('projectlink',($(self).data("projectlink")));
            //
            $('#popup-warning-compare').modal();
            setTimeout(function(){
                $('#popup-warning-compare').modal('hide');
            },3000);
        } else {
            if (compare.length < maxCompare) {
                var infoAdd = {};
                infoAdd.listingId = parseInt($(self).data("id"));
                infoAdd.listingtypeid = parseInt($(self).data("listingtypeid"));
                infoAdd.img = encodeURIComponent($(self).data("img"));
                infoAdd.price = encodeURIComponent($(self).data("price"));
                infoAdd.address = encodeURIComponent($(self).data("address"));
                infoAdd.bathroom = $(self).data("bathroom") > 0 ? parseInt($(self).data("bathroom")) : '--';
                infoAdd.bedroom = $(self).data("bedroom") > 0 ? parseInt($(self).data("bedroom")) : '--';
                infoAdd.size = encodeURIComponent($(self).data("size"));
                infoAdd.projectname = $(self).data("projectname") != '' ? encodeURIComponent($(self).data("projectname")) : '';
                infoAdd.projectlink = $(self).data("projectlink") != '' ? encodeURIComponent($(self).data("projectlink")) : '';

                var index = Compare.findItem(infoAdd.listingId);
                if (index >= 0) {
                    $('.warning').text('BĐS này đã nằm trong danh sách so sánh');
                    return false;
                }
                else {
                    compare.push(infoAdd);
                    $('.item-listing[data-id="'+ infoAdd.listingId +'"]').addClass("actived");
                    if(App.UI.isMobile()){
                        Compare.renderHtmlMobileItem(infoAdd);
                    } else{
                        Compare.renderHtmlItem(infoAdd);
                    }
                    
                }
                Compare.updateCompare(compare);
            }else{
                $('.warning').text('Quý khách có thể so sánh tối đa 6 BĐS cùng lúc');
                console.log('Quý khách có thể so sánh tối đa 6 BĐS cùng lúc');
            }
        }
    },
    getCompare: function () {
        var compare = App.Feature.getCookie("mycompare");
        if (!compare || !App.Feature.checkValidJson(compare)) {
            compare = '[]';
        }
        compare = JSON.parse(compare);
        return compare;
    },
    updateCompare: function (compare) {
        App.Feature.setCookie("mycompare", JSON.stringify(compare));
        Compare.updateCompareContainer();
        this.toogleCompare();
    },
    updateCompareContainer: function () {
        var compare = Compare.getCompare();
        $('.num-compare-out').text('('+compare.length+')');
        $(".num-compare").text(compare.length);
        if (compare.length < 2) {
            $('.warning').text('Chọn từ 2 BĐS trở lên để bắt đầu so sánh');
            if(App.UI.isMobile()) {
                $('.btn-compare-d').addClass('disabled');
            } else {
                $('#btn-go-compare').addClass('disabled');
            }
        } else {
            $('.warning').text('Quý khách có thể so sánh tối đa 6 BĐS cùng lúc');
            if(App.UI.isMobile()) {
                $('.btn-compare-d').removeClass('disabled');
            } else {
                $('#btn-go-compare').removeClass('disabled');
            }
        }
    },
    renderHtmlItem: function (infoAdd) {
        var html = '';
        html+= '<div class="bl-c-listing" data-listingid="'+ infoAdd.listingId +'">';
            html+= '<a class="a-close" onclick="removeListingCompare('+infoAdd.listingId+'); return false;"></a>';
            html+= '<div class="bl-img">';
                html+= '<img src="'+ decodeURIComponent(infoAdd.img) +'" alt="vietnamgroove" />';
            html+= '</div>';
            html+= '<div class="bl-detail">';
                html+= '<h4 class="price">'+ (infoAdd.listingtypeid == 2 ? (decodeURIComponent(infoAdd.price) + "/tháng") : decodeURIComponent(infoAdd.price)) +'</h4>';
                html+= '<p class="p-address">'+ decodeURIComponent(infoAdd.address) +'</p>';
                html+= '<div class="bl-tilities">';
                    html+= '<span><i class="ic ic-bath"></i>'+ infoAdd.bathroom +'</span>';
                    html+= '<span><i class="ic ic-bed"></i>'+ infoAdd.bedroom +'</span>';
                    html+= '<span><i class="ic ic-acreage"></i>'+ decodeURIComponent(infoAdd.size) +'</span>';            
                html+= '</div>';
                if(infoAdd.projectname){
                    html+= '<p class="p-project"><a class="name-project" href="'+ decodeURIComponent(infoAdd.projectlink) +'">'+ decodeURIComponent(infoAdd.projectname) +'</a></p>';
                }
            html+= '';
        html+= '</div>';
        $('#modal-lists-compare').append(html);
    },

    renderHtmlMobileItem: function (infoAdd) {
        var html = '';
        html+= '<div class="bl-c-listing" data-listingid="'+ infoAdd.listingId +'" style="width: 100%"">';
            html+= '<a class="a-close" onclick="removeListingCompare('+infoAdd.listingId+'); return false;"></a>';
            html+= '<div class="bl-img">';
                html+= '<img src="'+ decodeURIComponent(infoAdd.img) +'" alt="vietnamgroove" />';
            html+= '</div>';
            html+= '<div class="bl-detail">';
                html+= '<h4 class="price">'+ (infoAdd.listingtypeid == 2 ? (decodeURIComponent(infoAdd.price) + "/tháng") : decodeURIComponent(infoAdd.price)) +'</h4>';
                html+= '<p class="p-address">'+ decodeURIComponent(infoAdd.address) +'</p>';
                html+= '<div class="bl-tilities">';
                    html+= '<span><i class="ic ic-bath"></i>'+ infoAdd.bathroom +'</span>';
                    html+= '<span><i class="ic ic-bed"></i>'+ infoAdd.bedroom +'</span>';
                    html+= '<span><i class="ic ic-acreage"></i>'+ decodeURIComponent(infoAdd.size) +'</span>';            
                html+= '</div>';
                if(infoAdd.projectname){
                    html+= '<p class="p-project"><a href="'+ decodeURIComponent(infoAdd.projectlink) +'">'+ decodeURIComponent(infoAdd.projectname) +'</a></p>';
                }
            html+= '';
        html+= '</div>';
        $('.bl-info-compare').append(html);
    },

    removeItemCompare: function (listingid) {
        var compare = [];
        if (listingid) {
            compare = Compare.getCompare();
            var index = Compare.findItem(listingid);
            if (Number.isInteger(index)) {
                compare.splice(index, 1);
                Compare.updateCompare(compare);
            }
        }
    },
    toogleCompare:function () {
        if(App.UI.isMobile()) {
            if(this.hasCompare()){
                $(".bl-compare-listing").show();
            } else {
                $("#modalPBottom").modal("hide");
                $(".bl-compare-listing").hide();
            }

        } else {
            if(this.hasCompare()){
                $(".bl-compare-listing").show();
            }else{
                $(".bl-compare-listing").hide();
            }
        }

    },
    findItem: function (listingid) {
        var compare = Compare.getCompare();
        var index = false;
        removeListing = $.each(compare, function (key, item) {
            if (item.listingId === parseInt(listingid)) {
                index = key;
                return false;
            }
        });
        if (Number.isInteger(index))
            return index;
        return -1;
    },
    hasCompare : function () {
        return Compare.getCompare().length > 0 ? true : false;
    },
    devLog: function (message) {
        dev ? console.log(message): false;
    },
    
    //
    loadPoupCompare : function(){
        var compare = Compare.getCompare();
        if (compare.length >= 2) {
            var listId = [];
            $.each(compare, function (key, item) {
                listId.push(item.listingId);
            });
            var data_send = {
                listId : listId
            };
            App.Feature.Post("/api/detail-compare",data_send,function (data) {
                if (data == 'fail' || data == 'false') {
                    App.UI.Error("Đã có lỗi trong quá trình xử lý dữ liệu, bạn vui lòng thao tác lại");
                } else {
                    popupCompare.modal({
                        backdrop: 'static',
                        keyboard: false
                    });
                    popupCompare.find(".modal-body .wrap-compare-poup").first().html(data);
                    $(Compare.selectedItems).each(function(index, item){
                        $("#check-compare-"+item).prop("checked", true);
                    });
                    if(App.UI.isMobile()){
                        $('#popup-compare-new .owl-carousel').owlCarousel({
                            loop: false,
                            margin: 0,
                            nav: true,
                            navText: ['<', '>'],
                            dots: false,
                            autoplay: false,
                            items: 1
                        });
                    }
                }
            },true,'html');
        } else {
            this.devLog("Chọn ít nhất " + (maxCompare - 1) + " bất động sản để so sánh");
            $('.warning').text('Chọn từ 2 BĐS trở lên để bắt đầu so sánh');
        }
    },
    removeActive : function (id) {
        var result = false;
        if ($(".bl-compare").size() > 0) {
            $.each($(".bl-compare"), function (key, item) {
                if ($(item).data("id") == id) {
                    $(item).removeClass("actived");
                    result = true;
                }
            });
        }else{
            this.devLog("không tìm thấy item nào, xem lại element");
        }
        return result;
    }
    
};

var removeListingCompare = function(listingId){
    // 1. remove id trong cookie
    Compare.removeItemCompare(listingId);
    // 2. uncheck actived trong từng item bên ngoài
    $('.item-listing[data-id="'+ listingId +'"]').removeClass("actived");
    // 3. remove id này trong modal compare
    $('.bl-c-listing[data-listingid="'+ listingId +'"]').remove();
};