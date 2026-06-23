<script type="text/javascript">
    var totalPagesFav = {{ totalPagesFav }};
</script>
<div class="bl-content">
    <div class="my-account-page">
            <div id="bl-child-header-mobile" class="header-mobile bl-header-page new">
                <div class="bl-inline pull-left">
                    <a class="bl-inline a-back" onclick="history.go(-1);"></a>
                    <p class="bl-inline p-title">Bộ Sưu Tập</p>
                </div>
                <div class="bl-inline pull-right col-dropdown">
                    <a class="a-dropdown-add add-collect"></a>
                </div>
            </div>
    	<div class="bl-my-account">
			<div class="bl-table">
				<div class="bl-table div-listing-collection folder">
                    <p class="p-folder">Danh sách bộ sưu tập ({{totalItems}})</p>
                    {% for index, item in list.list %}
                        {% include "myuser/mobile/mycollectionitem" with ['item' : item, 'isTransferDashboard':isTransferDashboard] %}
                    {% endfor %}
				</div>
                {% if (favList|length > 0) %}
                    <div class="listings bl-content-love" >
                        <div class="bl-sort">
                            <p class="p-list-love">Danh sách BĐS yêu thích </p>
                            <div class="dropdown dropdown-sort sort">
                                <button class="btn-select dropdown-toggle" type="button" id="dropdown-sort-menu" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false"><i class="ic ic-sort"></i></button>
                                <div class="dropdown-menu" aria-labelledby="dropdown-sort-menu">
                                    <ul class="ul-check-radio i-radio">
                                        <li>
                                            <input type="radio" id="sort0" name="sort" class="" value="0" data-text="Sắp xếp">
                                            <label for="sort0">Mặc định</label>
                                        </li>
                                        <li>
                                            <input type="radio" id="sort1" name="sort" class="" value="1" data-text="Giá từ thấp đến cao">
                                            <label for="sort1">Giá từ thấp đến cao</label>
                                        </li>
                                        <li>
                                            <input type="radio" id="sort2" name="sort" class="" value="2" data-text="Giá từ cao xuống thấp">
                                            <label for="sort2">Giá từ cao xuống thấp</label>
                                        </li>
                                        <li>
                                            <input type="radio" id="sort3" name="sort" class="" value="3" data-text="Diện tích từ nhỏ đến lớn">
                                            <label for="sort3">Diện tích từ nhỏ đến lớn</label>
                                        </li>
                                        <li>
                                            <input type="radio" id="sort4" name="sort" class="" value="4" data-text="Diện tích từ lớn đến nhỏ">
                                            <label for="sort4">Diện tích từ lớn đến nhỏ</label>
                                        </li>
                                    </ul>
                                </div>
                            </div>
                            <div class="bl-list-grid">
                                <a id="view-list" class="item list type-view {{ control_collection == 'list' ? 'active' : '' }}" data-show="2"><i class="ic ic-list"></i></a>
                                <a id="view-grid" class="item grid {{ control_collection == 'grid' ? 'active' : '' }} type-view" data-show="1"><i class="ic ic-grid"></i></a>
                            </div>
                        </div>
                        <div class="notify-text">Thêm vào bộ sưu tập để quản lý tốt hơn.</div>
                        <div class="row layout-list add-more-listing" id="view-as-list" {{ control_collection == 'grid' ? 'style="display:none"' : '' }}>
                            {% for listing in favList %}
                                {% include "mobile/_listing_saved" with ['item_fav': listing, 'type_show':'my_collection', 'showCheckbox': true, 'type':'schedule', 'buttons': ["share_listing", "compare_listing", "edit_collection_listing", "remove_wishlist"], 'isTransferDashboard':isTransferDashboard ] %}
                            {% endfor %}
                        </div>
                        <div class="row layout-grid add-more-listing" id="view-as-grid" {{ control_collection == 'list' ? 'style="display:none"' : '' }}>
                            {% for listing in favList %}
                                {% include "mobile/_listing_saved" with ['item_fav': listing, 'type_show':'my_collection', 'showCheckbox': true, 'type':'schedule', 'buttons': ["share_listing", "compare_listing", "edit_collection_listing", "remove_wishlist"], 'isTransferDashboard':isTransferDashboard ] %}
                            {% endfor %}
                        </div>
                        {% if(currentPageFav < totalPagesFav) %}
                            <button class="btn-readmore-listing" data-sort="{{ sortType }}">Xem thêm</button>
                        {% endif %}
                    </div>
                {% endif %}
			</div>
    	</div>
    </div>
