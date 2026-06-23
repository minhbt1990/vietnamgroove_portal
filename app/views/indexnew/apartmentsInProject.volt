<script type="text/javascript">
    var options = {{ options|json_encode }};
    var projectId = '{{ project.projectId }}';
    var activeIndex = {{ listingType == "thue" ? 0 : 1 }};
</script>
<div class="sec-breadcrumbs" >
	<div class="container">
		<div class="breadcrumbs">
			<a class="item" href="/">Trang chủ</a> 
            <a class="item" href="/du-an/hcm">Dự án</a>
			<span class="item">{{ project.projectName }}</span>
        </div>
	</div>
</div>
{% include 'indexnew/modal-pc/_search_on_top.volt' %}

<div class="apartment-project-page">
	<div class="container">
		<div class="bl-list-apartment">
			<h3 class="h3-title">Danh sách Căn hộ Cho Thuê thuộc Dự Án</h3>
			<div class="row row-list-apm">
				<div class="col-md-6">
					<div class="bl-img">
						<a class="img" href="{{ renderLinkProject(project) }}">
                            <img src="{{ defaultPhoto.link }}" alt="{{ project.projectName }}" onerror="this.src='/assets/images/Property_Default.jpg'"/>
						</a>
					</div>
				</div>
				<div class="col-md-6">
					<div class="bl-info-list">
						<h2 class="h2-title">{{ project.projectName }}</h2>
						<ul class="ul-info">
							<li><i class="ic ic-address"></i>{{ project.address }}</li>
							<li><i class="ic ic-acreage"></i>Quy mô: <b>{{ project.numberOfBlocks }} Block, {{ project.numberOfUnits }} căn</b></li>
							<li><i class="ic ic-investor"></i>Chủ đầu tư: <b>{{ project.investorName }}</b></li>
							<li><i class="ic ic-price"></i>
                                {% if project.minPriceSale == project.maxPriceSale %}
                                    {% if project.minPriceSale == 0 %}
                                        Giá đang cập nhật
                                    {% else %}
                                        Giá từ: <b>{{ renderPriceNotUnitRound(project.minPriceSale) }} tỷ/căn</b>
                                    {% endif %}
                                {% else %}
                                    Giá từ: <b>{{ renderPriceNotUnitRound(project.minPriceSale) }} ~ {{ renderPriceNotUnitRound(project.maxPriceSale) }} tỷ/căn</b>
                                {% endif %}
                            </li>
							<li><i class="ic ic-year"></i>Năm xây dựng: <b>{{ project.yearBuilt }}</b></li>
							<li><i class="ic ic-status"></i>Tiến độ: <b>{{ project.statusName }}</b></li>
						</ul>
						<div class="p-text">
                            {{ project.projectDescription }}
                        </div>
						<p class="p-readmore"><a href="{{ renderLinkProject(project) }}">Xem chi tiết</a></p>
					</div>
				</div>
			</div>
		</div>
		<div class="bl-apartment">
			<div class="bl-title">
				<h3 class="inline-block title-apartment">Các căn hộ thuộc dự án</h3>
				<div class="inline-block dropdown dropdown-sort sort">
				    <button class="btn-select dropdown-toggle" type="button" id="dropdown-sort-menu" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">Sắp xếp</button>
				    <div class="dropdown-menu" aria-labelledby="dropdown-sort-menu">
				        <ul class="ul-check-radio i-radio">
                            <li>
                                <input type="radio" id="sort0" name="sort" class="" value="0" data-text="Sắp xếp">
                                <label for="sort0">Mặc định</label>
                            </li>
                            <li>
                                <input type="radio" id="sort1" name="sort" class="" value="1" data-text="Giá từ thấp đến cao">
                                <label for="sort1">Giá từ thấp đến cao</label>
                            </li>
                            <li>
                                <input type="radio" id="sort2" name="sort" class="" value="2" data-text="Giá từ cao xuống thấp">
                                <label for="sort2">Giá từ cao xuống thấp</label>
                            </li>
                            <li>
                                <input type="radio" id="sort3" name="sort" class="" value="3" data-text="Diện tích từ nhỏ đến lớn">
                                <label for="sort3">Diện tích từ nhỏ đến lớn</label>
                            </li>
                            <li>
                                <input type="radio" id="sort4" name="sort" class="" value="4" data-text="Diện tích từ lớn đến nhỏ">
                                <label for="sort4">Diện tích từ lớn đến nhỏ</label>
                            </li>
				        </ul>
				    </div>
				</div>
			</div>
			<div class="cttab-v1">
                <div class="tab-menu">
                    {% if project.numberOfListingForRent > 0 %}
                        <div class="item {{ requestForRent ? 'active' : '' }}" data-type="2" data-page="{{ requestForRent ? currentPage : 1 }}">
                            <span class="">Cho thuê ({{ project.numberOfListingForRent }})</span>
                        </div>
                    {% endif %}
                    {% if project.numberOfListingForSale > 0 %}
                        <div class="item {{ requestForSale ? 'active' : '' }}" data-type="1" data-page="{{ requestForSale ? currentPage : 1 }}">
                            <span class="">Mua bán ({{ project.numberOfListingForSale }})</span>
                        </div>
                    {% endif %}
                </div>
                <div class="tab-content">
                    {% if project.numberOfListingForRent > 0 %}
                        <div class="{{ requestForRent ? 'active' : '' }}">
                            <div class="tab-inner">
                                {% include "indexnew/_block_apartments_in_project" with [
                                    "listings": detail_rent, 
                                    "totalPages": totalPagesForRent,
                                    "currentPage": requestForRent ? currentPage : 1
                                ] %}
                            </div>
                        </div>
                    {% endif %}
                    {% if project.numberOfListingForSale > 0 %}
                        <div class="{{ requestForSale ? 'active' : '' }}">
                            <div class="tab-inner">
                                {% include "indexnew/_block_apartments_in_project" with [
                                    "listings": detail_buy, 
                                    "totalPages": totalPagesForSale,
                                    "currentPage": requestForSale ? currentPage : 1
                                ] %}
                            </div>
                        </div>
                    {% endif %}
                </div>
            </div>
		</div>
		<!--Du an lan can-->
        <div class="bl-vicinity">
            <div class="bl-title">
                <h3 class="h3-title">DỰ ÁN LÂN CẬN</h3>
                <a class="btn btn-allview" href="{{ renderLinkProjectDistrict(project.districtName) }}">Xem tất cả</a>
            </div>
            <div class="row row-vicinity owl-carousel s-nav" data-res="3,2,2,1" paramowl="margin=20">
                {% for index, listing in near_detail_project %}
                    <div class="col-md-4 col-padding">
                        {% include 'indexnew/_project_popular.volt' %}
                    </div>
                {% endfor %}
            </div>
        </div>
	</div>	
