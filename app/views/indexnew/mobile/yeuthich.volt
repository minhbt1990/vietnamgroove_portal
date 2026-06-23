<script type="text/javascript">
    var favList = {{ favList|json_encode }};
</script>
{% if (favList|length === 0 and scheduleList|length === 0) %}
    <div class="col-sm-12 col-no-listing">
        <span class="span-img"></span>
        <h3>Rất tiếc !</h3>
        <p style="font-size: 18px">Không có BĐS nào được lưu trong trang yêu thích của bạn</p>
        <a href="{{ linkSearchDefault }}" class="btn btn-continue-search">Tiếp tục tìm kiếm</a>
    </div>
{% else %}
    <div class="bl-listing-liked">
        <h2 class="wtitle">Danh sách BĐS yêu thích</h2>
        <div class="cttab-v1">
            <div class="tab-content">
                <div class="active">
                    <div class="tab-inner">
                        {% for fav in favList %}
                            <div class="col-md-12 col-padding bl-listing-{{ fav.listingId }}">
                                <div class="item-listing ">
                                    <input
                                        link="{{renderListingLink(fav)}}" listingid="{{fav.listingId}}" 
                                        id="checkbox{{fav.listingId}}" type="checkbox" 
                                        class="checkboxListing {{ type == 'love' ? 'select' : '' }} hidden" 
                                        contenttype="{{ fav.listingTypeName ~ ' ' ~ fav.propertyTypeName }}"
                                        checked="checked" datalayerid="dataLayerMarketing{{fav.listingId}}"/>
                                    <label for="checkbox{{fav.listingId}}"  class="bl-check active ck_choose_listing"></label>
                                    <div class="bl-img">
                                        {% if(fav.photos|length > 0) %}
                                            <a href="{{ renderListingLink(fav) }}" class="img">
                                                <img itemprop="image" class="owl-item {{ idx == 0 ? 'active' : '' }}" src="{{ fav.photos[0].link }}" alt="{{ fav.title }}"  onerror="this.src='/assets/images/Property_Default.jpg'"/>
                                            </a>
                                        {% else %}
                                            <a href="{{ renderListingLink(fav) }}" class="img">
                                                <img itemprop="image" class="owl-item active" src="/assets/images/Property_Default.jpg" alt="{{ fav.title }}"/>
                                            </a>
                                        {% endif %}
                                        <div class="bl-floating-img">
                                            <span class="span-liked btnlike active remove_wishlist remove_wishlist_{{fav.listingId}}" listingid="{{ fav.listingId }}"><i class="ic ic-like active"></i></span>
                                            <div class="bl-img-effect">
                                                {% if (fav.is360 is defined and fav.is360) %}
                                                    <span class="span-360"><i class="ic ic-360"></i></span>
                                                {% endif %}
                                                {% if(fav.vrLink <> null) %}
                                                    <span class="span-3d"><i class="ic ic-3d"></i></span>
                                                {% endif %}
                                            </div>
                                        </div>
                                    </div>
                                    <div class="bl-special">
                                        {% if (fav.stampType == 5) %}
                                            <span>Đặc biệt</span>
                                        {% elseif (fav.stampType == 1 and fav.listingTypeId == 2) %}
                                            <span>Đã thuê</span>
                                        {% elseif (fav.stampType == 1 and fav.listingTypeId == 1) %}
                                            <span>Đã bán</span>
                                        {% endif %}
                                    </div>
                                    <div class="bl-info">
                                        <div class="bl-status">
                                            <span class="span-status">{{fav.listingTypeId == 1 ? 'Bán' : 'Thuê'}}</span>
                                        </div>
                                        <div class="bl-info-listing">
                                            <h3 class="h3-title-price">{{fav.formatPrice}} 
                                                {% if (fav.listingTypeId == 1) %}
                                                    <span>{{fav.formatUnitPrice}}</span>
                                                {% endif %}
                                            </h3>
                                            <p class="p-info-listing">{{fav.title}}</p>
                                            <p class="p-location">
                                                <i class="ic ic-address"></i> {{ fav.streetName ~ ', ' ~ fav.wardName ~ ', ' ~ fav.districtName }}
                                            </p>
                                            <div class="bl-tilities">
                                                <span><i class="ic ic-bath"></i>{{ fav.bathRooms|default("--") }}&nbsp;</span>
                                                <span><i class="ic ic-bed"></i>{{ fav.bedRooms|default("--") }}&nbsp;</span>
                                                <span><i class="ic ic-acreage"></i>{{ fav.formatSize|default("--") }}</span>
                                                <span><i class="ic ic-compass"></i>{{ fav.directionName|default("--") }}</span>
                                            </div>  
                                            {% if (fav.projectId != null) %}
                                                <div class="bl-project">
                                                    <a href="{{ renderLinkProject(fav) }}">{{fav.projectName}}</a>
                                                </div>
                                            {% endif %}
                                        </div>
                                    </div>

                                </div>
                            </div>
                        {% endfor  %}
                    </div>
                </div>
            </div>
        </div>
    </div>
{% endif %}

