<script type="text/javascript">
    var slugProjectName = '{{ slugProjectName }}';
 	var dataProjectInfo = {{ project|json_encode }};
 	var filteredImages = {{ filtered_images|json_encode }};
    var propertyImages =
    [ {% for photo in project.photos %}
        {% if (photo.link != "/assets/images/listing-no-image.jpg" ) %}
            { w: 1024, h:768 ,src:'{{photo.link}}', title : '{{photo.caption}}' },
        {% endif %}
    {% endfor %} ];
</script>

<div class="sec-breadcrumbs" >
    <div class="container">
        <div class="breadcrumbs">
            <span class="item">Dự án</span> 
			<span class="item">{{ project.projectName }}</span> 
        </div>
    </div>
</div>
<div class="project-detail-feature">
    <div class="owl-carousel s-loop owl-per s-dots s-auto s-nav bl-img" paramowl="margin=0" >
        {% for index,photo in project.photos %}
            <div class="item {{ index === 0 ? "active" : ""}}" data-index="{{ index }}">
                <a class="img tRes_50">
                    <img class="" src="{{ photo.thumb500x375Link }}" onerror="this.src='/assets/images/listing-no-image.jpg'" alt="{{ project.projectName }}" />
                </a>
            </div>
        {% endfor %}
    </div>
    <div class="share toggleClass">
		<div class="toggle" onclick="openModal('#popup-shared-detail');"> <i class="ic ic-share"></i></div>
	</div>
</div>

