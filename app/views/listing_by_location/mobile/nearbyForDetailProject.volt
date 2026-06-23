<div class="item-listing item-popular">
    <div class="bl-img">
        <a href="{{ renderLinkProject(project) }}" class="img">
            <img src="{{ project.photo.link }}" alt="{{ project.projectName }}" onerror="this.src='/assets/images/Property_Default.jpg'"/>
        </a>
    </div>
    <div class="bl-info">
        <div class="bl-info-listing">
            <a href="{{ renderLinkProject(project) }}">
                <h3 class="h3-title-price">
                    {% if project.minPriceSale == project.maxPriceSale %}
                        {% if project.minPriceSale == 0 %}
                            Giá đang cập nhật
                        {% else %}
                            Giá từ {{ renderPriceNotUnitRound(project.minPriceSale) }} tỷ/căn
                        {% endif %}
                    {% else %}
                        Giá từ {{ renderPriceNotUnitRound(project.minPriceSale) }} ~ {{ renderPriceNotUnitRound(project.maxPriceSale) }} tỷ/căn
                    {% endif %}
                </h3>
            </a>
            <a href="{{ renderLinkProject(project) }}">
                <p class="p-info-listing">{{ project.projectName }}</p>
            </a>
            <p class="p-location">
                <i class="ic ic-address"></i> {{ project.address }}, {{ project.wardName }}, <a href="{{ renderLinkProjectDistrict(project.districtName) }}">{{ project.districtName }}</a>, <a href="/du-an/hcm">{{ project.cityName }}</a>
            </p>
            <a href="{{ renderLinkProject(project) }}">
                <p class="p-location p-scale">
                    <i class="ic ic-scale"></i> Quy mô: {{ project.numberOfBlocks }} Block / {{ project.numberOfUnits }} căn
                </p>
                <p class="p-location p-investor">
                    <i class="ic ic-investor"></i> Chủ đầu tư: {{ project.investorName }}
                </p>
                <div class="bl-status">
                    <span class="span-status finish">{{ project.statusName }}</span>
                    {% if project.numberOfListingForSale > 0 %}
                        <span class="span-status sell">Bán</span>
                    {% endif %}
                    {% if project.numberOfListingForRent > 0 %}
                        <span class="span-status rent">Thuê</span>
                    {% endif %}
                </div>
            </a>
        </div>
    </div>
</div>