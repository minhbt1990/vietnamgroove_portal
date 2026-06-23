<script type="text/javascript">
    var options = {{ options|json_encode }};
    var dataPost= {{ dataPost|json_encode }};
	var totalPages = {{ totalPages }};
	var isSearch = {{ isSearch }};
    var responeSearchBarKeys = {{ responeSearchBarKeys|json_encode }};
</script>
<div class="sec-breadcrumbs" >
    <div class="container">
        <div class="breadcrumbs">
            {% for index,item in breadcrumbs %}
                {% if !loop.last and !loop.first %}
                    <a class="item" href="{{ item['href'] }}"> {{ item['text'] }} </a>
                {% else %}
                    <span class="item">{{ item['text'] }} </span>
                {% endif %}
            {% endfor %}
        </div>
    </div>
</div>
<main id="main">
    {% include 'indexnew/mobile/_search_keys_searchBar' with ["responeSearchBarKeys" : responeSearchBarKeys] %}
    {% if total > 0 %}
        <div class="secw">
			<p class="p-total">
                Có <strong class="total-result">{{ total }}</strong> dự án phù hợp với tìm kiếm của bạn
            </p>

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
            <div class="bl-title">
                <h1 class="margin-0 heading-filter h3">{{ propertyTypeName|lower }} {{ where }}</h1>
                <div class="dropdown dropdown-sort sort">
                    <button class="btn dropdown-toggle" type="button" id="dropdown-sort-menu" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false"><i class="ic ic-sort"></i></button>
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
        <div class="for-project-content">
			<div class="list-layout-1 list-layout-1-4 mb-10 add-more-project" >
				{% for index, listing in listings %}
					{% include 'indexnew/mobile/_listing_block_project' with ["listing" : listing, "index" : index, "isLast": loop.last, 'type':'search'] %}
				{% endfor %}
			</div>
			{% if(currentPage < totalPages) %}
				<div class="list-layout-1 list-layout-1-4 mb-10 view-mores">
					<a class="btn viewall view-more-project">Xem thêm</a>
				</div>
			{% endif %}
		</div>
    {% else %}
        <div class="sec-none text-center">
            <h2 class="title">Không có kết quả tìm kiếm phù hợp !</h2>
        </div>
        {% if(listings|length > 0) %}
            <div class="secw pb-0">
                <div class="bl-title">
                    <h1 class="margin-0 heading-filter h3">Có thể bạn quan tâm</h1>
                    <div class="dropdown dropdown-sort sort">
                        <button class="btn dropdown-toggle" type="button" id="dropdown-sort-menu" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false"><i class="ic ic-sort"></i></button>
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
        {% endif %}
        <div class="for-project-content">
            <div class="list-layout-1 list-layout-1-4 mb-10 add-more-project">
                {% for index, listing in listings %}
                    {% include 'indexnew/mobile/_listing_block_project' with ["listing" : listing, "index" : index, "isLast": loop.last, 'type':'search'] %}
                {% endfor %}
                <a class="btn viewall view-more-no-result" onclick="location.href = location.pathname;">Xem thêm</a>
            </div>
        </div>
    {% endif %}

    {% include 'indexnew/mobile/_find_district_by_type.volt' %}
</main>

{% include 'indexnew/modal/_search_sort.volt' %}
{% include 'indexnew/modal/_search_mail_mobile.volt' %}
