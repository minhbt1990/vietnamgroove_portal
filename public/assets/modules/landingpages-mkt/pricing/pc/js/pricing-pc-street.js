$(document).ready(function () {
    if(paging){
        $('html, body').animate({
            scrollTop: $("#paging-vicinity").offset().top - 70
        }, 2000);
    }
	$('.btnSubscribeEmail').click(function () {
		let currentForm = $(this).closest('#email-subcribe');
		if (checkValidFormSubscribeEmail(currentForm)) {
			var emailContent = $('#email-subcribe .textinput').val();
			var formEmailElm = $('.vietnamgroove-newsletter');
			var postData = {
				email: emailContent,
				formIdMailChimp: 1666
			};

			formEmailElm.addClass('show-text');
			formEmailElm.text('Vui lòng chờ...');

			$.ajax({
				type: 'POST',
				url: '/api/subcribe-email-news',
				dataType: 'json',
				contentType: 'application/json;charset=utf-8',
				data: JSON.stringify(postData),
				async: true,
				success: function (response) {
					if (response.result) {
						// success
						formEmailElm.addClass('show-text');
						formEmailElm.text('Đăng ký email thành công.');
						setTimeout(function () {
							formEmailElm.removeClass('show-text').animate({ duration: 500 });
							$('#email-subcribe .textinput').val('');
						}, 5000);
					} else {
						// fail
						formEmailElm.addClass('show-text');
						formEmailElm.text('Đã có lỗi xảy ra, bạn vui lòng thử lại');
						setTimeout(function () {
							formEmailElm.removeClass('show-text').animate({ duration: 500 });
						}, 5000);
						console.log('error', thrownError);
						console.log('error xhr', xhr);
					}
				},
				error: function (xhr, ajaxOptions, thrownError) {
					console.log(xhr);
					App.UI.hideLoadding();
					App.UI.Error('Đã có lỗi xảy ra');
				}
			});
		}
	});

	$('#select-district').change(function () {
		$('#select-street').val('');
		$('#select-street').html('');

		let districtId = $('#select-district').val();
		if (districtId) {
			$.ajax({
				url: '/api/get-streets-pricing-chart',
				method: 'POST',
				dataType: 'json',
				contentType: 'application/json;charset=utf-8',
				data: JSON.stringify({
					districtId: districtId
				}),
				success: function (result) {
					if (result && Array.isArray(result)) {
						$('#select-street').html(
							'<option value="">Tất cả đường</option>'
						);

						for (let i = 0; i < result.length; i++) {
							$('#select-street').append('<option value="' + result[i].streetIds + '">' + result[i].streetName + '</option>');
						}

						$('#select-street').attr('disabled', false);
						$('#select-street').selectpicker('refresh');
					}
				},
				error: function (error) {
					console.log(error);
				}
			});
		} else {
			$('#select-street').attr('disabled', true);
		}

		$('#select-street').selectpicker('refresh');
	});

	$('#btn-search').click(function () {
		let url = '/gia-nha-dat/hcm';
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
    
    $("#register").click(function () {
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
                alert('Thao tác thành công');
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

	let dataPostNeighborListing = {};
	dataPostNeighborListing.cityId = cityId;
	dataPostNeighborListing.districtId = districtId;
	dataPostNeighborListing.streetIds = streetIds.split('_');

	$('#bl-neighbor-listing').DataTable({
		serverSide: true,
		scrollX: true,
		autoWidth: false,
		destroy: true,
		lengthChange: false,
		searching: false,
		ordering: false,
		bInfo: false,
		order: [],
		language: {
			paginate: {
				previous: '<',
				next: '>'
			}
		},
		ajax: function (data, callback, settings) {
			$.post(
				'/api/get-neighbor-listing-pricing-chart',
				{
					page: (data.start / data.length) + 1,
					length: data.length,
					dataPost: dataPostNeighborListing
				},
				function (res) {
					let data = JSON.parse(res);
					callback({
						recordsTotal: data.totalItems,
						recordsFiltered: data.totalItems,
						data: data.list.map((x) => {
							let arr = [];
                            let arr1 = {
                                districtName: x.districtName,
                                streetName: x.streetName
                            };
							arr.push(arr1);
							arr.push(x.wardName);
							arr.push(x.midSalePrice);
							arr.push(x.midRentPrice);
							return arr;
						})
					});
				}
			);
		},
		columnDefs: [
            {
				render: function (data) {
					let url = '/gia-nha-dat/hcm';
                    url += '/' + App.Feature.strToUrl(data.districtName) + '-' + App.Feature.strToUrl(data.streetName);
                    return ('<a href="'+ url +'">'+data.streetName+'</a>');
				},
				targets: 0
			},
			{
				render: function (data) {
					return getCellContent(data);
				},
				targets: 2
			},
			{
				render: function (data) {
					return getCellContent(data);
				},
				targets: 3
			}
		]
	});
    if(haveResultData){
        initInteractiveEvents();
        drawAverageChart();
        drawCompareChart();
    }
});

const getCellContent = (data) => {
	return data.value +
		'<span class="percent-medium ' + (data.isUp ? 'up' : data.compare === '0%' ? 'up' : 'down') + '">' +
		data.compare + '<i class="icon-arrow-9"></i>' +
		'</span>';
};

const initInteractiveEvents = () => {
	$('#compare-type-buy').click(() => {
		$('#compare-property').html($('#price-aver-property-buy').html());
		$('#compare-property').val(propertyTypes[1]);
		setTimeout(() => {
			$('#compare-property').selectpicker('refresh');
		});
		$('#compare-type-rent').removeClass('active');
		$('#compare-type-buy').addClass('active');
		changeCurrencyLabel(1);

		drawCompareChart();
	});

	$('#compare-type-rent').click(() => {
		$('#compare-property').html($('#price-aver-property-rent').html());
		$('#compare-property').val(propertyTypes[1]);
		setTimeout(() => {
			$('#compare-property').selectpicker('refresh');
		});
		$('#compare-type-buy').removeClass('active');
		$('#compare-type-rent').addClass('active');
		changeCurrencyLabel(2);

		drawCompareChart();
	});

	$('#compare-property').change(() => {
		let currentProperty = $('#compare-property').val();
		changeDefaultPropertySelection(1, currentProperty);
		drawCompareChart();
	});

	$('#selCol').change(() => {
		drawAverageChart();
	});

	$('#selCol2').change(() => {
		drawCompareChart();
	});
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

const drawAverageChart = () => {
	let channelId = $("input[name=options]:checked").val();

	let dataPost = {
		cityId: 1,
		districtId: districtId,
		streetIds: streetIds.split('_').map(x => Number(x)),
		fromDate: $('#option-' + channelId).data('fromdate'),
		toDate: $('#option-' + channelId).data('todate'),
		displayType: $('#selCol').val()
	};
    setTimeout(function(){
        $.ajax({
            url: '/api/get-pricing-top-chart-street',
            method: 'POST',
            dataType: 'json',
            contentType: 'application/json;charset=utf-8',
            data: JSON.stringify(dataPost),
            success: function (result) {
                drawChartStreetPro(0, result);
            },
            error: function (error) {
                console.log(error);
            }
        });
    },1000);
};

const drawCompareChart = () => {
	let listingTypeId = $('#compare-type-buy').hasClass('active') ? 1 : 2;

	let dataPost = {
		cityId: 1,
		districtId: districtId,
		streetIds: streetIds.split('_').map(x => Number(x)),
		propertyTypeId: Number($('#compare-property').val()),
		listingTypeId: listingTypeId,
		fromDate: $('#option2-1702').data('fromdate'),
		toDate: $('#option2-1702').data('todate'),
		displayType: $('#selCol2').val(),
	};
    setTimeout(function(){
        $.ajax({
            url: '/api/get-pricing-column-chart-street',
            method: 'POST',
            dataType: 'json',
            contentType: 'application/json;charset=utf-8',
            data: JSON.stringify(dataPost),
            success: function (result) {	
                drawChartStreetPro(1, result, listingTypeId);
            },
            error: function (error) {
                console.log(error);
            }
        });
    },2000);
};

const changeSelCol = (id) => {
	$('#selCol').html($('#selCol-' + id).html());
	$('#selCol').selectpicker('refresh');
	setTimeout(() => {
		drawAverageChart();
	});
};
