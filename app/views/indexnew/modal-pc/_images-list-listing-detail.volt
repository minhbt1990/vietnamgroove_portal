<!-- popup hình ảnh - v5 -->
<div class="modal fade modal-popup modal-detail modal-v5 popup-images-detail" id="popup-images-detail" role="dialog">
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
                        {% if listing.vrLink %}
                            <li class="tab-3Dtour">
                                <a onclick="changeModalContent('.popup-images-detail', 'tab-3Dtour'); return false;">3D Tour</a>
                            </li>
                        {% endif %}
                        <li class="tab-map">
                            <a onclick="changeModalContent('.popup-images-detail', 'tab-map'); return false;">Bản đồ</a>
                        </li>
                    </ul>
                </div>
                <div class="bl-btn">
                    {% if(!listing.isOwner) %}
                        <button type="button" 
                            class="btn like 
                                {{ listing.stampType == 1 ? 'hidden' : '' }}
                                {{in_array(listing.listingId, cartFav) ? 'active' : '' }} save-listing save-listing-{{listing.listingId}}"
                            link="{{renderListingLink(listing)}}" 
                            listingid="{{listing.listingId}}" 
                            listingTypeId="{{ listing.listingTypeId }}" 
                            propertyTypeName="{{ listing.propertyTypeName }}"
                            price="{{ listing.priceVnd }}" bathroom="{{ listing.bathRooms }}" 
                            bedroom="{{ listing.bedRooms }}" stamptype="{{ listing.stampType }}" 
                            neighborhood="{{ listing.districtName }}"
                            object='{"id":{{listing.listingId}} }' 
                        >
                        </button>
                    {% endif %}
                    <button type="button" class="btn shared" onclick="openModal('#popup-shared-detail');return false;"></button>
                    <button type="button" id="close-popup-detail" class="btn close-m" data-dismiss="modal" aria-label="Close"></button>
                    <span class="zoom"><i class="ic ic-search-plus" aria-hidden="true"></i></span>
                </div>
            </div>
            <div class="modal-body">
                <div class="tab-images"></div>
                <div class="tab-images360"></div>
                <div class="tab-3Dtour"></div>
                <div class="tab-map"><div id="map-custom"></div></div>
            </div>
        </div>
    </div>
