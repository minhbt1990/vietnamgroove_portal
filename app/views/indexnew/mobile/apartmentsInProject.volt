<script type="text/javascript">
    var options = {{ options|json_encode }};
    var projectId = '{{ project.projectId }}';
    var activeIndex = {{ listingType == "thue" ? 0 : 1 }};
    var compareOrigins = {{ compares|json_encode }};
    var compareIds = {{ compareIds|json_encode }};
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
<main id="main" class="apartment-project-page">
    <div class="bl-apartment">
        <div class="bl-img">
            <a class="img" href="{{ renderLinkProject(project) }}">
                <img src="{{ defaultPhoto.link }}" alt="{{ project.projectName }}" onerror="this.src='/assets/images/Property_Default.jpg'"/>
            </a>
        </div>
        <div class="bl-info-ap">
            <h2 class="title-apartment">{{ project.projectName }}</h2>
            <div class="div-status">
                <p class="p-status">{{ project.statusName }}</p>
            </div>
            <a href="{{ renderLinkProject(project) }}" class="a-readmore-apartment">Xem chi tiết</a>
        </div>
    </div>
    <div class="bl-apartment-project">
        <div class="bl-title">
            <h1 class="h-title">Các căn hộ thuộc dự án</h1>
            <div class="dropdown dropdown-sort sort">
                <button class="btn dropdown-toggle" type="button" id="dropdown-sort-menu" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false"><i class="ic ic-sort"></i></button>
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
                    <div class="item {{ requestForRent ? 'active' : '' }}" data-type="2">
                        <span class="">Cho thuê ({{ project.numberOfListingForRent }})</span>
                    </div>
                {% endif %}
                {% if project.numberOfListingForSale > 0 %}
                    <div class="item {{ requestForSale ? 'active' : '' }}" data-type="1"><span class="">Mua bán ({{ project.numberOfListingForSale }})</span></div>
                {% endif %}
            </div>
            <div class="tab-content">
                {% if project.numberOfListingForRent > 0 %}
                    <div class="{{ requestForRent ? 'active' : '' }}">
                        <div class="tab-inner">
                            {% include "indexnew/mobile/_block_apartments_in_project" with [
                                "listings": detail_rent, 
                                "totalPages": totalPagesForRent,
                                "currentPage": requestForRent ? currentPage : 1] 
                            %}
                            <button class="btn btn-readmore" data-type="2" data-page="{{ requestForRent ? currentPage : 1 }}">
                                <a title="Xem tất cả">Xem thêm</a>
                            </button>
                        </div>
                    </div>
                {% endif %}
                {% if project.numberOfListingForSale > 0 %}
                    <div class="{{ requestForSale ? 'active' : '' }}">
                        <div class="tab-inner">
                            {% include "indexnew/mobile/_block_apartments_in_project" with [
                                "listings": detail_buy, 
                                "totalPages": totalPagesForSale,
                                "currentPage": requestForSale ? currentPage : 1
                            ] %}
                            <button class="btn btn-readmore" data-type="1" data-page="{{ requestForSale ? currentPage : 1 }}">
                                <a title="Xem tất cả">Xem thêm</a>
                            </button>
                        </div>
                    </div>
                {% endif %}
            </div>
        </div>
    </div>
    <div class="listing-popular">
        <h2 class="h1-title">Dự án lân cận</h2>
        <div class="bl-listing-popular">
            {% for index, listing in near_detail_project %}
                <div class="col-10">
                    {% include 'indexnew/_project_popular.volt' %}
                </div>
            {% endfor %}
        </div>
        <button class="btn btn-readmore"><a href="{{ renderLinkProjectDistrict(project.districtName) }}" title="">Xem thêm</a></button>
    </div>
</main>

<button class="btn-compare">So sánh <span class="num-compare">{{ compareIds|length > 0 ? (  compareIds|length ) : '0' }}</span></button>

<div class="bl-compare-listing" style="display: none;">
    <p class="p-text text-p-bottom"><i class="ic ic-warning"></i><span class="warning">{{ compareIds|length >= 2 ? 'Quý khách có thể so sánh tối đa 6 BĐS cùng lúc' : 'Chọn từ 2 BĐS trở lên để bắt đầu so sánh' }}</span></p>
    <button type="button" class="btn btn-showhide" data-toggle="modal" data-target="#modalPBottom"> <!--add class disabled-->
        <i class="ic ic-showhide"></i>
    </button>
    <button class="btn btn-compare-d {{ compareIds|length < 2 ? 'disabled' : '' }}"><i class="ic ic-compare"></i>So sánh </button>
</div>
<div class="modal fade modal-p-bottom" id="modalPBottom">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-body">
                <button type="button" class="btn-close" data-dismiss="modal"></button>
                <h3 class="h3-title">Danh sách BĐS so sánh</h3>
                <div class="bl-info-compare" style="max-height: 410px; overflow: auto; margin-bottom: 105px;">
                    {% for index, compare in compares %}
                        <div class="bl-c-listing" data-listingid="{{ compare.listingId }}" style="width: 100%">
                            <a href="" class="a-close" onclick="removeListingCompare({{compare.listingId}}); return false;"></a>
                            <div class="bl-img">
                                <img class="" src="{{ compare.img }}" alt="" />
                            </div>
                            <div class="bl-detail">
                                <h4 class="price">{{ compare.listingtypeid == 2 ? (compare.price ~ '/tháng') : compare.price }}</h4>
                                <p class="p-address"><i class="ic ic-address"></i>{{ compare.address }}</p>
                                <div class="bl-tilities">
                                    <span><i class="ic ic-bath"></i>{{ compare.bathroom }}</span>
                                    <span><i class="ic ic-bed"></i>{{ compare.bedroom }}</span>
                                    <span><i class="ic ic-acreage"></i>{{ compare.size }}</span>
                                </div>
                                {% if(compare.projectname != null) %}
                                    <p class="p-project"><a href="{{ compare.projectlink }}">{{ compare.projectname }}</a></p>
                                {% endif %}
                            </div>
                        </div>
                    {% endfor %}
                </div>
            </div>
        </div>
    </div>
</div>
                    
<!-- modal đen khi click so sánh ko cùng loại listingType -->
<div class="modal fade modal-popup modal-detail modal-black" id="popup-warning-compare" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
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