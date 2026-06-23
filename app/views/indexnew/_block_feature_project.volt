<div class="bl-project-a {{ index % 2 == 0 ? '' : 'gray' }}">
    <div class="container">
        <div class="row row-list-apm">
            <div class="col-md-6">
                <div class="bl-img">
                    <a class="img" href="{{ renderLinkProject(project) }}">
                        <img src="{{ project.photo.link }}" alt="{{ project.projectName }}" onerror="this.src='/assets/images/Property_Default.jpg'"/>
                    </a>
                </div>
            </div>
            <div class="col-md-6">
                <div class="bl-info-list">
                    <h2 class="h2-title">{{ project.projectName }}</h2>
                    <ul class="ul-info">
                        <li><i class="ic ic-address"></i>{{ project.address }}</li>
                        <li><i class="ic ic-acreage"></i>Quy mô: <b>{{ project.numberOfBlocks }} Block, {{ project.numberOfUnits }} căn</b></li>
                        <li><i class="ic ic-investor"></i>Chủ đầu tư: <b>{{ project.investorName }}</b></li>
                        <li><i class="ic ic-price"></i>
                            {% if project.minPriceSale == project.maxPriceSale %}
                                {% if project.minPriceSale == 0 %}
                                    Giá đang cập nhật
                                {% else %}
                                    Giá từ: <b>{{ renderPriceNotUnitRound(project.minPriceSale) }} tỷ/căn</b>
                                {% endif %}
                            {% else %}
                                Giá từ: <b>{{ renderPriceNotUnitRound(project.minPriceSale) }} ~ {{ renderPriceNotUnitRound(project.maxPriceSale) }} tỷ/căn</b>
                            {% endif %}
                        </li>
                        <li><i class="ic ic-year"></i>Năm xây dựng: <b>{{ project.yearBuilt }}</b></li>
                        <li><i class="ic ic-status"></i>Tiến độ: <b>{{ project.statusName }}</b></li>
                    </ul>
                    <div class="p-text">
                        {{ project.projectDescription }}
                    </div>
                    <p class="p-readmore"><a href="{{ renderLinkProject(project) }}">Xem chi tiết</a></p>
                </div>
            </div>
        </div>
        <div class="cttab-v1">
            <h3 class="h3-title">Các căn hộ thuộc dự án</h3>
            <div class="tab-menu">
                <div class="item active" data-type="2">
                    <span>Cho thuê ({{ project.numberOfListingForRent }})</span>
                </div>
                <div class="item" data-type="1">
                    <span>Mua bán ({{ project.numberOfListingForSale }})</span>
                </div>
            </div>
            <div class="tab-content">
                <div class="active">
                    <div class="tab-inner">
                        <a class="btn btn-allview" href="{{ renderLinkApartmentsInProject(project) }}">Xem tất cả</a>
                        <div class="row row-apartment owl-carousel s-nav" data-res="3,2,2,1" paramowl="margin=20">
                            {% for idx, listing in project.listingsForRent %}
                                {% include 'indexnew/_listing_block_feature_project' with ["listing" : listing, "index" : idx, "isLast": loop.last, 'type':type] %}
                            {% endfor %}
                        </div>
                    </div>
                </div>
                <div>
                    <div class="tab-inner">
                        <a class="btn btn-allview" href="{{ renderLinkApartmentsInProject(project) }}">Xem tất cả</a>
                        <div class="row row-apartment owl-carousel s-nav" data-res="3,2,2,1" paramowl="margin=20">
                            {% for idx, listing in project.listingsForSale %}
                                {% include 'indexnew/_listing_block_feature_project' with ["listing" : listing, "index" : idx, "isLast": loop.last, 'type':type] %}
                            {% endfor %}
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>