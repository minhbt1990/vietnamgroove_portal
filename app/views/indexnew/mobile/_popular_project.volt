{% if popularProjects|length > 0 %}
    <div class="listing-popular">
        <h2 class="h1-title">Dự án bất động sản phổ biến</h2>
        <div class="row-listing bl-listing-popular">
            {% for index, proj in popularProjects %}
                <div class="col-10 col-padding">
                    <div class="item-listing item-popular">
                        <div class="bl-img">
                            <a href="{{renderLinkProject(proj)}}" class="img" title="{{ proj.projectName }}">
                                <img class="" src="{{ proj.photo.link }}" alt="{{ proj.projectName }}" onerror="this.src='/assets/images/Property_Default.jpg'" />
                            </a>
                        </div>
                        <a href="{{ renderLinkProject(proj) }}" title="{{ proj.projectName }}">
                            <div class="bl-info">
                                <div class="bl-info-listing">
                                    <h3 class="h3-title-price">
                                        {% if proj.minPriceSale == proj.maxPriceSale %}
                                            {% if proj.minPriceSale == 0 %}
                                                Giá đang cập nhật
                                            {% else %}
                                                Giá từ <b>{{ renderPriceNotUnitRound(proj.minPriceSale) }} tỷ/căn</b>
                                            {% endif %}
                                        {% else %}
                                            Giá từ <b>{{ renderPriceNotUnitRound(proj.minPriceSale) }} ~ {{ renderPriceNotUnitRound(proj.maxPriceSale) }} tỷ/căn</b>
                                        {% endif %}
                                    </h3>
                                    <p class="p-info-listing">{{ proj.projectName|default("--") }}</p>
                                    <p class="p-location">
                                        <i class="ic ic-address"></i> {{ proj.address|default("--") }}
                                    </p>
                                    <p class="p-location p-scale">
                                        <i class="ic ic-scale"></i> Quy mô: {{ proj.numberOfBlocks|default("--") }} Block / {{ proj.numberOfFloors|default("--") }} tầng / {{ proj.numberOfUnits|default("--") }} căn
                                    </p>
                                    <p class="p-location p-investor">
                                        <i class="ic ic-investor"></i> Chủ đầu tư: {{ proj.investorName|default("--") }}
                                    </p>
                                    <div class="bl-status">
                                        <span class="span-status finish">{{ proj.statusName }}</span>
                                        {% if proj.numberOfListingForSale > 0 %}
                                            <span class="span-status sell">Bán</span>
                                        {% endif %}
                                        {% if proj.numberOfListingForRent > 0 %}
                                            <span class="span-status rent">Thuê</span>
                                        {% endif %}
                                    </div>
                                </div>
                            </div>
                        </a>
                    </div>
                </div>
            {% endfor %}
        </div>
        <button class="btn btn-readmore"><a href="/du-an-noi-bat" title="Xem thêm">Xem thêm</a></button>
    </div>
{% endif %}