</div>
<!-- POpup create collection-->
<div class="modal fade modal-popup modal-login" id="popup-create-collection" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-body">
                <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
                <h4 class="h4-title">Tạo Bộ Sưu Tập Mới</h4>
                <div class="bl-input form-horizontal">
                    <form id="form-collection" class="form-collection">
                        <input name="id" type="hidden" class="form-control" value="0"/>
                        <input name="dealId" type="hidden" class="form-control"/>
                        <input name="leadId" type="hidden" class="form-control"/>
                        <input name="social_uid" type="hidden" class="form-control"/>
                        <div class="bl-table form-group">
                            <div class="bl-div div-collection">
                                <input name="name" type="text" class="form-control" placeholder="Tên bộ sưu tập"/>
                            </div>
                        </div>
                        <div class="bl-table form-group">
                            <div class="bl-div div-introduce">
                                <input name="description" type="text" class="form-control" placeholder="Giới thiệu ngắn về bộ sưu tập (tối đa 100 chữ)"/>
                            </div>
                        </div>
                        <div class="bl-table form-group">
                            <div class="div-upload">
                                <a class="text-img" href="javascript:;">Chọn ảnh đại diện ( tối đa 3M )</a>
                                <img onerror="this.src='/assets/images/listing-no-image.jpg'" id="show-photo" class="img-responsive">
                            </div>
                            <input name="file" data-target="#show-photo" class="hidden" type="file" value="/assets/images/collection-no-img.jpg" class="form-control"/>
                            <input name="photo" id="photo" type="hidden" value="/assets/images/collection-no-img.jpg" class="form-control"/>
                        </div>
                        <div class="bl-table bl-button text-center">
                            <div class="form-group">
                                <button type="button" class="btn btn-login" id="add-collection">Tạo</button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
<!-- popup share v5 -->
<div class="modal fade modal-popup modal-detail modal-v5 popup-shared-detail" id="popup-shared-collection" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <button type="button" id="close-popup" class="closed" data-dismiss="modal" aria-label="Close"></button>
            <div class="modal-body">
                <h3>Chia sẻ bất động sản qua:</h3>
                <div class="bl-a-shared">
                    <a class="navigator-share message" id="fb-message" data-url=""><i class="ic ic-mess"></i></a>
                    <a class="facebook btn-share" id="fb-share" data-href=""><i class="ic ic-fb"></i></a>
                    <a id="share-mail" class="mail" title="Share by Email"><i class="ic ic-mail"></i></a>
                    <a class="navigator-share zalo-share-button" data-href="" data-oaid="310578488608053699" data-layout="3" data-color="blue" data-customize="false"><i class="ic ic-zalo"></i></a>
                </div>
            </div>
        </div>
    </div>
</div>
<!-- confirm delete bst -->
<div class="modal modal-popup modal-confirm" id="modal-confirm-delete" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="text-center modal-content">
            <div class="modal-body">
                <input type="hidden" id="delete-collection" value=""/>
                <p class="p-text">Bạn muốn xoá bộ sưu tập này?</p>
                <button class="btn btn-delete" id="btn-del-collection">Xóa</button>
                <button class="btn btn-comback" data-dismiss="modal" aria-label="Close">Trở về</button>
            </div>
        </div>
    </div>
