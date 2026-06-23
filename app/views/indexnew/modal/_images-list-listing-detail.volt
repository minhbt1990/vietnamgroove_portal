<!-- popup hình ảnh - v5 -->
<div class="modal fade modal-popup modal-detail popup-images-detail" id="popup-images-detail" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <div class="bl-nav">
                    <ul>
                        {% if(!listing.isOwner and listing.useDefaultPhoto) %}
                            <!-- hình default, ko có quyền xem hình -->
                        {% else %}
                            <li class="tab-images">
                                <a onclick="changeModalContent('.popup-images-detail', 'tab-images'); return false;">Hình ảnh</a>
                            </li>
                        {% endif %}
                        {% if img360 %}
                            <li class="tab-images360"><a onclick="changeModalContent('.popup-images-detail', 'tab-images360'); return false;">Hình ảnh 360</a></li>
                        {% endif %}
                        <li class="tab-map"><a onclick="changeModalContent('.popup-images-detail', 'tab-map'); return false;">Bản đồ</a></li>
                    </ul>
                </div>
                <div class="bl-btn">
                    <button type="button" id="close-popup-detail" class="btn close-m" data-dismiss="modal" aria-label="Close"></button>
                </div>
            </div>
            <div class="modal-body">
                <div class="tab-images"></div>
                <div class="tab-images360"></div>
                <div class="tab-map">
                    <div id="map-custom"></div>
                </div>
            </div>
        </div>
    </div>
</div>
                        
<!-- maps khi open fullscreen -->
{#<div class="modal fade modal-popup modal-detail modal-pricing maps-full-screen" id="maps-full-screen" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-body">
                <div class="bl-info-utilities">
                    <div class="dropdown dropdown-sort sort">
                        <button class="btn-select dropdown-toggle" type="button" id="dropdown-sort-menu-3" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">Giải trí và mua sắm</button>
                        <div class="dropdown-menu" aria-labelledby="dropdown-sort-menu">
                                <ul class="ul-check-radio i-radio" id="amenity-item-list-full">
                                    {% for amenity in amennities_groups %}
                                    <li>
                                        <input type="radio" id="" name="sort-utilities-p" class="">
                                        <label class="amenity-item amenity-item-full" reference="{{ amenity.typeId }}" for="sort-utilities-p1" data-id="{{ amenity.typeId }}">{{ amenity.name }}</label>
                                    </li>
                                    {% endfor %}
                                </ul>
                        </div>
                    </div>
                    <div id="list-sub-amenities-2">
                    </div>
                </div>
                <div class="bl-map">
                    <div id="map-full" style="height: 100%;"></div>
                </div>
            </div>
        </div>
    </div>
</div>#}