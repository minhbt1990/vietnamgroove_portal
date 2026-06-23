<div class="col-md-4">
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
            <div class="bl-status">
                {% if item_fav.stampType == 6 or item_fav.stampType == 5  %}
                    <span class="span-status verified tooltip-stamtype">Đã xác thực</span>
                {% elseif (item_fav.stampType == 7) %}
                    <span class="span-status verifying tooltip-stamtype">Đang xác thực</span>
                {% endif %}
                <span class="span-status sell">{{ (item_fav.listingTypeId == 2) ? 'Thuê' : 'Bán' }}</span>
            </div>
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
                        <span><i class="ic ic-acreage"></i>{{ item_fav.formatSize|default("--")}}</span>
                        {% if(item_fav.directionName == 'Không xác định') %}
                            <span class="direction"><i class="ic ic-compass"></i>--</span>
                        {% else %}
                            <span class="direction"><i class="ic ic-compass"></i>{{ item_fav.directionName|default("--") }}</span>
                        {% endif %}
                    </div>
                </a>
                {% if(item_fav.projectId != null) %}
                    <div class="bl-project">
                        <a href="{{ renderLinkProject(item_fav) }}">{{ item_fav.projectName }}</a>
                    </div>
                {% endif %}
            </div>
            <p class="set-calendar list" {{ control_collection == 'grid' ? 'style="display:none"' : '' }}>
                {% if(item_fav.stampType == 1) %}
                    <span>Rất tiếc! Bạn đã bỏ lỡ BĐS này.</span>
                {% elseif (item_fav.latestSchedule) %}
                    <span>Đặt lịch xem - {{ date('d/m/Y H:i', item_fav.latestSchedule/1000) }}</span>
                {% else %}
                    <span class="col-orange">Sắp bỏ lỡ. Đặt lịch xem ngay.</span>
                {% endif %}
            </p>
            <p class="set-calendar grid" {{ control_collection == 'list' ? 'style="display:none"' : '' }}>
                {% if(item_fav.stampType == 1) %}
                    <span>Rất tiếc! Bạn đã <br> bỏ lỡ BĐS này.</span>
                {% elseif (item_fav.latestSchedule) %}
                    <span>Đặt lịch xem - {{ date('d/m/Y H:i', item_fav.latestSchedule/1000) }}</span>
                {% else %}
                    <span class="col-orange">Sắp bỏ lỡ. Đặt <br> lịch xem ngay.</span>
                {% endif %}
            </p>
            <div class="dropdown dropdown-collection">
                <button class="btn btn-default dropdown-toggle" type="button" id="dropdown-collection" data-toggle="dropdown" aria-haspopup="true" aria-expanded="true"><i class="ic-collection"></i></button>
                <div class="dropdown-menu" aria-labelledby="dropdown-collection">
                    <ul>
                        {% if(item_fav.stampType <> 1) %}
                            <li class="btn-register-g"
                                data-id="{{ item_fav.listingId }}" data-link="{{renderListingLink(item_fav)}}" 
                                data-price="{{ item_fav.priceVnd }}" data-district="{{ item_fav.districtName }}"
                                data-listingtype="{{ item_fav.listingTypeId }}" data-property_type="{{ item_fav.propertyTypeId }}"
                                data-bathroom="{{ item_fav.bathRooms }}" data-bedroom="{{ item_fav.bedRooms }}" 
                                data-stamptype="{{ item_fav.stampType }}">
                                <i class="ic ic-register"></i> Đăng kí xem nhà
                            </li>
                        {% endif %}
                        <li class="add-to-collection" data-listingid="{{ item_fav.listingId }}">
                            <i class="ic ic-add"></i> Thêm vào bộ sưu tập
                        </li>
                        <li onclick="openModal('#popup-shared-collection', '{{ 'https://vietnamgroove.vn' ~ renderListingLink(item_fav)}}', '{{ renderListingLink(item_fav)}}');return false;">
                            <i class="ic ic-share"></i> Chia sẻ BĐS
                        </li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
</div>