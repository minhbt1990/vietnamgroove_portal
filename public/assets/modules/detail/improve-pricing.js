//lazy bind for pricing chart
$("#tab-fluctuation>.tab-title, a[href='#tab-fluctuation']").on(
	"click",
	function () {
		if (window.chart2 || $('#tab-fluctuation').find('.entry-content').length != 0) {
			return;
		}
		App.UI.showLoadding();
		App.Feature.Post(
			"/api/get-pricing-chart-ui",
			{
				dataType: "MONTHLY",
				numberOfItem: 13,
				listingId: rlistingId,
				device: "web",
			},
			function (response) {
				App.UI.hideLoadding();
				if (!response.data) {
					return;
				}
				$("#tab-fluctuation").append(response.data.html_listing);

                if(!response.data.detail) {
                    return;
                }
				if (listingTypeId == 1 && propertyTypeId != 8) {
					//pricing chart
					var ctx = document
						.getElementById("chartContainer")
						.getContext("2d");
					var gradient = ctx.createLinearGradient(0, 0, 0, 400);
					gradient.addColorStop(0, "rgba(239, 119, 51, 0.1)");
					gradient.addColorStop(1, "rgba(255, 255, 255, 0)");
					var config = {
						type: "LineWithLine",
						data: {
							labels: response.data.detail.map((item) => {
								return item.name;
							}),
							datasets: [
								{
									backgroundColor: gradient,
									borderColor: window.chartColors.orange,
									pointBackgroundColor: window.chartColors.orange,
									data: response.data.detail.map((item) => {
										return item.price;
									}),
								},
							],
						},
						options: {
							responsive: true,
							maintainAspectRatio: true,
							legend: {
								display: false,
							},
							title: {
								// display: true,
								// text: 'Chart.js Line Chart'
							},
							tooltips: {
								displayColors: false,
								titleAlign: "center",
								bodyAlign: "center",
								backgroundColor: "white",
								borderColor: "rgba(129, 127, 127, 0.25)",
								borderWidth: 1,
								titleFontColor: "#000000",
								//labelTextColor: "#000000",
								callbacks: {
									title: function (tooltipItem, data) {
										return (
											tooltipItem[0]["value"] +
											` triệu/\u33A1`
										);
									},

									label: function (tooltipItem) {
										//debugger;
										return tooltipItem.label;
									},
									labelColor: function (context) {
										return {
											borderColor: "rgb(255, 0, 0)",
											backgroundColor: "rgb(255, 0, 0)",
										};
									},
									labelTextColor: function (context) {
										return "#7D7D7D";
									},
								},
								intersect: false,
							},
							hover: {
								mode: "nearest",
								intersect: true,
							},
							scales: {
								pointLabels: {
									fontStyle: "bold",
								},
								xAxes: [
									{
										display: true,
										gridLines: {
											drawBorder: false,
											color: "rgba(0, 0, 0, 0)",
											display: false,
										},
										scaleLabel: {
											display: false,
											//labelString: "Tháng",
										},
										pointLabels: {
											fontStyle: "bold",
										},
										ticks: {
											fontSize: 12,
											padding: 0,
											fontColor: "#000",
											fontStyle: "Bold",
											autoSkip: false,
                    						//maxRotation: 60,
                    						//minRotation: 60
										},
									},
								],
								yAxes: [
									{
										gridLines: {
											drawBorder: false,
											display: true,
										},
										scaleLabel: {
											display: false,
											labelString: "Triệu VND/m2",
										},
										ticks: {
											beginAtZero: true,
											maxTicksLimit: 4,
											stepSize: 1,
											//suggestedMax: 300,
											padding: 10,
										},
									},
								],
							},
							animation: {
								duration: 1,
							},
						},
					};
					//window.onload = function () {
					//Chart.defaults.global.defaultFontStyle = 'Bold'
					Chart.defaults.LineWithLine = Chart.defaults.line;
					Chart.controllers.LineWithLine = Chart.controllers.line.extend(
						{
							draw: function (ease) {
								Chart.controllers.line.prototype.draw.call(
									this,
									ease
								);
								if (
									this.chart.tooltip._active &&
									this.chart.tooltip._active.length
								) {
									var activePoint = this.chart.tooltip
											._active[0],
										ctx = this.chart.ctx,
										x = activePoint.tooltipPosition().x,
										topY = this.chart.legend.bottom,
										bottomY = this.chart.chartArea.bottom;
									// draw line
									ctx.save();
									ctx.beginPath();
									ctx.moveTo(x, topY);
									ctx.lineTo(x, bottomY);
									ctx.lineWidth = 1;
									ctx.setLineDash([10, 10]),
										(ctx.strokeStyle = "#333"),
										ctx.stroke();
									ctx.restore();
								}
							},
						}
					);
					window.chart2 = new Chart(ctx, config);
					//};

					$(".view-by")
						.unbind("click")
						.on("click", function () {
							$(this).children("input").prop("checked", true);
							$("#dropdown-sort-menu").html($(this).children("label").html());

							$("#currentTime2").html($(this).children("label").html());
							window.chart2.config.options.scales.xAxes[0].scaleLabel.labelString = $(
								this
							).html();
							
							var numberOfItem = 0;
							switch ($(this).children("input").val()) {
								case "MONTHLY":
									numberOfItem = 13;
									break;
								case "QUARTER":
									numberOfItem = 9;
									break;
								case "YEARLY":
									numberOfItem = 7;
									break;
							}
							App.UI.showLoadding();
							App.Feature.Post(
								"/api/get-pricing-chart-data",
								{
									dataType: $(this).children("input").val(),
									numberOfItem: numberOfItem,
									listingId: rlistingId,
								},
								function (response) {
									App.UI.hideLoadding();
									$("#currentTime1").html(
										response.currentTime
									);
									//$("#currentTime2").html(response.currentTime);
									$("#chart-info").html(response.label);
									$("#chart_price").html(
										response.average.price
									);
									$("#chart_percent").parent().removeClass();
									$("#chart_percent").prev().removeClass();
									$("#chart_percent").html(
										response.average.fluctuation
									);
									if (response.average.fluctuation < 0) {
										$("#chart_percent")
											.parent()
											.addClass("p-text-percent-down");
										$("#chart_percent")
											.prev()
											.addClass("arrow-down");
									} else {
										$("#chart_percent")
											.parent()
											.addClass("p-text-percent");
										$("#chart_percent")
											.prev()
											.addClass("arrow-up");
									}
									window.chart2.data.labels = [];
									window.chart2.data.labels = response.detail.map(
										(item) => {
											return item.name;
										}
									);
									window.chart2.data.datasets[0].data = [];
									window.chart2.data.datasets[0].data = response.detail.map(
										(item) => {
											return item.price;
										}
									);
									window.chart2.update();
								}
							);
						});

					$(".view-by:first").prev().prop("checked", true);
				}
			}
		);

		// if (!pricing_chart.data) {
		// 	return;
		// }
	}
);
//lazy bind for map
var map = null;
var map_full = null;
$(
	"#tab-utilities-area>.tab-title, a[href='#tab-utilities-area']"
).on("click", function () {
	if (map) {
		return;
	}

	App.UI.showLoadding();
	App.Feature.Post(
		"/api/get-amenity-ui",
		{
			device: "web",
		},
		function (response) {
			App.UI.hideLoadding();
			if (!response.data) {
				return;
			}
			$("#tab-utilities-area").append(response.data.html_amenity);

            response.data.list.map((item) => {return (`<div class="item amenity-item amenity-item-full" reference="${item.typeId}" data-id="${item.typeId}">
                <span class="">${item.nameBr}</span>
                </div>`)}).forEach(element => {
                    $("#amenity-item-list-full").append(element);
            });

			//setTimeout(function () {

			map_full = new google.maps.Map(
				document.getElementById("map-full"),
				{
					center: { lat: listingGeo[0], lng: listingGeo[1] },
					zoom: 15,
					disableDefaultUI: true,
					zoomControl: true,
					//fullscreenControl: true
				}
			);
			new google.maps.Circle({
				strokeColor: "rgba(239, 119, 51, 0.84)",
				strokeOpacity: 0.8,
				strokeWeight: 1,
				fillColor: "rgba(239, 119, 51, 0.4)",
				fillOpacity: 0.35,
				map: map_full,
				center: { lat: listingGeo[0], lng: listingGeo[1] },
				radius: 500,
			});
			function smallScreenControl(controlDiv, map_full) {
				// Set CSS for the control border.
				const controlUI = document.createElement("div");
				controlUI.style.backgroundColor = "#fff";
				controlUI.style.border = "2px solid #fff";
				controlUI.style.borderRadius = "3px";
				controlUI.style.boxShadow = "0 2px 6px rgba(0,0,0,.3)";
				controlUI.style.cursor = "pointer";
				controlUI.style.marginTop = "85px";
				controlUI.style.marginBottom = "22px";
				controlUI.style.marginRight = "20px";
				controlUI.style.textAlign = "center";
				controlUI.style.width = "40px";
				controlUI.style.height = "40px";
				controlUI.style.paddingTop = "5px";
				// controlUI.title = "Click to recenter the map";
				controlDiv.appendChild(controlUI);
				// Set CSS for the control interior.
				const controlText = document.createElement("div");
				controlText.style.color = "rgb(25,25,25)";
				controlText.style.fontFamily = "Roboto,Arial,sans-serif";
				controlText.style.fontSize = "25px";
				controlText.style.color = "#555555";
				// controlText.style.lineHeight = "38px";
				controlText.style.paddingLeft = "5px";
				controlText.style.paddingRight = "5px";
				controlText.innerHTML = '<i class="fa fa-expand"></i>';
				controlUI.appendChild(controlText);
				// Setup the click event listeners: simply set the map to Chicago.
				controlUI.addEventListener("click", () => {
					$("#maps-full-screen").modal("hide");
					$($("iframe")[$("iframe").length - 4]).parent().attr('style', 'display: block !important; z-index: 2000000000!important');
				});
			}
			const smallScreenControlDiv = document.createElement("div");
			smallScreenControl(smallScreenControlDiv, map_full);
			map_full.controls[google.maps.ControlPosition.TOP_RIGHT].push(
				smallScreenControlDiv
			);
			//small map
			map = new google.maps.Map(document.getElementById("map"), {
				center: { lat: listingGeo[0], lng: listingGeo[1] },
				zoom: 15,
				disableDefaultUI: true,
				zoomControl: true,
				//fullscreenControl: true
			});
			new google.maps.Circle({
				strokeColor: "rgb(255, 159, 64)",
				strokeOpacity: 0.8,
				strokeWeight: 1,
				fillColor: "rgb(255, 159, 64)",
				fillOpacity: 0.35,
				map,
				center: { lat: listingGeo[0], lng: listingGeo[1] },
				radius: 500,
			});
			function fullScreenControl(controlDiv, map) {
				// Set CSS for the control border.
				const controlUI = document.createElement("div");
				controlUI.style.backgroundColor = "#fff";
				controlUI.style.border = "2px solid #fff";
				controlUI.style.borderRadius = "3px";
				controlUI.style.boxShadow = "0 2px 6px rgba(0,0,0,.3)";
				controlUI.style.cursor = "pointer";
				controlUI.style.marginTop = "10px";
				controlUI.style.marginBottom = "22px";
				controlUI.style.marginRight = "10px";
				controlUI.style.textAlign = "center";
				controlUI.style.width = "40px";
				controlUI.style.height = "40px";
				controlUI.style.paddingTop = "3px";
				// controlUI.title = "Click to recenter the map";
				controlDiv.appendChild(controlUI);
				// Set CSS for the control interior.
				const controlText = document.createElement("div");
				controlText.style.color = "rgb(25,25,25)";
				controlText.style.fontFamily = "Roboto,Arial,sans-serif";
				controlText.style.fontSize = "25px";
				controlText.style.color = "#555555";
				// controlText.style.lineHeight = "38px";
				controlText.style.paddingLeft = "5px";
				controlText.style.paddingRight = "5px";
				controlText.innerHTML = '<i class="fa fa-expand"></i>';
				controlUI.appendChild(controlText);
				// Setup the click event listeners: simply set the map to Chicago.
				controlUI.addEventListener("click", () => {
					$("#maps-full-screen").modal();
					$($("iframe")[$("iframe").length - 4]).parent().attr('style', 'display: block !important; z-index: 0 !important');
				});
			}
			const fullScreenControlDiv = document.createElement("div");
			fullScreenControl(fullScreenControlDiv, map);
			map.controls[google.maps.ControlPosition.TOP_RIGHT].push(
				fullScreenControlDiv
			);

			//}, 2000);
			$(".amenity-item")
				.unbind("click")
				.on("click", function () {
					setMapOnAll(null);
					let parent_id = $(this).data("id");
					$(".amenity-item").removeClass("active");
					$(".amenity-item-full").removeClass("active");

					$(`.amenity-item[reference="${parent_id}"]`).addClass(
						"active"
					);
					$(`.amenity-item-full[reference="${parent_id}"]`).addClass(
						"active"
					);
                    
					let dataPost = {
						lat: listingGeo[0],
						long: listingGeo[1],
						parent_id: parent_id,
						device: "web",
					};
					App.UI.showLoadding();
					App.Feature.Post(
						"/api/get-list-sub-amenities",
						dataPost,
						function (response) {
							App.UI.hideLoadding();
							$("#list-sub-amenities").html(
								response.data.html_listing
							);
							$("#list-sub-amenities-2").html(
								response.data.html_listing
							);

							$(".panel-collapse").on(
								"show.bs.collapse",
								function () {
									$(this)
										.siblings(".panel-heading")
										.addClass("active");
								}
							);

							$(".panel-collapse").on(
								"hide.bs.collapse",
								function () {
									$(this)
										.siblings(".panel-heading")
										.removeClass("active");
								}
							);
							$(".amenity-sub-item").on("click", function () {
								let id = $(this).data("id");
								if ($("#maps-full-screen").is(":visible")) {
									markers_full.forEach((marker) => {
										google.maps.event.trigger(
											marker,
											"mouseout"
										);
									});
									google.maps.event.trigger(
										markers_full.filter((item) => {
											return item.amenityId == id;
										})[0],
										"click"
									);
								} else {
									markers_maps.forEach((marker) => {
										google.maps.event.trigger(
											marker,
											"mouseout"
										);
									});
									google.maps.event.trigger(
										markers_maps.filter((item) => {
											return item.amenityId == id;
										})[0],
										"click"
									);
								}
							});
							response.data.list.forEach((element) => {
								element.list.forEach((item) => {
									let icon = {
										url:
											"/assets/modules/landingpages-mkt/pricing/pc/icons-maps/" +
											item.icon, // url
										scaledSize: new google.maps.Size(
											25,
											25
										), // scaled size
										origin: new google.maps.Point(0, 0), // origin
										anchor: new google.maps.Point(0, 0), // anchor
									};
									var data =
										'<div class="">' +
                                            '<div class="block-listing-map">' +
                                                '<div class="bl-img">' +
                                                    '<img class="" src="' +
                                                    item.photo.photoUrl +
                                                    '" alt="" />' +
                                                "</div>" +
                                                '<div class="bl-info">' +
                                                    '<h3 class="h3-title">' +
                                                        item.name +
                                                    "</h3>" +
                                                    '<p class="p-info">' +
                                                        item.typeName +
                                                    "</p>" +
                                                    '<p class="p-address" style="padding-right: 0px">' +
                                                        item.address +
                                                    "</p>" +
                                                "</div>" +
                                            "</div>" +
										"</div>";
									var infowindow = new google.maps.InfoWindow(
										{
											content: data,
										}
									);
									var marker = new google.maps.Marker({
										position: {
											lat: item.location.latitude,
											lng: item.location.longitude,
										},
										map,
										icon: icon,
										draggable: false,
										amenityId: item.amenityId,
									});
									var marker_full = new google.maps.Marker({
										position: {
											lat: item.location.latitude,
											lng: item.location.longitude,
										},
										map: map_full,
										icon: icon,
										draggable: false,
										amenityId: item.amenityId,
									});
									google.maps.event.addListener(
										marker,
										"click",
										function () {
											infowindow.open(map, marker);
										}
									);
									google.maps.event.addListener(
										marker_full,
										"click",
										function () {
											infowindow.open(
												map_full,
												marker_full
											);
										}
									);
									google.maps.event.addListener(
										marker,
										"mouseover",
										function () {
											markers_maps.forEach((marker) => {
												google.maps.event.trigger(
													marker,
													"mouseout"
												);
											});
											infowindow.open(map, marker);
										}
									);
									// assuming you also want to hide the infowindow when user mouses-out
									google.maps.event.addListener(
										marker,
										"mouseout",
										function () {
											infowindow.close();
										}
									);
									google.maps.event.addListener(
										marker_full,
										"mouseover",
										function () {
											markers_full.forEach((marker) => {
												google.maps.event.trigger(
													marker,
													"mouseout"
												);
											});
											infowindow.open(map, marker_full);
										}
									);
									// assuming you also want to hide the infowindow when user mouses-out
									google.maps.event.addListener(
										marker_full,
										"mouseout",
										function () {
											infowindow.close();
										}
									);
									markers_maps.push(marker);
									markers_full.push(marker_full);
								});
							});
						}
					);
				});
			$(".amenity-item:first").trigger("click");
		}
	);
});
window.chartColors = {
	orange: "rgba(239, 119, 51, 0.84)",
};

