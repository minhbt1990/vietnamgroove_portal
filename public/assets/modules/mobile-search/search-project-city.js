/* 
    code js xử lý riêng cho page search mobile
    Created on : Dec 26, 2019, 1:09:35 PM
    Author     : Minh Nguyen
 */
var startApp = function () {
    // if not check all, not check all child items
    if (typeof options != "undefined" && options.statusIds === '43,44') {
        $('#select-all-progress').prop('checked', true);
    }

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

    $('.view-more-listing').click(function(){
        var dataSend = dataPost;
        if (pageIndex < totalPages) {
            pageIndex++;
			App.Feature.setCookie2('pageIndex', pageIndex);
            dataSend.additional.paging.page = pageIndex;
            App.UI.showLoadding();
            console.log(pageIndex);
            
            $.ajax({
                type: "POST",
                url: '/api/render-more-listing',
                data: JSON.stringify(dataSend)
            }).success(function (response) {
                if (hasValue(response)) {
					$(".add-more-listing").append(response);
					window.scrollBy(0, 1);
                }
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
    // Xem thêm dự án
    var page_index = 1;
    $('.view-more-project').click(function(){
        var dataSend = dataPost;
        if (page_index < totalPages) {
			page_index++;
			if (pageIndex === prevPageIndex) {
				pageIndex++;
			}
			App.Feature.setCookie2('pageIndex', pageIndex);
            dataSend.additional.paging.page = page_index;
            App.UI.showLoadding();
            
            $.ajax({
                type: "POST",
                url: '/api/render-more-listing',
                data: JSON.stringify(dataSend)
            }).success(function (response) {
                if (hasValue(response)) {
					$(".add-more-project").append(response);
					window.scrollBy(0, 1);
					ResOwlSlider();
                }
                App.UI.hideLoadding();
            }).fail(function (jqXHR, ajaxOptions, thrownError) {
                page_index--;
                App.UI.hideLoadding();
            });
            if(pageIndex == totalPages){
                $('.view-mores').hide();
            }
        }
    });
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
    },5000);
    
    // Remove advance parameter
    if($.query.keys.action != undefined){
        // đang click vào các button search
        let contentId = [];
        $.each($('.item-listing.listing-card'), function(key, val){
            if(key < 4){
                contentId.push(''+$(val).data('id'));
            }
        });
        let availability = '';
        if(responeSearchBarKeys.statusProjectProgressName != null){
            if(options.typePrice == 1){
                availability = responeSearchBarKeys.statusProjectProgressName.replace("Đã hoàn thành", "for_sale");
            } else {
                availability = responeSearchBarKeys.statusProjectProgressName.replace("Đã hoàn thành", "for_rent");
            }
            availability = availability.replace("Sắp mở bán", "available_soon");
        }
        setTimeout(function(){
            fbq('track', 'Search', {
                content_type: ["home_listing", "product"],
                content_ids: contentId,
                city : 'TP Hồ Chí Minh',
                neighborhood : responeSearchBarKeys.districtName != null ? responeSearchBarKeys.districtName.replace("Q.", "Quận ").replace("H.", "Huyện ") : '',
                availability: availability,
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
