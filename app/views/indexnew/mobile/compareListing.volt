<script type="text/javascript">
	var compareLists = {{ compareLists|json_encode }};
    var compareOrigins = {{ compares|json_encode }};
    var compareIds = {{ compareIds|json_encode }};
    var arrDiffFav = {{ arrDiffFav|length }};
    var arrDiffSeen = {{ arrDiffSeen|length }};
</script>
<script src="https://maps.googleapis.com/maps/api/js?key={{ keysGoogle }}&callback=initMap&libraries=places&v=weekly" async></script>
<div class="sec-breadcrumbs">
    <div class="container">
        <div class="breadcrumbs">
            <span class="item">BĐS</span>
            <span class="item">HCM</span>
            <span class="item">So sánh bất động sản</span>
        </div>
    </div>
</div>
{% if(compareIds|length > 0) %}
    <div class="compare-listing-page">
        <h2 class="h2-title">Có <span class="num-compare">{{ compareIds|length }}</span> BĐS được chọn để so sánh</h2>
        <input type="hidden" class="num-original" value="{{ compareIds|length }}"/>
        <div class="bl-choose">
            <button id="reset-list-compare" class="btn btn-reset"><i class="ic ic-reset"></i>Reset</button>
            <div class="bl-btn-modal">
                <button type="button" class="btn btn-more-listing add-more-dropdown {{ compareIds|length >= 6 ? 'disabled' : '' }}" {{ compareIds|length >= 6 ? 'disabled' : '' }} data-toggle="modal" data-target="#modalMoreListing">
                    <i class="ic ic-add"></i>So sánh thêm BĐS khác
                </button>
                <button type="button" class="btn btn-criteria" data-toggle="modal" data-target="#modalCriteria">
                    <i class="ic ic-sort"></i>
                </button>
            </div>
        </div>
        <div class="bl-detail-compare"> <!--add class 'scroll' khi scroll-->
            <div class="row row-compare">
                <!-- text : default -->
                <div class="col-title text-scroll" >
                    <div class="col-item">
                        <div class="bl-border bl-title">
                            <div class="bl-row bl-img">
                                <p>Bất động sản</p>
                            </div>
                            {% set arrCriteria = explode(",", criteria) %}
                            {% if((criteria and in_array(1,arrCriteria)) or !criteria) %}
                                <div class="bl-row">
                                    <p>Giá {{ criteriaType == 1 ? 'bán' : 'thuê' }}</p>
                                </div>
                            {% endif %}
                            {% if((criteria and in_array(2,arrCriteria)) or !criteria) %}
                                <div class="bl-row">
                                    <p>Loại hình</p>
                                </div>
                            {% endif %}
                            {% if((criteria and in_array(3,arrCriteria)) or !criteria) %}
                                <div class="bl-row">
                                    <p>Khu vực</p>
                                </div>
                            {% endif %}
                            <div class="bl-row range btn-distance" data-toggle="modal" data-target="">
                                <p>Khoảng cách</p>
                            </div>
                            {% if((criteria and in_array(4,arrCriteria)) or !criteria) %}
                                <div class="bl-row">
                                    <p>Số phòng ngủ</p>
                                </div>
                            {% endif %}
                            {% if((criteria and in_array(5,arrCriteria)) or !criteria) %}
                                <div class="bl-row">
                                    <p>Số phòng tắm</p>
                                </div>
                            {% endif %}
                            {% if((criteria and in_array(6,arrCriteria)) or !criteria) %}
                                <div class="bl-row">
                                    <p>Diện tích</p>
                                </div>
                            {% endif %}
                            {% if((criteria and in_array(9,arrCriteria)) or !criteria) %}
                                <div class="bl-row">
                                    <p>Vị trí</p>
                                </div>
                            {% endif %}
                            {% if((criteria and in_array(7,arrCriteria)) or !criteria) %}
                                <div class="bl-row">
                                    <p>Có 3D Tour</p>
                                </div>
                            {% endif %}
                            {% if((criteria and in_array(8,arrCriteria)) or !criteria) %}        
                                <div class="bl-row">
                                    <p>Dự án</p>
                                </div>
                            {% endif %}
                        </div>
                        <div class="bl-row">&nbsp;</div>
                    </div>
                </div>
                <!-- icon : when scroll -->
                <div class="col-title icon-scroll" style="display: none;"> <!--SCROLL-->
                    <div class="col-item">
                        <div class="bl-border bl-title">
                            <div class="bl-row bl-img">
                                <i class="ic ic-house"></i>
                            </div>
                            {% set arrCriteria = explode(",", criteria) %}
                            {% if((criteria and in_array(1,arrCriteria)) or !criteria) %}
                                <div class="bl-row">
                                    <i class="ic ic-price"></i>
                                </div>
                            {% endif %}
                            {% if((criteria and in_array(2,arrCriteria)) or !criteria) %}
                                <div class="bl-row">
                                    <i class="ic ic-type"></i>
                                </div>
                            {% endif %}
                            {% if((criteria and in_array(3,arrCriteria)) or !criteria) %}
                                <div class="bl-row">
                                    <i class="ic ic-area"></i>
                                </div>
                            {% endif %}
                            <div class="bl-row">
                                <i class="ic ic-range"></i>
                            </div>
                            {% if((criteria and in_array(4,arrCriteria)) or !criteria) %}
                                <div class="bl-row">
                                    <i class="ic ic-bed"></i>
                                </div>
                            {% endif %}
                            {% if((criteria and in_array(5,arrCriteria)) or !criteria) %}
                                <div class="bl-row">
                                    <i class="ic ic-bath"></i>
                                </div>
                            {% endif %}
                            {% if((criteria and in_array(6,arrCriteria)) or !criteria) %}
                                <div class="bl-row">
                                    <i class="ic ic-acreage"></i>
                                </div>
                            {% endif %}
                            {% if((criteria and in_array(9,arrCriteria)) or !criteria) %}
                                <div class="bl-row">
                                    <i class="ic ic-location"></i>
                                </div>
                            {% endif %}
                            {% if((criteria and in_array(7,arrCriteria)) or !criteria) %}
                                <div class="bl-row">
                                    <i class="ic ic-3d"></i>
                                </div>
                            {% endif %}
                            {% if((criteria and in_array(8,arrCriteria)) or !criteria) %}
                                <div class="bl-row">
                                    <i class="ic ic-project"></i>
                                </div>
                            {% endif %}
                        </div>
                        <div class="bl-row">&nbsp;</div>
                    </div>
                </div>
                
                <div class="col-info">
                    <div class="row row-item scroll-block" id="listing-compare-scroll" onscroll="scrollFunction()">
                        <!-- list item compare -->
                        {% for index, listing in compareLists %}
                            <div class="col-item item-page-compare item-scroll" data-id="{{ listing.listingId }}">
                                <div class="bl-border bl-info">
                                    <div class="bl-row bl-img">
                                        <div class="div-img">
                                            <a href="{{ renderListingLink(listing) }}" class="img">
                                                <img src="{{ listing.photos[0].link }}" alt="{{ listing.title }}" />
                                            </a>
                                            <div class="bl-floating-img">
                                                <span class="span-liked">
                                                    <i link="{{ renderListingLink(listing) }}" 
                                                        listingid="{{ listing.listingId }}" 
                                                        object='{"id":{{ listing.listingId }} }' 
                                                        class="ic ic-like
                                                        {{ listing.stampType == 1 ? 'hidden' : '' }}
                                                        {{ in_array(listing.listingId, cartFav) ? 'active' : '' }} 
                                                        save-listing save-listing-{{ listing.listingId }}">
                                                    </i>
                                                </span>
                                            </div>
                                            <a href="{{ renderListingLink(listing) }}">
                                                <div class="bl-special">
                                                    {% if (listing.stampType == 5) %}
                                                        <span>Đặc biệt</span>
                                                    {% elseif (listing.stampType == 1 and listing.listingTypeId == 2) %}
                                                        <span>Đã thuê</span>
                                                    {% elseif (listing.stampType == 1 and listing.listingTypeId == 1) %}
                                                        <span>Đã bán</span>
                                                    {% endif %}
                                                </div>
                                            </a>
                                        </div>
                                        <p>{{ listing.title|default("--") }}</p>
                                        <a class="a-close" onclick="removeListingPageCompare({{listing.listingId}}); return false;"><i class="ic ic-close"></i></a>
                                    </div>
                                    {% if((criteria and in_array(1,arrCriteria)) or !criteria) %}
                                        <div class="bl-row {{ listing.listingTypeId == 2 ? 'rent' : 'buy'}}">
                                            <p><span class="sp-price">{{ listing.listingTypeId == 2 ? listing.formatPrice : listing.formatPrice }}</span></p>
                                        </div>
                                    {% endif %}
                                    {% if((criteria and in_array(2,arrCriteria)) or !criteria) %}
                                        <div class="bl-row">
                                            <p>{{ listing.propertyTypeName }}</p>
                                        </div>
                                    {% endif %}
                                    {% if((criteria and in_array(3,arrCriteria)) or !criteria) %}
                                        <div class="bl-row">
                                            <p>{{ listing.districtName }}</p>
                                        </div>
                                    {% endif %}
                                    <div class="bl-row">
                                        <p class="distance location-{{index}}">--</p>
                                    </div>
                                    {% if((criteria and in_array(4,arrCriteria)) or !criteria) %}
                                        <div class="bl-row">
                                            <p>{{ listing.bedRooms|default("--") }}</p>
                                        </div>
                                    {% endif %}
                                    {% if((criteria and in_array(5,arrCriteria)) or !criteria) %}
                                        <div class="bl-row">
                                            <p>{{ listing.bathRooms|default("--") }}</p>
                                        </div>
                                    {% endif %}
                                    {% if((criteria and in_array(6,arrCriteria)) or !criteria) %}
                                        <div class="bl-row">
                                            <p>{{ listing.formatSize|default("--") }}</p>
                                        </div>
                                    {% endif %}
                                    {% if((criteria and in_array(9,arrCriteria)) or !criteria) %}
                                        <div class="bl-row">
                                            <p>{{ listing.propertyPosition == 1 ? 'Mặt tiền' : (listing.propertyPosition == 2 ? 'Hẻm' : '--') }}</p>
                                        </div>
                                    {% endif %}
                                    {% if((criteria and in_array(7,arrCriteria)) or !criteria) %}
                                        <div class="bl-row">
                                            <p>{{ listing.vrLink <> null ? 'Có' : 'Không' }}</p>
                                        </div>
                                    {% endif %}
                                    {% if((criteria and in_array(8,arrCriteria)) or !criteria) %}
                                        <div class="bl-row">
                                            <p>
                                                {% if(listing.projectId != null) %}
                                                    <span class="sp-blue"><a href="{{ renderLinkProject(listing) }}">{{ listing.projectName }}</a></span>
                                                {% else %}
                                                    <span class="sp-blue">--</span>
                                                {% endif %}
                                            </p>
                                        </div>
                                    {% endif %}
                                </div>
                                <div class="bl-row text-center">
                                    <a href="{{ renderListingLink(listing) }}"><button class="btn-readmore"><i class="ic ic-readmore"></i>Xem chi tiết</button></a>
                                </div>
                            </div>
                        {% endfor %}
                        <div class="col-item add item-scroll" {{ compareIds|length >= 6 ? 'style="display: none"' : '' }}>
                            <div class="bl-border bl-info">
                                <div class="bl-row bl-img">
                                    <div class="div-img">
                                        <a class="img add-more-compare {{ compareIds|length >= 6 ? 'disabled' : '' }}" data-toggle="modal" data-target="#modalMoreListing"></a>
                                    </div>
                                    <p><a class="a-add-compare add-more-compare {{ compareIds|length >= 6 ? 'disabled' : '' }}" {{ compareIds|length >= 6 ? 'disabled' : '' }} data-toggle="modal" data-target="#modalMoreListing"><i class="ic ic-add"></i>Thêm so sánh</a></p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
{% else %}
    <div class="compare-listing-page">
        <h2 class="h2-title">Có 0 BĐS được chọn để so sánh</h2>
    </div>
{% endif %}

