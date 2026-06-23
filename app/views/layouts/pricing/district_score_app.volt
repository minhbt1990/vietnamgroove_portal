{% include 'layouts/pricing/header_app.volt' %}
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

<div class="sec-info4">
    <section class="sec-filter-app">
        <div class="col-12">
            <div class="title">Thành phố</div>
            <select id="select-city" title="Chọn TP" name="select_city" class="selectpicker" data-live-search="true" data-hide-disabled="true" data-actions-box="true" data-count-selected-text="Đã chọn" data-selected-text-format="count>1">
                <option value="1" selected>Hồ Chí Minh</option>
            </select>
        </div>
        <div class="col-12">
            <div class="title">Quận</div>
            <select id="select-district" title="Tất cả quận huyện" name="select_district" class="selectpicker" data-live-search="true" data-hide-disabled="true" data-actions-box="true" data-count-selected-text="Đã chọn" data-selected-text-format="count>1">
                <option value="" data-district_id="">Tất cả quận huyện</option>
                {% for index, district in locations if index > 0 %}
                    <option {{ pageSEO.districtId == district.id ? 'selected' : '' }} value="{{ district.id }}" data-district_id="{{ district.id }}">{{ district.name }}</option>
                {% endfor %}
            </select>
        </div>
        <div class="col-12">
            <button id="btn-search" class="btn btn-search">Khám phá</button>
        </div>
    </section>
    
    <h2 class="text-center">Tiện ích {{ pageSEO.districtName }}</h2>
    <div class="row grid-space-20 list-item item-maps-app">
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
<div class="maps-app">
    {% include 'layouts/pricing/_sec/map' with ["amenitiesGroups" : amenitiesGroups] %}
</div>

<!-- Loại hình bđs: khi change tab Giá bán/Giá thuê -->
<select id="price-aver-property-buy" class="hidden">
    <option value='1693'>Căn hộ</option>
    <option value="1695" selected>Nhà riêng - Hẻm</option>
    <option value="1696">Nhà riêng - Mặt tiền</option>
    <option value="1694">Đất</option>
</select>
    
<select id="price-aver-property-rent" class="hidden">
    <option value="1693">Căn hộ</option>
    <option value="1695" selected>Nhà riêng - Hẻm</option>
    <option value="1696">Nhà riêng - Mặt tiền</option>
</select>
</div> <!--End #wrapper-->

{% for channel in channelsByType %}
    <select id="selCol-{{ channel.id }}" class="hidden">
        {% for index, child in channel.childs %}
        <option value="{{ child.code }}" {{ index === 0 ? 'selected' : '' }}>{{ child.name }}</option>
        {% endfor %}
    </select>
{% endfor %}

<style>
	
	@media only screen and (max-width: 767px){

		.wrap-chartjs{
			padding: 5px;
		}
		canvas.chartContainer{
			height: 400px;
		}
	}


</style>
{% if(haveResultData) %}
    <script type='text/javascript' src='/assets/modules/landingpages-mkt/pricing/pc/js/chart.js'></script> 
    <script type="text/javascript" src="/assets/modules/landingpages-mkt/pricing/pc/js/pricing_owl.js"></script>
{% endif %}
<script type='text/javascript' src='/assets/modules/landingpages-mkt/pricing/pc/js/bootstrap.min.js'></script>
<script type="text/javascript" src="/assets/modules/landingpages-mkt/pricing/pc/js/bootstrap-select/bootstrap-select.min.js"></script>   
<script type='text/javascript' src='/assets/modules/landingpages-mkt/pricing/pc/js/owl.carousel.min.js'></script> 
<script type='text/javascript' src='/assets/modules/landingpages-mkt/pricing/pc/js/script.js'></script>
<script type='text/javascript' src='/assets/modules/landingpages-mkt/pricing/pc/js/jquery.dataTables.min.js'></script>
<script type="text/javascript" src="/assets/modules/landingpages-mkt/pricing/pc/js/pricing-district-app.js"></script>


</body></html>
