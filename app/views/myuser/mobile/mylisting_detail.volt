<?php $buttons = ["share_listing", "edit_listing"]; ?>
{% for listing in myListings %}
    <div class="bl-listing bl-listing-{{ listing.rlistingId }}">
        {% if(listing.statusCode == 'LIVE' or listing.statusCode == 'HAS_TRADED') %}
            <a href="{{renderListingLink(listing)}}?useDefaultPhoto=false">
        {% else %}
            <a href="javascript:;">
        {% endif %}
            <div class="blocks">
                <div class="bxslider-listing">
                    {% if(listing.isOwner) %}
                        <div class="bl-isOwner">Chính chủ</div>
                    {% endif %}
                    <img src="{{listing.photo.thumb375x250Link|default('/assets/images/listing-no-image.jpg')}}" alt="{{ listing.photo.caption|default("vietnamgroove ảnh mặc định")  }}" onerror="this.src='/assets/images/listing-no-image.jpg'" />
                    <div class="div-text">{{listing.statusName}}</div>
                    <input link="{{renderListingLink(listing)}}?useDefaultPhoto=false" listingid="{{listing.rlistingId}}" id="checkbox{{listing.rlistingId}}" type="checkbox" class="checkboxListing {{ type == 'love' ? 'select' : '' }} hidden" checked="checked" datalayerid="dataLayerMarketing{{listing.rlistingId}}" datalayerEco="dataLayerEcommerce{{listing.rlistingId}}" />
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
                    <p><a href="{{renderListingLink(listing)}}?useDefaultPhoto=false">{{listing.title}}</a></p>
                    <div class="col-dropdown-listing">
                        <a class="a-dropdown" id="dropdownMenu1" data-toggle="dropdown" aria-haspopup="true" aria-expanded="true"></a>
                        <ul class="dropdown-menu" aria-labelledby="dropdownMenu1">
                            {% if (in_array("remove_wishlist", buttons)) %}
                                <li><a href="#" class="remove_wishlist remove_wishlist_{{listing.rlistingId}}" listingid="{{ listing.rlistingId }}" >Bỏ yêu thích</a></li>
                            {% endif %}
                            {% if (in_array("remove_collection_listing", buttons)) %}
                                <li><a href="#" class="remove_collection_listing remove_collection_listing_{{listing.rlistingId}}">Xóa khỏi bộ sưu tập</a></li>
                            {% endif %}
                            {% if (in_array("edit_collection_listing", buttons)) %}
                                <li><a href="javascript:;" class="btn-edit edit_collection_listing edit_collection_listing_{{listing.rlistingId}}" listingid="{{ listing.rlistingId }}" >Thêm vào bộ sưu tập</a></li>
                            {% endif %}
                            {% if (in_array("share_listing", buttons) and (listing.statusCode == 'LIVE' or listing.statusCode == 'HAS_TRADED')) %}
                                <li><a onclick="openModal('#popup-shared-detail', '{{ 'https://vietnamgroove.vn' ~ renderListingLink(listing)}}', '{{ renderListingLink(listing)}}');return false;">Chia sẻ BĐS</a></li>
                            {% endif %}
                            {% if (in_array("schedule", buttons)) %}
                                <li><a href="#" class="showMakeSchedule">Đặt lịch xem</a></li>
                            {% endif %}
                        </ul>
                    </div>
                </div>
                <div class="bl-info-listing">
                    <span class="elements bedroom">{{ listing.bedRooms|default("--") }}</span>
                    <span class="elements bathroom">{{ listing.bathRooms|default("--") }}</span>
                    <span class="elements incense">{{ listing.directionName|default("--") }}</span>
                </div>
            </div>
        </a>
    </div>
{% endfor %}