/* 
    code js xử lý riêng cho page search desktop
    Created on : Feb 14, 2020, 11:06:37 AM
    Author     : Minh Nguyen
 */
var startApp = function () {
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
    });
    // đăng ký nhận tin BĐS wa mail
    var checkValidFormEmail = function(form) {
		form.removeData('bootstrapValidator');
		form.bootstrapValidator({
			message: 'Giá trị chưa đúng',
			excluded: [':hidden'],
			feedbackIcons: {
				valid: 'glyphicon glyphicon-ok',
				invalid: 'glyphicon glyphicon-remove',
				validating: 'glyphicon glyphicon-refresh'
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
    
	$(document).on('click', '#subscribe-mail', function() {
		App.UI.showLoadding();
		$(this).prop('disabled', true);
		var curForm = $(this).closest('#thongbaoModal');
		if (!checkValidFormEmail(curForm)) {
			App.UI.hideLoadding();
			$('#subscribe-mail').prop('disabled', false);
			return false;
		}

		var dataSend = {
			name: $('#subscribeName').val(),
			email: $('#subscribeEmail').val(),
			cityId: $('.subscribeCity').val(),
			districtId: $('.subscribeDistrict').val(),
            listingTypeId: listingTypeId,
            propertyTypeId: propertyTypeId,
            formIdMailChimp: 1687
		};

		App.Feature.Post('/api/subcribe-email-news', dataSend, function(response){
			if (response.code == 200) {
				$('.form-subscribe-mail').find('input').val(null);
				App.UI.hideLoadding();
				$('body').toggleClass('showModal');
				$('#thongbaoModal').removeClass('active');
				App.UI.Done('Bạn đã đăng ký thành công');
				$('#subscribe-mail').prop('disabled', false);
			} else {
				App.UI.hideLoadding();
				$('#subscribe-mail').prop('disabled', false);
				
				if (response.code == 405) {
					App.UI.Error(response.message);
				} else {
					App.UI.Error('Có lỗi xảy ra, vui lòng thử lại');
				}
			}
		});
	});

	$("#view-list, #view-grid").on("click", () => {
		window.dispatchEvent(new Event('resize'));
	});
    
    // Remove advance parameter
    $.query = $.query.remove("advance");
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
    
    // hotjar
    setTimeout(function(){
        hj('trigger', 'vietnamgroove_category');
    },5000);
    if($('.total-result').text() > 999){
        $('.total-result').mask('#.##0', {reverse: true});
    }
};

