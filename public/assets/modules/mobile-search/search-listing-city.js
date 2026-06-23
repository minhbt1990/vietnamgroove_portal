/* 
    code js xử lý riêng cho page search mobile
    Created on : Dec 26, 2019, 1:09:35 PM
    Author     : Minh Nguyen
 */
const TOTAL_LISTINGS_ACTIVATED = 12;
var startApp = function () {
    if (listingsSuggest) {
        $('.view-more-listing').click(function(){
            const findListingsActivated = $('.block-listings .item-listing.active');
            const listingsActivated = findListingsActivated.length / 2 // because there are 2 types of views grid / list
            const listingsNeedActiveNext = 4;
            const totalListingsActivated = listingsNeedActiveNext + listingsActivated;

            // if has all activated items, redirect to pathname
            if (totalListingsActivated > TOTAL_LISTINGS_ACTIVATED) {
                location.href = location.pathname;

                return false;
            }

            // loop to add class active to next listingsNeedActiveNext items
            for (let i = listingsActivated; i < totalListingsActivated && i >= listingsActivated; i++) {
                $('.block-listings #view-as-grid .item-listing').eq(i).addClass('active');
                $('.block-listings #view-as-list .item-listing').eq(i).addClass('active');
            }

            window.dispatchEvent(new Event('resize'));

            return false;
        });
    }
    $('.type-view').click(function(){
        $('.type-view').removeClass('active');
        $(this).addClass('active');
        if($(this).data('show') == 1){
            // show grid view (as default)
            $('#view-as-grid').show();
            $('#view-as-list').hide();
            App.Feature.setCookie('control_search', 'grid');
        } else{
            // show list view
            $('#view-as-list').show();
            $('#view-as-grid').hide();
            App.Feature.setCookie('control_search', 'list');
        }

        return false;
    });

    $('.type-view-with-carousel').click(function(){
        $('.type-view-with-carousel').removeClass('active');
        $(this).addClass('active');
        if($(this).data('show') == 1){
            // show grid view (as default)
            $('#view-as-grid').show();
            $('#view-as-list').hide();
            $('#view-as-grid .bl-tilities span:last-child').hide();
            App.Feature.setCookie('control_search', 'grid');
        } else{
            // show list view
            $('#view-as-list').show();
            $('#view-as-grid').hide();
            $('#view-as-list .bl-tilities span:last-child').show();
            App.Feature.setCookie('control_search', 'list');
        }
        window.dispatchEvent(new Event('resize'));

        return false;
    });
    
    $('.form-listing-filter select').on('change', function () {
        if (this.value != 0) {
            $(this).addClass('changed');
        } else {
            $(this).removeClass('changed');
        }
    });

    $('#filterModal input:radio').change(function () {
        $('#filterModal .btnModal').trigger('click');
    });

	// Xem thêm listing
	var pageIndex = 1;
	$(document).ready(function() {
		if (prevPageIndex > 1) {
			pageIndex = prevPageIndex;
		}
	});

    if (!listingsSuggest) {
        $('.view-more-listing').click(function(){
            var dataSend = dataPost;
            if (pageIndex < totalPages) {
                pageIndex++;
                App.Feature.setCookie2('pageIndex', pageIndex);
                dataSend.additional.paging.page = pageIndex;
                dataSend.additional.paging.limit = 8; // only load more 8 items 
                App.UI.showLoadding();
                
                $.ajax({
                    type: "POST",
                    url: '/api/render-more-listing',
                    data: JSON.stringify(dataSend)
                }).success(function (response) {
                    if (hasValue(response)) {
                        $(".add-more-listing").append(response);
                        if($('.btn-compare').hasClass('close')){
                            $.each($(".item-listing.listing-card"), function (key, item) {
                                if(!$(item).hasClass('compare')){
                                    // chỉ add class compare cho items vừa dc add vào khi click xem thêm
                                    $(item).addClass('compare');
                                    if(compareIds.includes(parseInt($(item).data('id')))){
                                        $(item).addClass('actived');
                                    }
                                }
                            });
                        }
                        window.scrollBy(0, 1);
                        clickMore();
                    }

                    // recall to apply carousel
                    ResOwlSlider();
                    App.UI.hideLoadding();
                }).fail(function (jqXHR, ajaxOptions, thrownError) {
                    pageIndex--;
                    App.UI.hideLoadding();
                });
                if(pageIndex == totalPages){
                    if (prevPageIndex > 1) {
                        pageIndex = 0;
                    } else {
                        $('.view-mores').hide();
                    }
                } else {
                    if (pageIndex === prevPageIndex) {
                        $('.view-mores').hide();
                    }
                }
            }
        });
    }
    // đăng ký form email
    var checkValidFormEmail = function(form) {
        form.removeData('bootstrapValidator');
        form.bootstrapValidator( {
            message:"Giá trị chưa đúng", excluded:[":hidden"], feedbackIcons: {
                valid: "glyphicon glyphicon-ok", invalid: "glyphicon glyphicon-remove", validating: "glyphicon glyphicon-refresh"
            },
            fields: {
                name: {
                    validators: {
                        notEmpty: {
                            message: messages.home_nhucau_ten_empty
                        }
                    }
                },
                email: {
                    validators: {
                        emailAddress: {
                            message: messages.home_nhucau_email_wrongformat
                        },
                        notEmpty: {
                            message: 'Vui lòng nhập email'
                        }
                    }
                }
            }
        });
        var bootstrapValidator = form.data('bootstrapValidator');
        bootstrapValidator.validate();
        return bootstrapValidator.isValid();
    };
    // đăng ký nhận tin BĐS wa mail
    $(document).on("click", '#subscribe-mail', function (){
        App.UI.showLoadding();
        $(this).prop('disabled', true);
        var curForm = $(this).closest(".form-subscribe-mail");
        if(!checkValidFormEmail(curForm)) {
            App.UI.hideLoadding();
            $('#subscribe-mail').prop('disabled', false);
            return false;
        }
        
        var dataSend = {
            name : $('#name-subscribe-form').val(),
            email : $('#email-subcribe-form').val(),
            cityId: $('.city-subscribe').val(),
            districtId: $('.district-subscribe').val(),
            listingTypeId: listingTypeId,
            propertyTypeId: propertyTypeId,
            formIdMailChimp: 1687
        };
        
        console.log(dataSend);
        App.Feature.Post('/api/subcribe-email-news', dataSend, function(response){
            if(response.code == 200) {
                $(".form-subscribe-mail").find("input").val(null);
                App.UI.hideLoadding();
                $('body').toggleClass('showModal');
                $('#thongbaoModal').removeClass('active');
                App.UI.Done('Bạn đã đăng ký thành công');
                $('#subscribe-mail').prop('disabled', false);
            } else {
                App.UI.hideLoadding();
                App.UI.Error('Có lỗi xảy ra, vui lòng thử lại');
                $('#subscribe-mail').prop('disabled', false);
            }
        });
    });
    // hotjar
    setTimeout(function(){
        hj('trigger', 'vietnamgroove_category');
    },7000);
    
    $(".bl-status").mouseover(function () {
		$(this).addClass("active");
	});
	$(".bl-status").mouseout(function () {
		$(this).removeClass("active");
	});
    
    // Remove advance parameter
    if($.query.keys.action != undefined){
        // đang click vào các button search
        let contentId = [];
        $.each($('.item-listing.listing-card'), function(key, val){
            if(key < 4){
                contentId.push(''+$(val).data('id'));
            }
        });
        let bathRooms = [];
        if(responeSearchBarKeys.bathRoom != null){
            bathRooms.push(parseInt(responeSearchBarKeys.bathRoom));
            bathRooms.push(parseInt(responeSearchBarKeys.bathRoom));
        }
        let bedRooms = [];
        if(responeSearchBarKeys.bedRoom != null){
            bedRooms.push(parseInt(responeSearchBarKeys.bedRoom));
            bedRooms.push(parseInt(responeSearchBarKeys.bedRoom));
        }
        let availability = '';
        if(responeSearchBarKeys.statusListingName != null){
            if(listingTypeId == 1){
                availability = responeSearchBarKeys.statusListingName.replace("Đặc biệt", "for_sale");
                availability = availability.replace("Đã xác thực", "for_sale");
            } else {
                availability = responeSearchBarKeys.statusListingName.replace("Đặc biệt", "for_rent");
                availability = availability.replace("Đã xác thực", "for_rent");
            }
            availability = availability.replace("Đang xác thực", "available_soon");
            availability = availability.replace("Đã bán", "recently_sold");
            availability = availability.replace("for_sale, for_sale", "for_sale");
        }
        setTimeout(function(){
            fbq('track', 'Search', {
                content_type: ["home_listing", "product"],
                content_ids: contentId,
                city : 'TP Hồ Chí Minh',
                neighborhood : responeSearchBarKeys.districtName != null ? responeSearchBarKeys.districtName.replace("Q.", "Quận ").replace("H.", "Huyện ") : '',
                availability: availability,
                preferred_baths_range: bathRooms,
                preferred_beds_range : bedRooms,
                property_type : propertyTypeName,
                preferred_price_range : [parseInt(options.minPrice), parseInt(options.maxPrice)]
            });
        }, 3000);
    }
    $.query = $.query.remove("action");
    window.history.pushState('object', document.title, `${window.location.pathname}${decodeURIComponent($.query.toString())}`);
    
    if($('.total-result').text() > 999){
        $('.total-result').mask('#.##0', {reverse: true});
    }
};

function hasValue(value) {
    if (typeof value == "undefined") {
        return false;
    }
    if (typeof value == "number") {
        return true;
    }
    if (value == undefined || value == null || value == "") {
        return false;
    }
    if (typeof value == "string" && value.trim() == "") {
        return false;
    }
    if (typeof value == "object" && value.length == 0) {
        return false;
    }
    if (typeof value == "function") {
        return false;
    }
    return true;
}

function scrollIntoBlock(prevBlockId) {
	// Tìm thẻ a class title nếu là mua bán
	aTags = $('.add-more-listing').find('h4.title a.title');
    
	// split href lấy id và gắn id cho thẻ a để scroll tới
	aTags.each(function() {
		$(this).attr('id', 'b' + $(this).attr('href').split('id')[1]);
	});

	if ($('#b' + prevBlockId)[0]) {
		$('#b' + prevBlockId)[0].scrollIntoView();
		window.scrollBy(0, -250);
	}
}