<main id="main" class="p-project-detail du-an">
    <div class="t-detail">
        <h1 class="h4">{{ project.projectName }}</h1>
        <p class="p-status-p"><span>{{ project.statusName }}</span></p>
    </div>
    <div class="bl-scroll">
        <div class="menucontent floating-menucontent">
            <a class="active scrollspy" href="#introduce" active-key="introduction">Tổng quan dự án</a>
            {% if project.numberOfListingForRent is not empty %}
                <a class="scrollspy bds" href="#apartments" data-type="2">BĐS Thuê ({{ project.numberOfListingForRent }})</a>
            {% endif %}
            {% if project.numberOfListingForSale is not empty %}
                <a class="scrollspy bds" href="#apartments" data-type="1">BĐS Bán ({{ project.numberOfListingForSale }})</a>
            {% endif %}
            <a class="scrollspy" href="#info" active-key="info">Thông tin chi tiết</a>
            {% if project.infrastructure is not empty %}
                <a  class="scrollspy" href="#location" active-key="location">Vị trí</a>
            {% endif %}
            {% if filtered_length > 0 %}
                <a  class="scrollspy" href="#gallery" active-key="gallery">Hình ảnh</a>
            {% endif %}
            {% if project.groundDesign is not empty %}
                <a  class="scrollspy" href="#ground" active-key="ground">Thiết kế mặt bằng</a>
            {% endif %}
            {% if project.amenities is not empty %}
                <a  class="scrollspy" href="#utilities" active-key="utilities">Tiện ích</a>
            {% endif %}
            {% if filtered_buildings|length > 0 %}
                <a  class="scrollspy" href="#building" active-key="building">Tòa nhà</a>
            {% endif %}
            {% if project.documents is not empty %}
                <a  class="scrollspy" href="#references" active-key="references">Tài liệu tham khảo</a>
            {% endif %}
        </div>
    </div>


    <div class="acordion-detail box-collapse">
        <div id="introduce" class="tab show" on-active="introduction">
            <div class="tab-title" >Tổng quan dự án <span class="triangle"> <i class="icon-arrow-2 ib"></i>  </span></div>
            <div class="tab-content entry-content" style="display: block;">
                <ul class="ul-introduce">
                    {% if project.address is not empty %}
                        <li>
                            <span class="sp-title">
                                <i class="ic ic-location"></i> Vị trí
                            </span>
                            <span class="sp-info info-line">
                                {{ project.address }}
                            </span>
                        </li>
                    {% endif %}
                    {% if project.investorName is not empty %}
                        <li>
                            <span class="sp-title">
                                <i class="ic ic-investor"></i> Chủ đầu tư
                            </span>
                            <span class="sp-info info-line">
                                {{ project.investorName }}
                            </span>
                        </li>
                    {% endif %}
                    <li>
                        <span class="sp-title">
                            <i class="ic ic-scale"></i> Quy mô
                        </span>
                        <span class="sp-info">
                            {{ project.numberOfBlocks }} Block/ {{ project.numberOfFloors }} tầng
                        </span>
                    </li>
                    {% if project.lotSize is not empty %}
                        <li>
                            <span class="sp-title">
                                <i class="ic ic-acreage-t"></i> Tổng diện tích
                            </span>
                            <span class="sp-info">
                                {{ project.lotSize }} m²
                            </span>
                        </li>
                    {% endif %}
                    {% if project.numberOfUnits is not empty %}
                        <li>
                            <span class="sp-title">
                                <i class="ic ic-apartment"></i> Số căn hộ
                            </span>
                            <span class="sp-info">
                                {{ project.numberOfUnits }} căn
                            </span>
                        </li>
                    {% endif %}
                    {% if project.buildingDensity is not empty %}
                        <li>
                            <span class="sp-title">
                                <i class="ic ic-density"></i> Mật độ xây dựng
                            </span>
                            <span class="sp-info">
                                {{ project.buildingDensity }}
                            </span>
                        </li>
                    {% endif %}
                    {% if project.minSizeUnit is not empty %}
                        <li>
                            <span class="sp-title">
                                <i class="ic ic-acreage"></i> Diện tích căn hộ
                            </span>
                            <span class="sp-info">
                                {{ project.minSizeUnit }}m²- {{ project.maxSizeUnit }}m²
                            </span>
                        </li>
                    {% endif %}
                    {% if project.yearBuilt is not empty %}
                        <li>
                            <span class="sp-title">
                                <i class="ic ic-year"></i> Năm xây dựng
                            </span>
                            <span class="sp-info">
                                {{ project.yearBuilt }}
                            </span>
                        </li>
                    {% endif %}
                </ul>
            </div>
        </div>

        <div id="info" class="tab" on-active="info">
            <div class="tab-title" >Thông tin chi tiết <span class="triangle"> <i class="icon-arrow-2 ib"></i>  </span></div>
            <div class="tab-content entry-content" style="display: none;">

                <div class="d-info-overview title">
                    <span>Tên dự án:</span> {{ project.projectName }}
                </div>
                <div class="d-info-overview">
                    <span><i class="ic ic-location"></i> Vị trí:</span> {{ project.address }}
                </div>
                <div class="d-info-overview">
                    <span><i class="ic ic-investor"></i> Chủ đầu tư:</span> {{ project.investorName }}
                </div>
                <div class="d-info-overview">
                    <span><i class="ic ic-scale"></i> Quy mô:</span> {{ project.numberOfBlocks }} block, {{ project.numberOfUnits }} căn hộ
                </div>
                <div class="d-info-overview">
                    {{ project.projectDescription }}
                </div>
            </div>
        </div>

        {% if project.infrastructure is not empty %}
            <div id="location" class="tab" on-active="location">
                <div class="tab-title" >Vị trí <span class="triangle"> <i class="icon-arrow-2 ib"></i>  </span></div>
                <div class="tab-content entry-content" style="display: none;">
                    {{ project.infrastructure }}
                </div>
            </div>
        {% endif %}

        {% if filtered_length > 0 %}
            <div id="gallery" class="tab" on-active="gallery">
                <div class="tab-title">Hình ảnh <span class="triangle"> <i class="icon-arrow-2 ib"></i>  </span></div>
                <div class="tab-content entry-content" style="display: none;">
                    <div class="row">
                        {% if filtered_length == 3 %}
                            <div class="col-md-12">
                                <div class="bl-img">
                                    <span class="a-img" data-index="{{ images[0][2] }}">
                                        <img src="{{ images[0][0] }}" alt="" onerror="this.src='/assets/images/Property_Default.jpg'" />
                                    </span>
                                    <div class="bl-info">{{ images[0][1] }}</div>
                                </div>
                            </div>
                            <div class="col-md-12">
                                <div class="row row-6">
                                    <div class="col-6">
                                        <div class="bl-img">
                                            <span class="a-img" data-index="{{ images[1][2] }}">
                                                <img src="{{ images[1][0] }}" alt="" onerror="this.src='/assets/images/Property_Default.jpg'" />
                                            </span>
                                            <div class="bl-info">{{ images[1][1] }}</div>
                                        </div>
                                    </div>
                                    <div class="col-6">
                                        <div class="bl-img">
                                            <span class="a-img" data-index="{{ images[2][2] }}">
                                                <img src="{{ images[2][0] }}" alt="" onerror="this.src='/assets/images/Property_Default.jpg'" />
                                            </span>
                                            <div class="bl-info">{{ images[2][1] }}</div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        {% else %}
                            {% if filtered_length == 2 %}
                                <div class="col-md-12">
                                    <div class="row row-6">
                                        <div class="col-6">
                                            <div class="bl-img">
                                                <span class="a-img" data-index="{{ images[0][2] }}">
                                                    <img src="{{ filtered_images[0][0] }}" alt="" onerror="this.src='/assets/images/Property_Default.jpg'" />
                                                </span>
                                                <div class="bl-info">{{ filtered_images[0][1] }}</div>
                                            </div>
                                        </div>
                                        <div class="col-6">
                                            <div class="bl-img">
                                                <span class="a-img" data-index="{{ images[1][2] }}">
                                                    <img src="{{ filtered_images[1][0] }}" alt="" onerror="this.src='/assets/images/Property_Default.jpg'" />
                                                </span>
                                                <div class="bl-info">{{ filtered_images[1][1] }}</div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            {% else %}
                                <div class="col-md-12">
                                    <div class="bl-img">
                                        <span class="a-img" data-index="{{ images[0][2] }}">
                                            <img src="{{ filtered_images[0][0] }}" alt="" onerror="this.src='/assets/images/Property_Default.jpg'" />
                                        </span>
                                        <div class="bl-info">{{ filtered_images[0][1] }}</div>
                                    </div>
                                </div>
                            {% endif %}
                        {% endif %}
                    </div>
                </div>
            </div>
        {% endif %}

        {% if project.groundDesign is not empty %}
            <div id="ground" class="tab" on-active="ground">
                <div class="tab-title" >Thiết kế - mặt bằng <span class="triangle"> <i class="icon-arrow-2 ib"></i>  </span></div>
                <div class="tab-content entry-content ground-design" style="display: none;">
                    {{ project.groundDesign }}
                </div>
            </div>
        {% endif %}
        {% if project.amenities is not empty %}
            <div id="utilities" class="tab" on-active="utilities">
                <div class="tab-title" >Tiện ích <span class="triangle"> <i class="icon-arrow-2 ib"></i>  </span></div>
                <div class="tab-content widget-tienich" style="display: none;">
                    <ul>
                        {% for item in project.amenities %}
                            <li><span>{{ item.amenityName }}</span></li>
                        {% endfor %}
                    </ul>
                </div>
            </div>
        {% endif %}
        {% if filtered_buildings|length > 0 %}
            <div id="building" class="tab" on-active="building">
                <div class="tab-title" >Tòa nhà <span class="triangle"> <i class="icon-arrow-2 ib"></i>  </span></div>
                <div class="tab-content entry-content" style="display: none;">
                    <div class="row-building">
                        {% for idx, building in filtered_buildings %}
                            {% for _idx, _block in building.filtered_blocks %}
                                <div class="col-5">
                                    <div class="bl-building">
                                        <div class="bl-img">
                                            <span class="a-img">
                                                {% if project.photos|length > 0 %}
                                                    <img src="{{ project.photos[0].link }}" onerror="this.src='/assets/images/Property_Default.jpg'" alt="" />
                                                {% else %}
                                                    <img src="/assets/images/Property_Default.jpg" alt="" />
                                                {% endif %}
                                            </span>
                                        </div>
                                        <div class="bl-info-building">
                                            <div class="bl-title">
                                                <p class="p-title">{{ building.name ? building.name + " -" : "" }} Block {{ _block.blockName }}</p>
                                            </div>
                                            <ul class="ul-total">
                                                {% if _block.numberFloor %}
                                                <li>Số tầng: {{ _block.numberFloor }}</li>
                                                {% endif %}
                                                {% if _block.numberOfBasement %}
                                                <li>Số tầng hầm: {{ _block.numberOfBasement }}</li>
                                                {% endif %}
                                                {% if _block.numberElevator %}
                                                <li>Số thang máy: {{ _block.numberElevator }}</li>
                                                {% endif %}
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                            {% endfor %}
                        {% endfor %}
                    </div>
                </div>
            </div>
        {% endif %}
        {% if project.documents is not empty %}
            <div id="references" class="tab" on-active="references">
                <div class="tab-title" >Tài liệu tham khảo <span class="triangle"> <i class="icon-arrow-2 ib"></i>  </span></div>
                <div class="tab-content " style="display: none;">
                    <div class="row-references">
                        {% for idx, document in project.documents %}
                            <div class="col-5">
                                <div class="bl-references">
                                    <div class="tRes_80">
                                        <img src="{{ document.photo }}" alt="{{ document.title }}" onerror="this.src='/assets/images/Property_Default.jpg'"/>
                                    </div>
                                    <p>{{ document.title }}&nbsp;</p>
                                    <div class="bl-btn">
                                        <a class="btn btn-download" target="_blank" href="{{ document.link }}">Tải tài liệu</a>
                                    </div>
                                </div>
                            </div>
                        {% endfor %}
                    </div>
                </div>
            </div>
        {% endif %}
    </div>

