{% include 'layouts/pricing/header.volt' %}
<script>
	var channelTypes = {{ channelTypes | json_encode }};
    var cityId = {{ pageSEO.cityId }};
    var districtId = {{ pageSEO.districtId }};
    var streetIds = "{{ pageSEO.streetIds }}";
    var paging = {{ paging }};
    var haveResultData = {{ haveResultData }};
</script>

<section id="banner" class="s-o-4" style='background-image: url("/assets/modules/landingpages-mkt/pricing/pc/images/heading-1.jpg");'>
	<div class="container ">
		<div class="divtext">
			<h1  class="title-head">GIÁ NHÀ ĐẤT <br>{{ pageSEO.streetName }} {{ pageSEO.districtName }}</h1>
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
                                <option value="{{ ward.streetIds }}" {{ pageSEO.streetIds == ward.streetIds ? 'selected' : '' }} >{{ ward.streetName }}</option>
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
    <!-- LandPrice -->
    <section class=" sec-info">
        <div class="container">
            <h2 class=" cl3">Giá nhà đất {{ pageSEO.streetName }} tháng {{ date('m/Y') }}</h2>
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
                                <span class="t1">{{ currentClosingLevelPrice.streetName }}</span>
                                <div class="t2">
                                    <span class="t2-1">{{ currentClosingLevelPrice.price }}</span>
                                    <span class="t2-2">{{ currentClosingLevelPrice.currency }}</span>
                                </div>
                                <span class="t3 percent-medium {{ currentClosingLevelPrice.isUp ? 'up' : (currentClosingLevelPrice.compare === '0%' ? 'up' : 'down') }}">{{ currentClosingLevelPrice.compare }}
                                    <i class="icon-arrow-9"></i>
                                </span>
                            </div>
                        </div>
                    </div>
                <?php } ?>
            </div>
        </div>
    </section>
    <!-- Xu thế giá bán + Giá trung bình + chart đứng -->
    <section class="sec-b sec-d4">
        <div class="container">
            <!-- chart top -->
            <div class="widget-content wrap-filter-chartjs">
                <h3 class="ht bd">
                    <span class="t1">Xu thế giá bán</span>
                </h3>

                <div class="wfilter items-2 clearfix">
                    <div class="item hidden">
                        <select id="price-aver-property" name="value1" class="item-filter-1" multiple data-hide-disabled="true" data-count-selected-text="Đã chọn" data-selected-text-format="count>1">
                            <option value="1694" selected>Đất</option>
                            <option value="1695" selected>Nhà riêng - Hẻm</option>
                            <option value="1696" selected>Nhà riêng - Mặt tiền</option>
                            <option value="1693" selected>Căn hộ</option>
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
                        <canvas class="chartContainer" width="1110" height="350"></canvas>
                    </div>
                </div>
            </div>

            <div class="row list-item row-2">
                <!-- Giá trung bình -->
                <div class="col-md-6 col-lg-5">
                    <div class="widget-content">
                        <h3 class="ht bd"> <span class="t1">Đơn giá trung bình</span> </h3>

                        <div class="row sec-info3 center">
                            <div class="col-6">
                                <div class="item-total">
                                    <div class="t1">Giá bán</div>
                                    <div class="t2">{{ averageStreets.midSalePrice.value }}</div>
                                    <div class="t3">triệu VNĐ/m2</div>
                                    <span class="percent-medium {{ averageStreets.midSalePrice.isUp ? 'up' : (averageStreets.midSalePrice.compare === '0%' ? 'up' : 'down') }}">{{ averageStreets.midSalePrice.compare }} <i class="icon-arrow-9"></i></span>
                                </div>
                            </div>
                            <div class="col-6">
                                <div class="item-total">
                                    <div class="t1">Giá thuê</div>
                                    <div class="t2">{{ averageStreets.midRentPrice.value }}</div>
                                    <div class="t3">ngàn VNĐ/m2</div>
                                    <span class="percent-medium {{ averageStreets.midRentPrice.isUp ? 'up' : (averageStreets.midRentPrice.compare === '0%' ? 'up' : 'down') }}">{{ averageStreets.midRentPrice.compare }} <i class="icon-arrow-9"></i></span>
                                </div>
                            </div>
                        </div>

                        <table class="table table-line">
                            <tr>
                                <th class="c1">Loại BĐS</th>
                                <th class="c4">Bán <span class="dv">(Triệu VNĐ/m2)</span></th>
                                <th class="c4">Thuê <span class="dv">(Ngàn VNĐ)</span></th>
                            </tr>
                            {% for index, typeListing in averageStreets.list %}
                                <tr>
                                    <td>{{ typeListing.propertyTypeName }}</td>
                                    <td>{{ typeListing.midSalePrice.value }}</td>
                                    <td>{{ typeListing.midRentPrice.value }}</td>
                                </tr>
                            {% endfor %}
                        </table>
                    </div>
                </div>
                <!-- So sánh giá - chart đứng -->
                <div class="col-md-6 col-lg-7">
                    <div class="widget-content wrap-filter-chartjs" data-type="bar">
                        <h3 class="ht">
                            <span class="t1">So sánh giá</span> giữa Đường và Quận
                        </h3>
                        <div class="wfilter items-2 clearfix">
                            <ul class="menu item-filter-3">
                                <li id="compare-type-buy" class="active" data-price="gia_ban"><span class="item-menu">Giá bán</span></li>
                                <li id="compare-type-rent" data-price="gia_thue"><span class="item-menu">Giá thuê</span></li>
                            </ul>

                            <div class="item hidden">
                                <select title="So sánh" name="value1" class="item-filter-1" multiple data-hide-disabled="true" data-count-selected-text="Đã chọn" data-selected-text-format="count>1">
                                    <option value="{{ pageSEO.districtId }}" selected>{{ pageSEO.districtName }}</option>
                                    <option value="{{ pageSEO.streetIds }}" selected>{{ pageSEO.streetName }}</option>
                                </select>
                            </div>
                            <div class="item">
                                <select id="compare-property" class="select_ selectpicker item-filter-2" name="value2">
                                    <option value="1693">Căn hộ</option>
                                    <option value="1695" selected>Nhà riêng - Hẻm</option>
                                    <option value="1696">Nhà riêng - Mặt tiền</option>
                                    <option value="1694">Đất</option>
                                </select>
							</div>
							<div class="item item-year">
								<div class="btn-group btn-group-toggle" data-toggle="buttons">
									<label class="btn btn-secondary active">
										<input type="radio" name="options2" id="option2-1702" value="1702" checked data-fromdate="1577232000000" data-todate="1593043200000"> 6 Tháng
									</label>
								</div>
							</div>
							<div class="item item-month">
								<select id="selCol2" class="selectpicker">
									<option value="MONTH">Tháng</option>
									<option value="QUARTER">Quý</option>
								</select>
							</div>
                        </div>

                        <div class="wrap-chartjs">
                            <div class="dv">Triệu VNĐ/m2</div>
                            <canvas class="chartContainer" width="510" height="350">
                            </canvas>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <!-- bđs nổi bật + Giá bđs lân cận -->
    <section class="sec-b sec-d4">
        <div class="container">
            <!-- bđs nổi bật -->
            {% include 'layouts/pricing/_sec/hot-listing' with ["listingsHot" : listingsHot, "index" : index, "isLast": loop.last, "title" : pageSEO.streetName, "viewAll" : viewAll ] %}
            <!-- Giá bđs lân cận -->
            <div class="widget-content">
                <h3 class="ht" id="paging-vicinity">
                    <span class="t1">Giá</span> bất động sản lân cận
                </h3>
                <div class="table-responsive">
                    <table class="datatable table table-line width-3" id="bl-neighbor-listing">
						<thead>
							<tr>
								<th class="c1">Đường</th>
								<th class="c2">Phường</th>
								<th class="c4">Giá BÁN trung bình <span class="dv">(Triệu VNĐ/m2)</span></th>
								<th class="c4">Giá THUÊ trung bình <span class="dv">(Ngàn VNĐ)</span></th>
							</tr>
						</thead>
						<tbody>
							{% for index, vicinity in vicinitys %}
								<tr>
									<td>{{ vicinity.streetName }}</td>
									<td>{{ vicinity.wardName }}</td>
									<td>{{ vicinity.midSalePrice.value }}
										<span class="percent-medium {{ vicinity.midSalePrice.isUp ? 'up' : (vicinity.midSalePrice.compare === '0%' ? 'up' : 'down') }}">{{ vicinity.midSalePrice.compare }}
											<i class="icon-arrow-9"></i>
										</span>
									</td>
									<td>{{ vicinity.midRentPrice.value }}
										<span class="percent-medium {{ vicinity.midRentPrice.isUp ? 'up' : (vicinity.midRentPrice.compare === '0%' ? 'up' : 'down') }}">{{ vicinity.midRentPrice.compare }}
											<i class="icon-arrow-9"></i>
										</span>
									</td>
								</tr>
							{% endfor %}
						</tbody>
                    </table>
                </div>
            </div>
        </div>
    </section>
{% else %}
    <div class="container">
        <div class="bl-data">
            <h2>Chưa có dữ liệu!</h2>
            <p class="p-street">Hiện tại <b>{{ pageSEO.streetName }}, {{ pageSEO.districtName }}</b> chưa có dữ liệu, chúng tôi sẽ cập nhật trong thời gian sớm nhất</p>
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