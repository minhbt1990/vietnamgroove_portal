// js for compare listing - desktop - page so sanh
$(document).ready(function () {
    var myposition = App.Feature.getCookie("myposition");
    if(myposition.length > 0){
        myposition = JSON.parse(myposition);
        let destinations = [];
        $.each($(compareLists), function (key, item) {
            destinations.push({lat: item.latitude , lng: item.longitude});
        });
        setTimeout(function(){
            var service = new google.maps.DistanceMatrixService();
            service.getDistanceMatrix({
                origins: myposition,
                destinations: destinations,
                travelMode: 'DRIVING'
            }, callback);
        },300);
    } else {
        // chưa có position của user
        getUserLocation(function(position){
            let origins = [{
                lat : position.lat,
                lng : position.lng
            }];
            // lưu lại position của user trong cookie, expire sau 10m.
            App.Feature.setCookie2("myposition", JSON.stringify(origins), 0.007);

            let destinations = [];
            $.each($(compareLists), function (key, item) {
                destinations.push({lat: item.latitude , lng: item.longitude});
            });
            setTimeout(function(){
                var service = new google.maps.DistanceMatrixService();
                service.getDistanceMatrix({
                    origins: origins,
                    destinations: destinations,
                    travelMode: 'DRIVING'
                }, callback);
            },300);
        }, function(err){
            console.log(err);
        });
    }
    //
    $('#content-more-listing, #bl-criteria-compare').click(function(e){
        e.stopPropagation();
    });
    let clicked = false;
    $('#dropdown-compare').click(function(){
        $('#btn-rechoose').click();
        if(!clicked){
            App.UI.showLoadding();
            window.dispatchEvent(new Event('resize'));
            setTimeout(function(){
                App.UI.hideLoadding();
            },1000);
        }
        clicked = true;
    });
    // start maps
    var marker;
    var markers = [];
    var currentInfoWindow = null;
    function myMap(long, lat) {
        var mapCanvas = document.getElementById('map');
        var myCenter = new google.maps.LatLng(lat, long);
        var myinput = document.getElementById('myaddress');

        var mapOptions = {
            center: myCenter,
            zoom: 16
        };
        var map = new google.maps.Map(mapCanvas, mapOptions);
        var autocomplete = new google.maps.places.Autocomplete(myinput);
        autocomplete.bindTo('bounds', map);
        var infowindow = new google.maps.InfoWindow();
        autocomplete.addListener('place_changed', function () {
            infowindow.close();
            marker.setVisible(false);
            var place = autocomplete.getPlace();
            if (!place.geometry) {
                placeMarker(map, myCenter);
                return;
            }
            placeMarker(map, place.geometry.location);
            // distance from user's position to listing
            let origins = [{
                lat : place.geometry.location.lat(),
                lng : place.geometry.location.lng()
            }];
            // lưu lại position của user trong cookie, expire sau 10m.
            App.Feature.setCookie2("myposition", JSON.stringify(origins), 0.007);
            
            let destinations = [];
            $.each($(compareLists), function (key, item) {
                destinations.push({lat: item.latitude , lng: item.longitude});
            });
            setTimeout(function(){
                var service = new google.maps.DistanceMatrixService();
                service.getDistanceMatrix({
                    origins: origins,
                    destinations: destinations,
                    travelMode: 'DRIVING'
                }, callback);
            },300);
        });
        //
        placeMarker(map, myCenter);
        google.maps.event.addListener(map, 'click', function (event) {
            placeMarker(map, event.latLng);
        });
    };

    function placeMarker(map, location) {
        if (marker) {
            marker = new google.maps.Marker({
                position: location,
                map: map,
                icon : '/assets/modules/so-sanh/images/pc/location-red.png'
            });
            markers.push(marker);
            for (var i = 0; i < markers.length - 1; i++) {
                markers[i].setMap(null);
                markers.splice(i, 1);
            }
            marker.setPosition(location);
            map.setCenter(location);
        } else {
            marker = new google.maps.Marker({
                position: location,
                map: map,
                icon : '/assets/modules/so-sanh/images/pc/location-red.png'
            });
            markers.push(marker);
        }
        var latlng = {lat: location.lat(), lng: location.lng()};
        
        if (currentInfoWindow !== null) {
            currentInfoWindow.close();
        }
    }
    // 182 Lê Đại Hành
    var latitude = 10.7626639;
    var longitude = 106.6568935;
    if(myposition.length > 0){
        setTimeout(function(){
            myMap(myposition[0].lng, myposition[0].lat);
        },2000);
    } else {
        setTimeout(function(){
            myMap(longitude, latitude);
        },2000);
    }
    // end maps
    // chọn collection
    $('.dropdown-list-bds').click(function(){
        if($(this).hasClass('open')){
            $(this).removeClass('open');
        } else {
            $(this).addClass('open');
        }
    });
    // chọn chế độ view
    $('.as-view').click(function(){
        if($(this).val() == 2){
            $('#dropdown-regime').text('2');
            $('.items-2').show();
            $('.items-4').hide();
            $('.items-6').hide();
            window.dispatchEvent(new Event('resize'));
        } else if($(this).val() == 6){
            $('#dropdown-regime').text('6');
            $('.items-6').show();
            $('.items-2').hide();
            $('.items-4').hide();
            window.dispatchEvent(new Event('resize'));
        } else {
            // default is 4
            $('#dropdown-regime').text('4');
            $('.items-4').show();
            $('.items-2').hide();
            $('.items-6').hide();
            window.dispatchEvent(new Event('resize'));
        }
    });
    // reset list compare
    $('#reset-list-compare').click(function(){
        Compare.updateCompare(compareOrigins);
        location.reload();
    });
    // chọn tiêu chí so sánh
    $('.criteria-compare').click(function(){
        if($(this).val() > 0){
            $('#criteria-all').prop('checked', false);
        }
        var dataForm = App.UI.objectifyForm($('#form-criteria'));
        if(dataForm.criteria.length == 9){
            $('#criteria-all').trigger('click');
        }
    });
    // check/uncheck all tiêu chí so sánh
    $('#criteria-all').click(function(){
        if($(this).prop('checked')) {
            $('.criteria-compare').prop('checked', true);
        } else {
            $('.criteria-compare').prop('checked', false);
        }
    });
    // chọn lại tiêu chí so sánh
    $('#refresh-criteria').click(function(){
        $('.criteria-compare').prop('checked', false);
        $('#criteria-all').prop('checked', true);
    });
    // Áp dụng chọn tiêu chí so sánh
    $('#btn-criteria').click(function(){
        var dataForm = App.UI.objectifyForm($('#form-criteria'));
        if (typeof dataForm.criteria!="undefined") {
            $.query = (typeof dataForm.criteria!="undefined" && dataForm.criteria.length!=0 && dataForm.criteria[0] != '') ? $.query.set("criteria", dataForm.criteria.join(',')) : $.query.remove("criteria");
        } else {
            $.query = $.query.remove("criteria");
        }
        let href = '/so-sanh-bat-dong-san' + decodeURIComponent($.query.toString());
        location.href = href;
    });
    /* modal đen : xóa list compare, add listingId vừa mới click vào */
    $('#remove-list-compare').click(function(){
        // 1. xóa list compare
        Compare.updateCompare([]);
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
        location.reload();
    });
    // thêm vào so sánh
    $('#btn-add-more').click(function(){
        if($(this).hasClass('disabled')){
            return false;
        }
        $(this).prop('disabled', true);
        if(delList.length > 0 || addList.length > 0){
            if(delList.length > 0){
                // xóa
                $.each(delList, function (key, item) {
                    Compare.removeItemCompare(item.listingId);
                });
            }
            //
            if(addList.length > 0){
                var compare = Compare.getCompare();
                // add
                $.each(addList, function (key, item) {
                    compare.push(item);
                });
                Compare.updateCompare(compare);
            }
            //
            location.reload();
        }
    });
    // chọn lại so sánh
    $('#btn-rechoose').click(function(){
        $.each(addList, function (key, item) {
            $('.item-listing.item-compare[data-id="'+ item.listingId +'"]').removeClass("actived");
        });
        addList = [];
        $.each(delList, function (key, item) {
            $('.item-listing.item-compare[data-id="'+ item.listingId +'"]').addClass("actived");
        });
        delList = [];
        var compare = Compare.getCompare();
        $('.num-compare-out').text('('+compare.length+')');
        $('.num-original').val(compare.length);
    });
    // choose collection
    $('.chose-collection').change(function(){
        $('#dropdown-list-bds').text($(this).data('text'));
        App.UI.showLoadding();
        let idCol = $(this).val();
        $.ajax({
            type: "POST",
            url: '/api/render-listing-in-collection/'+idCol
        }).success(function (response) {
            $('#liked-tab').trigger('click');
            $('.liked-list').html(response.data.html_listing);
            if(response.arrDiffColLength > 0){
                $('#btn-add-more').removeClass('disabled');
            }
            ResOwlSlider();
            App.UI.hideLoadding();
        }).fail(function (jqXHR, ajaxOptions, thrownError) {
            App.UI.hideLoadding();
        });
        $('#dropdown-list-bds').trigger('click');
    });
    // Thêm so sánh
    $('.add-more-compare').click(function(){
        $('#btn-rechoose').click();
        if($(this).hasClass('disabled')){
            return false;
        }
        if(!clicked){
            App.UI.showLoadding();
            setTimeout(function(){
                App.UI.hideLoadding();
            },1000);
        }
        $('.bl-dropdown-choose .dropdown-compare').addClass('open');
        window.dispatchEvent(new Event('resize'));
        clicked = true;
        return false;
    });
    // click khoảng cách
    $('.btn-distance').click(function(){
        $('.bl-dropdown-choose .dropdown-criteria-compare').addClass('open');
        return false;
    });
    //
    $('#viewed-tab').click(function(){
        if(arrDiffSeen > 0){
            $('#btn-add-more').removeClass('disabled');
        } else {
            if(typeof(arrDiffColLength) != "undefined" && arrDiffColLength > 0){
                $('#btn-add-more').removeClass('disabled');
            } else {
                $('#btn-add-more').addClass('disabled');
            }
        }
    });
    $('#liked-tab').click(function(){
        if(arrDiffFav > 0){
            $('#btn-add-more').removeClass('disabled');
        } else {
            if(typeof(arrDiffColLength) != "undefined" && arrDiffColLength > 0){
                $('#btn-add-more').removeClass('disabled');
            } else {
                $('#btn-add-more').addClass('disabled');
            }
        }
    });
});

