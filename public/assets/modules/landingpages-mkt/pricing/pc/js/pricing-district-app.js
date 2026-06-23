var map = null;
var markers = [];
var infoWindow = null;

$(document).ready(function () {
	$('#btn-search').on('click', function(){
		let url = '/app/diem-tien-ich/hcm';
		let streetId = $('#select-street').val();
		let districtId = $('#select-district').val();
		if (streetId) {
			url += '/' + App.Feature.strToUrl($('#select-district option:selected').text()) + '-' + App.Feature.strToUrl($('#select-street option:selected').text());
		} else if (districtId) {
			url += '/' + App.Feature.strToUrl($('#select-district option:selected').text());
		}
        location.href = url;
	});
    
    App.UI.inputAllowNumber(['#phone'], false);
    
    $("#register-app").click(function () {
        var curForm = $(this).closest(".form-info");
        if (!checkValidForm(curForm)) {
            return false;
        }
        let dataPost = {};
        dataPost.phone = $('#phone').val();
        let visitedList = TrackUserRoute.getVisitedList();
        if(visitedList){
            dataPost.visitList = visitedList;
        }
        console.log(dataPost);
        App.Feature.Post("/api/subscribe-phone-pricing", dataPost, function (response) {
            if(response.code == 200) {
                $('.noti-alert').show(1000);
                setTimeout(function(){
                    $('.noti-alert').hide(1000);
                },3000);
                $('#phone').val('');
            } else {
                if (response.code == 405) {
					alert(response.message);
				} else {
					alert("Có lỗi xảy ra trong quá trình ghi nhận. Bạn vui lòng liên hệ với chúng tôi để được tư vấn thêm");
				}
            }
        });
    });
    
    $('.noti-alert .close').click(function(){
        $('.noti-alert').hide(1000);
    });
    
    var checkValidForm = function (form) {
        var bootstrapValidator = form.data('bootstrapValidator');
        bootstrapValidator.validate();
        return bootstrapValidator.isValid();
    };
    
    $(".form-info").bootstrapValidator({
        message: "Giá trị chưa đúng", excluded: [":hidden"], feedbackIcons: {
            valid: "glyphicon glyphicon-ok",
            invalid: "glyphicon glyphicon-remove",
            validating: "glyphicon glyphicon-refresh"
        },
        fields: {
            phone: {
                validators: {
                    notEmpty: {
                        message: "Vui lòng nhập số điện thoại"
                    }
                    , stringLength: {
                        message: "Vui lòng nhập số điện thoại hợp lệ", min: 10, max: 10
                    }
                }
            }
        }
    });
    
    if(haveResultData){
        initInteractiveEvents();
        getNeighborhoodSearch();
        var zoom = 14;
        var arrayDistrict_13 = [2,7,8,9,12,13,14,17,18,19];
        var arrayDistrict_12 = [21,22,23];
        if(arrayDistrict_13.includes(districtId)){
            zoom = 13;
        } else if(arrayDistrict_12.includes(districtId)){
            zoom = 12;
        }
        setTimeout(function () {
            map = new google.maps.Map(document.getElementById('maps'), {
                zoom: zoom,
                center: new google.maps.LatLng(districtLatitude, districtLongitude),
                mapTypeId: google.maps.MapTypeId.ROADMAP
            });
            var kmlLayer = new google.maps.KmlLayer("https://vietnamgroove.vn/kmz/" + districtSlug + ".kmz?v=18.08.2020", {
                suppressInfoWindows: true,
                preserveViewport: true,
                map: map
            });
            reloadMapMarker();
        }, 2000);       
    }
});

const getCellContent = (data) => {
	return (data.value ?? '') +
		'<span class="percent-medium ' + (data.isUp ? 'up' : data.compare === '0%' ? 'up' : 'down') + '">' +
		data.compare + '<i class="icon-arrow-9"></i>' +
		'</span>';
};