{% if (favList|length > 0) %}
    <div class="container g-w-btn share-saved">
        <div class="row">
            <div class="col-6 custom-col-6">
                <a class="btn btn-3 {{ favList|length === 0 ? '' : 'btnModal' }} btn-share-social" data-modal="shareModal">Chia sẻ ngay <i class="icon-reply"> </i></a>
            </div>
            <div class="col-6 custom-col-6">
                <a id="btnSaveCollection" data-toggle="modal" data-target="#popup-login" class="btn btn-3">Lưu danh sách BĐS</a>
            </div>
        </div>    	
    </div>
{% endif %}
{% if (favList|length !== 0 or scheduleList|length !== 0) %}
<div class="bl-button-bottom">
    <a id="btn-schedule" listingid="{{fav.listingId}}" 
        class="send-request-popup a-btn register {{ listing.stampType == 1 ? 'disabled-rented' : ''  }}"
        object='{"id":{{fav.listingId}} }'>
        <i class="ic ic-register"></i>Đăng ký xem nhà
    </a>
    <a class="a-btn call btn-call"><i class="ic ic-call"></i>Gọi điện</a>
    <div class="bl-call" style="display: none;">
        <div class="bl-a">
            <a href="tel:*4663" class="a-tel"><i class="ic ic-call-blue"></i>Call *4663</a>
            <a href="javascript:;" class="a-close">Bỏ qua</a>
        </div>
    </div>
</div>
{% endif %}
<div id="shareModal" class="myModal shareModal">
    <span class="btnModal overlay"></span>
    <div class="container middle">
        <div class="contentModal">
            <span class="btnModal btn-close"><i class="icon-close"> </i></span>
            <h2>Chia sẻ liên kết</h2>
            <div class="wcopy">
                <div class="btncopy copy-link">
                    <i class="icon-copy"> </i><br>Sao chép
                </div>					
                <div class="text"> 
                    <input id="link-share" type="input" name="link_share" value="">
                </div>
            </div>
            <ul class="list-social">
                <li>
                    <a id="share-fb">
                        <i class="icon-facebook"></i>
                    </a>
                </li>
                <li>
                    <a id="share-zalo" class="navigator-share share-social zalo-share-button">
                        <i class="icon-zalo"></i>
                    </a>
                </li>
                <li>
                    <a id="share-messenger" class="navigator-share share-social">
                        <i class="icon-mess"></i>
                    </a>
                </li>
                <li>
                    <a href="mailto:?subject=Chia sẻ BĐS vietnamgroove&amp;body={{ urlShare }}" title="Share by Email" class="share-social">
                        <i class="icon-mail-1"></i>
                    </a>
                </li>
            </ul>
        </div>
    </div>
</div>