</div>

<!--compare-listing-->
<div class="comparelisting">
    <button id="btn-compare" class="btn-compare">So sánh <span class="num-compare">{{ compareIds|length > 0 ? (  compareIds|length ) : '0' }}</span></button>
    <div class="bl-compare-listing" style="display: none">
        <div class="container">
            <div class="bl-text-listing">
                <p class="h4-compare">Có <span class="num-compare">{{ compareIds|length }}</span> BĐS đang được chọn để so sánh: <span class="warning">{{ compareIds|length >= 2 ? 'Quý khách có thể so sánh tối đa 6 BĐS cùng lúc' : 'Chọn từ 2 BĐS trở lên để bắt đầu so sánh' }}</span></p>
                <a id="close-modal-compare" class="a-close"><i class="ic ic-close"></i></a>
            </div>
            <div class="bl-info-compare">
                <div id="modal-lists-compare" class="div-listing">
                    {% for index, compare in compares %}
                        <div class="bl-c-listing" data-listingid="{{ compare.listingId }}">
                            <a class="a-close" onclick="removeListingCompare({{compare.listingId}}); return false;"></a>
                            <div class="bl-img">
                                <img src="{{ compare.img }}" alt="vietnamgroove" />
                            </div>
                            <div class="bl-detail">
                                <h4 class="price">{{ compare.listingtypeid == 2 ? (compare.price ~ '/tháng') : compare.price }}</h4>
                                <p class="p-address">{{ compare.address }}</p>
                                <div class="bl-tilities">
                                    <span><i class="ic ic-bath"></i>{{ compare.bathroom }}</span>
                                    <span><i class="ic ic-bed"></i>{{ compare.bedroom }}</span>
                                    <span><i class="ic ic-acreage"></i>{{ compare.size }}</span>
                                </div>
                                {% if(compare.projectname != null) %}
                                    <p class="p-project"><a class="name-project" href="{{ compare.projectlink }}">{{ compare.projectname }}</a></p>
                                {% endif %}
                            </div>
                        </div>
                    {% endfor %}
                </div>
                <div class="div-btn">
                    <button id="btn-go-compare" class="btn-compare {{ compareIds|length < 2 ? 'disabled' : '' }}"><i class="ic ic-compare"></i>So sánh</button>
                </div>
            </div>
        </div>
    </div>
</div>
<!-- modal đen khi click so sánh ko cùng loại listingType -->
<div class="modal fade modal-popup modal-detail modal-black" id="popup-warning-compare" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-contents">
            <div class="modal-body">
                <p class="p-warning">Quý khách chỉ có thể so sánh với những BĐS cùng loại</p>
                <a id="remove-list-compare" class="a-remove"
                    data-listingtypeid="" data-id="" 
                    data-img="" data-price="" 
                    data-address=""
                    data-bathroom="" data-bedroom=""
                    data-size=""
                    data-projectname="" data-projectlink=""
                >XÓA DANH SÁCH</a>
            </div>
        </div>
    </div>
</div>