</main>

{% if totalRent > 0 or totalBuy > 0 %}
    <div class="bl-same-project" id="apartments">
        <h3 class="h3-title">Căn hộ thuộc dự án</h3>
        <div class="cttab-v1">
            <div class="tab-menu">
                {% if totalRent > 0 %}
                    <div class="item active" data-type="2">
                        <span class="">Cho thuê ({{ totalRent }})</span>
                    </div>
                {% endif %}
                {% if totalBuy > 0 %}
                    <div class="item {{ totalRent == 0 ? 'active' : '' }}" data-type="1">
                        <span class="">Mua bán ({{ totalBuy }})</span>
                    </div>
                {% endif %}
            </div>
            <div class="tab-content">
                {% if totalRent > 0 %}
                    <div class="active">
                        <div class="tab-inner">
                            <div class="row-listing">
                                {% for index, listing in detail_rent %}
                                    <div class="col-10">
                                        {% include 'listing_by_location/rentBuyForDetailProject' with ["listing" : listing, "index" : index, "isLast": loop.last, 'type':'search'] %}
                                    </div>
                                {% endfor %}
                            </div>
                            <div class="p-lr-12">
                                <a class="btn btn-allview" href="{{renderLinkApartmentsInProject(project)}}">Xem tất cả</a>
                            </div>
                        </div>
                    </div>
                {% endif %}
                {% if totalBuy > 0 %}
                    <div class="{{ totalRent == 0 ? 'active' : '' }}">
                        <div class="tab-inner">
                            <div class="row-listing">
                                {% for index, listing in detail_buy %}
                                    <div class="col-10">
                                        {% include 'listing_by_location/rentBuyForDetailProject' with ["listing" : listing, "index" : index, "isLast": loop.last, 'type':'search'] %}
                                    </div>
                                {% endfor %}
                            </div>
                            <div class="p-lr-12">
                                <a class="btn btn-allview" href="{{renderLinkApartmentsInProject(project)}}">Xem tất cả</a>
                            </div>
                        </div>
                    </div>
                {% endif %}
            </div>
        </div>
    </div>
{% endif %}

