<script type="text/javascript">
    var options = {{ options|json_encode }};
    var dataPost= {{ dataPost|json_encode }};
    var totalPages = {{ totalPages }};
    var responeSearchBarKeys = {{ responeSearchBarKeys|json_encode }};
</script>
<!-- breabbrumb -->
<div class="sec-breadcrumbs" >
    <div class="container">
        <div class="breadcrumbs">
            {% for index,item in breadcrumbs %}
                {% if !loop.first %}
                    <a class="item" href="{{ item['href'] }}"> {{ item['text'] }} </a>
                {% else %}
                    <span class="item">{{ item['text'] }} </span>
                {% endif %}
            {% endfor %}
        </div>
    </div>
</div>

{% include 'indexnew/modal-pc/_search_on_top.volt' %}

<main id="main" class="sec-tb page-listing search-page-listing list">
    {% if(bannerCms.status) %}
        <!--banner-->
        {% for index, banner in bannerCms.dataDesktop if index == 0 %}
            <div class="bl-banner-search">
                {% if(banner.areas[0].link) %}
                    <a target="_blank" href="{{ banner.areas[0].link }}">
                        <img class="img-banner" src="{{ banner.image }}" alt="{{ banner.alt|default('vietnamgroove') }}" />
                    </a>
                {% else %}
                    <img class="img-banner" src="{{ banner.image }}" alt="{{ banner.alt|default('vietnamgroove') }}" />
                {% endif %}
            </div>
        {% endfor %}
    {% endif %}
    {% if (total > 0) %}
        <div class="container">
            <div class="row row-result">
				<div class="col-md-12">
                    <div class="bl-result-search">
                        <div class="row">
                            <div class="col-md-12 col-padding">
                                {% if(pageInfo.wardId != 0) %}
                                    {% if(options.streetIds and listings[0].streetId) %}
                                        {% set where = listings[0].streetName ~ ', ' ~ pageInfo.wardShortName ~ ', ' ~  pageInfo.districtName ~ ', TP.HCM' %}
                                    {% else %}
                                        {% set where = pageInfo.wardShortName ~ ', ' ~  pageInfo.districtName ~ ', TP.HCM' %}
                                    {% endif %}
                                {% elseif (pageInfo.wardId == 0 and pageInfo.districtId != 0) %}
                                    {% if(options.streetIds and listings[0].streetId) %}
                                        {% set where = listings[0].streetName ~ ', ' ~  pageInfo.districtName ~ ', TP.HCM' %}
                                    {% else %}
                                        {% set where = pageInfo.districtName ~ ', TP.HCM' %}
                                    {% endif %}
                                {% else %}
                                    {% set where = 'TP.HCM' %}
                                {% endif %}
                                <h1 class="h1-title">
                                    <span class="ht1 efch-1 ef-img-l">{{ listingTypeIdSearch == 1 ? 'Mua bán' : 'Cho thuê' }} {{ propertyTypeName|lower }}</span> <span>{{ where }}</span>
                                </h1>
                            </div>
                            <div class="col-md-9 col-padding">
                                <h2 class="p-number">
                                    Có <strong class="total-result"> {{ total }} </strong> BĐS phù hợp với tìm kiếm của bạn
                                </h2>
                            </div>
                            <div class="col-md-3 col-padding">
                                <div class="group-header">
                                   <div class="dropdown dropdown-sort sort">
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
                                    {% if(listingTypeIdSearch == 1 or listingTypeIdSearch == 2) %}
                                        <a id="view-list" class="item list type-view {{ control_search == 'list' ? 'active' : '' }}" data-show="2"><i class="ic ic-list"></i></a>
                                        <a id="view-grid" class="item grid {{ control_search == 'grid' ? 'active' : '' }} type-view" data-show="1"><i class="ic ic-grid"></i></a>
                                    {% endif %}
                                </div>
                            </div>
                        </div>
                    </div>
					<!-- mua/thuê -->
					<div id="view-as-grid" class="row list-layout-0 list-item" {{ control_search == 'list' ? 'style="display:none"' : '' }}>
						{% for index, listing in listings %}
							{% include 'indexnew/_listing_block_grid' with ["listing" : listing, "index" : index, "isLast": loop.last, 'type':'search'] %}
						{% endfor %}
					</div>
					<div id="view-as-list" class="row list-layout-1 list-layout-1-2" {{ control_search == 'grid' ? 'style="display:none"' : '' }}>
						{% for index, listing in listings %}
							{% include 'indexnew/_listing_block_list' with ["listing" : listing, "index" : index, "isLast": loop.last, 'type':'search'] %}
						{% endfor %}
					</div>

                    <!-- paging -->
                    <div class="pages">
                        {% if (totalPages > 1) %}
							<ul class="page-numbers">
								<li class="{{ currentPage <= 1 ? 'hidden' : '' }}">
									<a class="prev page-numbers" href="{{ renderPage(currentPage - 1) }}">
										<i class="icon-arrow-2 ix"></i>
									</a>
								</li>
								{{ renderPageLink(currentPage, totalPages, null) }}
								<li class="{{ currentPage == totalPages ? 'hidden' : '' }}">
									<a class="next page-numbers" href="{{ renderPage(currentPage + 1) }}">
										<i class="icon-arrow-2"></i>
									</a>
								</li>
							</ul>
                        {% endif %}
                    </div>
                </div>
                <!-- side bar -->
                <div class="col-lg-12 col-md-12 sidebar">
                    {% include 'indexnew/_find_district_by_type.volt' %}
					{% include 'indexnew/_find_ward_by_type.volt' %}
					{% include 'indexnew/_find_street_by_type.volt' %}
                </div>
            </div>
            <!--Dự án bđs phổ biến-->
            <div class="col-lg-12 col-md-12 col-padding listing-popular">
                <div class="bl-title-readmore">
                    <h2 class="h1-title">DỰ ÁN BẤT ĐỘNG SẢN PHỔ BIẾN</h2>
                    <button class="btn btn-readmore"><a href="/du-an-noi-bat" title="Xem tất cả">Xem tất cả</a></button>
                </div>
                <div class="row bl-listing-popular owl-carousel s-nav" data-res="3,2,1" paramowl="margin=20">
                    {% for index, listing in popularProjects %}
                        <div class="col-md-4 col-padding">
                            {% include 'indexnew/_project_popular.volt' %}
                        </div>
                    {% endfor %}
                </div>
            </div>
        </div>
    {% else %}
        <div class="container">
            <div class="sec-result-none sec-b" >
                <h1>không có kết quả tìm kiếm phù hợp !</h1>
            </div>
            {% if listings|length > 0 %}
            <div class="col-lg-12 col-md-12 sec-result-empty">
                <div class="bl-result-search">
                    <div class="row">
                        <div class="col-md-12 col-padding">
                            <h1 class="h1-title">
                                <span class="ht1 efch-1 ef-img-l">Gợi ý dành cho bạn</span>
                            </h1>
                        </div>
                        <div class="col-md-9 col-padding">
                            <h2 class="p-number">
                                Gợi ý BĐS có thể bạn quan tâm!
                            </h2>
                        </div>
                        <div class="col-md-3 col-padding">
                            <div class="group-header">
                                <div class="dropdown dropdown-sort sort">
                                    <button class="btn-select dropdown-toggle" type="button" id="dropdown-sort-menu" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">Sắp xếp</button>
                                    <div class="dropdown-menu" aria-labelledby="dropdown-sort-menu">
                                        <ul class="ul-check-radio i-radio">
                                            <li>
                                                <input type="radio" id="sort0" name="sort" class="" value="0" data-text="Sắp xếp">
                                                <label for="sort0">Mặc định</label>
                                            </li>
                                            <li>
                                                <input type="radio" id="sort1" name="sort" class="" value="5" data-text="Mới nhất">
                                                <label for="sort1">Mới nhất</label>
                                            </li>
                                            <li>
                                                <input type="radio" id="sort2" name="sort" class="" value="6" data-text="Cũ nhất">
                                                <label for="sort2">Cũ nhất</label>
                                            </li>
                                            <li>
                                                <input type="radio" id="sort3" name="sort" class="" value="7" data-text="Từ A - Z">
                                                <label for="sort3">Từ A - Z</label>
                                            </li>
                                            <li>
                                                <input type="radio" id="sort4" name="sort" class="" value="8" data-text="Từ Z - A">
                                                <label for="sort4">Từ Z - A</label>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                {% if(listingTypeIdSearch == 1 or listingTypeIdSearch == 2) %}
                                    <a id="view-list" class="item list type-view {{ control_search == 'list' ? 'active' : '' }}" data-show="2"><i class="ic ic-list"></i></a>
                                    <a id="view-grid" class="item grid {{ control_search == 'grid' ? 'active' : '' }} type-view" data-show="1"><i class="ic ic-grid"></i></a>
                                {% endif %}
                            </div>
                        </div>
                    </div>
                </div>
                <div id="view-as-grid" class="row list-layout-0 list-item" {{ control_search == 'list' ? 'style="display:none"' : '' }}>
                    {% for index, listing in listings %}
                        {% include 'indexnew/_listing_block_grid' with ["listing" : listing, "index" : index, "isLast": loop.last, 'type':'search'] %}
                    {% endfor %}
                </div>
                <div id="view-as-list" class="row list-layout-1 list-layout-1-2" {{ control_search == 'grid' ? 'style="display:none"' : '' }}>
                    {% for index, listing in listings %}
                        {% include 'indexnew/_listing_block_list' with ["listing" : listing, "index" : index, "isLast": loop.last, 'type':'search'] %}
                    {% endfor %}
                </div>
            </div>
            {% endif %}
            <div class="col-lg-12 col-md-12 sidebar">
                {% include 'indexnew/_find_district_by_type.volt' %}
                {% include 'indexnew/_find_ward_by_type.volt' %}
                {% include 'indexnew/_find_street_by_type.volt' %}
            </div>
            <!--Dự án bđs phổ biến-->
            <div class="col-lg-12 col-md-12 col-padding listing-popular">
                <div class="bl-title-readmore">
                    <h2 class="h1-title">DỰ ÁN BẤT ĐỘNG SẢN PHỔ BIẾN</h2>
                    <button class="btn btn-readmore"><a href="/du-an-noi-bat" title="Xem tất cả">Xem tất cả</a></button>
                </div>
                <div class="row bl-listing-popular owl-carousel s-nav" data-res="3,2,2,1" paramowl="margin=20">
                    {% for index, listing in popularProjects %}
                        <div class="col-md-4 col-padding">
                            {% include 'indexnew/_project_popular.volt' %}
                        </div>
                    {% endfor %}
                </div>
            </div>
        </div>
    {% endif %}
</main>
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
                <a id="remove-list-compare" class="a-remove">XÓA DANH SÁCH</a>
            </div>
        </div>
    </div>
</div>

{% include 'indexnew/modal-pc/modal-thongbao.volt' %}
