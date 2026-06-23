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
				device: "mobile",
			},
			function (response) {
				App.UI.hideLoadding();
				if (!response.data) {
					return;
				}
				$("#tab-fluctuation").append(response.data.html_listing);
				
				$(".bl-tooltip").mouseover(function () {
					$(this).addClass("active");
				});
				$(".bl-tooltip").mouseout(function () {
					$(this).removeClass("active");
				});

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
									// label: 'Tháng',
									backgroundColor: gradient,
									borderColor: window.chartColors.orange,
									pointBackgroundColor: window.chartColors.orange,
									data: response.data.detail.map((item) => {
										return item.price;
									}),
									//fill: false,
								},
							],
						},
						options: {
							plugins: {
								filter: {
									propagate: false,
								},
							},
							responsive: true,
							legend: {
								display: false,
							},
							title: {},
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
							events: [
								"mousemove",
								"mouseout",
								"touchmove",
								"touchend",
							],
							animation: {
								duration: 0,
							},
							hover: {
								animationDuration: 0,
								intersect: false,
							},
							scales: {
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
										stacked: true,
										ticks: {
											autoSkip: true,
											beginAtZero: true,
											maxTicksLimit: 4,
											//suggestedMax: 300,
											stepSize: 1,
											count: 4,
											padding: 10,
										},
									},
								],
							},
							iteraction: {
								intersect: false,
							},
						},
					};
					//window.onload = function () {
					var ctx = document
						.getElementById("chartContainer")
						.getContext("2d");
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
					$(".view-by").click(function () {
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
								numberOfItem = 5;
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
								$("#currentTime1").html(response.currentTime);
								$("#chart-info").html(response.label);
								$("#chart_price").html(response.average.price);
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
			device: "mobile",
		},
		function (response) {
			App.UI.hideLoadding();
			if (!response.data) {
				return;
			}

			$("#tab-utilities-area").append(response.data.html_amenity);
            response.data.list.forEach(element => {
                let html = `<li class="amenity-item amenity-item-full" reference="${element.typeId}" data-id="${element.typeId}"><input type="radio" name="sort-utilities-p"><label reference="${element.typeId}" for="sort-utilities1" data-id="${element.typeId}">${element.name}</label></li>`
                $("#amenity-item-list-full").append(html);
            });
            
            // if(!response.data.detail) {
            //     return;
            // }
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
				strokeColor: "rgb(255, 159, 64)",
				strokeOpacity: 0.8,
				strokeWeight: 1,
				fillColor: "rgb(255, 159, 64)",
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
				controlUI.style.marginTop = "8px";
				controlUI.style.marginBottom = "22px";
				controlUI.style.marginRight = "8px";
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
				controlUI.style.marginTop = "8px";
				controlUI.style.marginBottom = "22px";
				controlUI.style.marginRight = "8px";
				controlUI.style.textAlign = "center";
				controlUI.style.width = "40px";
				controlUI.style.height = "40px";
				controlUI.style.paddingTop = "4px";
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
				});
			}
			const fullScreenControlDiv = document.createElement("div");
			fullScreenControl(fullScreenControlDiv, map);
			map.controls[google.maps.ControlPosition.TOP_RIGHT].push(
				fullScreenControlDiv
			);
			//}, 2000);

            

			let this_menity_item = null;
			$(".amenity-item").on("click", function () {

				this_menity_item = this;
				setMapOnAll(null);
				setMapOnAllFull(null);
				let parent_id = $(this).data("id");
                //let amenity_el = $(`.amenity-item[reference="${parent_id}"]`);

                $(`.amenity-item[data-id="${parent_id}"]`)
					.children()
					.prop("checked", true);

                $(`.amenity-item-full[data-id="${parent_id}"]`)
					.children()
                    .prop("checked", true);

				$("#dropdown-sort-menu-2").html($(this).children("label").html());
				$("#dropdown-sort-menu-3").html($(this).children("label").html());

				// $(`.amenity-item-full[reference="${parent_id}"]`)
				// 	.prev()
				// 	.prop("checked", true);

				let dataPost = {
					lat: listingGeo[0],
					long: listingGeo[1],
					parent_id: parent_id,
					device: "mobile",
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
						$(".amenity-sub-item").on("click", function () {
							let id = $(this).data("id");
							$(".amenity-sub-item").css({
								border: "1px solid #FFFFFF",
							});
							$(`.amenity-sub-item[reference="${id}"]`).css({
								border: "1px solid #155AA9",
							});
							setMapOnAll(null);
							setMapOnAllFull(null);
							if (id == 0) {
								$(".amenity-sub-item").css({
									border: "1px solid #155AA9",
								});
								//setMapOnAllFull(map_full);
								//setMapOnAll(map);
								$(this_menity_item).trigger("click");
							} else {
								markers_full
									.filter((item) => {
										return item.typeId == id;
									})
									.forEach((element) => {
										element.setMap(map_full);
									});
								markers_maps
									.filter((item) => {
										return item.typeId == id;
									})
									.forEach((element) => {
										element.setMap(map);
									});
							}
						});
						response.data.list.forEach((element) => {
							element.list.forEach((item) => {
								let icon = {
									url:
										"/assets/modules/landingpages-mkt/pricing/pc/icons-maps/" +
										item.icon, // url
									scaledSize: new google.maps.Size(25, 25), // scaled size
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
									// '<span class="sp-close"><i class="ic ic-close"></i></span>' +
									'<h3 class="h3-title">' +
									item.name +
									"</h3>" +
									'<p class="p-info">' +
									item.typeName +
									"</p>" +
									'<p class="p-address" style="padding-right: 0px">' +
									item.address +
									"</p>" +
									// '<p class="p-km-mi">' +
									// '<span class="sp-mi"><i class="ic ic-moto"></i> 11 phút</span>' +
									// '<span class="sp-km">1.5 km</span>' +
									// '</p>' +
									"</div>" +
									"</div>" +
									"</div>";
								var infowindow = new google.maps.InfoWindow({
									content: data,
								});
								var marker = new google.maps.Marker({
									position: {
										lat: item.location.latitude,
										lng: item.location.longitude,
									},
									map,
									icon: icon,
									draggable: false,
									amenityId: item.amenityId,
									typeId: item.typeId,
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
									typeId: item.typeId,
								});
								google.maps.event.addListener(
									marker,
									"click",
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
									"click",
									function () {
										markers_full.forEach((marker) => {
											google.maps.event.trigger(
												marker,
												"mouseout"
											);
										});
										infowindow.open(map_full, marker_full);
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
	$(".bl-tooltip").mouseover(function () {
		$(this).addClass("active");
	});
	$(".bl-tooltip").mouseout(function () {
		$(this).removeClass("active");
	});
});
let markers_maps = [];
let markers_full = [];
// Sets the map on all markers in the array.
function setMapOnAll(map) {
	for (let i = 0; i < markers_maps.length; i++) {
		markers_maps[i].setMap(map);
	}
}
function setMapOnAllFull(map) {
	for (let i = 0; i < markers_full.length; i++) {
		markers_full[i].setMap(map);
	}
}
