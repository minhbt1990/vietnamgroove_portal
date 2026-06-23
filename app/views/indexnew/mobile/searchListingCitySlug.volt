<script type="text/javascript">
    var options = {{ options|json_encode }};
    var dataPost= {{ dataPost|json_encode }};
	var totalPages = {{ totalPages }};
	var isSearch = {{ isSearch }};
	var listingsSuggest = {{ listingsSuggest|json_encode }};
    var compareOrigins = {{ compares|json_encode }};
    var compareIds = {{ compareIds|json_encode }};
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
                Có <strong class="total-result"> {{ total }} </strong> BĐS phù hợp với tìm kiếm của bạn
            </p>
            {% if(bannerCms.status) %}
                <!--banner-->
                {% for index, banner in bannerCms.dataMobile if index == 0 %}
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
            {% if(pageInfo.wardId != 0) %}
                {% if(options.streetIds and listings[0].streetId) %}
                    {% set where = listings[0].streetName ~ ', ' ~ pageInfo.wardName ~ ', ' ~  pageInfo.districtName ~ ', TP. Hồ Chí Minh' %}
                {% else %}
                    {% set where = pageInfo.wardName ~ ', ' ~  pageInfo.districtName ~ ', TP. Hồ Chí Minh' %}
                {% endif %}
            {% elseif (pageInfo.wardId == 0 and pageInfo.districtId != 0) %}
                {% set where = pageInfo.districtName ~ ' TP. Hồ Chí Minh' %}
            {% else %}
                {% set where = 'TP.HCM' %}
            {% endif %}
            <div class="bl-title listing">
                <h1 class="margin-0 heading-filter h-grid">{{ listingTypeIdSearch == 1 ? 'Mua bán' : (listingTypeIdSearch == 2 ? 'Cho thuê' : 'Danh sách') }} {{ propertyTypeName|lower }} {{ where }}</h1>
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
                <div class="bl-list-grid">
                    <a id="view-list" class="item type-view-with-carousel list {{ control_search == 'list' ? 'active' : '' }}" data-show="2"><i class="ic ic-list"></i></a>
                    <a id="view-grid" class="item type-view-with-carousel grid {{ control_search == 'grid' ? 'active' : '' }}" data-show="1"><i class="ic ic-grid"></i></a>
                </div>
            </div>
        </div>
        {% if(listingTypeIdSearch == 1 or listingTypeIdSearch == 2) %}
            <div class="block-listings">
                <div id="view-as-grid" class="row list-layout-1 mb-10 add-more-listing grid-listing" {{ control_search == 'list' ? 'style="display:none"' : '' }}>
                    {% include 'indexnew/mobile/_listing_block' with ["listings" : listings, 'type':'search', 'type_view': control_search] %}
                </div>
                <div id="view-as-list" class="list-layout-1 mb-10 add-more-listing" {{ control_search == 'grid' ? 'style="display:none"' : '' }}>
                    {% include 'indexnew/mobile/_listing_block' with ["listings" : listings, 'type':'search', 'type_view': control_search] %}
                </div>
                {% if(currentPage < totalPages) %}
                    <div class="list-layout-1 mb-10 view-mores">
                        <a class="btn viewall view-more-listing">Xem thêm</a>
                    </div>
                {% endif %}
            </div>
        {% endif %}
    {% else %}
        <!--banner-->
        <div class="sec-result-none sec-b">
            <h1>Không có kết quả tìm kiếm phù hợp !</h1>
        </div>
        <div class="secw">
            <div class="bl-title listing">
                <h1 class="margin-0 heading-filter h-grid">Gợi ý dành cho bạn</h1>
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
                <div class="bl-list-grid">
                    <a id="view-list" class="item type-view-with-carousel list {{ control_search == 'list' ? 'active' : '' }}" data-show="2"><i class="ic ic-list"></i></a>
                    <a id="view-grid" class="item type-view-with-carousel grid {{ control_search == 'grid' ? 'active' : '' }}" data-show="1"><i class="ic ic-grid"></i></a>
                </div>
            </div>
        </div>
        {% if(listingTypeIdSearch == 1 or listingTypeIdSearch == 2) %}
            <div class="block-listings">
                <div id="view-as-grid" class="row list-layout-1 mb-10 add-more-listing grid-listing" {{ control_search == 'list' ? 'style="display:none"' : '' }}>
                    {% include 'indexnew/mobile/_listing_block' with ["listings" : listingsSuggest[0], 'type':'search_suggest', 'isActive': true] %}
                    {% include 'indexnew/mobile/_listing_block' with ["listings" : listingsSuggest[1], 'type':'search_suggest', 'isActive': false] %}
                    {% include 'indexnew/mobile/_listing_block' with ["listings" : listingsSuggest[2], 'type':'search_suggest', 'isActive': false] %}
                </div>
                <div id="view-as-list" class="list-layout-1 mb-10 add-more-listing" {{ control_search == 'grid' ? 'style="display:none"' : '' }}>
                    {% include 'indexnew/mobile/_listing_block' with ["listings" : listingsSuggest[0], 'type':'search_suggest', 'isActive': true] %}
                    {% include 'indexnew/mobile/_listing_block' with ["listings" : listingsSuggest[1], 'type':'search_suggest', 'isActive': false] %}
                    {% include 'indexnew/mobile/_listing_block' with ["listings" : listingsSuggest[2], 'type':'search_suggest', 'isActive': false] %}
                </div>

                <div class="list-layout-1 mb-10 view-mores">
                    <a class="btn viewall view-more-listing">Xem thêm</a>
                </div>
            </div>
        {% endif %}
    {% endif %}
    {% include 'indexnew/mobile/_find_district_by_type.volt' %}
    {% include 'indexnew/mobile/_find_ward_by_type.volt' %}
    {% include 'indexnew/mobile/_find_street_by_type.volt' %}
    
    {% include 'indexnew/mobile/_popular_project.volt' %}
    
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
                            <a class="a-close" onclick="removeListingCompare({{compare.listingId}}); return false;"></a>
                            <div class="bl-img">
                                <img src="{{ compare.img }}" alt="" />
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

{% include 'indexnew/modal/_search_sort.volt' %}
{% include 'indexnew/modal/_search_mail_mobile.volt' %}
