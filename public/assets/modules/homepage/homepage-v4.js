var startApp = function () {
    // xem all bđs nổi bật
    $('.view-all-districts').click(function(){
        let url = $('.item-district.active').data('href');
        location.href = url;
    });
	
	// xem all bđs mua
	$('.view-all-buy-items').click(function(){
		let url = $('.item-district-buy.active').data('href');
		location.href = url;
	});

	// danh sách bđs mua theo quận
    $('.item-district-buy').click(function(){
        $('.item-district-buy').removeClass('active');
        $(this).addClass('active');
        App.UI.showLoadding();
        var dataPost = {
			districtId: $(this).data('district_id'),
			listingTypeList: '1'
        };
        $.ajax({
            type: "POST",
            url: '/api/render-listing-buy-or-rent-district',
            data: JSON.stringify(dataPost)
        }).success(function (response) {
            $('#bds-buysell').html(response);
            ResOwlSlider();
            App.UI.hideLoadding();
        }).fail(function (jqXHR, ajaxOptions, thrownError) {
            App.UI.hideLoadding();
        });
    });
	
	// xem all bđs thuê
	$('.view-all-rent-items').click(function(){
		let url = $('.item-district-rent.active').data('href');
		location.href = url;
	});

	// danh sách bđs thuê theo quận
    $('.item-district-rent').click(function(){
        $('.item-district-rent').removeClass('active');
        $(this).addClass('active');
        App.UI.showLoadding();
        var dataPost = {
			districtId: $(this).data('district_id'),
			listingTypeList: '2'
        };
        $.ajax({
            type: "POST",
            url: '/api/render-listing-buy-or-rent-district',
            data: JSON.stringify(dataPost)
        }).success(function (response) {
            $('#bds-rentsell').html(response);
            ResOwlSlider();
            App.UI.hideLoadding();
        }).fail(function (jqXHR, ajaxOptions, thrownError) {
            App.UI.hideLoadding();
        });
	});
	
	$('.search-projects').click(function() {
		let selDistrict = $('#sel-district-search').val();
		if (selDistrict) {
			location.href = selDistrict;
		}
	});
    $('.find-by-key').click(function(){
        let listingTypeId = $('.search-type:checked').data('value');
        if(listingTypeId == 1){
            location.href = '/mua/nha/hcm';
        } else if (listingTypeId == 2) {
            location.href = '/thue/can-ho/hcm';
        } else {
            location.href = '/du-an/hcm';
        }

	});
	
	setTimeout(() => {
		$('.owl-carousel.type-listing').owlCarousel().trigger('refresh.owl.carousel');
	});
    setTimeout(function(){
        var carWidth = $('.type-listing .owl-stage').width() + 1;
        $('.type-listing .owl-stage').width(carWidth);
    },200);
    $.support.transition = false;
};

$(document).ready(function(){
    setTimeout(function(){
        $('.reset').trigger('click');
        //$('#select-property option:first').prop('selected',true);
    },2000);
});

const progressContainer = $('.col-progress-project');
const directionContainer = $('.col-direction');
const propertyContainer = $('.col-property');
const selectOptionsActive = 'ms-active';
$(document).mouseup(e => {
    if (!progressContainer.is(e.target) // if the target of the click isn't the container...
        && progressContainer.has(e.target).length === 0) // ... nor a descendant of the container
    {
        progressContainer.find('.' + selectOptionsActive).removeClass(selectOptionsActive);
    }
    if (!directionContainer.is(e.target) // if the target of the click isn't the container...
        && directionContainer.has(e.target).length === 0) // ... nor a descendant of the container
    {
        directionContainer.find('.' + selectOptionsActive).removeClass(selectOptionsActive);
    }
    if (!propertyContainer.is(e.target) // if the target of the click isn't the container...
        && propertyContainer.has(e.target).length === 0) // ... nor a descendant of the container
    {
        propertyContainer.find('.' + selectOptionsActive).removeClass(selectOptionsActive);
    }
});