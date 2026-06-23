<script type="text/javascript">
	var options = {{ options|json_encode }};
    var slugProjectName = '{{ slugProjectName }}';
 	var filteredImages = {{ filtered_images|json_encode }};
 	var dataProjectInfo = {{ project|json_encode }};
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
			<a class="item" href="/">Trang chủ</a> 
            <a class="item" href="/du-an/hcm">Dự án</a>
			<span class="item">{{ project.projectName }}</span> 
        </div>
	</div>
</div>
<main id="main" class="sec-tb p-project-detail">
	<div class="container">
		<div class="row">
			<div class="col-lg-12 col-md-12">
                <div class="bl-img">
                    <div class="row-banner project owl-carousel owl-theme s-dots s-auto s-loop" data-item-class="owl-item tRes" paramowl="autospeed=2000">
                    {% for index,photo in project.photos %}
                        <a class="a-img">
                            <img itemprop="image" 
                                class="owl-item {{ index == 0 ? 'active' : '' }}" 
                                src="{{ photo.thumb887x500Link }}" 
                                onerror="this.src='/assets/images/Property_Default.jpg'"
                                alt="{{ project.title is defined ? project.title : '' }}">
                        </a>
                    {% endfor %}
                    </div>
                </div>
                <div class="bl-detail">
                    <div class="row">
                        <div class="col-md-8">
                            <div class="t-detail">
                                <h1 class="h4">{{ project.projectName }}</h1>
                            </div>
                            <div class="menucontent floating-menucontent">
                                <a class="scrollspy btnGallery" href="#introduction" active-key="introduction">Tổng quan</a>
                                {% if project.numberOfListingForRent is not empty %}
                                    <a class="scrollspy bds" href="#scroll-by-tab-menu" active-key="rental">BĐS Thuê ({{ project.numberOfListingForRent }})</a>
                                {% endif %}
                                {% if project.numberOfListingForSale is not empty %}
                                    <a class="scrollspy bds" href="#scroll-by-tab-menu" active-key="vendor">BĐS Bán ({{ project.numberOfListingForSale }})</a>
                                {% endif %}
                                {% if project.infrastructure is not empty %}
                                    <a class="scrollspy btnGallery" href="#location" active-key="location">Vị trí</a>
                                {% endif %}
                                {% if project.amenities is not empty %}
                                    <a class="scrollspy btnGallery" href="#utilities" active-key="utilities">Tiện ích</a>
                                {% endif %}
                                {% if filtered_length > 0 %}
                                    <a class="scrollspy btnGallery" href="#gallery" active-key="gallery">Hình ảnh</a>
                                {% endif %}
                                <a class="scrollspy btnGallery" href="#ground" active-key="ground">Mặt bằng</a>
                                {% if filtered_buildings|length > 0 %}
                                    <a class="scrollspy btnGallery" href="#building" active-key="building">Toà nhà</a>
                                {% endif %}
                                {% if project.documents is not empty %}
                                    <a class="scrollspy btnGallery" href="#references" active-key="references">Tài liệu tham khảo</a>
                                {% endif %}
                            </div>
                            <div id="info" class="boxwidget">
                                <div class="acordion-detail box-collapse">
                                    <div id="introduction" class="tab show" on-active="introduction">
                                        <h3 class="tab-title" >Tổng Quan dự án<span class="triangle"> <i class="icon-arrow-2 ib"></i>  </span></h3>
                                        <div class="tab-content entry-content" style="display: block;">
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
                                            <div class="tab-title" >Vị trí dự án  <span class="triangle"> <i class="icon-arrow-2 ib"></i>  </span></div>
                                            <div class="tab-content entry-content" style="display: none;">
                                                {{ project.infrastructure }}
                                            </div>
                                        </div>
                                    {% endif %}
                                    {% if project.amenities is not empty %}
                                        <div id="utilities" class="tab" on-active="utilities">
                                            <div class="tab-title" >Tiện ích <span class="triangle"> <i class="icon-arrow-2 ib"></i>  </span></div>
                                            <div class="tab-content widget-tienich" style="display: none;">
                                                <ul class="cols-3">
                                                    {% for item in project.amenities %}
                                                        <li><span>{{ item.amenityName }}</span></li>
                                                    {% endfor %}
                                                </ul>   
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
                                                                <div class="col-md-6">
                                                                    <div class="bl-img">
                                                                        <span class="a-img" data-index="{{ images[1][2] }}">
                                                                            <img src="{{ images[1][0] }}" alt="" onerror="this.src='/assets/images/Property_Default.jpg'" />
                                                                        </span>
                                                                        <div class="bl-info">{{ images[1][1] }}</div>
                                                                    </div>
                                                                </div>
                                                                <div class="col-md-6">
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
                                                                    <div class="col-md-6">
                                                                        <div class="bl-img">
                                                                            <span class="a-img" data-index="{{ images[0][2] }}">
                                                                                <img src="{{ filtered_images[0][0] }}" alt="" onerror="this.src='/assets/images/Property_Default.jpg'" />
                                                                            </span>
                                                                            <div class="bl-info">{{ filtered_images[0][1] }}</div>
                                                                        </div>
                                                                    </div>
                                                                    <div class="col-md-6">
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
                                            <div class="tab-title" >Thiết kế mặt bằng <span class="triangle"> <i class="icon-arrow-2 ib"></i>  </span></div>
                                            <div class="tab-content entry-content" style="display: none;">
                                                {{ project.groundDesign }}
                                            </div>
                                        </div>
                                    {% endif %}
                                    {% if filtered_buildings|length > 0 %}
                                        <div id="building" class="tab" on-active="building">
                                            <div class="tab-title" >Tòa nhà <span class="triangle"> <i class="icon-arrow-2 ib"></i>  </span></div>
                                            <div class="tab-content entry-content" style="display: none;">
                                                <div class="row row-building">
                                                    {% for idx, building in filtered_buildings %}
                                                        {% for _idx, _block in building.filtered_blocks %}
                                                        <div class="col-md-3">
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
                                            <div class="tab-title">Tài liệu tham khảo<span class="triangle"> <i class="icon-arrow-2 ib"></i>  </span></div>
                                            <div class="tab-content entry-content">
                                                <div class="row row-references">
                                                    {% for idx, document in project.documents %}
                                                        <div class="col-md-4">
                                                            <div class="bl-references">
                                                                <img src="{{ document.photo }}" alt="{{ document.title }}" onerror="this.src='/assets/images/Property_Default.jpg'"/>
                                                                <p>{{ document.title }}</p>
                                                                <a class="btn btn-download" target="_blank" href="{{ document.link }}">Tải tài liệu</a>
                                                            </div>
                                                        </div>
                                                    {% endfor %}
                                                </div>
                                            </div>
                                        </div>
                                    {% endif %}
                                    
                                </div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="form-register-project floating-form">
                                <h3>Đăng ký nhận tư vấn</h3>
                                <div class="form-group">
                                    <div class="input-icon">
                                        <i class="ic ic-fullname"></i>
                                        <input type="text" name="name" id="contact-name" placeholder="Nhập họ tên(*)" class="form-control" />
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
                                        <input type="text" name="phone" id="contact-phone" placeholder="Nhập số điện thoại(*)" class="form-control" />
                                    </div>
                                </div>
                                <button type="button" class="btn btn-register" id="btnSendInfo" projectId="{{ project.projectId }}">
                                    <i class="ic ic-car"></i>
                                    Để lại thông tin
                                </button>
                            </div>
                        </div>
                    </div>
                </div>

                <!--Can ho du an-->
                {% if totalRent > 0 or totalBuy > 0 %}
                    <div class="cttab-v1 bl-apartment-project">
                        <h3 class="h3-title">CĂN HỘ THUỘC DỰ ÁN</h3>
                        <div class="tab-menu" id="scroll-by-tab-menu">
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
                                <div class="active" id="rental">
                                    <div class="tab-inner">
                                        <a class="btn btn-allview" href="{{renderLinkApartmentsInProject(project)}}">Xem tất cả</a>
                                        <div class="row row-apartment owl-carousel s-nav" data-res="4,3,2,1" paramowl="margin=20">
                                            {% for index, listing in detail_rent %}
                                                <div class="col-md-3 col-padding">
                                                    {% include 'listing_by_location/rentBuyForDetailProject' with ["listing" : listing, "index" : index, "isLast": loop.last, 'type':'search'] %}
                                                </div>
                                            {% endfor %}
                                        </div>
                                    </div>
                                </div>
                            {% endif %}
                            {% if totalBuy > 0 %}
                                <div class="{{ totalRent == 0 ? 'active' : '' }}" id="vendor">
                                    <div class="tab-inner">
                                        <a class="btn btn-allview" href="{{renderLinkApartmentsInProject(project)}}">Xem tất cả</a>
                                        <div class="row row-apartment owl-carousel s-nav" data-res="4,3,2,1" paramowl="margin=20">
                                            {% for index, listing in detail_buy %}
                                                <div class="col-md-3 col-padding">
                                                    {% include 'listing_by_location/rentBuyForDetailProject' with ["listing" : listing, "index" : index, "isLast": loop.last, 'type':'search'] %}
                                                </div>
                                            {% endfor %}
                                        </div>
                                    </div>
                                </div>
                            {% endif %}
                        </div>
                    </div>
                {% endif %}

                <!--Du an lan can-->
                <div class="bl-vicinity-project">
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
	</div>
</main>

<div class="modal fade modal-popup modal-detail popup-thankyou" id="popup-thankyou" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <button type="button" id="close-popup" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="modal-body">
                <p class="p-title">Cảm ơn Quý khách!</p>
                <p class="p-info">Thông tin của Quý khách đã được gửi đi. vietnamgroove sẽ liên hệ lại với Quý khách sớm nhất</p>
                <div class="text-center">
                    <button data-dismiss="modal" aria-label="Close" class="btn btn-popup">Đóng</button>
                </div>
            </div>
        </div>
    </div>
</div>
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
