<div class="bl-project-a {{ index % 2 == 0 ? '' : 'gray' }}">
    <div class="bl-img">
        <a href="{{ renderLinkProject(project) }}" class="img">
            <img src="{{ project.photo.link }}" alt="{{ project.projectName }}" onerror="this.src='/assets/images/Property_Default.jpg'"/>
        </a>
    </div>
    <div class="bl-info-list">
        <h2 class="h2-title">{{ project.projectName }}</h2>
        <ul class="ul-info">
            <li><i class="ic ic-address"></i>{{ project.address }}</li>
            <li><i class="ic ic-acreage"></i>Quy mô: <b>{{ project.numberOfBlocks }}</b> Block, <b>{{ project.numberOfUnits }}</b> căn</li>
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
    <div class="cttab-v1">
        <h3 class="h1-title">Các căn hộ thuộc dự án</h3>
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
                    <div class="row-apartment">
                        {% for idx, listing in project.listingsForRent %}
                            <div class="col-10">
                                {% include 'indexnew/mobile/_listing_block_feature_project' with ["listing" : listing, "index" : idx, "isLast": loop.last, 'type':type] %}
                            </div>
                        {% endfor %}
                    </div>
                    <div class="p-lr-12">
                        <a class="btn btn-readmore" href="{{ renderLinkApartmentsInProject(project) }}">Xem tất cả</a>
                    </div>
                </div>
            </div>
            <div class="">
                <div class="tab-inner">
                    <div class="row-apartment">
                        {% for idx, listing in project.listingsForSale %}
                            <div class="col-10">
                                {% include 'indexnew/mobile/_listing_block_feature_project' with ["listing" : listing, "index" : idx, "isLast": loop.last, 'type':type] %}
                            </div>
                        {% endfor %}
                    </div>
                    <div class="p-lr-12">
                        <a class="btn btn-readmore" href="{{ renderLinkApartmentsInProject(project) }}">Xem tất cả</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>