<!-- Load Facebook SDK for JavaScript -->
<div id="fb-root"></div>
<script type="text/javascript">
	var optionsDetail = {{ options|json_encode }};
    var listingStatus = '{{ listing.statusId }}';
    var category = '{{ listing.districtName }}';
    {#var title = '{{ listing.title }}';#}
    var dataListingInfo = {{ listing|json_encode }};
    var pathName = '{{ pathName }}';
    var isProject = dataListingInfo.projectId ? true : false;
    var dataLoan = {
        listing: {{ listing|json_encode }},
        bankInfo: {{ bankInfo|json_encode }},
        loanAmount: {{ suggestLoan }}
    }
</script>
<!-- Photo Swipe -->
<script type="text/javascript" src="https://www.gstatic.com/charts/loader.js"></script>
<script src="https://maps.googleapis.com/maps/api/js?key={{ keysGoogle }}&libraries=places" async defer></script>
<script type="text/javascript">
    var postData = {
        message: "Đặt lịch xem từ trang chi tiết",
        links: ['{{renderListingLink(listing)}}'],
        rlistingIds: [{{listing.listingId}}],
        content_ids: {{ listing.listingId }},               
        content_category: {{ listing.districtId }},  
        value: {{ listing.price }},
        currency: '{{ listing.currency }}',
    };
    var listingGeo = [{{ listing.latitude}} , {{ listing.longitude}}];
    var price = {{ listing.price}};
    var rlistingId = '{{ listing.listingId}}';
    var listingTypeId = "{{ listing.listingTypeId }}";
    var propertyTypeId = "{{ listing.propertyTypeId }}";
    var districtName = '{{ listing.districtName}}';
    var maxLoan = {{ round(listing.price * 70 / 100)}};
    var popup = '{{ popup }}';
    var isOwner = '{{ listing.isOwner }}';
    var draftInfos = {{ draftInfos|json_encode }};
    var requestPostData = {
        "rListingId": {{listing.listingId}}      
    };
    var dialogWindowsType = "{{ listingType == 1 ? 'rao bán' : 'cho thuê' }}";
    {% if markers is defined %}
        var markers = {{ markers|json_encode }};
    {% else %}
        var markers = null;
    {% endif %}
    var propertyImages =
        [ {% for photo in listing.photos %}
            {% if (photo.link != "/assets/images/listing-no-image.jpg" ) %}
                { w: 1024, h:768 ,src:'{{photo.link}}', title : '{{photo.caption}}' },
            {% endif %}
        {% endfor %} ];
    var img360 = "{{ img360 }}"
</script>
{% if(listing.rented or isTransferDashboard) %}
    {% set disable_rented = 'disabled-rented' %}
    {% set hide_rented = 'hide-rented' %}
{% else %}
    {% set disable_rented = '' %}
    {% set hide_rented = '' %}
{% endif %}
{% if in_array(listing.listingId, cartFav) %}
    {% set activeClass = ' active' %}
    {% set activeText = 'Đã lưu' %}
{% else %}
    {% set activeClass = '' %}
    {% set activeText = 'Lưu tin' %}
{% endif %}
<div class="sec-breadcrumbs">
    <div class="container">
        <div class="breadcrumbs">
            {% for index,item in breadcrumbs %}
				{% if !loop.first %}
					{% if loop.last %}
						<a class="item" href="{{ item['href'] }}"> <b>{{ item['text'] }}</b> </a>
					{% else %}
						<a class="item" href="{{ item['href'] }}"> {{ item['text'] }} </a>
					{% endif %}
                {% else %}
                    <span class="item">{{ item['text'] }} </span>
                {% endif %}
            {% endfor %}            
        </div>
    </div>
</div>
<main id="main" class="sec-tb p-project-detail">
	<div class="container z-10">
		<div class="row">
			<div class="col-lg-12 col-md-12">
				<div class="project-detail-feature rtux">
                    {% include 'indexnew/partials/listing-detail-images-block.volt' %}
                    
                    <div class="groupIcon">
                        <span><i class="ic ic-sharp"></i>{{ listing.numberOfListingView|default(0) }}</span>
                        <span><i class="ic ic-car"></i>{{ listing.numberOfBookTours|default(0) }}</span>
                    </div>
                    <div class="wbtn">
                        {% if(!listing.isOwner) %}
                            <span
                                link="{{renderListingLink(listing)}}" listingid="{{listing.listingId}}" 
                                listingTypeId="{{ listing.listingTypeId }}" propertyTypeName="{{ listing.propertyTypeName }}" 
                                price="{{ listing.price }}" bathroom="{{ listing.bathRooms }}" 
                                bedroom="{{ listing.bedRooms }}" stamptype="{{ listing.stampType }}" 
                                neighborhood="{{ listing.districtName }}"
                                object='{"id":{{listing.listingId}} }' 
                                class="btn btnlike {{ listing.stampType == 1 ? 'hidden' : '' }} {{ activeClass }} 
                                save-listing save-listing-{{listing.listingId}} out-like">
                                <i class="ic ic-like"></i>&nbsp;<span>{{ activeText }}</span>
                            </span>
                        {% endif %}
                        <div class="share toggleClass" onclick="openModal('#popup-shared-detail');">
                            <div class="toggle"><i class="ic ic-share"></i> Chia sẻ</div>
                        </div>
                    </div>
                </div>
				<div class="row list-item t-detail-s">
					<div class="col-lg-8">
                        <div class="t-detail">
                            <h1 class="h3-title">{{ listing.title }}</h1>
                            <p class="p-project"><a href="{{ renderLinkProject(listing) }}">{{ listing.projectName }}</a></p>
                            <p class="p-address"><i class="ic ic-address"></i>{{ listing.streetName }}, {{ listing.wardName }}, {{ listing.districtName }}</p>
                            <div class="p-price-n">{{ listing.formatPrice }}
                                {% if(listing.listingTypeId == 1) %}
                                    <span class="average-price">{{ listing.formatUnitPrice }}</span>
                                {% endif %}
                                {% if(listing.listingTypeId == 1 and listing.propertyTypeId == 11) %}
                                    <div class="bl-tooltip">
                                        <p class="p-info-i">(Đơn giá đất: {{ listing.formatUnitLand }} <i class="ic ic-info"></i>)</p>
                                        <div class="div-tooltip">
                                            <b>Đơn giá đất:</b>Là đơn giá không bao gồm giá trị công trình. Đơn giá này được xác định dựa trên các thuật toán tự động và hệ thống dữ liệu thị trường của vietnamgroove. Đơn giá này chỉ mang tính chất tham khảo và không phải kết quả định giá chính thức. Để có kết quả định giá chính xác vui lòng liên hệ hotline <a class="tel" href="tel:*4663">*4663</a>
                                        </div>
                                    </div>
                                {% endif %}
                            </div>
                            <div class="label mb-10">
                                {% if (listing.stampType == 1 and listing.listingTypeId == 2) %}
                                    <span class="label-2">Đã thuê</span>
                                {% elseif (listing.stampType == 1 and listing.listingTypeId == 1) %}
                                    <span class="label-2">Đã bán</span>
                                {% else %}
                                    <span class="label-1">{{ (listing.listingTypeId == 1) ? 'Bán' : 'Thuê' }}</span>
                                {% endif %}
                                <div class="bl-status-detail">
                                    {% if listing.stampType == 6 or listing.stampType == 5  %} 
                                        <span class="label-2 verified tooltip-stamtype">Đã xác thực
                                            <div class="bl-tooltip-status tooltiptext">
                                                <span>Đã xác thực</span>
                                                Đội ngũ vietnamgroove đã đến tận nơi để xác thực thông tin BĐS, chủ nhà, giấy tờ pháp lý & tư vấn định giá. Đảm bảo BĐS sẵn sàng giao dịch.
                                                <a target="_blank" href="https://vietnamgroove.vn/tin-tuc/tai-sao-nen-chon-bat-dong-san-duoc-xac-thuc-tai-vietnamgroove">Xem thêm</a>
                                            </div>
                                        </span>
                                    {% elseif (listing.stampType == 7) %}
                                        <span class="label-2 verifying tooltip-stamtype">Đang xác thực
                                            <div class="bl-tooltip-status tooltiptext">
                                                <span>Đang xác thực</span>
                                                Đội ngũ vietnamgroove đang đến tận nơi để xác thực thông tin BĐS, chủ nhà, giấy tờ pháp lý & tư vấn định giá.
                                                <a target="_blank" href="https://vietnamgroove.vn/tin-tuc/tai-sao-nen-chon-bat-dong-san-duoc-xac-thuc-tai-vietnamgroove">Xem thêm</a>
                                            </div>
                                        </span>
                                    {% endif %}
                                </div>
                                <span class="label-3">ID {{ listing.listingId }}</span>
                                {% if(listing.isOwner and listing.listingTypeId == 1) %}
                                    <span id="update-price" class="label-update update-price">Điều chỉnh giá</span>
                                    <span id="update-image-infos" class="label-update update-image">Cập nhật hình ảnh</span>
                                {% endif %}
                            </div>
                            
                            {% if((listing.stampType == 6 or listing.stampType == 5) and !listing.useDefaultPhoto) %}
                                <!-- case 1 : Đã xác thực + useDefaultPhoto is false -->
                                <div class="highlight">
                                    <p class="p-accuracy"><b>Đã xác thực tận nơi:</b> thông tin BĐS, chủ nhà, giấy tờ pháp lý & tư vấn định giá. <b>Sẵn sàng giao dịch</b>.</p>
                                </div>
                            {% elseif ((listing.stampType == 6 or listing.stampType == 5) and listing.useDefaultPhoto) %}
                                <!-- case 2 : Đã xác thực + useDefaultPhoto is true -->
                                <div class="highlight">
                                    <p class="p-accuracy"><b>Đã xác thực tận nơi:</b> thông tin BĐS, chủ nhà, giấy tờ pháp lý & tư vấn định giá. <b>Sẵn sàng giao dịch</b>.</p>
                                    <p class="p-photo">
                                        <b>Ảnh riêng tư:</b> Chủ nhà yêu cầu không công khai hình ảnh trên Internet
                                        <i class="ic-info">
                                            <span class="bl-tooltip-status">
                                                vietnamgroove tôn trọng quyền riêng tư của chủ nhà. Liên hệ <a href="tel:*4663">*4663</a> xem hình ảnh chi tiết.
                                            </span>
                                        </i>
                                    </p>
                                </div>
                            {% elseif (listing.stampType == 7 and !listing.useDefaultPhoto) %}
                                <!-- case 3 : Đang xác thực + useDefaultPhoto is false -->
                            {% elseif (listing.stampType == 7 and listing.useDefaultPhoto) %}
                                <!-- case 4 : Đang xác thực + useDefaultPhoto is true -->
                                <div class="highlight">
                                    <p class="p-photo">
                                        <b>Ảnh riêng tư:</b> Chủ nhà yêu cầu không công khai hình ảnh trên Internet
                                        <i class="ic-info">
                                            <span class="bl-tooltip-status">
                                                vietnamgroove tôn trọng quyền riêng tư của chủ nhà. Liên hệ <a href="tel:*4663">*4663</a> xem hình ảnh chi tiết.
                                            </span>
                                        </i>
                                    </p>
                                </div>
                            {% endif %}
                            
                            <div class="bl-btn-right">
                                {% if listing.vrLink <> null %}
                                    <button class="btn btn-3D" onclick="openModal('#popup-images-detail', 'tab-3Dtour')"><i class="ic ic-3d"></i>3D Tour</button>
                                {% endif %}
                                <a id="show-map-listing" class="btn btn-location" onclick="openModal('#popup-images-detail', 'tab-map'); return false;"><i class="ic ic-location"></i>Xem bản đồ</a>
                                <a class="btn btn-compare compare"
                                    data-listingtypeid="{{ listing.listingTypeId }}" data-id="{{listing.listingId}}" 
                                    data-img="{{ listing.photos[0].link|default("/assets/images/Property_Default.jpg") }}" data-price="{{ listing.formatPrice }}" 
                                    data-address="{{ str_replace('Đường','Đ.',listing.streetName) }}, {{ listing.wardShortName }}, {{ listing.districtShortName }}"
                                    data-bathroom="{{ listing.bathRooms|default("--") }}" data-bedroom="{{ listing.bedRooms|default("--") }}"
                                    data-size="{{ listing.formatSize }}"
                                    data-projectname="{{ listing.projectName }}" 
                                    data-projectlink="{{ listing.projectName <> '' ? renderLinkProject(listing) : '' }}"
                                    >
                                    <i class="ic ic-compare-blue"></i>So sánh BĐS
                                </a>
                            </div>
                        </div>

                        {% if(bannerCms.status) %}
                            <!--banner-->
                            {% for index, banner in bannerCms.dataDesktop if index == 0 %}
                                <div class="bl-banner-detail">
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
                        
                        <div class="bl-parameter-listing">
                            <ul>
                                <li>
                                    <i class="ic ic-bed"></i>
                                    <span class="sp-text">Phòng ngủ</span>
                                    <span class="sp-info">{{ listing.bedRooms|default("--") }}</span>
                                </li>
                                <li>
                                    <i class="ic ic-bath"></i>
                                    <span class="sp-text">Phòng tắm</span>
                                    <span class="sp-info">{{ listing.bathRooms|default("--") }}</span>
                                </li>
                                <li>
                                    <i class="ic ic-acreage"></i>
                                    <span class="sp-text">Diện tích</span>
                                    <span class="sp-info">{{ listing.formatSize|default("--") }}</span>
                                </li>
                                <li>
                                    <i class="ic ic-direction"></i>
                                    <span class="sp-text">Hướng</span>
                                    <span class="sp-info">{{ listing.directionName|default("--") }}</span>
                                </li>
                                <li>
                                    <i class="ic ic-size-length"></i>
                                    <span class="sp-text">Chiều dài</span>
                                    <span class="sp-info">{{ listing.formatSizeLength|default("--") }}</span>
                                </li>
                                <li>
                                    <i class="ic ic-size-width"></i>
                                    <span class="sp-text">Chiều rộng</span>
                                    <span class="sp-info">{{ listing.formatSizeWidth|default("--") }}</span>
                                </li>
                            </ul>
                        </div>
                        {% if(listing.isOwner and listing.listingTypeId == 1) %}
                            <div class="service-call">
                                <span id="support-service" class="support-call">Cần vietnamgroove hỗ trợ - Liên hệ ngay</span>
                            </div>
                        {% endif %}
                        <div class="menucontent floating-menucontent">
                            <a class="scrollspy btnGallery active" href="#tab-overview" active-key="tab-overview">Tổng quan</a>
                            <a class="scrollspy btnGallery" href="#tab-detail" active-key="tab-detail">Thông tin chi tiết</a>
                            {% if listing.advantages is not empty %}
                                <a class="scrollspy btnGallery" href="#tab-utilities" active-key="tab-utilities">Thông tin thêm</a>
                            {% endif %}
                            {% if(listing.listingTypeId == 1 and listing.propertyTypeId != 8) %}
                                <a class="scrollspy btnGallery" href="#tab-fluctuation" active-key="tab-fluctuation">Biến động giá</a>
                            {% endif %}
                            {#<a class="scrollspy btnGallery" href="#tab-utilities-area" active-key="tab-utilities-area">Tiện ích khu vực</a>#}
                            {% if(listing.projectId) %}
                                <a class="scrollspy btnGallery" href="#tab-project" active-key="tab-project">dự án</a>
                            {% endif %}
                            {% if(!listing.isOwner and listing.listingTypeId == 1) %}
                                <a class="scrollspy btnGallery" href="#tab-bankLoanBody" active-key="tab-bankLoanBody">khoản vay</a>
                            {% endif %}
                        </div>
                        <div id="detail-tab" class="boxwidget">
                            <div class="acordion-detail box-collapse">
                                <div id="tab-overview" class="tab show" on-active="tab-overview">
                                    <h2 class="tab-title">TỔNG QUAN<span class="triangle"> <i class="icon-arrow-2 ib"></i></span></h2>
                                    <div class="tab-content entry-content" style="display: block;">
                                        <div>{{ strip_tags(listing.description, '<p>, <strong>, <br>, <div>, <i>, <sub>, <sup>') }}</div>
                                    </div>
                                </div>
                                <div id="tab-detail" class="tab" on-active="tab-detail">
                                    <h2 class="tab-title">THÔNG TIN CHI TIẾT<span class="triangle"><i class="icon-arrow-2 ib"></i></span></h2>
                                    <div class="tab-content entry-content">
                                        <ul class="ul-introduce col-md-5">
                                            <li>
                                                <span class="sp-title">
                                                    <i class="ic ic-bed"></i> Phòng ngủ
                                                </span>
                                                <span class="sp-info">
                                                    {{  listing.bedRooms|default("--") }}
                                                </span>
                                            </li>
                                            <li>
                                                <span class="sp-title">
                                                    <i class="ic ic-bath"></i> Phòng tắm
                                                </span>
                                                <span class="sp-info">
                                                    {{ listing.bathRooms|default("--")  }}
                                                </span>
                                            </li>
                                            <li>
                                                <span class="sp-title">
                                                    <i class="ic ic-direction"></i> Hướng
                                                </span>
                                                <span class="sp-info">
                                                    {{ listing.directionName|default("--")  }}
                                                </span>
                                            </li>
                                            <li>
                                                <span class="sp-title">
                                                    <i class="ic ic-status-quo-name"></i> Hiện trạng nhà
                                                </span>
                                                <span class="sp-info">
                                                    {{ listing.statusQuoName|default("--")  }}
                                                </span>
                                            </li>
                                            <li>
                                                <span class="sp-title">
                                                    <i class="ic ic-use-right-type-name"></i> Giấy tờ
                                                </span>
                                                <span class="sp-info">
                                                    {{ listing.useRightTypeName|default("--")  }}
                                                </span>
                                            </li>
                                            <li>
                                                <span class="sp-title">
                                                    <i class="ic ic-format-number-floor"></i> Kết cấu nhà
                                                </span>
                                                <span class="sp-info">
                                                    {{ listing.formatNumberFloor|default("--")  }}
                                                </span>
                                            </li>
                                        </ul>
                                        <ul class="ul-introduce col-md-5 float-right">
                                            <li>
                                                <span class="sp-title">
                                                    <i class="ic ic-acreage"></i> Diện tích đất
                                                </span>
                                                <span class="sp-info">
                                                    {{ listing.formatLotSize|default("--") }}
                                                </span>
                                            </li>
                                            <li>
                                                <span class="sp-title">
                                                    <i class="ic ic-format-size"></i> Diện tích sử dụng
                                                </span>
                                                <span class="sp-info">
                                                    {{ listing.formatFloorSize|default("--") }}
                                                </span>
                                            </li>
                                            <li>
                                                <span class="sp-title">
                                                    <i class="ic ic-size-length"></i> Chiều dài
                                                </span>
                                                <span class="sp-info">
                                                    {{ listing.formatSizeLength|default("--") }}
                                                </span>
                                            </li>
                                            <li>
                                                <span class="sp-title">
                                                    <i class="ic ic-size-width"></i> Chiều rộng
                                                </span>
                                                <span class="sp-info">
                                                    {{ listing.formatSizeWidth|default("--") }}
                                                </span>
                                            </li>
                                            <li>
                                                <span class="sp-title">
                                                    <i class="ic ic-format-alley"></i> Độ rộng hẻm
                                                </span>
                                                <span class="sp-info">
                                                    {{ listing.formatAlley|default("--") }}
                                                </span>
                                            </li>
                                            <li>
                                                <span class="sp-title">
                                                    <i class="ic ic-road-frontage-width"></i> Độ rộng mặt tiền đường
                                                </span>
                                                <span class="sp-info">
                                                    {{ listing.formatRoadFrontage|default("--") }}
                                                </span>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                {% if listing.advantages is not empty %}
                                    <div id="tab-utilities" class="tab" on-active="tab-utilities">
                                        <h2 class="tab-title">Thông tin thêm<span class="triangle"> <i class="icon-arrow-2 ib"></i></span></h2>
                                        <div class="tab-content entry-content">
                                            <ul class="cols-3">
                                                {% for advantage in listing.advantages %}
                                                    <li><span>{{ advantage.name }}</span></li>
                                                {% endfor %}
                                            </ul>
                                        </div>
                                    </div>
                                {% endif %}
                                {% include "indexnew/_tab-improve-pricing-detail.volt" %}
                                {% if(listing.projectId) %}
                                    <div id="tab-project" class="tab" on-active="tab-project">
                                        <h2 class="tab-title">Dự án<span class="triangle"> <i class="icon-arrow-2 ib"></i></span></h2>
                                        <div class="tab-content entry-content">
                                            <div class="d-info-overview title">
                                                <span>Tên dự án:</span> {{ listing.projectName }}
                                            </div>
                                            <div class="d-info-overview">
                                                <span><i class="ic ic-location"></i> Vị trí:</span> {{ listing.project.address }}
                                            </div>
                                            <div class="d-info-overview">
                                                <span><i class="ic ic-investor"></i> Chủ đầu tư:</span> {{ listing.project.investorName }}
                                            </div>
                                            <div class="d-info-overview">
                                                <span><i class="ic ic-scale"></i> Quy mô:</span> {{ listing.project.numberOfBlocks }} block, {{ listing.project.numberOfUnits }} căn hộ
                                            </div>
                                            <p class="p-text">{{ listing.projectDescription }}</p>
                                            <p class="p-readmore"><a href="{{ renderLinkProject(listing) }}">Xem chi tiết</a></p>
                                        </div>
                                    </div>
                                {% endif %}
                                {% if(!listing.isOwner and listing.listingTypeId == 1) %}
                                    <div id="tab-bankLoanBody" class="bankLoanBody tab" on-active="tab-bankLoanBody">
                                        <h2 class="tab-title">Khoản vay<span class="triangle"> <i class="icon-arrow-2 ib"></i></span></h2>
                                        <div class="tab-content entry-content"></div>
                                    </div>
                                {% endif %}
                            </div>
                            
                        </div>
					</div>
                    {% if(!listing.isOwner) %}
                        <div class="col-lg-4 sidebar {{ disable_rented }}">
                            <div class="widget widget-tuvan">
                                <div class="widget-title widget-title-3">Đăng ký xem nhà</div>
                                <div class="widget-content">
                                    <div class="form-tuvan form-info">
                                        <label class="input-inset form-group">
                                            <i class="ic ic-user"></i>
                                            <input name="name" id="customer-name" type="text" class="input" placeholder="{{ user ? "Nhập họ tên khách hàng (*)" : "Nhập họ tên (*)" }}" value="{{ user['type_user'] !== 4 ? user['name'] : '' }}" {{ user['type_user'] !== 4 and user["name"] ? "disabled" : "" }} />
                                        </label>
                                        <label class="input-inset form-group">
                                            <i class="ic ic-email"></i>
                                            <input name="email" id="customer-email" type="text" class="input" placeholder="{{ user ? "Nhập email khách hàng" : "Nhập email" }}" value="{{ user['type_user'] !== 4 ? user['email'] : '' }}" {{ user['type_user'] !== 4 and user["email"] ? "disabled" : "" }} />
                                        </label>
                                        <label class="input-inset form-group">
                                            <i class="ic ic-phone"></i>
                                            <input name="phone" id="customer-phone" type="text" class="input" placeholder="{{ user ? "Nhập số điện thoại khách hàng (*)" : "Nhập số điện thoại (*)" }}" value="{{ user['type_user'] !== 4 ? user['phone'] : '' }}" {{ user['type_user'] !== 4 and user["phone"] ? "disabled" : "" }} />
                                        </label>
                                        <label class="datetime-input-icon form-group">
                                            <span>
                                                <span>
                                                    <i class="ic input-inset ic-date"></i>
                                                </span>
                                            </span>
                                            <input title="Bạn vui lòng chọn trong 14 ngày gần nhất" name="date" id="request-date" class="input" placeholder="dd / mm / yyyy" />
                                        </label>	
                                        <button id="btnSendInfo" 
                                        listingid="{{listing.listingId}}"
                                        class="btn btn-3 send-request-top"><i class="ic ic-car"></i>Đặt ngay</button>
                                    </div>
                                    <div class="div-cta">
                                        <p>hoặc</p>
                                        <div class="bl-a-cta">
                                            <a id="btn-more-advisor" class="bl-a a-advisory">Tư vấn thêm</a>
                                            <a id="btn-callback" class="bl-a a-call">Gọi lại cho tôi</a>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    {% endif %}
                    <!--Seller Report-->
                    {% if listing.isOwner %}
                        {% if listing.statusId == 3 %}
                            <!--DOWNLOAD Seller Report-->
                            {% if(listing.showSellerReport) %}
                                <div class="col-lg-4 bl-seller">
                                    <div class="seller-report-download seller-report">
                                        <p class="title">Báo cáo tình trạng BĐS của Quý khách</p>
                                        <div class="bl-download scroll">
                                            {% for index, file in downloadFiles %}
                                                <a target="_blank" href="{{ file.pdf }}" class="btn-download">
                                                    <i class="ic ic-file"></i> <span>BAO-CAO-BDS-{{date('d-m-Y', file.createdAt/1000)}}.pdf</span> <i class="ic ic-download"></i>
                                                </a>
                                            {% endfor %}
                                        </div>
                                        {% if(totalItemsPdf > 6) %}
                                            <input type="hidden" id="totalPdf" value="{{ totalItemsPdf }}"/>
                                            <div class="text-center">
                                                <a id="view-more-pdf" class="btn btn-allview">Xem thêm</a>
                                            </div>
                                        {% endif %}
                                    </div>
                                </div>
                            {% else %}
                                <div class="col-lg-4 bl-seller">
                                    <div class="seller-report-download seller-report">
                                        <p class="title">Báo cáo tình trạng BĐS của Quý khách</p>
                                        <div class="no-report">
                                            Bất động sản của quý khách chưa có báo cáo nào.
                                        </div>
                                    </div>
                                </div>
                            {% endif %}
                        {% endif %}
                    {% endif %}
				</div>
                
			</div>
			<div class="col-lg-12 col-md-12 sidebar">
                <!--BDS cung du an-->
                {% if listing.projectId is not empty %} 
                    {% include 'indexnew/partials/sameproject' with [
                        "urlDetailProject": urlDetailProject, 
                        "listing": listing
                    ] %}
                {% endif %}
                {% include 'indexnew/partials/sameprice' with ["linkViewAllSamePrice": linkViewAllSamePrice] %}
                {% include 'indexnew/_find_street_by_type.volt' %}
                {% include 'indexnew/_find_district_by_type.volt' %}
			</div>
		</div>
	</div>
</main>
{% include "indexnew/modal-pc/modal-thongbao.volt" %}
{% if(!listing.isOwner) %}
    <div class="popupTuvan {{hide_rented}}">
        <a class="btnModal" data-modal="tuvanModal">
            <span class="s1">Đăng ký tư vấn đặt lịch xem BĐS!!</span>
            <span class="btn btn-3">
                Đăng ký xem nhà ngay  &nbsp; <i class="icon-date"></i>
            </span>
        </a>
    </div>
    {% if(listing.listingTypeId == 1) %}
        <!-- popup vay vốn -->
        {% include 'indexnew/modal-pc/_vayvon.volt' %}
    {% endif %}
{% endif %}
{% if img360 %}
    <!-- modal 360 -->
    <div class="modal modal-popup fade" id="modal-show-360" tabindex="-1" role="dialog" aria-labelledby="myModalLabel">
        <div class="modal-dialog modal-lg custom-modal-360">
            <div class="modal-content">
                <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
                <div class="modal-body">
                    <iframe class="iframe-show-360" allowfullscreen frameborder="0" src="{{ img360 }}"></iframe>
                </div>
            </div>
        </div>
    </div>
{% endif %}
{% if listing.vrLink <> null %}
    <!-- modal 3d virtual -->
    <div class="modal modal-popup fade" id="modal-show-3d" tabindex="-1" role="dialog" aria-labelledby="myModalLabel">
        <div class="modal-dialog modal-lg custom-modal-3d">
            <div class="modal-content">
                <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
                <div class="modal-body">
                    <iframe class="iframe-show-3d" allowfullscreen frameborder="0" src="{{ listing.vrLink }}"></iframe>
                </div>
            </div>
        </div>
    </div>
{% endif %}
{% if(!listing.isOwner) %}
    <!-- popup đlx when click on scroll to footer -->
    <div id="tuvanModal" class="myModal tvModal"> 
        <span class="btnModal overlay"></span>
        <div class="container ">
            <div class="contentModal ">
                <span class="btnModal btn-close"><i class="icon-close"> </i></span>
                <div class="modal-heading">Đăng ký xem nhà</div>
                <div class="form-tuvan-modal row">
                    <div class="col-6">
                        <label class="input-inset form-group">
                            <i class="icon-user2"></i>
                            <input name="name" class="input" id="modal-customer-name" placeholder="{{ user ? "Nhập họ tên khách hàng (*)" : "Nhập họ tên (*)" }}" value="{{ user['type_user'] !== 4 ? user['name'] : '' }}" {{ user['type_user'] !== 4 and user["name"] ? "disabled" : "" }}/>
                        </label>						
                    </div>
                    <div class="col-6">
                        <label class="input-inset form-group">
                            <i class="input-inset icon-date"></i>
                            <input title="Bạn vui lòng chọn trong 14 ngày gần nhất" name="date" id="modal-request-date" class="input" placeholder="dd / mm / yyyy" />
                        </label>							
                    </div>
                    <div class="col-6">
                        <label class="input-inset form-group">
                            <i class="icon-phone1"></i>
                            <input name="phone" id="modal-customer-phone" class="input" placeholder="{{ user ? "Nhập số điện thoại khách hàng (*)" : "Nhập số điện thoại (*)" }}" value="{{ user['type_user'] !== 4 ? user['phone'] : '' }}" {{ user['type_user'] !== 4 and user["phone"] ? "disabled" : "" }}/>
                        </label>						
                    </div>
                    <div class="col-6">
                        <label class="input-inset form-group">
                            <i class="icon-mail-2"></i>
                            <input name="email" id="modal-customer-email" class="input" placeholder="Nhập email" placeholder="{{ user ? "Nhập email khách hàng" : "Nhập email" }}" value="{{ user['type_user'] !== 4 ? user['email'] : '' }}" {{ user['type_user'] !== 4 and user["email"] ? "disabled" : "" }}/>
                        </label>						
                    </div>
                    <div class="col-12">
                        <button id="btnSendInfoModal" class="btn btn-3 btn170 send-request-bottom">Đặt ngay</button> 
                    </div>
                </div>
            </div>
        </div>
    </div>
{% endif %}

<!-- modal Seller Report -->
{% if(listing.isOwner) %}
    <!-- modal đăng ký hỗ trợ dịch vụ từ vietnamgroove -->
    <div class="modal fade modal-popup modal-detail popup-support-service" data-backdrop="static" id="popup-support-service" role="dialog">
        <div class="modal-dialog modal-lg" role="document">
            <div class="modal-content">
                <button type="button" id="close-popup" class="close" data-dismiss="modal" aria-label="Close"></button>
                <div class="modal-header">
                    QUÝ KHÁCH CẦN HỖ TRỢ DỊCH VỤ NÀO TỪ vietnamgroove
                </div>
                <div class="modal-body">
                    <p class="p-service">Các dịch vụ của <span>vietnamgroove</span></p>
                    <div class="div-li">
                        <label class="checkbox">
                            <input {{in_array(1,servives.serviceIds) ? 'checked="checked"' : ''}} type="checkbox" class="support-service-opt" name="" value="1"> 
                            <span></span>
                            <div>
                                <p class="p-title">Dịch vụ Tư vấn pháp lý chuyên sâu</p>
                                <p class="p-text">*Dịch vụ Pháp lý gồm: Đăng bộ sang tên, Kê khai di sản thừa kế, Hoàn công nhà ở, Hợp thức hóa Giấy phép xây dựng, Gia hạn thời hạn sử dụng đất,...</p>
                            </div>
                        </label>
                    </div>
                    <div class="div-li">
                        <label class="checkbox">
                            <input {{in_array(2,servives.serviceIds) ? 'checked="checked"' : ''}} type="checkbox" class="support-service-opt" name="" value="2"> 
                            <span></span>
                            <div>
                                <p class="p-title">Dịch vụ tư vấn định giá</p>
                                <p class="p-text">*Dịch vụ tư vấn định giá gồm: Tư vấn chiến lược giá, Kiểm tra quy hoạch, </p>
                            </div>
                        </label>
                    </div>
                    <div class="div-li">
                        <label class="checkbox">
                            <input {{in_array(3,servives.serviceIds) ? 'checked="checked"' : ''}} type="checkbox" class="support-service-opt" name="" value="3"> 
                            <span></span>
                            <div>
                                <p class="p-title">Dịch vụ Ký gửi BĐS Đặc biệt</p>
                                <p class="p-text">*Ký gửi BĐS Đặc biệt giúp nhà của Quý khách được quảng cáo, phủ sóng đa kênh, kèm theo nhiều dịch vụ hỗ trợ khác về giá bán.</p>
                            </div>
                        </label>
                    </div>
                    <div class="div-li li-input">
                        <label class="checkbox">
                            <input {{in_array(4,servives.serviceIds) ? 'checked="checked"' : ''}} type="checkbox" class="support-service-opt other-service" name="" value="4"> 
                            <span></span>
                            <div>
                                <p class="p-title">Dịch vụ khác</p>
                                <input type="text" name="" placeholder="Nhập nội dung" class="input-text-support-service input-text" value="{{in_array(4,servives.serviceIds) ? servives.otherNote : ''}}" />
                            </div>
                        </label>
                    </div>
                    <p style="margin:0;text-align:center;color:red;" id="error-message-popup-service"></p>
                    <div class="div-button">
                        <button id="btnRequestService" class="btn btn-submit">Yêu cầu dịch vụ</button>
                        <p class="text-blue"><a class="btn-request-help" data-request-help="service" href="javascript:void(0)">Tôi muốn tư vấn thêm, gọi hotline >></a></p>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <!-- modal cập nhật giá -->
    <div class="modal fade modal-popup modal-detail popup-update-price" data-backdrop="static" id="popup-update-price" role="dialog">
        <div class="modal-dialog modal-lg" role="document">
            <div class="modal-content">
                <button type="button" id="close-popup" class="close" data-dismiss="modal" aria-label="Close"></button>
                <div class="modal-header">
                    GIÁ BÁN MONG MUỐN ĐIỀU CHỈNH
                </div>
                <div class="modal-body">
                    <p class="p-title">Giá bán điều chỉnh </p>
                    <div class="div-chart">
                        <p class="warning-price" {{ draftInfos.price > listing.avgPrice ? '' : 'style="display: none"' }}>Giá của Quý khách đề xuất đang cao hơn thị trường, Quý khách nên điều chỉnh thêm</p>
                        <p class="p-price">* Mức giá đề xuất của vietnamgroove dựa theo giá TB thị trường là: <span id="avg-price">{{ listing.avgPrice/1000000000 }} tỷ</span></p>
                        <input id="range-slide-popup-price" class="price-range-input_popup"/>
                        <p class="p-price-2"> >> Ước tính sau khi thay đổi: <span class="price-changed-avg">{{ round((listing.avgPrice/listing.size)/1000000, 0) }}</span> triệu/m2</p>
                    </div>
                    <div class="div-button">
                        <input type="text" id="price-after-changed" class="hidden" />
                        <button id="btn-change-price" class="btn btn-submit">Thay đổi giá bán</button>
                        <p class="text-blue"><a class="btn-request-help" data-request-help="price" href="javascript:void(0)">Tôi muốn tư vấn thêm, gọi hotline >></a></p>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <!-- modal cập nhật hình ảnh + thông tin -->
    <div class="modal fade modal-popup modal-detail popup-update-image" data-backdrop="static" id="popup-update-image" role="dialog">
        <div class="modal-dialog modal-lg" role="document">
            <div class="modal-content">
                <button type="button" id="close-popup" class="close" data-dismiss="modal" aria-label="Close"></button>
                <div class="modal-header">
                    <i class="back-step icon-arrow-4" style="display: none"></i> CẬP NHẬT THÔNG TIN ĐỂ GÂY ẤN TƯỢNG VỚI KHÁCH HÀNG
                </div>
                <div class="modal-body">
                    <div id="block-images" class="block-info info-1">
                        <p class="title">1. Hình ảnh <i>(*Mẹo: Dọn dẹp nhà sạch sẽ trước khi chụp. Chụp nhiều góc chụp. Gửi nhiều hình ảnh, tối đa 10 ảnh)</i></p>
                        <div id="new-images" class="div-add-img">
                            {% for index, photoNew in draftInfos.photos %}
                                {% if (photoNew.isNew) %}
                                    <div class="bl-img bl-item-new-image">
                                        <img src="{{ photoNew.link }}" alt="vietnamgroove" class="img-listing item-new-image" />
                                        <span class="span-status remove remove-item-new" onclick="removeInput(this);"></span>
                                    </div>
                                {% endif %}
                            {% endfor %}
                            <div id="add-more-image" class="bl-img add-more-image add" {{ draftInfos.numberNewPhotos >= 10 ? 'style="display: none;"' : ''}}>
                                <label for="upload-file" class="img-pointer">
                                    <img id="image_listing" class="image_listing" src="/assets/modules/detail/images/add-image.png" alt="vietnamgroove" />
                                </label>
                                <input class="upload-image" type="file" id="upload-file" data-target="#image_listing" name="image_file[]" accept="image/*" multiple="">
                            </div>
                        </div>
                        <div class="bl-button">
                            <p class="text">Hình ảnh đang hiển thị</p>
                            <div class="buttons">
                                <button id="remove-img" class="btn btn-remove">Xoá</button>
                                <button id="undo-remove" class="btn btn-undo">Khôi phục</button>
                            </div>
                        </div>
                        <div id="images-showing" class="div-show-img">
                            {% for photoShowing in draftInfos.photos %}
                                {% if (photoShowing.isNew == null or photoShowing.isNew == false) %}
                                    <div class="bl-img bl-item-image-showing {{ photoShowing.isDeleted ? 'remove' : '' }}">
                                        <img src="{{ photoShowing.link }}" alt="vietnamgroove" class="img-listing item-image-showing {{ photoShowing.isDeleted ? 'remove' : '' }}" />
                                        <span class="span-status"></span>
                                        <span class="span-remove">Đã xoá</span>
                                    </div>
                                {% endif %}
                            {% endfor %}
                        </div>
                        <p style="margin:0;text-align:center;color:red;" id="error-images-showing"></p>
                        <div class="div-button">
                            <button id="continue-update-infos" class="btn btn-submit">Tiếp tục</button>
                            <p class="text-blue"><a class="btn-request-help" data-request-help="image">Tôi muốn tư vấn thêm, gọi hotline >></a></p>
                        </div>
                    </div>
                    <div id="block-infos" class="block-info info-2" style="display: none;">
                        <p class="title">2. Thông tin <i>(Nếu Quý khách đang thiếu cần bổ sung thêm)</i></p>
                        <div class="div-form-info">
                            <div class="row">
                                <div class="col-6">
                                    <div class="row">
                                        <div class="col-12 col-full">
                                            <label class="col-4 col-label">Độ rộng hẻm</label>
                                            <div class="col-4 col-input">
                                                <input id="alley_width" type="text" name="alley_width" class="form-control" value="{{ draftInfos.alleyWidth }}" />
                                            </div>
                                            <label class="col-1 col-label text-lb">m</label>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-6">
                                    <div class="row">
                                        <div class="col-12 col-full">
                                            <label class="col-3 col-label">Phòng ngủ</label>
                                            <div class="col-4 col-input">
                                                <div class="qualitys input">
                                                    <a class="minus"><i class="icon-minus-2"></i></a>
                                                    <input id="bedRoom" type="text" name="bed_room" minvalue="0" maxvalue="20" placeholder="0" value="{{ draftInfos.bedrooms|default('1') }}" />
                                                    <a class="plus"><i class="icon-plus-2"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-6">
                                    <div class="row">
                                        <div class="col-12 col-full">
                                            <label class="col-4 col-label">Kết cấu nhà</label>
                                            <div class="col-4 col-input">
                                                <div class="qualitys input">
                                                    <a class="minus"><i class="icon-minus-2"></i></a>
                                                    <input id="numberFloor" type="text" name="number_floor" minvalue="0" maxvalue="20" placeholder="0" value="{{ draftInfos.numberFloor|default('1') }}" />
                                                    <a class="plus"><i class="icon-plus-2"></i></a>
                                                </div>
                                            </div>
                                            <label class="col-1 col-label text-lb">lầu</label>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-6">
                                    <div class="row">
                                        <div class="col-12 col-full">
                                            <label class="col-3 col-label">WC</label>
                                            <div class="col-4 col-input">
                                                <div class="qualitys input">
                                                    <a class="minus"><i class="icon-minus-2"></i></a>
                                                    <input id="bathRoom" type="text" name="bath_room" minvalue="0" maxvalue="20" placeholder="0" value="{{ draftInfos.bathrooms|default('1') }}">
                                                    <a class="plus"><i class="icon-plus-2"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-6">
                                    <div class="row">
                                        <div class="col-12 col-full">
                                            <label class="col-4 col-label">Hướng</label>
                                            <div class="col-4 col-input">
                                                <select id="direction" class="form-control">
                                                    {% for direction in directions %}
                                                        <option {{ direction.directionId == draftInfos.directionId ? "selected" : "" }} id="label_direction_{{ direction.directionId }}" value="{{ direction.directionId }}">{{ direction.directionName }}</option>
                                                    {% endfor %}
                                                </select>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-6">
                                    <div class="row">
                                        <div class="col-12 col-full">
                                            <label class="col-3 col-label">Khác</label>
                                            <div class="col-8 col-input">
                                                <input id="anymore" type="text" name="anymore" class="form-control" value="{{ draftInfos.others }}"/>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="div-button">
                            <button id="btn-submit-update" class="btn btn-submit">Cập nhật</button>
                            <p class="text-blue"><a class="btn-request-help" data-request-help="image">Tôi muốn tư vấn thêm, gọi hotline >></a></p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
                        
    <!-- modal liên hệ  -->
    <div class="modal fade modal-popup modal-detail popup-contact" id="popup-contact" role="dialog">
        <div class="modal-dialog modal-lg" role="document">
            <div class="modal-content">
                <button type="button" id="close-popup" class="close" data-dismiss="modal" aria-label="Close"></button>
                <div class="modal-header">
                    GIÁ BÁN MONG MUỐN ĐIỀU CHỈNH
                </div>
                <div class="modal-body">
                    <p class="p-text">Liên hệ với chúng tôi theo Hotline <br> <i>Hỗ trợ khách hàng</i></p>
                    <p class="p-tel"><a href="tel:*4663">*4663</a></p>
                </div>
            </div>
        </div>
    </div>
    
    <!-- modal thông báo giá thành công  -->
    <div class="modal fade modal-popup modal-detail popup-update-success" id="popup-update-success" role="dialog">
        <div class="modal-dialog modal-lg" role="document">
            <div class="modal-content">
                <button type="button" id="close-popup" class="close" data-dismiss="modal" aria-label="Close"></button>
                <div class="modal-header">
                    GIÁ BÁN MONG MUỐN ĐIỀU CHỈNH
                </div>
                <div class="modal-body">
                    <p class="message-info">Giá bán Quý khách đề xuất đã được gửi đến bộ phận chịu trách nhiệm xác nhận,<br/>vietnamgroove sẽ thông báo đến Quý khách khi giá được cập nhật</p>
                    <button class="btn btn-submit" data-dismiss="modal" aria-label="Close">OK</button>
                </div>
            </div>
        </div>
    </div>
{% else %}
    <!-- CTA : tư vấn thêm -->
    <div class="modal fade modal-popup modal-detail modal-cta popup-more-advisor" id="popup-more-advisor" role="dialog">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <button type="button" id="close-popup" class="close" data-dismiss="modal" aria-label="Close"></button>
                <div class="modal-body">
                    <p class="p-title">Tư vấn thêm</p>
                    <form class="form-info-advisor form-info-cta">
                        <div class="form-group">
                            <input type="text" name="advisor_name" id="advisor-name" placeholder="Họ tên (*)" class="form-control" />
                        </div>
                        <div class="form-group">
                            <input type="text" name="advisor_phone" id="advisor-phone" placeholder="Số điện thoại (*)" class="form-control" />
                        </div>
                        <div class="form-group">
                            <input type="text" name="advisor_email" id="advisor-email" placeholder="Email" class="form-control" />
                        </div>
                        <p class="p-noted">Khi Quý khách gửi yêu cầu. Chúng tôi sẽ liên hệ lại để tư vấn cho Quý khách hoàn toàn miễn phí</p>
                        <div class="text-center">
                            <button id="submit-advisor" class="btn btn-popup">Gửi đi</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
    <!-- CTA : call back -->
    <div class="modal fade modal-popup modal-detail modal-cta popup-call-back" id="popup-call-back" role="dialog">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <button type="button" id="close-popup" class="close" data-dismiss="modal" aria-label="Close"></button>
                <div class="modal-body">
                    <p class="p-title">Gọi lại cho tôi</p>
                    <form class="form-info-callback form-info-cta">
                        <div class="form-group">
                            <input type="text" name="advisor_name" id="callback-name" placeholder="Tên quý khách (*)" class="form-control" />
                        </div>
                        <div class="form-group">
                            <input type="text" name="advisor_phone" id="callback-phone" placeholder="Số di động của quý khách(*)" class="form-control" />
                        </div>
                        <p class="p-noted">Khi Quý khách gửi yêu cầu. Chúng tôi sẽ liên hệ lại để tư vấn cho Quý khách hoàn toàn miễn phí</p>
                        <div class="text-center">
                            <button id="submit-callback" class="btn btn-popup">Gửi đi</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
    <!-- CTA : thank you -->
    <div class="modal fade modal-popup modal-detail modal-cta popup-thankyou" id="popup-thankyou" role="dialog">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <button type="button" id="close-popup" class="close" data-dismiss="modal" aria-label="Close"></button>
                <div class="modal-body">
                    <p class="p-title">Cảm ơn Quý khách!</p>
                    <form class="form-info-detail form-info-cta">
                        <p class="p-info">Thông tin của Quý khách đã được gửi đi. vietnamgroove sẽ liên hệ lại với Quý khách sớm nhất</p>
                        <div class="text-center">
                            <button data-dismiss="modal" aria-label="Close" class="btn btn-popup">Đóng</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
{% endif %}
<!-- compare-listing -->
<div class="comparelisting">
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
<!-- popup hình ảnh - v5 -->
{% include "indexnew/modal-pc/_images-list-listing-detail.volt" %}

{% include "indexnew/modal-pc/_shared-listing-detail.volt" %}

<script src="https://sp.zalo.me/plugins/sdk.js"></script>