</div>
<!-- confirm delete like -->
<div class="modal modal-popup modal-confirm" id="modal-confirm-delete-like" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="text-center modal-content">
            <div class="modal-body">
                <input type="hidden" id="delete-like" value=""/>
                <p class="p-text">Bạn muốn bỏ BĐS này khỏi danh sách yêu thích?</p>
                <button class="btn btn-delete" id="btn-del-like">Xóa</button>
                <button class="btn btn-comback" data-dismiss="modal" aria-label="Close">Trở về</button>
            </div>
        </div>
    </div>
</div>
<!-- Modal register đlx -->
<div class="modal fade modal-popup" id="register-collection" tabindex="-1" role="dialog" aria-hidden="false">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-body">
                <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
                <div class="form-datlich form-horizontal bl-info-customer container {{ disable_rented }}" id="search-advand">
                    <div class="bl-title">Đăng ký xem nhà</div>
                    <input type="hidden" id="list-ids"data-type="" data-items="" data-id="" data-link="" data-price="" data-district="" data-listingtype="" data-property_type="" data-bathroom="" data-bedroom="" data-stamptype=""/>
                    <div class="note mb-10">* Vui lòng điền thông tin của Quý khách để được vietnamgroove hỗ trợ</div>
                    <div class="bl-border form-info">
                        <label class="rowlabel form-group">
                            <span class="title">Họ Tên <strong>*</strong></span>
                            <input name="name" id="customer-name" type="text" class="input" placeholder="{{ user ? "Tên khách hàng (*)" : "Tên (*)" }}" value="{{ user['type_user'] !== 4 ? user['name'] : '' }}" {{ user['type_user'] !== 4 and user["name"] ? "disabled" : "" }} />
                        </label>
                        <label class="rowlabel form-group ">
                            <span class="title">Email</span>
                            <input name="email" id="customer-email" type="text" class="input" placeholder="{{ user ? "Email khách hàng" : "Email" }}" value="{{ user['type_user'] !== 4 ? user['email'] : '' }}" {{ user['type_user'] !== 4 and user["email"] ? "disabled" : "" }} />
                        </label>
                        <label class="rowlabel form-group ">
                            <span class="title">Số điện thoại <strong>*</strong></span>
                            <input name="phone" id="customer-phone" type="text" class="input" placeholder="{{ user ? "Số điện thoại khách hàng (*)" : "Số điện thoại (*)" }}" value="{{ user['type_user'] !== 4 ? user['phone'] : '' }}" {{ user['type_user'] !== 4 and user["phone"] ? "disabled" : "" }} />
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
                        <a id="btnSendInfo" class="btn btn-cta">Đặt ngay</a>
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
<div class="modal fade modal-popup modal-detail-cta popup-more-advisor" id="popup-more-advisor" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <button type="button" id="close-popup" class="close close-cta" data-dismiss="modal" aria-label="Close"></button>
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
<div class="modal fade modal-popup modal-detail-cta popup-call-back" id="popup-call-back" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <button type="button" id="close-popup" class="close close-cta" data-dismiss="modal" aria-label="Close"></button>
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
<div class="modal fade modal-popup modal-detail-cta popup-thankyou" id="popup-thankyou" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <button type="button" id="close-popup" class="close close-cta" data-dismiss="modal" aria-label="Close"></button>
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

<script>
    /* <![CDATA[ */
    var google_conversion_id = 877030902;
    var google_custom_params = window.google_tag_params;
    var google_remarketing_only = true;
    /* ]]> */
</script>
<script type="text/javascript" src="//www.googleadservices.com/pagead/conversion.js">
</script>
<noscript>
    <div style="display:inline;">
        <img height="1" width="1" style="border-style:none;" alt="" src="//googleads.g.doubleclick.net/pagead/viewthroughconversion/877030902/?guid=ON&amp;script=0"/>
    </div>
</noscript>