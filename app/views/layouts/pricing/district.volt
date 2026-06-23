{% include 'layouts/pricing/header.volt' %}
{% if(haveResultData) %}
    <script src="https://maps.googleapis.com/maps/api/js?key={{ keysGoogle }}&libraries=places" async defer></script>
{% endif %}
<script>
	var channelTypes = {{ channelTypes | json_encode }};
	var districtId = {{ pageSEO.districtId }};
    var districtSlug = "{{ pageSEO.districtSlug }}";
	var districtLatitude = {{ pageSEO.districtLatitude }};
	var districtLongitude = {{ pageSEO.districtLongitude }};
    var haveResultData = {{ haveResultData }};
</script>

<section id="banner" class="s-o-4" style='background-image: url("/assets/modules/landingpages-mkt/pricing/pc/images/heading-1.jpg");'>
	<div class="container ">
		<div class="divtext">
            <h1 class="title-head">GIÁ NHÀ ĐẤT {{ pageSEO.districtName }}</h1>
			<div class="date-update">Đã cập nhật thông tin ngày <span class="date b">{{ date('d/m/Y') }}</span></div>
		</div>
	</div>
</section>
<!-- filter -->
<section class="sec-filter">
	<div class="container">
		<div class="box-shadow">
			<div class="">
				<div class="row">
					<div class="col-6 col-md-3">
						<div class="title">Thành phố</div>
						<select id="select-city" title="Chọn TP" name="select_city" class="selectpicker" data-live-search="true" data-hide-disabled="true" data-actions-box="true" data-count-selected-text="Đã chọn" data-selected-text-format="count>1">
							<option value="1" selected>Hồ Chí Minh</option>
						</select>
					</div>
					<div class="col-6 col-md-3">
						<div class="title">Quận</div>
						<select id="select-district" title="Tất cả quận huyện" name="select_district" class="selectpicker" data-live-search="true" data-hide-disabled="true" data-actions-box="true" data-count-selected-text="Đã chọn" data-selected-text-format="count>1">
							<option value="" data-district_id="">Tất cả quận huyện</option>
							{% for index, district in locations if index > 0 %}
                                <option {{ pageSEO.districtId == district.id ? 'selected' : '' }} value="{{ district.id }}" data-district_id="{{ district.id }}">{{ district.name }}</option>
                            {% endfor %}
						</select>
					</div>
					<div class="col-6 col-md-3">
						<div class="title">Đường</div>
                        <select id="select-street" {{s_wards|length==0 ? 'disabled="disabled"' : ''}} title="Tất cả đường" name="select_street" class="selectpicker" data-live-search="true" data-hide-disabled="true" data-actions-box="true" data-count-selected-text="Đã chọn" data-selected-text-format="count>1">
							<option value="">Tất cả đường</option>
                            {% for ward in s_wards %}
                                <option value="{{ ward.streetIds }}">{{ ward.streetName }}</option>
                            {% endfor %}
                        </select>
					</div>
					<div class="col-6 col-md-3">
						<div class="title"></div>
						<button id="btn-search" class="btn">Tìm kiếm</button>
					</div>
				</div>
			</div>
		</div>
	</div>
