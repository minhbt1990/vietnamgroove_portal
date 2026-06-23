{% if(listings|length > 0) %}
    <div class="widget widget-related-bds">
        <h6 class="widget-title-2"><span>Dự án cùng khu vực</span></h6>
        <div class="widget-content">
            <div class="list-layout-3">
                {% for index, listing in listings %}
                    <div class="item">
                        <a href="{{renderLinkProject(listing)}}" class="img tRes_82">
                            {% if(index == 0) %}
                                <img src="{{ listing.photo.link }}" alt="{{ listing.projectName }}">
                            {% else %}
                                <img class="lazy-hidden" data-lazy-type="image"  data-lazy-src="{{ listing.photo.link }}" alt="{{ listing.projectName }}">
                            {% endif %}
                            {% if(img360 is defined ? img360 : false) %}
                                <span class="i360 icon-i360"></span>
                            {% endif %}
                            <span class="count">{{ listing.numberOfPhoto }} hình</span>
                        </a>  
                        <div class="divtext">
                            <a href="{{renderLinkProject(listing)}}" class="title">{{ listing.projectName }}</a>
                            <div class="imeta-1">{{ project is defined ? project.address : '' }}</div>
                            <div class="imeta-3">
                                <span>Quy mô: <strong>{{ listing.numberOfBlocks }}</strong> block, <strong>{{ listing.numberOfUnits }}</strong> căn hộ</span>
                            </div>   
                            <div class="imeta-3"><span>Năm xây dựng: {{listing.yearBuilt}}</span></div>   
                            <div class="wprice-2">
                                {% if listing.minPriceSale == listing.maxPriceSale %}
                                    {% if listing.minPriceSale == 0 %}
                                        Giá đang cập nhật
                                    {% else %}
                                        Giá từ {{ renderPriceNotUnitRound(listing.minPriceSale) }} tỷ/căn
                                    {% endif %}
                                {% else %}
                                    Giá từ {{ renderPriceNotUnitRound(listing.minPriceSale) }} ~ {{ renderPriceNotUnitRound(listing.maxPriceSale) }} tỷ/căn
                                {% endif %}
                            </div>
                        </div>
                        {% if (listing.stampType is defined and listing.stampType == 5) %}
                            <div class="special"><span>Đặc biệt</span></div>
                        {% endif %}      
                    </div>
                {% endfor %}
            </div>
        </div>
    </div>
{% endif %}