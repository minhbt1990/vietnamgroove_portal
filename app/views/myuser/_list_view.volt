<div class="p-view-list">
    {% for index, item_fav in favList %}
        <div class="col-md-12">
            <div class="item-listing item-status">
                <div class="bl-img">
                    <a target="_blank" href="{{renderListingLink(item_fav)}}" class="img">
                        {% if(type_show == 'detail_collection') %}
                            <img src="{{ item_fav.photo.link }}" onerror="this.src='/assets/images/listing-no-image.jpg'" alt="{{item_fav.title}}"/>
                        {% else %}
                            <img src="{{ item_fav.photos[0].link }}" onerror="this.src='/assets/images/listing-no-image.jpg'" alt="{{item_fav.title}}"/>
                        {% endif %}
                    </a>
                    {% if(type_show == 'detail_collection') %}
                        {% if(detailCollection.isOwner) %}
                            <div class="bl-floating-img">
                                <span class="span-liked remove-like" data-id="{{ item_fav.listingId }}">
                                    <i class="ic ic-like active"></i>
                                </span>
                            </div>
                        {% endif %}
                    {% else %}
                        <div class="bl-floating-img">
                            <span class="span-liked remove-like" data-id="{{ item_fav.listingId }}">
                                <i class="ic ic-like active"></i>
                            </span>
                        </div>
                    {% endif %}
                    {% if (item_fav.stampType == 5 or (item_fav.stampType == 1 and (item_fav.listingTypeId == 2 or item_fav.listingTypeId == 1))) %}
                        <div class="bl-special-custom">
                            {% if (item_fav.stampType == 5) %}
                                <span>Đặc biệt</span>
                            {% elseif (item_fav.stampType == 1 and item_fav.listingTypeId == 2) %}
                                <span>Đã thuê</span>
                            {% elseif (item_fav.stampType == 1 and item_fav.listingTypeId == 1) %}
                                <span>Đã bán</span>
                            {% endif %}
                        </div>
                    {% endif %}
                </div>
                <div class="bl-info">
                    <div class="bl-info-listing">
                        <a target="_blank" href="{{ renderListingLink(item_fav) }}">
                            <h2 class="h3-title-price">{{ item_fav.formatPrice }}{{ item_fav.listingTypeId == 2 ? '/tháng' : '' }} 
                                {% if (item_fav.listingTypeId == 1) %}
                                    <span>{{ item_fav.formatUnitPrice }}</span>
                                {% endif %}
                            </h2>
                            <p class="p-info-listing">{{ item_fav.title|default("--") }}</p>
                            <p class="p-location"> <i class="ic ic-address"></i> {{ str_replace('Đường','Đ.',item_fav.streetName) }}, {{ item_fav.wardShortName }}, {{ item_fav.districtShortName }} </p>
                            <div class="bl-tilities">
                                <span><i class="ic ic-bath"></i>{{ item_fav.bathRooms|default("--") }}</span>
                                <span><i class="ic ic-bed"></i>{{ item_fav.bedRooms|default("--") }}</span>
                                <span><i class="ic ic-acreage"></i>{{ item_fav.formatSize|default("--") }}</span>
                                <span><i class="ic ic-compass"></i>{{ item_fav.directionName|default("--") }}</span>
                            </div>
                        </a>
                        {% if(item_fav.projectId != null) %}
                            <div class="bl-project">
                                <a href="{{ renderLinkProject(item_fav) }}">{{ item_fav.projectName }}</a>
                            </div>
                        {% endif %}
                    </div>
                    
                    <div class="bl-status">
                        {% if item_fav.stampType == 6 or item_fav.stampType == 5  %}
                            <span class="span-status verified tooltip-stamtype">Đã xác thực</span>
                        {% elseif (item_fav.stampType == 7) %}
                            <span class="span-status verifying tooltip-stamtype">Đang xác thực</span>
                        {% endif %}
                        <span class="span-status sell">{{ (item_fav.listingTypeId == 2) ? 'Thuê' : 'Bán' }}</span>
                    </div>
                    <p class="set-calendar">
                        {% if(item_fav.stampType == 1) %}
                            <span>Rất tiếc! Bạn đã bỏ lỡ BĐS này.</span>
                        {% elseif (item_fav.latestSchedule) %}
                            <span>Đặt lịch xem - {{ date('d/m/Y H:i', item_fav.latestSchedule/1000) }}</span>
                        {% else %}
                            <span class="col-orange">Sắp bỏ lỡ. Đặt lịch xem ngay.</span>
                        {% endif %}
                    </p>
                    <div class="bl-button-group">
                        {% if(item_fav.stampType <> 1) %}
                            <button class="btn btn-register-g" 
                                data-id="{{ item_fav.listingId }}" data-link="{{renderListingLink(item_fav)}}" 
                                data-price="{{ item_fav.price }}" data-district="{{ item_fav.districtName }}"
                                data-listingtype="{{ item_fav.listingTypeId }}" data-property_type="{{ item_fav.propertyTypeId }}"
                                data-bathroom="{{ item_fav.bathRooms }}" data-bedroom="{{ item_fav.bedRooms }}" 
                                data-stamptype="{{ item_fav.stampType }}">
                            </button>
                        {% endif %}
                        <button class="btn btn-add-g add-to-collection" data-listingid="{{ item_fav.listingId }}"></button>
                        <button class="btn btn-shared-g" onclick="openModal('#popup-shared-collection', '{{ 'https://vietnamgroove.vn' ~ renderListingLink(item_fav)}}', '{{ renderListingLink(item_fav)}}');return false;"></button>
                    </div>
                </div>
            </div>
        </div>
    {% endfor %}
</div>