</section>
{% if(haveResultData) %}
    <section class="sec-info">
        <div class="container">
            <h2 class=" cl3">Giá nhà đất {{ pageSEO.districtName }} tháng {{ date('m/Y') }}</h2>
            <div class="row grid-space-20 list-item">
                <div class="col-lg-3">
                    <div class="item-total">
                        <div class="title">Tỉ suất sinh lợi <br/><span class="sub-title">(Từ hoạt động cho thuê)</span></div>
                        <div class="content">
                            <div class="row grid-space-0">
                                <div class="col-4">
                                    <div class="t1">
                                        <div class="t2">Thấp nhất</div>
                                        <div class="t3">{{ landPrice.caprate.min }}</div>
                                    </div>
                                </div>
                                <div class="col-4">
                                    <div class="t1">
                                        <div class="t2">Trung bình</div>
                                        <div class="t3">{{ landPrice.caprate.mid }}</div>
                                    </div>
                                </div>
                                <div class="col-4">
                                    <div class="t1">
                                        <div class="t2">Cao nhất</div>
                                        <div class="t3">{{ landPrice.caprate.max }}</div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <?php 
                $a_h0_1 = ['cao nhất','trung bình','thấp nhất'];
                ?>			
                <?php for($i=1;$i<=3;$i++) { ?>
                    <div class="col-lg-3 col-md-4">
                        <div class="item">
                            <div class="title">
                                <span class="t1">Đường</span>
                                <div class="t2">Đơn giá<br><?php echo $a_h0_1[$i-1]; ?></div>
                            </div>
                            <div class="content">
                                <?php
                                    $currentClosingLevelPrice = null;
                                    if ($i === 1) {
                                        $currentClosingLevelPrice = $landPrice->closingMaxPrice;
                                    } else if ($i === 2) {
                                        $currentClosingLevelPrice = $landPrice->closingMidPrice;
                                    } else {
                                        $currentClosingLevelPrice = $landPrice->closingMinPrice;
                                    }
                                ?>
                                <span class="t1">
                                    {{ currentClosingLevelPrice.streetName }}
                                </span>
                                <div class="t2">
                                    <span class="t2-1">
                                        {{ currentClosingLevelPrice.price }}
                                    </span>	
                                    <span class="t2-2">
                                        {{ currentClosingLevelPrice.currency }}
                                    </span>	
                                </div>
                                <span class="t3 percent-medium {{ currentClosingLevelPrice.isUp ? 'up' : (currentClosingLevelPrice.compare === '0%' ? 'up' : 'down') }}">
                                    {{ currentClosingLevelPrice.compare }}
                                    <i class="icon-arrow-9"></i>
                                </span>
                            </div>
                        </div>
                    </div>	
                <?php } ?>
            </div>
        </div>
    </section>

    <section class="sec-b sec-h1 ">
        <div class="container">
            <div class="widget-content wrap-filter-chartjs">
                <h3 class="ht">
                    <span class="t1">Giá trung bình</span> theo {{ pageSEO.districtName }}
                </h3>
                <div class="wfilter items-2 clearfix">
                    <ul class="menu item-filter-3">
                        <li id="aver-type-buy" class="active" data-price="gia_ban"><span class="item-menu">Giá bán</span></li>
                        <li id="aver-type-rent" data-price="gia_thue"><span class="item-menu">Giá thuê</span></li>
                    </ul>
                    <div class="item">
                        <select id="price-aver-street" title="So sánh" name="value1" class="selectpicker item-filter-1" multiple data-hide-disabled="true" data-live-search="true" data-count-selected-text="Đã chọn" data-selected-text-format="count>1">
                            {% for ward in s_wards %}
                                {% set array = explode('_', ward.streetIds) %}
                                <option value="{{ ward.streetIds }}" {{ in_array(pageSEO.streetsHaveMostListingsInDistrict[0], array) ? 'selected' : '' }} {{ pageSEO.streetsHaveMostListingsInDistrict[1] ? (in_array(pageSEO.streetsHaveMostListingsInDistrict[1], array) ? 'selected' : '') : '' }} >{{ ward.streetName }}</option>
                            {% endfor %}
                        </select>
                    </div>
                    <div class="item">
                        <select id="price-aver-property" class="selectpicker item-filter-2" name="price_aver_property">
                            <option value="1693">Căn hộ</option>
                            <option value="1695" selected>Nhà riêng - Hẻm</option>
                            <option value="1696">Nhà riêng - Mặt tiền</option>
                            <option value="1694">Đất</option>
                        </select>
					</div>
					<div class="item item-year">
						<div class="btn-group btn-group-toggle" data-toggle="buttons">
							{% for index, channel in channelsByType %}
							<label class="btn btn-secondary{{ index === 1 ? ' active' : '' }}" onclick="changeSelCol({{ channel.id }});">
								<input type="radio" name="options" id="option-{{ channel.id }}" value="{{ channel.id }}" {{ index === 1 ? 'checked' : '' }} data-fromDate="{{ channel.fromDate }}" data-toDate="{{ channel.toDate }}"/> {{ channel.name }}
							</label>
							{% endfor %}
						</div>
					</div>
					<div class="item item-month">
						<select id="selCol" class="selectpicker">
							<option value="MONTH">Tháng</option>
							<option value="QUARTER">Quý</option>
							<option value="HALF_A_YEAR">Nửa năm</option>
						</select>
					</div>
                </div>
                <div class="wrap-chartjs-outer">
                    <div class="wrap-chartjs">
                        <div class="dv">Triệu VNĐ/m2</div>
                        <canvas class="chartContainer" width="1110" height="350">
                        </canvas>
                    </div>
                </div>
            </div>

            {% include 'layouts/pricing/_sec/ban-thue-bds' with ['averageBuys' : averageBuys, 'averageRents' : averageRents, 'totalPages' : totalPages, 'currentPage' : currentPage, 'isCity' : 0 ] %}

            <div class="sec-info4">
                <h2 class="text-center">Tiện ích {{ pageSEO.districtName }}</h2>
                <a target="_blank" class="link-utility" href="/gia-nha-dat/danh-gia-tien-ich-bds">Chi tiết về điểm</a>
                <div class="row grid-space-20 list-item">
                    <div class="col-md-4 col-lg-3">
                        <div class="item-total">
                            <div class="inner">
                                <div class="t1">Tổng điểm</div>
                                <div class="t2">{{ neighborhoodScore.total }}</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-8 col-lg-9">
                        <div class="item">
                            <div class="row">
                                <div class="col-6 col-lg-3">
                                    <div class="item2">
                                        <div class="t1">
                                            <img src="/assets/modules/landingpages-mkt/pricing/pc/images/ic-2.svg">
                                            <span class="t3">{{ neighborhoodScore.saleToStay }}</span>
                                        </div>
                                        <div class="t2">
                                            <span class="t3">Mua để ở</span>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-6 col-lg-3">
                                    <div class="item2">
                                        <div class="t1">
                                            <img src="/assets/modules/landingpages-mkt/pricing/pc/images/ic-3.svg">
                                            <span class="t3">{{ neighborhoodScore.rentToBusiness }}</span>
                                        </div>
                                        <div class="t2">
                                            <span class="t3">Mua để kinh doanh</span>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-6 col-lg-3">
                                    <div class="item2">
                                        <div class="t1">
                                            <img src="/assets/modules/landingpages-mkt/pricing/pc/images/ic-4.svg">
                                            <span class="t3">{{ neighborhoodScore.rentToStay }}</span>
                                        </div>
                                        <div class="t2">
                                            <span class="t3">Mua để cho thuê</span>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-6 col-lg-3">
                                    <div class="item2">
                                        <div class="t1">
                                            <img src="/assets/modules/landingpages-mkt/pricing/pc/images/ic-5.svg">
                                            <span class="t3">{{ neighborhoodScore.rentForOffice }}</span>
                                        </div>
                                        <div class="t2">
                                            <span class="t3">Mua để làm văn phòng</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            {% include 'layouts/pricing/_sec/map' with ["amenitiesGroups" : amenitiesGroups] %}

            {% include 'layouts/pricing/_sec/advertising' with ["advertisings" : advertisings, "index" : index, "isLast": loop.last, "title" : pageSEO.districtName ] %}

        </div>
    </section>

    {% include 'layouts/pricing/_sec/hot-listing' with ["listingsHot" : listingsHot, "index" : index, "isLast": loop.last, "title" : pageSEO.districtName, "viewAll" : viewAll ] %}

{% else %}
    <div class="container">
        <div class="bl-data">
            <h2>Chưa có dữ liệu!</h2>
            <p class="p-street">Hiện tại <b>{{ pageSEO.districtName }}</b> chưa có dữ liệu, chúng tôi sẽ cập nhật trong thời gian sớm nhất</p>
            <div class="bl-telephone">
                <div class="row">
                    <div class="col-5">
                        <p>Nếu bạn muốn được tư vấn, nhận báo giá trực tiếp, vui lòng đăng ký tại đây</p>
                    </div>
                    <div class="col-7 p-l-0">
                        <div class="row m-0 form-info form-group">
                            <div class="col-8">
                                <input type="text" name="phone" id="phone" class="form-control" placeholder="Nhập số điện thoại" />
                            </div>
                            <div class="col-4">
                                <button id="register" class="btn">ĐĂNG KÝ</button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
{% endif %}
{% include 'layouts/pricing/footer.volt' %}