// function riêng
function callback(response, status) {
    //console.log(response);
    if(response.rows.length > 0){
        $.each(response.rows[0].elements, function (key, item) {
            if(item.status != 'NOT_FOUND'){
                $('.location-'+key).text(item.distance.text);
            }
        });
    }
}

// remove listing compare
var removeListingPageCompare = function(listingId){
    if(Compare.getCompare().length == 1){
        console.log('Không được xóa listing cuối cùng');
        return false;
    }
    // 1. remove id trong cookie
    Compare.removeItemCompare(listingId);
    // 2. xóa item bên ngoài list compare
    $('.item-page-compare[data-id="'+ listingId +'"]').parent().remove();
    // 3. uncheck actived trong từng item bên trong liked/viewed (nếu có)
    $('.item-listing[data-id="'+ listingId +'"]').removeClass("actived");
    if((parseInt($('.num-compare').text())) < 6){
        $('#btn-add-more').removeClass('disabled');
        $('#dropdown-compare').removeClass('disabled');
        $('#dropdown-compare').removeAttr('disabled');
        $('.add-more-compare').removeClass('disabled');
        $('.col-item.add').show();
    }
};

/* Set compare hoặc unset compare */
var delList = [];
var addList = [];

var setOrUnSetCompare = function(ele){
    // id này chưa nằm trong list compare => add thêm
    // kiểm tra listingType, xem có khác ko, nếu khác, show modal đen
    var compare = Compare.getCompare();
    if(compare.length > 0 && ($(ele).data("listingtypeid")) != compare[0].listingtypeid){
        // khác listingType
        $('#remove-list-compare').data('listingtypeid',($(ele).data("listingtypeid")));
        $('#remove-list-compare').data('id',($(ele).data("id")));
        $('#remove-list-compare').data('img',($(ele).data("img")));
        $('#remove-list-compare').data('price',($(ele).data("price")));
        $('#remove-list-compare').data('address',($(ele).data("address")));
        $('#remove-list-compare').data('bathroom',($(ele).data("bathroom")));
        $('#remove-list-compare').data('bedroom',($(ele).data("bedroom")));
        $('#remove-list-compare').data('size',($(ele).data("size")));
        $('#remove-list-compare').data('projectname',($(ele).data("projectname")));
        $('#remove-list-compare').data('projectlink',($(ele).data("projectlink")));
        //
        $('#popup-warning-compare').modal();
        setTimeout(function(){
            $('#popup-warning-compare').modal('hide');
        },3000);
    } else {
        if ($(ele).hasClass("actived")){
            // vừa mới actived, giờ uncheck => unactived, xóa id trong addList
            $(ele).removeClass("actived");
            // num-compare
            $('.num-original').val(parseInt($('.num-original').val()) - 1);
            // warning
            if((parseInt($('.num-original').val())) < 2){
                $('.warning').text('Chọn từ 2 BĐS trở lên để bắt đầu so sánh');
            } else {
                $('.warning').text('Quý khách có thể so sánh tối đa 6 BĐS cùng lúc');
            }
            // num-compare-out
            $('.num-compare-out').text('('+(parseInt($('.num-original').val()))+')');
            // remove id ra khỏi addList
            let listingid = parseInt($(ele).data("id"));
            let indexArr = findItemArr(addList,listingid);
            if (Number.isInteger(indexArr)) {
                addList.splice(indexArr, 1);
            }
        } else {
            // chưa actived => add vào list add
            if(parseInt($('.num-original').val()) < 6){
                // 1. add class actived
                $(ele).addClass("actived");
                var index = Compare.findItem(parseInt($(ele).data("id")));
                if(index < 0){
                    // BĐS này chưa nằm trong danh sách so sánh
                    // 3. num-compare
                    $('.num-original').val(parseInt($('.num-original').val()) + 1);
                    // 4. warning
                    if((parseInt($('.num-original').val())) < 2){
                        $('.warning').text('Chọn từ 2 BĐS trở lên để bắt đầu so sánh');
                    } else {
                        $('.warning').text('Quý khách có thể so sánh tối đa 6 BĐS cùng lúc');
                    }
                    // 5. num-compare-out
                    $('.num-compare-out').text('('+($('.num-original').val())+')');
                    // 2. add object new into array add
                    var infoNew = {};
                    infoNew.listingId = parseInt($(ele).data("id"));
                    infoNew.listingtypeid = parseInt($(ele).data("listingtypeid"));
                    infoNew.img = encodeURIComponent($(ele).data("img"));
                    infoNew.price = encodeURIComponent($(ele).data("price"));
                    infoNew.address = encodeURIComponent($(ele).data("address"));
                    infoNew.bathroom = parseInt($(ele).data("bathroom"));
                    infoNew.bedroom = parseInt($(ele).data("bedroom"));
                    infoNew.size = encodeURIComponent($(ele).data("size"));
                    infoNew.projectname = encodeURIComponent($(ele).data("projectname"));
                    infoNew.projectlink = encodeURIComponent($(ele).data("projectlink"));
                    addList.push(infoNew);
                }
            } else {
                $('.warning').text('Quý khách có thể so sánh tối đa 6 BĐS cùng lúc');
            }
        }
    }
    return false;
};

var findItemArr = function(arrList, listingid) {
    var index = false;
    $.each(arrList, function (key, item) {
        if (item.listingId === parseInt(listingid)) {
            index = key;
            return false;
        }
    });
    if (Number.isInteger(index))
        return index;
    return -1;
};