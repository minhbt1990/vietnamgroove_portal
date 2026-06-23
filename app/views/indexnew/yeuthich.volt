<script type="text/javascript">
    var favList = {{ favList|json_encode }};
</script>
{% if (favList|length === 0 and scheduleList|length === 0) %}
    <div class="container-fluid">
        <div class="bl-content-love">
            <div class="row">
                <div class="col-sm-12 col-no-listing">
                    <span class="span-img"></span>
                    <h3>Rất tiếc !</h3>
                    <p>Không có BĐS nào được lưu trong trang yêu thích của bạn</p>
                    <a href="{{ linkSearchDefault }}" class="btn btn-continue-search">Tiếp tục tìm kiếm</a>
                </div>
            </div>
        </div>
    </div>
{% else %}
    <div class="liked-page">
        <div class="container">
            <div class="row">
                <div class="col-md-9 col-left">
                    <h1 class="h1-title">Danh sách bất động sản yêu thích</h1>
                    <div class="cttab-v1 bl-listing-liked">
                        <div class="bl-float">
                            <div class="gropuBtn">
                                <a class="btn btn-3 {{ favList|length === 0 ? '' : 'btnModal' }} btn-share-social" data-modal="shareModal"><i class="ic ic-share"></i>Chia sẻ</a>
                            </div>
                        </div>
                        <div class="tab-content">
                            <div class="active">
                                <div class="tab-inner">
                                    <div class="row row-listing">
                                        {% for fav in favList %}
                                            <div class="col-md-4 bl-listing-{{ fav.listingId }} col-padding">
                                                <div class="item-listing">
                                                    <input
                                                        link="{{renderListingLink(fav)}}" listingid="{{fav.listingId}}"
                                                        id="checkbox{{fav.listingId}}" type="checkbox"
                                                        class="checkboxListing {{ type is defined and type == 'love' ? 'select' : '' }} hidden" checked="checked" 
                                                        contenttype="{{ fav.listingTypeName ~ ' ' ~ fav.propertyTypeName }}"
                                                        datalayerid="dataLayerMarketing{{fav.listingId}}" />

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
                                                            <span class="span-liked btnlike btn-recycle removeListing removeScheduleListing active" listingid="{{ fav.listingId }}"><i class="ic ic-like active"></i></span>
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
                                                                <span><i class="ic ic-acreage">{{ fav.formatSize|default("--") }}</i></span>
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
                </div>
                <div class="col-md-3 col-right sidebar">
                    <div id="advising-form" class="widget widget-tuvan">
                        <h6 class="widget-title widget-title-3">Đăng ký xem nhà</h6>
                        <div class="widget-content">
                            <div class="form-datlich form-tuvan form-info form-love">
                                <label class="input-inset form-group">
                                    <i class="ic ic-user"></i>
                                    <input type="text" name="name" id="name" class="input" placeholder="Nhập họ tên (*)" value="{{ user['type_user'] !== 4 ? user['name'] : '' }}" />
                                </label>
                                <label class="input-inset form-group">
                                    <i class="ic ic-email"></i>
                                    <input type="text" name="email" id="email" class="input" placeholder="Nhập email" value="{{ user['type_user'] !== 4 ? user['email'] : '' }}" />
                                </label>
                                <label class="input-inset form-group">
                                    <i class="ic ic-phone"></i>
                                    <input type="text" name="phone" id="phone" class="input" placeholder="Nhập số điện thoại (*)" value="{{ user['type_user'] !== 4 ? user['phone'] : '' }}" />
                                </label>
                                <label class="datetime-input-icon form-group">
                                    <span>
                                        <span>
                                            <i class="ic input-inset ic-date"></i>
                                        </span>
                                    </span>
                                    <input name="date" id="request-date" value='' type="text" class="input" placeholder="" />
                                </label>    
                                <button id="btnSchedule" listingid="{{listing.listingId}}" class="btn btn-3 send-request-top"><i class="ic ic-car"></i>Đặt ngay</button>
                            </div>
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
{% endif %}

<div id="successModal" class="myModal successModal">
    <span class="btnModal overlay"></span>
    <div class="container max500 ">
        <div class="contentModal text-center">
            <span class="btnModal btn-close"><i class="icon-close"> </i></span>
            <p><img src="assets/images/ver-4/pc/svg/success.svg"></p>
            <h2>Đặt lịch thành công</h2>
            <a class="btn btn170"> <i class="icon-home"></i> Về trang chủ</a>
        </div>
    </div>
</div>

<div id="shareModal" class="myModal shareModal">
    <span class="btnModal overlay"></span>
    <div class="container max500 ">
        <div class="contentModal">
            <span class="btnModal btn-close"><i class="icon-close"> </i></span>
            <h2>Chia sẻ liên kết</h2>
            <div class="wcopy">
                <div class="btncopy copy-link">
                    <i class="icon-copy"> </i><br>Sao chép
                </div>
                <div class="text">
                    <input id="link-share" type="input" name="link_share" value=""/>
                </div>
            </div>
            <ul class="list-social">
                <li>
                    <a id="share-fb">
                        <i class="icon-facebook"></i>
                    </a>
                </li>
                <li>
                    <a id="share-zalo" class="navigator-share share-social zalo-share-button" data-href="" data-oaid="310578488608053699" data-layout="3" data-color="blue" data-customize="false">
                        <i class="icon-zalo"></i>
                    </a>
                </li>
                <li>
                    <a id="share-messenger" class="share-social">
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

<!-- CTA : tư vấn thêm -->
<div class="modal fade modal-popup modal-detail modal-cta popup-more-advisor" id="popup-more-advisor" role="dialog">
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
<div class="modal fade modal-popup modal-detail modal-cta popup-call-back" id="popup-call-back" role="dialog">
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
<div class="modal fade modal-popup modal-detail modal-cta popup-thankyou" id="popup-thankyou" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <button type="button" id="close-popup" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="modal-body">
                <p class="p-title">Cảm ơn Quý khách!</p>
                <form class="form-info-detail form-info-cta">
                    <p class="p-info">Thông tin của Quý khách đã được gửi đi. vietnamgroove sẽ liên hệ lại với Quý khách sớm nhất</p>
                    <div class="text-center">
                        <button data-dismiss="modal" aria-label="Close" class="btn btn-popup">Đóng</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
<script src="https://sp.zalo.me/plugins/sdk.js"></script>