{% if(compareIds|length > 0) %}
    <!-- chọn tiêu chí so sánh -->
    <div class="modal fade modal-p-bottom" id="modalCriteria">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-body">
                    <button type="button" class="btn-close" data-dismiss="modal"></button>
                    <div class="bl-criteria">
                        <div class="col-map">
                            <p class="p-text">Nhập vị trí của Quý khách để ước tính quãng đường đi đến bất động sản</p>
                            <div class="bl-input-search">
                                <input id="myaddress" type="text" class="your-address form-control" placeholder="Nhập địa điểm..."/>
                                <i class="ic ic-search-input"></i>
                            </div>
                            <div id="map" style="height: 147px;border-radius: 4px;"></div>
                        </div>
                        <div class="col-criteria">
                            <p class="p-text">Chọn tiêu chí so sánh</p>
                            {% set arrCriteria = explode(",", criteria) %}
                            <form class="toggle-radio-btn checkbox" id="form-criteria">
                                <input type="checkbox" name="criteria[]" id="criteria-all" class="criteria-compare-all" value="" {{ (arrCriteria|length == 9 or criteria|length == 0) ? 'checked' : '' }}>
                                <label for="criteria-all"><i class="ic ic-all"></i>Tất cả</label>

                                <input type="checkbox" name="criteria[]" id="criteria-1" class="criteria-compare" value="1" {{in_array(1,arrCriteria) ? 'checked' : ''}} />
                                <label for="criteria-1"><i class="ic ic-price"></i>Giá {{ criteriaType == 1 ? 'bán' : 'thuê' }}</label>

                                <input type="checkbox" name="criteria[]" id="criteria-2" class="criteria-compare" value="2" {{in_array(2,arrCriteria) ? 'checked' : ''}} />
                                <label for="criteria-2"><i class="ic ic-type"></i>Loại hình</label>

                                <input type="checkbox" name="criteria[]" id="criteria-3" class="criteria-compare" value="3" {{in_array(3,arrCriteria) ? 'checked' : ''}} />
                                <label for="criteria-3"><i class="ic ic-area"></i>Khu vực</label>

                                <input type="checkbox" name="criteria[]" id="criteria-9" class="criteria-compare" value="9" {{in_array(9,arrCriteria) ? 'checked' : ''}} />
                                <label for="criteria-9"><i class="ic ic-block"></i>Vị trí</label>

                                <input type="checkbox" name="criteria[]" id="criteria-4" class="criteria-compare" value="4" {{in_array(4,arrCriteria) ? 'checked' : ''}} />
                                <label for="criteria-4"><i class="ic ic-bed"></i>Số phòng ngủ</label>

                                <input type="checkbox" name="criteria[]" id="criteria-5" class="criteria-compare" value="5" {{in_array(5,arrCriteria) ? 'checked' : ''}} />
                                <label for="criteria-5"><i class="ic ic-bath"></i>Số phòng tắm</label>

                                <input type="checkbox" name="criteria[]" id="criteria-6" class="criteria-compare" value="6" {{in_array(6,arrCriteria) ? 'checked' : ''}} />
                                <label for="criteria-6"><i class="ic ic-acreage"></i>Diện tích</label>

                                <input type="checkbox" name="criteria[]" id="criteria-7" class="criteria-compare" value="7" {{in_array(7,arrCriteria) ? 'checked' : ''}} />
                                <label for="criteria-7"><i class="ic ic-3d"></i>Loại nội dung</label>

                                <input type="checkbox" name="criteria[]" id="criteria-8" class="criteria-compare" value="8" {{in_array(8,arrCriteria) ? 'checked' : ''}} />
                                <label for="criteria-8"><i class="ic ic-project"></i>Dự án</label>
                            </form>
                        </div>
                        <div class="bl-button">
                            <button id="refresh-criteria" class="btn btn-gray"><i class="ic ic-choose"></i>Chọn lại</button>
                            <button id="btn-criteria" class="btn btn-orange"><i class="ic ic-submit"></i>Áp dụng</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- more listing from listings like / collection -->
    <div class="modal fade modal-p-bottom" id="modalMoreListing">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-body">
                    <button type="button" class="btn-close" data-dismiss="modal"></button>
                    {% if (favLists|length > 0 or listseens|length > 0) %}
                        <div class="cttab-v1">
                            <div class="tab-menu">
                                <div id="liked-tab" class="item active">
                                    <span>BĐS yêu thích</span>
                                </div>
                                <div id="viewed-tab" class="item">
                                    <span>BĐS đã xem gần đây</span>
                                </div>
                            </div>
                            <div class="tab-content">
                                <!-- list liked -->
                                <div class="liked-list active">
                                    <div class="tab-inner">
                                        {% if(user) %}
                                            <!-- chọn collection -->
                                            <div class="dropdown-list-bds">
                                                <button class="btn-list dropdown-toggle" type="button" id="dropdown-list-bds" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">Chọn bộ sưu tập</button>
                                                <div class="dropdown-menu" aria-labelledby="dropdown-list-bds">
                                                    <ul class="ul-check-radio i-radio">
                                                        {% for index, item in collection.list %}
                                                            <li>
                                                                <input type="radio" id="collection-{{item.basketId}}" class="chose-collection" data-text="{{ item.basketName }}" name="collection" value="{{ item.basketId }}">
                                                                <label for="collection-{{item.basketId}}">{{item.basketName}}</label>
                                                            </li>
                                                        {% endfor %}
                                                    </ul>
                                                </div>
                                            </div>
                                            <!-- end collection -->
                                        {% endif %}
                                        <p class="p-text"><i class="ic ic-warning"></i><span class="warning">{{ compareIds|length >= 2 ? 'Quý khách chỉ có thể so sánh tối đa cùng lúc 6 BĐS' : 'Chọn từ 2 BĐS trở lên để bắt đầu so sánh' }}</span></p>
                                        {% if (favLists|length > 0) %}
                                            {% if(arrDiffFav|length > 0) %}
                                                <div class="div-fav-list div-fav-list-arr">
                                                    {% for index, favListing in favLists %}
                                                        {% if(!in_array(favListing.listingId, compareIds)) %}
                                                            <div class="col-padding item-fav-list">
                                                                <div class="item-listing compare item-compare {{ in_array(favListing.listingId, compareIds) ? 'actived' : '' }}"
                                                                    data-listingtypeid="{{ favListing.listingTypeId }}" data-id="{{favListing.listingId}}" 
                                                                    data-img="{{ favListing.photos[0].link|default("/assets/images/Property_Default.jpg") }}" data-price="{{ favListing.formatPrice }}" 
                                                                    data-address="{{ str_replace('Đường','Đ.',favListing.streetName) }}, {{ favListing.wardShortName }}, {{ favListing.districtShortName }}"
                                                                    data-bathroom="{{ favListing.bathRooms|default("--") }}" data-bedroom="{{ favListing.bedRooms|default("--") }}"
                                                                    data-size="{{ favListing.formatSize }}"
                                                                    data-projectname="{{ favListing.projectName }}" data-projectlink="{{ favListing.projectName <> '' ? renderLinkProject(favListing) : '' }}" 
                                                                    onclick="setOrUnSetCompare(this); return false;"
                                                                >
                                                                    <div class="bl-img">
                                                                        <a href="{{ renderListingLink(favListing) }}" class="img">
                                                                            <img src="{{ favListing.photos[0].link }}" alt="vietnamgroove" />
                                                                        </a>
                                                                        <div class="bl-floating-img">
                                                                            <span class="span-liked">
                                                                                <i link="{{ renderListingLink(favListing) }}" 
                                                                                    listingid="{{ favListing.listingId }}" 
                                                                                    object='{"id":{{ favListing.listingId }} }' 
                                                                                    class="ic ic-like
                                                                                    {{ favListing.stampType == 1 ? 'hidden' : '' }}
                                                                                    {{ in_array(favListing.listingId, cartFav) ? 'active' : '' }} 
                                                                                    save-listing save-listing-{{ favListing.listingId }}">
                                                                                </i>
                                                                            </span>
                                                                            <div class="bl-img-effect">
                                                                                {% if (favListing.is360 is defined and favListing.is360) %}
                                                                                    <span class="span-360"><i class="ic ic-360"></i></span>
                                                                                {% endif %}
                                                                                {% if(favListing.vrLink <> null) %}
                                                                                    <span class="span-3d"><i class="ic ic-3d"></i></span>
                                                                                {% endif %}
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                    <div class="bl-special">
                                                                        {% if (favListing.stampType == 5) %}
                                                                            <span>Đặc biệt</span>
                                                                        {% elseif (favListing.stampType == 1 and favListing.listingTypeId == 2) %}
                                                                            <span>Đã thuê</span>
                                                                        {% elseif (favListing.stampType == 1 and favListing.listingTypeId == 1) %}
                                                                            <span>Đã bán</span>
                                                                        {% endif %}
                                                                    </div>
                                                                    <div class="bl-info">
                                                                        <div class="bl-status">
                                                                            <span class="span-status">{{ favListing.listingTypeId == 1 ? 'Bán' : 'Thuê' }}</span>
                                                                        </div>
                                                                        <div class="bl-info-listing">
                                                                            <h3 class="h3-title-price">
                                                                                {{ favListing.formatPrice }} {{ favListing.listingTypeId == 2 ? '/tháng' : '' }}
                                                                                {% if (favListing.listingTypeId == 1) %}
                                                                                    <span>{{ favListing.formatUnitPrice }}</span>
                                                                                {% endif %}
                                                                            </h3>
                                                                            <p class="p-info-listing">(ID: {{favListing.listingId}}) - {{ favListing.title|default("--") }}</p>
                                                                            <p class="p-location">
                                                                                <i class="ic ic-address"></i> {{ str_replace('Đường','Đ.',favListing.streetName) }}, {{ favListing.wardShortName }}, {{ favListing.districtShortName }}
                                                                            </p>
                                                                            <div class="bl-tilities">
                                                                                <span><i class="ic ic-bath"></i>{{ favListing.bathRooms|default("--") }}</span>
                                                                                <span><i class="ic ic-bed"></i>{{ favListing.bedRooms|default("--") }}</span>
                                                                                <span><i class="ic ic-acreage"></i>{{ favListing.formatSize|default("--") }}</span>
                                                                                <span><i class="ic ic-compass"></i>{{ str_replace('Không', 'Ko', favListing.directionName)|default("--") }}</span>
                                                                            </div>  
                                                                            {% if(favListing.projectId != null) %}
                                                                                <div class="bl-project">
                                                                                    <a href="{{ renderLinkProject(favListing) }}">{{ favListing.projectName }}</a>
                                                                                </div>
                                                                            {% endif %}
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        {% endif %}
                                                    {% endfor %}
                                                    <div class="col-padding item-fav-list">
                                                        <div class="item-listing item-readmore">
                                                            <a href="{{ compares[0].listingtypeid == 1 ? '/mua/bat-dong-san/hcm' : '/thue/bat-dong-san/hcm' }}">
                                                                <i class="ic ic-item-readmore"></i>
                                                                <p>Xem thêm</p>
                                                            </a>
                                                        </div>
                                                    </div>
                                                </div>
                                            {% else %}
                                                <div class="bl-not-bds diff-arr liked-neer-by">
                                                    <p><i class="ic ic-i-yellow"></i>Tất cả BĐS yêu thích của Quý khách đã nằm trong danh sách so sánh</p>
                                                </div>
                                                <div class="bl-not-bds-logined div-fav-list-arr" style="display: none">

                                                </div>
                                            {% endif %}
                                        {% else %}
                                            <div class="bl-not-bds liked-neer-by">
                                                <p><i class="ic ic-i-yellow"></i>Quý khách chưa có bất động sản yêu thích nào!</p>
                                            </div>
                                            <div class="bl-not-bds-logined div-fav-list-arr" style="display: none">

                                            </div>
                                        {% endif %}
                                    </div>
                                </div>
                                <!-- end liked -->

                                <!-- list viewed -->     
                                <div class="viewed-list">
                                    <div class="tab-inner">
                                        <p class="p-text"><i class="ic ic-warning"></i><span class="warning">{{ compareIds|length >= 2 ? 'Quý khách chỉ có thể so sánh tối đa cùng lúc 6 BĐS' : 'Chọn từ 2 BĐS trở lên để bắt đầu so sánh' }}</span></p>
                                        {% if(listseens|length > 0) %}
                                            {% if(arrDiffSeen|length > 0) %}
                                                <div class="div-viewed-list">
                                                    {% for index, listseen in listseens %}
                                                        {% if(!in_array(listseen.listingId, compareIds)) %}
                                                            <div class="col-padding item-viewed-list">
                                                                <div class="item-listing compare item-compare {{ in_array(listseen.listingId, compareIds) ? 'actived' : '' }}"
                                                                    data-listingtypeid="{{ listseen.listingTypeId }}" data-id="{{listseen.listingId}}" 
                                                                    data-img="{{ listseen.photos[0].link|default("/assets/images/Property_Default.jpg") }}" data-price="{{ listseen.formatPrice }}" 
                                                                    data-address="{{ str_replace('Đường','Đ.',listseen.streetName) }}, {{ listseen.wardShortName }}, {{ listseen.districtShortName }}"
                                                                    data-bathroom="{{ listseen.bathRooms|default("--") }}" data-bedroom="{{ listseen.bedRooms|default("--") }}"
                                                                    data-size="{{ listseen.formatSize }}"
                                                                    data-projectname="{{ listseen.projectName }}" data-projectlink="{{ listseen.projectName <> '' ? renderLinkProject(listseen) : '' }}" 
                                                                    onclick="setOrUnSetCompare(this); return false;"
                                                                >
                                                                    <div class="bl-img">
                                                                        <a href="{{ renderListingLink(listseen) }}" class="img">
                                                                            <img src="{{ listseen.photos[0].link }}" alt="vietnamgroove" />
                                                                        </a>
                                                                        <div class="bl-floating-img">
                                                                            <span class="span-liked">
                                                                                <i link="{{ renderListingLink(listseen) }}" 
                                                                                    listingid="{{ listseen.listingId }}" 
                                                                                    object='{"id":{{ listseen.listingId }} }' 
                                                                                    class="ic ic-like
                                                                                    {{ listseen.stampType == 1 ? 'hidden' : '' }}
                                                                                    {{ in_array(listseen.listingId, cartFav) ? 'active' : '' }} 
                                                                                    save-listing save-listing-{{ listseen.listingId }}">
                                                                                </i>
                                                                            </span>
                                                                            <div class="bl-img-effect">
                                                                                {% if (listseen.is360 is defined and listseen.is360) %}
                                                                                    <span class="span-360"><i class="ic ic-360"></i></span>
                                                                                {% endif %}
                                                                                {% if(listseen.vrLink <> null) %}
                                                                                    <span class="span-3d"><i class="ic ic-3d"></i></span>
                                                                                {% endif %}
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                    <div class="bl-special">
                                                                        {% if (listseen.stampType == 5) %}
                                                                            <span>Đặc biệt</span>
                                                                        {% elseif (listseen.stampType == 1 and listseen.listingTypeId == 2) %}
                                                                            <span>Đã thuê</span>
                                                                        {% elseif (listseen.stampType == 1 and listseen.listingTypeId == 1) %}
                                                                            <span>Đã bán</span>
                                                                        {% endif %}
                                                                    </div>
                                                                    <div class="bl-info">
                                                                        <div class="bl-status">
                                                                            <span class="span-status">{{ listseen.listingTypeId == 1 ? 'Bán' : 'Thuê' }}</span>
                                                                        </div>
                                                                        <div class="bl-info-listing">
                                                                            <h3 class="h3-title-price">
                                                                                {{ listseen.formatPrice }} {{ listseen.listingTypeId == 2 ? '/tháng' : '' }}
                                                                                {% if (listseen.listingTypeId == 1) %}
                                                                                    <span>{{ listseen.formatUnitPrice }}</span>
                                                                                {% endif %}
                                                                            </h3>
                                                                            <p class="p-info-listing">(ID: {{listseen.listingId}}) - {{ listseen.title|default("--") }}</p>
                                                                            <p class="p-location">
                                                                                <i class="ic ic-address"></i> {{ str_replace('Đường','Đ.',listseen.streetName) }}, {{ listseen.wardShortName }}, {{ listseen.districtShortName }}
                                                                            </p>
                                                                            <div class="bl-tilities">
                                                                                <span><i class="ic ic-bath"></i>{{ listseen.bathRooms|default("--") }}</span>
                                                                                <span><i class="ic ic-bed"></i>{{ listseen.bedRooms|default("--") }}</span>
                                                                                <span><i class="ic ic-acreage"></i>{{ listseen.formatSize|default("--") }}</span>
                                                                                <span><i class="ic ic-compass"></i>{{ str_replace('Không', 'Ko', listseen.directionName)|default("--") }}</span>
                                                                            </div>  
                                                                            {% if(listseen.projectId != null) %}
                                                                                <div class="bl-project">
                                                                                    <a href="{{ renderLinkProject(listseen) }}">{{ listseen.projectName }}</a>
                                                                                </div>
                                                                            {% endif %}
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        {% endif %}
                                                    {% endfor %}
                                                    <div class="col-padding item-viewed-list">
                                                        <div class="item-listing item-readmore">
                                                            <a href="{{ compares[0].listingtypeid == 1 ? '/mua/bat-dong-san/hcm' : '/thue/bat-dong-san/hcm' }}">
                                                                <i class="ic ic-item-readmore"></i>
                                                                <p>Xem thêm</p>
                                                            </a>
                                                        </div>
                                                    </div>
                                                </div>
                                            {% else %}
                                                <div class="bl-not-bds diff-arr seen-neer-by">
                                                    <p><i class="ic ic-i-yellow"></i>Tất cả BĐS xem gần đây của Quý khách đã nằm trong danh sách so sánh</p>
                                                </div>
                                            {% endif %}
                                        {% else %}
                                            <div class="bl-not-bds">
                                                <p><i class="ic ic-i-yellow"></i>Gần đây Quý khách chưa xem BĐS nào</p>
                                            </div>
                                        {% endif %}
                                    </div>
                                </div>
                                <!-- end viewed -->
                            </div>
                        </div>
                    {% else %}
                        <div class="bl-suggest">
                            <h2 class="h2-suggest">Gợi ý các BĐS Quý khách có thể quan tâm</h2>
                            {% if(user) %}
                                <!-- chọn collection -->
                                <div class="dropdown-list-bds">
                                    <button class="btn-list dropdown-toggle" type="button" id="dropdown-list-bds" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">Chọn bộ sưu tập</button>
                                    <div class="dropdown-menu" aria-labelledby="dropdown-list-bds">
                                        <ul class="ul-check-radio i-radio">
                                            {% for index, item in collection.list %}
                                                <li>
                                                    <input type="radio" id="collection-{{item.basketId}}" class="chose-collection" data-text="{{ item.basketName }}" name="collection" value="{{ item.basketId }}">
                                                    <label for="collection-{{item.basketId}}">{{item.basketName}}</label>
                                                </li>
                                            {% endfor %}
                                        </ul>
                                    </div>
                                </div>
                                <!-- end collection -->
                            {% endif %}
                            <div class="tab-content">
                                <div class="suggest-list">
                                    <div class="tab-inner">
                                        <p class="p-text"><i class="ic ic-warning"></i><span class="warning">{{ compareIds|length >= 2 ? 'Quý khách chỉ có thể so sánh tối đa cùng lúc 6 BĐS' : 'Chọn từ 2 BĐS trở lên để bắt đầu so sánh' }}</span></p>
                                        {% if(suggestLists|length > 0) %}
                                            <div class="div-suggest-list">
                                                {% for index, suggestList in suggestLists %}
                                                    <div class="col-padding {{ suggestLists|length > 1 ? 'item-suggest-list' : '' }}">
                                                        <div class="item-listing compare item-compare {{ in_array(suggestList.listingId, compareIds) ? 'actived' : '' }}"
                                                            data-listingtypeid="{{ suggestList.listingTypeId }}" data-id="{{suggestList.listingId}}" 
                                                            data-img="{{ suggestList.photos[0].link|default("/assets/images/Property_Default.jpg") }}" data-price="{{ suggestList.formatPrice }}" 
                                                            data-address="{{ str_replace('Đường','Đ.',suggestList.streetName) }}, {{ suggestList.wardShortName }}, {{ suggestList.districtShortName }}"
                                                            data-bathroom="{{ suggestList.bathRooms|default("--") }}" data-bedroom="{{ suggestList.bedRooms|default("--") }}"
                                                            data-size="{{ suggestList.formatSize }}"
                                                            data-projectname="{{ suggestList.projectName }}" data-projectlink="{{ suggestList.projectName <> '' ? renderLinkProject(suggestList) : '' }}" 
                                                            onclick="setOrUnSetCompare(this); return false;"
                                                        >
                                                            <div class="bl-img">
                                                                <a href="{{ renderListingLink(suggestList) }}" class="img">
                                                                    <img src="{{ suggestList.photos[0].link }}" alt="vietnamgroove" />
                                                                </a>
                                                                <div class="bl-floating-img">
                                                                    <span class="span-liked">
                                                                        <i link="{{ renderListingLink(suggestList) }}" 
                                                                            listingid="{{ suggestList.listingId }}" 
                                                                            object='{"id":{{ suggestList.listingId }} }' 
                                                                            class="ic ic-like
                                                                            {{ suggestList.stampType == 1 ? 'hidden' : '' }}
                                                                            {{ in_array(suggestList.listingId, cartFav) ? 'active' : '' }} 
                                                                            save-listing save-listing-{{ suggestList.listingId }}">
                                                                        </i>
                                                                    </span>
                                                                    <div class="bl-img-effect">
                                                                        {% if (suggestList.is360 is defined and suggestList.is360) %}
                                                                            <span class="span-360"><i class="ic ic-360"></i></span>
                                                                        {% endif %}
                                                                        {% if(suggestList.vrLink <> null) %}
                                                                            <span class="span-3d"><i class="ic ic-3d"></i></span>
                                                                        {% endif %}
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="bl-special">
                                                                {% if (suggestList.stampType == 5) %}
                                                                    <span>Đặc biệt</span>
                                                                {% elseif (suggestList.stampType == 1 and suggestList.listingTypeId == 2) %}
                                                                    <span>Đã thuê</span>
                                                                {% elseif (suggestList.stampType == 1 and suggestList.listingTypeId == 1) %}
                                                                    <span>Đã bán</span>
                                                                {% endif %}
                                                            </div>
                                                            <div class="bl-info">
                                                                <div class="bl-status">
                                                                    <span class="span-status">{{ suggestList.listingTypeId == 1 ? 'Bán' : 'Thuê' }}</span>
                                                                </div>
                                                                <div class="bl-info-listing">
                                                                    <h3 class="h3-title-price">
                                                                        {{ suggestList.formatPrice }} {{ suggestList.listingTypeId == 2 ? '/tháng' : '' }}
                                                                        {% if (suggestList.listingTypeId == 1) %}
                                                                            <span>{{ suggestList.formatUnitPrice }}</span>
                                                                        {% endif %}
                                                                    </h3>
                                                                    <p class="p-info-listing">(ID: {{suggestList.listingId}}) - {{ suggestList.title|default("--") }}</p>
                                                                    <p class="p-location">
                                                                        <i class="ic ic-address"></i> {{ str_replace('Đường','Đ.',suggestList.streetName) }}, {{ suggestList.wardShortName }}, {{ suggestList.districtShortName }}
                                                                    </p>
                                                                    <div class="bl-tilities">
                                                                        <span><i class="ic ic-bath"></i>{{ suggestList.bathRooms|default("--") }}</span>
                                                                        <span><i class="ic ic-bed"></i>{{ suggestList.bedRooms|default("--") }}</span>
                                                                        <span><i class="ic ic-acreage"></i>{{ suggestList.formatSize|default("--") }}</span>
                                                                        <span><i class="ic ic-compass"></i>{{ str_replace('Không', 'Ko', suggestList.directionName)|default("--") }}</span>
                                                                    </div>  
                                                                    {% if(suggestList.projectId != null) %}
                                                                        <div class="bl-project">
                                                                            <a href="{{ renderLinkProject(suggestList) }}">{{ suggestList.projectName }}</a>
                                                                        </div>
                                                                    {% endif %}
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                {% endfor %}
                                                <div class="col-padding item-suggest-list">
                                                    <div class="item-listing item-readmore">
                                                        <a href="{{ compares[0].listingtypeid == 1 ? '/mua/bat-dong-san/hcm' : '/thue/bat-dong-san/hcm' }}">
                                                            <i class="ic ic-item-readmore"></i>
                                                            <p>Xem thêm</p>
                                                        </a>
                                                    </div>
                                                </div>
                                            </div>
                                        {% endif %}
                                    </div>
                                </div>
                                <div class="suggest-login" style="display: none">
                                    <div class="tab-inner">
                                        <p class="p-text"><i class="ic ic-warning"></i><span class="warning">{{ compareIds|length >= 2 ? 'Quý khách chỉ có thể so sánh tối đa cùng lúc 6 BĐS' : 'Chọn từ 2 BĐS trở lên để bắt đầu so sánh' }}</span></p>
                                        <div class="div-fav-list-arr">
                                            
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    {% endif %}
                    <div class="bl-button">
                        <button id="btn-rechoose" class="btn btn-gray"><i class="ic ic-choose"></i>Chọn lại</button>
                        <button id="btn-add-more" class="btn btn-orange {{ compareIds|length >= 6 ? 'disabled' : '' }} {{ (arrDiffFav|length == 0 and cartFav|length > 0) ? 'disabled' : '' }}"><i class="ic ic-submit"></i>Thêm vào so sánh <span class="num-compare-out">{{ compareIds|length > 0 ? ('(' ~ compareIds|length ~')') : '(0)' }}</span></button>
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
{% endif %}