<div id="nearby" class="bl-vicinity-project">
    <h2 class="wtitle">Dự án lân cận</h2>
    <div class="witem">
        <div class="row-listing">
            {% for index, project in near_detail_project %}
                <div class="col-10">
                    {% include 'listing_by_location/mobile/nearbyForDetailProject' with ["project" : project, "index" : index] %}
                </div>
            {% endfor %}
        </div>
        <div class="p-lr-12">
            <a class="btn viewall" href="{{ renderLinkProjectDistrict(project.districtName) }}">Xem thêm</a>
        </div>
    </div>
</div>

<div class="bl-button-bottom">
    <a class="a-btn register"><i class="ic ic-register"></i>Đăng ký nhận tư vấn</a>    
</div>


<!-- popup share old -->
<div id="shareModal" class="myModal shareModal">
    <span class="btnModal overlay"></span>
    <div class="container middle">
        <div class="contentModal">
            <span class="btnModal btn-close"><i class="icon-close"> </i></span>
            <h2>Chia sẻ liên kết</h2>
            <div class="wcopy">
                <div class="btncopy copy-link">
                    <i class="icon-copy"> </i><br>Sao chép
                </div>					
                <div class="text"> <input id="link-share" type="input" name="link_share" value="http://sharelinkdemo/mmkDiHwlj"> </div>
            </div>
            <ul class="list-social">
				<li><a class="facebook btn-share" id="fb-share" href="javascript:;" data-href="{{renderLinkProject(project)}}"><i class="icon-facebook"></i></a></li>
				<li><a class="navigator-share message"><i class="icon-mess"></i></a></li>
				<li><a class="navigator-share zalo-share-button"><i class="icon-zalo"></i></a></li>
				<li><a href="mailto:?subject=Chia sẻ BĐS vietnamgroove&amp;body=Check out this site https://vietnamgroove.vn{{renderLinkProject(project)}}" class="mail" title="Share by Email"><i class="icon-mail-1"></i></a></li>
            </ul>
        </div>
    </div>