const getDataPostAdvertising = ()  => {
	let dataPostAdvertising = {};
	dataPostAdvertising.cityId = 1;
	dataPostAdvertising.districtId = districtId;
	dataPostAdvertising.propertyTypeId = $('#advertising-property').val();
	dataPostAdvertising.listingTypeId = $('.listingtype-advertising.active').data('listingtype');
	dataPostAdvertising.hierarchyTypeId = $('#advertising-hierarchy').val();

	return dataPostAdvertising;
};

const checkValidFormSubscribeEmail = function (form) {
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
			email: {
				validators: {
					notEmpty: {
						message: 'Vui lòng nhập địa chỉ email hợp lệ'
					},
					emailAddress: {
						message: 'Vui lòng nhập địa chỉ email hợp lệ'
					}
				}
			}
		}
	});
	var bootstrapValidator = form.data('bootstrapValidator');
	bootstrapValidator.validate();
	return bootstrapValidator.isValid();
};

const initInteractiveEvents = () => {
    $('.amenities-groups').change(() => {
		getNeighborhoodSearch();
	});
};

const getNeighborhoodSearch = () => {
	let typeIds = [];
    if($('.amenities-groups').hasClass('active')){
        $('.amenities-groups.active .amenities-type').each(function () {
            if($(this).is(":checked")){
                typeIds.push(Number($(this).val()));
            }
        });
    }

	let dataPost = {
		cityId: 1,
		districtId: districtId,
		typeIds: typeIds.length ? typeIds : null,
		groupTypeIds: typeIds.length ? null : [$('.amenities-groups.active').data('groupid')]
	};
    
    setTimeout(function(){
        $.ajax({
            url: '/api/get-neighborhood-search',
            method: 'POST',
            data: JSON.stringify(dataPost),
            success: function (result) {
                if (result) {
                    $('#neighborhood-search').html(result);
                    ResOwlSlider();
                    reloadMapMarker();
                }
            },
            error: function (error) {
                console.log(error);
            }
        });
    },1000);
};

const reloadMapMarker = () => {
	if (map && typeof(neighborhoodPlaces) != 'undefined') {
		infoWindow = new google.maps.InfoWindow();
		var marker, i;
		for (let i = 0; i < markers.length; i++) {
			markers[i].setMap(null);
		}
		markers = [];

		for (let i = 0; i < neighborhoodPlaces.length; i++) {
			let neighborhoodPlace = neighborhoodPlaces[i];
			let icon = {
				url: '/assets/modules/landingpages-mkt/pricing/pc/icons-maps/' + neighborhoodPlace.icon, // url
				scaledSize: new google.maps.Size(42, 42), // scaled size
				origin: new google.maps.Point(0, 0), // origin
				anchor: new google.maps.Point(0, 0), // anchor
			};
			
			marker = new google.maps.Marker({
				position: new google.maps.LatLng(neighborhoodPlace.location.latitude, neighborhoodPlace.location.longitude),
				map: map,
				icon: icon
			});
			google.maps.event.addListener(
				marker,
				'mouseover',
				(function (marker, i) {
					return function () {
						infoWindow.setContent(getMarkerIWContent(neighborhoodPlace));
						infoWindow.open(map, marker);
					};
				})(marker, i)
			);
			google.maps.event.addListener(marker, 'mouseout', function () {
				if (infoWindow) {
					infoWindow.close();
				}
			});
			markers.push(marker);
		}
	}
};

const focusMarker = (index) => {
	let marker = markers[index];
	map.setCenter(marker.getPosition());

	infoWindow.setContent(getMarkerIWContent(neighborhoodPlaces[index]));
	infoWindow.open(map, marker);
};

const getMarkerIWContent = (neighborhoodPlace) => {
	return 
        '<div class="popup-marker">' + 
            '<div class="img-contain">' + 
                '<img src="' + (neighborhoodPlace.photo.photoUrl ?? '/assets/images/listing-no-image.png') + '" />' + 
            '</div>' + 
            '<div class="text-contain">' + 
                '<div class="title">'+ neighborhoodPlace.name +'</div>' +
                '<div class="description">'+ neighborhoodPlace.typeName +'</div>' +
                '<div class="address">'+ neighborhoodPlace.address +'</div>' +
            '</div>' + 
        '</div>'
    ;
};