</div>
<!-- maps khi open fullscreen -->                 
{#<div class="modal fade modal-popup modal-detail modal-pricing maps-full-screen" id="maps-full-screen" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-body">
                <div class="row row-full">
                    <div class="col-md-3 col-utilities area">
                        <div class="title-utilities">Tiện ích khu vực</div>
                        <div class="cttab-v1">
                            <div class="tab-menu" id="amenity-item-list-full">
                                {% for index, amenity in amennities_group %}
                                <div class="item amenity-item amenity-item-full" reference="{{ amenity.typeId }}" data-id="{{ amenity.typeId }}">
                                    <span class="">{{ amenity.nameBr }}</span>
                                </div>
                                {% endfor %}
                            </div>
                            <div class="tab-content" id="list-sub-amenities-2" style="height: calc(100vh - 200px);">
                                
                            </div>
                        </div>
                    </div>
                    <div class="col-md-9 col-map">
                        <div id="map-full" style="height: 100%;"></div>
                        <div class="bl-listing-map">
                            <div class="row">
                                <div class="col-md-4">
                                    <h3 class="h3-title">LID: {{listing.listingId}} - {{listing.title}}</h3>
                                    <p class="p-address">{{listing.streetName}}, {{listing.wardName}}, {{listing.districtName}}</p>
                                </div>
                                <div class="col-md-3">
                                    <p class="p-price">{{listing.formatPrice}} <span>{{listing.formatUnitPrice}}</span></p>
                                </div>
                                <div class="col-md-3">
                                    <div class="bl-tilities">
                                        {% if(listing.bathRooms) %}
                                            <span><i class="ic ic-bath"></i>{{listing.bathRooms}}</span>
                                        {% endif %}
                                        {% if(listing.bedRooms) %}
                                            <span><i class="ic ic-bed"></i>{{listing.bedRooms}}</span>
                                        {% endif %}
                                        <span><i class="ic ic-acreage"></i>{{listing.formatSize}}</span>
                                        <span><i class="ic ic-compass"></i>{{listing.directionName}}</span>

                                    </div> 
                                </div>
                                <div class="col-md-2">
                                    <button class="btn btn-register {{ disable_rented }} {{ listing.isOwner ? 'disabled-rented' : '' }}">Đặt lịch xem</button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
            </div>
        </div>
    </div>
</div>#}
<!-- Modal register -->
<div id="register-tour" class="modal modal-popup modal-detail modal-register-full-tour fade" role="dialog">
    <div class="modal-dialog">
        <!-- Modal content-->
        <div class="modal-content">
            <div class="modal-body">
                <button type="button" class="close" data-dismiss="modal"></button>
                <h4 class="modal-title">Đăng ký xem nhà</h4>
                <div class="form-tuvan">
                    <div class="form-content">
                        <div class="form-tuvan form-info-pricing">
                            <label class="input-inset form-group">
                                <i class="ic ic-user"></i>
                                <input name="name" id="register-tour-customer-name" type="text" class="input" placeholder="{{ user ? "Nhập họ tên khách hàng (*)" : "Nhập họ tên (*)" }}" value="{{ user['type_user'] !== 4 ? user['name'] : '' }}" {{ user['type_user'] !== 4 and user["name"] ? "disabled" : "" }} />
                            </label>
                            <label class="input-inset form-group">
                                <i class="ic ic-email"></i>
                                <input name="email" id="register-tour-customer-email" type="text" class="input" placeholder="{{ user ? "Nhập email khách hàng" : "Nhập email" }}" value="{{ user['type_user'] !== 4 ? user['email'] : '' }}" {{ user['type_user'] !== 4 and user["email"] ? "disabled" : "" }} />
                            </label>
                            <label class="input-inset form-group">
                                <i class="ic ic-phone"></i>
                                <input name="phone" id="register-tour-customer-phone" type="text" class="input" placeholder="{{ user ? "Nhập số điện thoại khách hàng (*)" : "Nhập số điện thoại (*)" }}" value="{{ user['type_user'] !== 4 ? user['phone'] : '' }}" {{ user['type_user'] !== 4 and user["phone"] ? "disabled" : "" }} />
                            </label>
                            <label class="datetime-input-icon form-group">
                                <span>
                                    <span>
                                        <i class="ic input-inset ic-date"></i>
                                    </span>
                                </span>
                                <input title="Bạn vui lòng chọn trong 14 ngày gần nhất" name="date" id="register-tour-request-date" class="input" placeholder="dd / mm / yyyy" />
                            </label>	
                            <button id="pricing-btnSendInfo" listingid="{{listing.listingId}}" class="btn btn-3 send-request-top"><i class="ic ic-car"></i>Đặt ngay</button>
                        </div>
                        <div class="div-cta">
                            <p>hoặc</p>
                            <div class="bl-a-cta">
                                <a id="pricing-btn-more-advisor" class="bl-a a-advisory">Tư vấn thêm</a>
                                <a id="pricing-btn-callback" class="bl-a a-call">Gọi lại cho tôi</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
{% if(!listing.isOwner) %}
    <!-- CTA : tư vấn thêm -->
    <div class="modal fade modal-popup modal-detail modal-cta popup-more-advisor" id="pricing-popup-more-advisor" role="dialog">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <button type="button" id="close-popup" class="close" data-dismiss="modal" aria-label="Close"></button>
                <div class="modal-body">
                    <p class="p-title">Tư vấn thêm</p>
                    <form class="form-info-advisor-pricing form-info-cta">
                        <div class="form-group">
                            <input type="text" name="advisor_name" id="pricing-advisor-name" placeholder="Họ tên (*)" class="form-control" />
                        </div>
                        <div class="form-group">
                            <input type="text" name="advisor_phone" id="pricing-advisor-phone" placeholder="Số điện thoại (*)" class="form-control" />
                        </div>
                        <div class="form-group">
                            <input type="text" name="advisor_email" id="pricing-advisor-email" placeholder="Email" class="form-control" />
                        </div>
                        <p class="p-noted">Khi bạn gửi yêu cầu. Chúng tôi sẽ liên hệ lại để tư vấn cho bạn hoàn toàn miễn phí</p>
                        <div class="text-center">
                            <button id="pricing-submit-advisor" class="btn btn-popup">Gửi đi</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
    <!-- CTA : call back -->
    <div class="modal fade modal-popup modal-detail modal-cta popup-call-back" id="pricing-popup-call-back" role="dialog">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <button type="button" id="close-popup" class="close" data-dismiss="modal" aria-label="Close"></button>
                <div class="modal-body">
                    <p class="p-title">Gọi lại cho tôi</p>
                    <form class="form-info-callback-pricing form-info-cta">
                        <div class="form-group">
                            <input type="text" name="advisor_name" id="pricing-callback-name" placeholder="Tên quý khách (*)" class="form-control" />
                        </div>
                        <div class="form-group">
                            <input type="text" name="advisor_phone" id="pricing-callback-phone" placeholder="Số di động của quý khách(*)" class="form-control" />
                        </div>
                        <p class="p-noted">Khi bạn gửi yêu cầu. Chúng tôi sẽ liên hệ lại để tư vấn cho bạn hoàn toàn miễn phí</p>
                        <div class="text-center">
                            <button id="pricing-submit-callback" class="btn btn-popup">Gửi đi</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
    <!-- CTA : thank you -->
    <div class="modal fade modal-popup modal-detail modal-cta popup-thankyou" id="pricing-popup-thankyou" role="dialog">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <button type="button" id="close-popup" class="close" data-dismiss="modal" aria-label="Close"></button>
                <div class="modal-body">
                    <p class="p-title">Cảm ơn Bạn!</p>
                    <form class="form-info-detail form-info-cta">
                        <p class="p-info">Thông tin của Bạn đã được gửi đi. vietnamgroove sẽ liên hệ lại với Bạn sớm nhất</p>
                        <div class="text-center">
                            <button data-dismiss="modal" aria-label="Close" class="btn btn-popup">Đóng</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
{% endif %}
