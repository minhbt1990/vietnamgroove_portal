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

<main id="main" class="sec-tb page-listing search-page-listing">
    {% if (total > 0) %}
        <div class="container">
            <div class="row">
				<div class="col-lg-12 col-md-12">
                    {% if(pageInfo.wardId != 0) %}
                        {% if(options.streetIds and listings[0].streetId) %}
                            {% set where = listings[0].streetName ~ ', ' ~ pageInfo.wardName ~ ', ' ~  pageInfo.districtName ~ ', TP. Hồ Chí Minh' %}
                        {% else %}
                            {% set where = pageInfo.wardName ~ ', ' ~  pageInfo.districtName ~ ', TP. Hồ Chí Minh' %}
                        {% endif %}
                    {% elseif (pageInfo.wardId == 0 and pageInfo.districtId != 0) %}
                        {% set where = pageInfo.districtName ~ ', TP. Hồ Chí Minh' %}
                    {% else %}
                        {% set where = 'TP.HCM' %}
                    {% endif %}
                    <div class="bl-result-search result-project">
                        <div class="row">
                            <div class="col-md-12 col-padding">
                                <h1 class="h1-title">
                                    <span class="ht1 efch-1 ef-img-l">Danh sách {{ propertyTypeName|lower }}</span> BĐS <span>{{ where }}</span>
                                </h1>
                            </div>
                            <div class="col-md-9 col-padding">
                                <p class="p-number">
                                    Có <strong class="total-result">{{ total }}</strong> dự án phù hợp với tìm kiếm của bạn
                                </p>
                            </div>
                            <div class="col-md-3 col-padding">
                                <div class="group-header dropdown-small">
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
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- dự án -->
					<div class="row list-duan">
						{% for index, listing in listings %}
							{% include 'indexnew/_listing_block_search_project' with ["listing": listing, "index" : index, "isLast": loop.last, 'type':'search'] %}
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
                </div>
            </div>
        </div>
    {% else %}
        <div class="container">
            <div class="sec-result-none sec-b" >
                <h1>không có kết quả tìm kiếm phù hợp !</h1>
            </div>
            <div class="row">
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
                                    <p class="p-number">
                                        Gợi ý Dự án có thể bạn quan tâm
                                    </p>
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
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="row list-duan">
                            {% for index, listing in listings %}
                                {% include 'indexnew/_listing_block_search_project' with ["listing": listing, "index" : index, "isLast": loop.last, 'type':'search'] %}
                            {% endfor %}
                        </div>
                    </div>
                {% endif %}
                <div class="col-lg-12 col-md-12 sidebar">
                    {% include 'indexnew/_find_district_by_type.volt' %}
                </div>
            </div>
        </div>
    {% endif %}
</main>

{% include 'indexnew/modal-pc/modal-thongbao.volt' %}