{% if(!listing.isOwner) %}
    <div class="modal fade modal-popup" id="popup-schedule" tabindex="-1" role="dialog" aria-hidden="false">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-body">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
                    <div class="form-datlich form-horizontal bl-info-customer container {{ disable_rented }}" id="search-advand">
                        <div class="bl-title">Đăng ký xem nhà</div>
                        <div class="note mb-10">* Vui lòng điền thông tin của Quý khách để được vietnamgroove hỗ trợ</div>
                        <div class="bl-border form-info form-love ">
                            <label class="rowlabel form-group">
                                <span class="title">Họ Tên <strong>*</strong></span>
                                <input id="name" name="name" type="text" class="input" placeholder="{{ user ? "Tên khách hàng (*)" : "Họ Tên (*)" }}" value="{{ user['type_user'] !== 4 ? user['name'] : '' }}" {{ user['type_user'] !== 4 and user["name"] ? "disabled" : "" }} />
                            </label>
                            <label class="rowlabel form-group ">
                                <span class="title">Email</span>
                                <input name="email" id="email" type="text" class="input" placeholder="{{ user ? "Email khách hàng" : "Email" }}" value="{{ user['type_user'] !== 4 ? user['email'] : '' }}" {{ user['type_user'] !== 4 and user["email"] ? "disabled" : "" }} />
                            </label>
                            <label class="rowlabel form-group ">
                                <span class="title">Số điện thoại <strong>*</strong></span>
                                <input name="phone" id="phone" type="text" class="input" placeholder="{{ user ? "Số điện thoại khách hàng (*)" : "Số điện thoại (*)" }}" value="{{ user['type_user'] !== 4 ? user['phone'] : '' }}" {{ user['type_user'] !== 4 and user["phone"] ? "disabled" : "" }} />
                            </label>
                            <label class="rowlabel form-group">
                                <span class="title">Ngày đặt lịch</span>
                                <div class="bl-inline col-50 bl-date">
                                    <input id="request-date" name="request_date" type="text" class="input form-control ipbug" placeholder="dd / mm / yyyy" value='{{ date('d/m/Y') }}' />
                                </div>
                                <div class="bl-inline col-50 bl-hour">
                                    <?php
                                        $inputType = 'text';
                                        if(strstr($_SERVER['HTTP_USER_AGENT'],'iPhone') || strstr($_SERVER['HTTP_USER_AGENT'],'iPad')){
                                            $inputType= 'time';
                                        }
                                    ?>
                                    <input type="text" class="input form-control ipbug" placeholder="Giờ xem" id="request-time" {% if(inputType == 'text') %} data-provide="timepicker" {% endif %}  value=""/>
                                </div>
                            </label>
                            <a id="btnSchedule" class="btn btn-cta">Đặt ngay</a>
                            <div class="div-cta">
                                <p>hoặc</p>
                                <div class="bl-a-cta">
                                    <a id="btn-more-advisor" class="bl-a a-advisory">Tư vấn thêm</a>
                                    <a id="btn-callback" class="bl-a a-call">Gọi lại cho tôi</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- CTA : tư vấn thêm -->
    <div class="modal fade modal-popup modal-detail popup-more-advisor" id="popup-more-advisor" role="dialog">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <button type="button" id="close-popup" class="close" data-dismiss="modal" aria-label="Close"></button>
                <div class="modal-body">
                    <p class="p-title">Tư vấn thêm</p>
                    <form class="form-info-advisor form-info-cta">
                        <div class="form-group">
                            <input type="text" name="advisor_name" id="advisor-name" placeholder="Họ tên (*)" class="form-control" />
                        </div>
                        <div class="form-group">
                            <input type="text" name="advisor_phone" id="advisor-phone" placeholder="Số điện thoại (*)" class="form-control" />
                        </div>
                        <div class="form-group">
                            <input type="text" name="advisor_email" id="advisor-email" placeholder="Email" class="form-control" />
                        </div>
                        <p class="p-noted">Khi Quý khách gửi yêu cầu. Chúng tôi sẽ liên hệ lại để tư vấn cho Quý khách hoàn toàn miễn phí</p>
                        <div class="text-center">
                            <button id="submit-advisor" class="btn btn-popup">Gửi đi</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
    <!-- CTA : call back -->
    <div class="modal fade modal-popup modal-detail popup-call-back" id="popup-call-back" role="dialog">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <button type="button" id="close-popup" class="close" data-dismiss="modal" aria-label="Close"></button>
                <div class="modal-body">
                    <p class="p-title">Gọi lại cho tôi</p>
                    <form class="form-info-callback form-info-cta">
                        <div class="form-group">
                            <input type="text" name="advisor_name" id="callback-name" placeholder="Tên quý khách (*)" class="form-control" />
                        </div>
                        <div class="form-group">
                            <input type="text" name="advisor_phone" id="callback-phone" placeholder="Số di động của quý khách(*)" class="form-control" />
                        </div>
                        <p class="p-noted">Khi Quý khách gửi yêu cầu. Chúng tôi sẽ liên hệ lại để tư vấn cho Quý khách hoàn toàn miễn phí</p>
                        <div class="text-center">
                            <button id="submit-callback" class="btn btn-popup">Gửi đi</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
    <!-- CTA : thank you -->
    <div class="modal fade modal-popup modal-detail popup-thankyou" id="popup-thankyou" role="dialog">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <button type="button" id="close-popup" class="close" data-dismiss="modal" aria-label="Close"></button>
                <div class="modal-body">
                    <p class="p-title">Cảm ơn Quý khách!</p>
                    <form class="form-info-detail">
                        <p class="p-info">Thông tin của Quý khách đã được gửi đi. vietnamgroove sẽ liên hệ lại với Quý khách sớm nhất</p>
                        <div class="text-center">
                            <button data-dismiss="modal" aria-label="Close" class="btn btn-popup">Đóng</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
{% endif %}