</div>
         
<!-- popup đăng ký tư vấn -->
<div class="modal fade modal-popup modal-detail popup-request-project" id="popup-request-project" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <button type="button" id="close-popup" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="modal-body">
                <div class="form-register-project floating-form">
                    <h3>Đăng ký nhận tư vấn</h3>
                    <div class="form-group">
                        <div class="input-icon">
                            <i class="ic ic-fullname"></i>
                            <input type="text" name="name" id="contact-name" placeholder="Nhập họ tên (*)" class="form-control" />
                        </div>
                    </div>
                    <div class="form-group">
                        <div class="input-icon">
                            <i class="ic ic-email"></i>
                            <input type="text" name="email" id="contact-email" placeholder="Nhập email" class="form-control" />
                        </div>
                    </div>
                    <div class="form-group">
                        <div class="input-icon">
                            <i class="ic ic-phone"></i>
                            <input type="text" name="phone" id="contact-phone" placeholder="Nhập số điện thoại (*)" class="form-control" />
                        </div>
                    </div>
                    <button type="button" class="btn btn-register" id="btnSendInfo" projectId="{{ project.projectId }}">
                        <i class="ic ic-car"></i>Để lại thông tin
                    </button>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- CTA : thank you -->
    <div class="modal fade modal-popup modal-detail-cta popup-thankyou" id="popup-thankyou" role="dialog">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <button type="button" id="close-popup" class="close close-cta" data-dismiss="modal" aria-label="Close"></button>
                <div class="modal-body">
                    <p class="p-title">Cảm ơn Quý khách!</p>
                    <form class="form-info-detail">
                        <p class="p-info">Thông tin của Quý khách đã được gửi đi. vietnamgroove sẽ liên hệ lại với Quý khách sớm nhất</p>
                        <div class="text-center">
                            <button data-dismiss="modal" aria-label="Close" class="btn btn-popup">Đóng</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

<!-- popup share v5 -->
{% include "indexnew/modal/_shared-project-detail.volt" %}

<div class="modal fade modal-popup modal-detail popup-images-detail" id="popup-images-detail" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <div class="bl-nav">
                    <ul>
                    </ul>
                </div>
                <div class="bl-btn">
                    <button type="button" id="close-popup-detail" class="btn close-m" data-dismiss="modal" aria-label="Close"></button>
                </div>
            </div>
            <div class="modal-body">
            </div>
        </div>
    </div>
</div>
<script src="https://sp.zalo.me/plugins/sdk.js"></script>