$(document).ready(function () {
//	$("#show-map-listing").on("click", function () {
//		$("#maps-full-screen").modal();
//	});
	$(".btn.btn-register").on("click", function () {
		$("#register-tour").modal();
	});
	// event đặt lịch xem on maps
	$("#pricing-btnSendInfo").click(function () {
		var cart = Cart.getCart();
		var listingId = $("#pricing-btnSendInfo").attr("listingid");
		var isDuplicate = false;
		for (var i = 0; i < cart.fav.length; i++) {
			if (cart.fav[i].id == listingId) {
				isDuplicate = true;
			}
		}
		if (!isLogin) {
			if (cart.fav.length >= 3 && !isDuplicate) {
				$("#btnRequireLogin").click();
				return false;
			}
		}
		var curForm = $(this).closest(".form-info-pricing");
		if (!App.UI.checkValidForm(curForm)) {
			return false;
		}
		App.UI.showLoadding();
		if ($("#register-tour-request-date").val().trim()) {
			postData.date =
				moment(
					$("#register-tour-request-date").val().trim(),
					"DD/MM/YYYY HH:mm"
				).unix() * 1000;
		} else {
			postData.date = null;
		}
		//3(Đặt lịch xem)
		postData.requestTypeIds = [3];
		postData.form_type = 3;
		postData.formIdMailChimp = 1680;
		if (
			$("#register-tour-customer-name").length > 0 &&
			$("#register-tour-customer-name").val() !== ""
		) {
			postData.customerName = $("#register-tour-customer-name")
				.val()
				.trim();
		}
		if (
			$("#register-tour-customer-phone").length > 0 &&
			$("#register-tour-customer-phone").val() !== ""
		) {
			postData.customerPhone = $("#register-tour-customer-phone")
				.val()
				.trim();
		}
		if (
			$("#register-tour-customer-email").length > 0 &&
			$("#register-tour-customer-email").val() !== ""
		) {
			postData.email = $("#register-tour-customer-email").val().trim();
		}
		let visitedList = TrackUserRoute.getVisitedList();
		if (visitedList) {
			postData.visitList = visitedList;
		}
		let gaSource = App.Feature.getCookie("gaSource");
		if (gaSource) {
			postData.gaSource = gaSource;
		}
		let gaMedium = App.Feature.getCookie("gaMedium");
		if (gaMedium) {
			postData.gaMedium = gaMedium;
		}
		let gaCampaign = App.Feature.getCookie("gaCampaign");
		if (gaCampaign) {
			postData.gaCampaign = gaCampaign;
		}
		let gaId = App.Feature.getCookie("gaId");
		if (gaId) {
			postData.gaId = gaId;
		}
		let gaReferrer = App.Feature.getCookie("gaReferrer");
		if (gaReferrer) {
			postData.gaReferrer = decodeURIComponent(gaReferrer);
		}
        // source : direct if not exist source + ref
        if(gaSource == '' && gaReferrer == ''){
            postData.gaSource = 'direct';
        }
		// AT
		let campaignName = App.Feature.getCookie("_aff_network");
		let clickId = App.Feature.getCookie("_aff_sid");
		if (campaignName && clickId) {
			postData.campaignName = campaignName;
			postData.campaign = {
				campaignId: 1106,
				clickId: clickId,
			};
		}
		console.log(postData);
		var params = {
			postData: postData,
			listingId: listingId,
			cart: cart,
			isDuplicate: isDuplicate,
			curForm: curForm,
		};
		if (isLogin) {
			confirmedBookingOTPResult(params);
		} else {
			showConfirmPhoneOTPModal(
				postData.customerPhone,
				confirmedBookingOTPResult,
				params
			);
		}
	});
	// CTA
	$("#pricing-btn-more-advisor").click(function () {
		$("#register-tour").modal("hide");
		$("#pricing-popup-more-advisor").modal();
	});
	$("#pricing-btn-callback").click(function () {
		$("#register-tour").modal("hide");
		$("#pricing-popup-call-back").modal();
	});
	var checkValidFormCTAPricing = function (form) {
		form.removeData("bootstrapValidator");
		form.bootstrapValidator({
			message: "Giá trị chưa đúng",
			excluded: [":hidden"],
			feedbackIcons: {
				valid: "glyphicon glyphicon-ok",
				invalid: "glyphicon glyphicon-remove",
				validating: "glyphicon glyphicon-refresh"
			},
			fields: {
				advisor_name: {
					validators: {
						notEmpty: {
							message: "Vui lòng nhập Họ và tên"
						}
					}
				},
				advisor_phone: {
					validators: {
						notEmpty: {
							message: "Vui lòng nhập số điện thoại"
						},
						stringLength: {
							message: "Vui lòng nhập số điện thoại hợp lệ",
							min: 10,
							max: 10
						},
						checkPhone: {
							message: "Vui lòng nhập số điện thoại hợp lệ"
						}
					}
				},
				advisor_email: {
					validators: {
						emailAddress: {
							message: "Vui lòng nhập địa chỉ email hợp lệ"
						}
					}
				}
			}
		});
		var bootstrapValidator = form.data("bootstrapValidator");
		bootstrapValidator.validate();
		return bootstrapValidator.isValid();
	};
	// tư vấn thêm
	$("#pricing-submit-advisor").click(function () {
		var curForm = $(this).closest(".form-info-advisor-pricing");
		if (!checkValidFormCTAPricing(curForm)) {
			return false;
		}
		let dataPostCTA = {};
		dataPostCTA.name = $("#pricing-advisor-name").val();
		dataPostCTA.phone = $("#pricing-advisor-phone").val();
		dataPostCTA.email = $("#pricing-advisor-email").val();
        dataPostCTA.url = window.location.href;
		App.Feature.Post(
			"/api/phone-subscribe",
			dataPostCTA,
			function (response) {
				$("#pricing-popup-more-advisor").modal("hide");
				if (response.result) {
					$("#pricing-popup-thankyou").modal();
				} else {
					if (response.code == 405) {
						App.UI.Error(response.message);
					} else {
						App.UI.Error("Đã có lỗi xảy ra!");
					}
				}
			}
		);
	});
	// gọi lại cho tôi
	$("#pricing-submit-callback").click(function () {
		var curForm = $(this).closest(".form-info-callback-pricing");
		if (!checkValidFormCTAPricing(curForm)) {
			return false;
		}
		let dataPostCTA = {};
		dataPostCTA.name = $("#pricing-callback-name").val();
		dataPostCTA.phone = $("#pricing-callback-phone").val();
        dataPostCTA.url = window.location.href;
		App.Feature.Post("/api/phone-subscribe",dataPostCTA,function (response){
            $("#pricing-popup-call-back").modal("hide");
            if (response.result) {
                $("#pricing-popup-thankyou").modal();
            } else {
                if (response.code == 405) {
                    App.UI.Error(response.message);
                } else {
                    App.UI.Error("Đã có lỗi xảy ra!");
                }
            }
        });
	});
	// end cta
});
let markers_maps = [];
let markers_full = [];
// Sets the map on all markers in the array.
function setMapOnAll(map) {
	for (let i = 0; i < markers_maps.length; i++) {
		markers_maps[i].setMap(map);
	}
	for (let i = 0; i < markers_full.length; i++) {
		markers_full[i].setMap(map);
	}
}
