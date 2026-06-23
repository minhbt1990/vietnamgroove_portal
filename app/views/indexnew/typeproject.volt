<script type="text/javascript">
	var options = {{ options|json_encode }};
</script>
<div class="sec-breadcrumbs type-project">
    <div class="container">
        <div class="breadcrumbs">
            <a href="/" class="item">Trang chủ</a>
            <a href="{{'/du-an/hcm/' ~ slug(listing.districtName) }}" class="item">Dự án</a>
            <a href="{{ renderLinkProject(listing) }}" class="item">{{ listing.projectName }}</a>

            {% if (listingTypeList == 1) %}
                <a class="item">BĐS Bán</a>
            {% elseif (listingTypeList == 2) %}
                <a class="item">BĐS Cho thuê</a>
            {% else %}
                <a class="item">Dự án</a>
            {% endif %}
        </div>
    </div>
</div>

<main id="main" class="sec-tb p-duan-detail page-listing">
    <div class="container">
        <div class="row">
            <div class="col-lg-9 col-md-8">
                <div class="entry-head-3">
                    <h1 class="ht"> 
			    		<span class="ht1 efch-1 ef-img-l">Danh sách BĐS {{ listingTypeList == 1 ? 'bán ' : 'cho thuê' }} thuộc Dự Án</span> 
			    		<div class="ht2 efch-2 ef-img-l">{{ listing.projectName }}</div>
			    	</h1>

                    <div class="group-header">
                        <div class="item">
                            <select class="select sort">
                                <option val="">Sắp xếp</option>
                                <option value="1" {{ orderType === 1 ? 'selected' : '' }}>Giá từ thấp đến cao</option>
                                <option value="2" {{ orderType === 2 ? 'selected' : '' }}>Giá từ cao xuống thấp</option>
                                <option value="3" {{ orderType === 3 ? 'selected' : '' }}>Diện tích từ nhỏ đến lớn</option>
                                <option value="4" {{ orderType === 4 ? 'selected' : '' }}>Diện tích từ lớn đến nhỏ</option>
                            </select>
                        </div>
                    </div>
                </div>

                <!-- dự án -->
                <div class="list-duan">
                    <div class="group-item">
                        <div class="item t-item">
                            <a class="img tRes_83" href="{{ renderLinkProject(listing) }}">
                                <img class="lazy-hidden" src="{{ listing.photo.link }}" alt="{{ listing.projectName }}">
                                <span class="count">{{ listing.numberOfPhoto }} hình</span>
                            </a>
                            <div class="divtext">
                                <h2><a href="{{ renderLinkProject(listing) }}" class="title title">{{ listing.projectName }}</a></h2>
                                <div class="imeta-1">{{ listing.address }}</div>
                                <div class="imeta-3">
                                    <span>Quy mô: <strong>{{ listing.numberOfBlocks }}</strong> block, <strong>{{ listing.numberOfUnits }}</strong> căn hộ</span>
                                </div>
                                <div class="imeta-3">
                                    <span>Năm xây dựng: <strong>{{ listing.yearBuilt }}</strong></span>
                                </div>
                                <div class="imeta-3">
                                    <span>Giá từ: <strong class="cl1">{{ listing.formatPrice }}</strong></span>
								</div>
								<div class="imeta-3">
									<span>
										<a href="{{ renderLinkSearchProject(1, listing) }}">
											Bán: <strong class="cl1">{{ listing.numberOfListingForSale|default(0) }}</strong>
										</a> -
										<a href="{{ renderLinkSearchProject(2, listing) }}">
											Thuê: <strong class="cl1">{{ listing.numberOfListingForRent|default(0) }}</strong>
										</a>
									</span>
								</div>
                                <div class="imeta-3">
                                    <span>Tiến độ: <strong>{{ listing.statusName }}</strong></span>
                                </div>
                            </div>
                        </div>
                        {% if(listing.listingsForRent|length > 0) %}
                            <div class="subitem">
                                {% for index, rentListing in listing.listingsForRent %}
                                    <div class="group-tag">
                                        <div class="item">
                                            <div class="wcontent">
                                                <a href="{{ renderListingLink(rentListing) }}" class="img tRes_83">
													{% if (index == 0) %}
														<img class="lazy-hidden" src="{{ rentListing.photo.link }}" alt="{{ rentListing.title }}">
													{% else %}
														<img class="lazy-hidden" data-lazy-type="image" data-lazy-src="{{ rentListing.photo.link }}" alt="{{ rentListing.title }}">
													{% endif %}
                                                    {% if(rentListing.is360) %}
                                                        <span class="i360 icon-i360"></span>
                                                    {% endif %}
                                                    <span class="count">{{ rentListing.numberOfPhoto }} hình</span>
                                                </a>
                                                <div class="divtext title-divtext">
                                                    <h3><a href="{{ renderListingLink(rentListing) }}" class="title">{{ rentListing.title }}</a></h3>
                                                    <div class="imeta-3">
														<span><i class="icon-compass"></i> <strong>{{ rentListing.directionName }}</strong></span>
														<span><i class="icon-bed"></i> <strong>{{ rentListing.bedRooms }}</strong></span>
														<span><i class="icon-tub"></i> <strong>{{ rentListing.bathRooms }}</strong></span>
													</div>
													<div class="label">
                                                        {% if (rentListing.stampType == 1 and rentListing.listingTypeId == 2) %}
                                                            <span class="label-2">Đã thuê</span>
                                                        {% elseif (rentListing.stampType == 1 and rentListing.listingTypeId == 1) %}
                                                            <span class="label-2">Đã bán</span>
                                                        {% else %}
                                                            <span class="label-1">{{ (rentListing.listingTypeId == 1) ? 'Bán' : 'Thuê' }}</span>
                                                        {% endif %}
													</div>
													
                                                    <div class="imeta-2">
														<span>{{ rentListing.formatPrice }}</span>
														<span>{{ rentListing.formatSize }}</span>
														<div class="price2">{{ rentListing.formatUnitPrice }}</div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="wlike">
                                                <div link="{{renderListingLink(rentListing)}}"
                                                     listingid="{{rentListing.listingId}}"
                                                     listingTypeId="{{ rentListing.listingTypeId }}" 
                                                     propertyTypeName="{{ rentListing.propertyTypeName }}"
                                                     price="{{ rentListing.priceVnd }}" bathroom="{{ rentListing.bathRooms }}" 
                                                    bedroom="{{ rentListing.bedRooms }}" stamptype="{{ rentListing.stampType }}" 
                                                    neighborhood="{{ rentListing.districtName }}"
                                                     object='{"id":{{rentListing.listingId}} }'
                                                     class="btnlike 
                                                     {{ rentListing.stampType == 1 ? 'hidden' : '' }}
                                                     {{in_array(rentListing.listingId, cartFav) ? 'active' : '' }} save-listing save-listing-{{rentListing.listingId}}">
                                                    <span><i class="icon-like-1"></i></span>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                {% endfor %}
                            </div>
                        {% endif %}

                        {% if(listing.listingsForSale|length > 0) %}
                            <div class="subitem">
                                {% for index, saleListing in listing.listingsForSale %}
                                    <div class="group-tag">
                                        <div class="item">
                                            <div class="wcontent">
                                                <a href="{{ renderListingLink(saleListing) }}" class="img tRes_83">
                                                    {% if (index == 0) %}
														<img class="lazy-hidden" src="{{ saleListing.photo.link }}" alt="{{ saleListing.title }}">
													{% else %}
														<img class="lazy-hidden" data-lazy-type="image" data-lazy-src="{{ saleListing.photo.link }}" alt="{{ saleListing.title }}">
													{% endif %}
                                                    {% if(saleListing.is360) %}
                                                        <span class="i360 icon-i360"></span>
                                                    {% endif %}
                                                    <span class="count">{{ saleListing.numberOfPhoto }} hình</span>
                                                </a>
                                                <div class="divtext title-divtext">
                                                    <h3><a href="{{ renderListingLink(saleListing) }}" class="title">{{ saleListing.title }}</a></h3>
                                                    <div class="imeta-3">
														<span><i class="icon-compass"></i> <strong>{{ saleListing.directionName }}</strong></span>
														<span><i class="icon-bed"></i> <strong>{{ saleListing.bedRooms }}</strong></span>
														<span><i class="icon-tub"></i> <strong>{{ saleListing.bathRooms }}</strong></span>
													</div>
													<div class="label">
                                                        {% if (saleListing.stampType == 1 and saleListing.listingTypeId == 2) %}
                                                            <span class="label-2">Đã thuê</span>
                                                        {% elseif (saleListing.stampType == 1 and saleListing.listingTypeId == 1) %}
                                                            <span class="label-2">Đã bán</span>
                                                        {% else %}
                                                            <span class="label-1">{{ (saleListing.listingTypeId == 1) ? 'Bán' : 'Thuê' }}</span>
                                                        {% endif %}
													</div>
													
                                                    <div class="imeta-2">
														<span>{{ saleListing.formatPrice }}</span>
														<span>{{ saleListing.formatSize }}</span>
														<div class="price2">{{ saleListing.formatUnitPrice }}</div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="wlike">
                                                <div link="{{renderListingLink(saleListing)}}"
                                                     listingid="{{saleListing.listingId}}"
                                                     listingTypeId="{{ saleListing.listingTypeId }}" 
                                                     propertyTypeName="{{ saleListing.propertyTypeName }}"
                                                     price="{{ saleListing.priceVnd }}" bathroom="{{ saleListing.bathRooms }}" 
                                                    bedroom="{{ saleListing.bedRooms }}" stamptype="{{ saleListing.stampType }}" 
                                                    neighborhood="{{ saleListing.districtName }}"
                                                     object='{"id":{{saleListing.listingId}} }'
                                                     class="btnlike 
                                                     {{ saleListing.stampType == 1 ? 'hidden' : '' }}
                                                     {{in_array(saleListing.listingId, cartFav) ? 'active' : '' }} save-listing save-listing-{{saleListing.listingId}}">
                                                    <span><i class="icon-like-1"></i></span>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                {% endfor %}
                            </div>
                        {% endif %}
                    </div>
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
            <div class="col-lg-3 col-md-4 sidebar">
                {% include 'indexnew/modal-pc/_search_sidebar.volt' %}
                {% include 'indexnew/_related_project_sidebar.volt' %}
            </div>
        </div>
    </div>
</main>