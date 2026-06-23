<!-- <div data-id="{{ listing.rlistingId }}" contenttype="{{ listing.listingTypeName ~ ' ' ~ listing.propertyTypeName }}" data-link="{{renderListingLink(listing)}}?useDefaultPhoto=false" class="rlistingId bl-listing bl-listing-{{ listing.rlistingId }}">
    <a href="{{renderListingLink(listing)}}?useDefaultPhoto=false">
        <div class="blocks">
            <div class="bxslider-listing">
                {% if listing.statusId == 7 %}
                    <div class="bl-sold"></div>
                {% endif %}
                <img src="{{ listing.photo.link }}" alt="{{ listing.photo.caption|default("vietnamgroove ảnh mặc định")  }}" onerror="this.src='/assets/images/listing-no-image.jpg'" />
                {#<div class="btn btn-recycle removeListing removeScheduleListing" listingid="{{ listing.rlistingId }}" >nút xóa</div>
                <button class="btn btn-share" onclick="window.open('http://www.facebook.com/sharer.php?u={{_SERVER['SERVER_NAME']}}{{renderListingLink(listing)}}','','width=450,height=450');return false;">nút share</button>#}
                <div class="bl-like active"></div>
                <input link="{{renderListingLink(listing)}}?useDefaultPhoto=false" listingid="{{listing.rlistingId}}" id="checkbox{{listing.rlistingId}}" type="checkbox" class="checkboxListing {{ type == 'love' ? 'select' : '' }} hidden" checked="checked" datalayerid="dataLayerMarketing{{listing.rlistingId}}" datalayerEco="dataLayerEcommerce{{listing.rlistingId}}" />
                {% if (in_array("ck_choose_listing", buttons)) %}
                    <label for="checkbox{{listing.rlistingId}}"  class="bl-check active ck_choose_listing"></label>
                {% endif %}
            </div>
        </div>

        <div class="block-info">
            <div class="bl-value">
                <div class="bl-inline bl-price">
                    <span class="span-price">{{ listing.formatPrice }}</span>
                    <span class="span-acreage">{{ listing.formatSize|default("--")}}</span>
                </div>
                <div class="bl-inline pull-right bl-district">{{ listing.districtName }}</div>
            </div>
            <div class="bl-title-listing">
                <p>{{ listing.title }}</p>
                <div class="col-dropdown-listing">
                        <a class="a-dropdown block_listing_menu" id="dropdownMenu1" data-toggle="dropdown" aria-haspopup="true" aria-expanded="true"></a>
                        <ul class="dropdown-menu" aria-labelledby="dropdownMenu1">
                            {% if (in_array("remove_wishlist", buttons)) %}
                                <li><a href="#" class="remove_wishlist remove_wishlist_{{listing.rlistingId}}" listingid="{{ listing.rlistingId }}" >Bỏ yêu thích</a></li>
                            {% endif %}
                            {% if (in_array("remove_collection_listing", buttons)) %}
                                {% if(detailCollection.isOwner) %}
                                    <li><a href="#" class="remove_collection_listing remove_collection_listing_{{listing.rlistingId}}" listingid="{{listing.rlistingId}}">Xóa khỏi bộ sưu tập</a></li>
                                {% endif %}
                            {% endif %}
                            {% if (in_array("edit_collection_listing", buttons)) %}
                                <li><a class="btn-edit edit_collection_listing edit_collection_listing_{{listing.rlistingId}}" listingid="{{ listing.rlistingId }}" >Thêm vào bộ sưu tập</a></li>
                            {% endif %}
                            {% if (in_array("share_listing", buttons)) %}
                                <li><a onclick="openModal('#popup-shared-detail', '{{ 'https://vietnamgroove.vn' ~ renderListingLink(listing)}}', '{{ renderListingLink(listing)}}');return false;">Chia sẻ BĐS</a></li>
                            {% endif %}
                            {% if (in_array("schedule", buttons)) %}
                                <li><a href="#" class="showMakeSchedule">Đặt lịch xem</a></li>
                            {% endif %}
                        </ul>
                    </div>
            </div>
            
            <?php if(!empty($user['userId']) && $item_fav->putOnBasketDate): ?>
                <p>BST: {{ date('d/m/Y H:i', listing.putOnBasketDate/1000) }} - Nguồn {{listing.sourceName | default("N/A")}}</p>
            <?php endif ?>
            <div class="bl-info-listing">
                <span class="elements bedroom">{{ listing.bedRooms|default("--") }}</span>
                <span class="elements bathroom">{{ listing.bathRooms|default("--") }}</span>
                {% if(listing.directionName == 'Không xác định') %}
                    <span class="elements incense">--</span>
                {% else %}
                    <span class="elements incense">{{ listing.directionName|default("--") }}</span>
                {% endif %}
            </div>
            {% if(type == 'schedule' and listing.scheduleTime) %}
                <p class="p-set-calendar">Đặt lịch xem - {{ date('d/m/Y H:i', listing.scheduleTime/1000) }}</p>
            {% endif %}
            {% if(onPage == 'collection' and listing.latestSchedule) %}
                <p class="p-set-calendar">Đặt lịch xem - {{ date('d/m/Y H:i', listing.latestSchedule/1000) }}</p>
            {% endif %}
        </div>
    </a>
</div> -->

<div class="col-md-4">
    <div class="item-listing item-status">
        <div class="bl-img">
            <a href="{{renderListingLink(listing)}}" class="img">
                <img src="{{ listing.photo.link }}" alt="{{ listing.photo.caption|default("vietnamgroove ảnh mặc định")  }}" onerror="this.src='/assets/images/listing-no-image.jpg'" />
            </a>
            <div class="bl-floating-img">
                <span class="span-liked">
                    <i class="ic ic-like active"></i>
                </span>
            </div>
        </div>
        <div class="bl-info">
            <div class="bl-status">
                <span class="span-status sell">Bán</span>
                <span class="span-status verified">Đã xác thực</span>
            </div>
            <div class="bl-info-listing">
                <a href="">
                    <h2 class="h3-title-price">{{ listing.formatPrice }} <span>35 triệu/m²</span> </h2>
                    <p class="p-info-listing">Bán lô đất đường nhựa 6m Quận 12 - 300m ra đường Hà Huy Giáp, gần khu du lịch Bến Xưa</p>
                    <p class="p-location"> <i class="ic ic-address"></i> {{ listing.districtName }} </p>
                    <div class="bl-tilities">
                        <span><i class="ic ic-bath"></i>{{ listing.bathRooms|default("--") }}</span>
                        <span><i class="ic ic-bed"></i>{{ listing.bedRooms|default("--") }}</span>
                        <span><i class="ic ic-acreage"></i>{{ listing.formatSize|default("--")}}</span>
                        {% if(listing.directionName == 'Không xác định') %}
                            <span><i class="ic ic-compass"></i>--</span>
                        {% else %}
                            <span><i class="ic ic-compass"></i>{{ listing.directionName|default("--") }}</span>
                        {% endif %}
                    </div>
                </a>
                <div class="bl-project"><a href="">The Sun Avenue Apartment</a></div>
            </div>
            {% if(type == 'schedule' and listing.latestSchedule) %}
                <p class="set-calendar">Đặt lịch xem - {{ date('d/m/Y H:i', listing.latestSchedule/1000) }}</p>
                
            {% endif %}
            {% if((isset(onPage) ? onPage : null) == 'collection' and listing.latestSchedule) %}
                <p class="set-calendar">Đặt lịch xem - {{ date('d/m/Y H:i', listing.latestSchedule/1000) }}</p>
                <div class="dropdown dropdown-collection">
                    <button class="btn btn-default dropdown-toggle" type="button" id="dropdown-collection" data-toggle="dropdown" aria-haspopup="true" aria-expanded="true"><i class="ic-collection"></i></button>
                    <div class="dropdown-menu" aria-labelledby="dropdown-collection">
                        <ul>
                            <li>
                                <a href=""><i class="ic ic-register"></i> Đăng kí xem nhà</a>
                            </li>
                            {% if (in_array("edit_collection_listing", buttons)) %}
                                <li><a href="javascript:;" class="btn-edit edit_collection_listing edit_collection_listing_{{listing.listingId}}" listingid="{{ listing.listingId }}" ><i class="ic ic-add"></i> Thêm vào bộ sưu tập</a></li>
                            {% endif %}
                            {% if (in_array("share_listing", buttons)) %}
                                <li><a onclick="openModal('#popup-shared-detail', '{{ 'https://vietnamgroove.vn' ~ renderListingLink(listing)}}', '{{ renderListingLink(listing)}}');return false;"><i class="ic ic-share"></i> Chia sẻ BĐS</a></li>
                            {% endif %}
                        </ul>
                    </div>
                </div>
            {% endif %}
        </div>
    </div>
</div>