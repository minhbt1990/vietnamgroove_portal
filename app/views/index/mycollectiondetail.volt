<script type="text/javascript">
	var currentIdCollection = {{ detailCollection.id }};
	var currentCollection = {{ detailCollection | json_encode }};
    var favList = {{ favList|json_encode }};
</script>

<section class="bl-content detail-listing-collection {{ !user ? 'not-login' : '' }}">
    <div class="my-account-page">
        <div class="container-fluid">
        	<div class="bl-my-account">
        		<div class="row">
                    {% if(user) %}
                        <!-- có login -->
                        {% include 'myuser/sidebar.volt' %}
                    {% endif %}
        			<div class="col-md-9 col-sm-8 col-right">
        				<!-- Tab panes -->
						<div class="header-collection">
							<div class="title-collection">
								<div class="bl-title {{ detailCollection.isOwner ? '' : 'saved' }}">
									<a class="title-bst">
										{{ detailCollection.isOwner ? '<i class="ic-back"></i>' : '' }}BST: {{ detailCollection.basketName}}
										{% if(!detailCollection.isOwner) %}
                                            <p>Đã được chia sẻ bởi {{ detailCollection.userName }}</p>
                                        {% endif %}
									</a>
                                    {% if(!detailCollection.isOwner) %}
                                            <button class="btn btn-save-collection">Lưu vào bộ sưu tập</button>
                                    {% endif %}
								</div>
							</div>
						</div>
							<div class="folder detail">
								<div class="bl-listings">
									<div class="media" data-item='{{ detailCollection|json_encode }}'>
										<div class="row">
											<div class="col-md-4">
												<img onerror="this.src='/assets/images/collection-no-img.jpg'" src="{{ detailCollection.photo}}"/>
											</div>
											<div class="col-md-8">
									            <h4 class="media-heading">Mô tả BST: {{ detailCollection.description }}</h4>
                                                {% if(detailCollection.listingIdsStr) %}
                                                    <button class="btn-register">
                                                        <a class="btn-schedule btn-popup-booking" data-ids="{{ detailCollection.listingIdsStr }}" data-items="{{ totalListingNotSaled }}">Đăng ký xem nhà</a>
                                                    </button>
                                                {% endif %}
                                                {% if(detailCollection.isOwner) %}
                                                    <div class="bl-button-group">
                                                        {% if(totalItemsFav > 0) %}
                                                            <button class="btn btn-share" onclick="openModal('#popup-shared-collection', '{{ detailCollection.link }}', '/bo-suu-tap/chi-tiet/{{ detailCollection.basketId }}');return false;"><a class="a-share"></a></button>
                                                        {% endif %}
                                                        <button class="btn btn-edit update-collection"><a class="a-upload"></a></button>
                                                        <button class="btn btn-recycle del-collection"><a class="delete-collection"></a></button>
                                                    </div>
                                                {% endif %}
											</div>
										</div>
									</div>
								</div>
							</div>
						{% if(favList|length!=0) %}
							<div class="listings detail">
								<div class="bl-sort">
									<h3 class="h-title">Danh sách BĐS trong BST</h3>
                                    <!-- sort -->
									<div class="dropdown dropdown-sort sort">
                                        <button class="btn-select dropdown-toggle" type="button" id="dropdown-sort-menu" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">Sắp xếp</button>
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
                                    <div class="bl-grid-list">
                                        <a id="view-list" class="item list type-view {{ control_collection == 'list' ? 'active' : '' }}" data-show="2"><i class="ic ic-list"></i></a>
                                        <a id="view-grid" class="item grid {{ control_collection == 'grid' ? 'active' : '' }} type-view" data-show="1"><i class="ic ic-grid"></i></a>
                                    </div>
								</div>
								<div class="bl-collection-listing">
									<div class="bl-listings">
                                        <div class="row" id="view-as-list" {{ control_collection == 'grid' ? 'style="display:none"' : '' }}>
                                            {% include "myuser/_list_view" with ['isTransferDashboard':isTransferDashboard, 'type_show':'detail_collection'] %}
                                        </div>
                                        <div class="row" id="view-as-grid" {{ control_collection == 'list' ? 'style="display:none"' : '' }}>
                                            {% include "myuser/_grid_view" with ['isTransferDashboard':isTransferDashboard, 'type_show':'detail_collection'] %}
                                        </div>
                                        <!-- paging -->
										<div class="pages">
                                            {% if (totalPagesFav > 1) %}
                                                <ul class="page-numbers">
                                                    <li class="{{ currentPageFav <= 1 ? 'hidden' : '' }}">
                                                        <a class="prev page-numbers" href="{{ renderPage(currentPageFav - 1) }}">
                                                            <i class="icon-arrow-2 ix"></i>
                                                        </a>
                                                    </li>
                                                    {{ renderPageLink(currentPageFav, totalPagesFav, null) }}
                                                    <li class="{{ currentPageFav == totalPagesFav ? 'hidden' : '' }}">
                                                        <a class="next page-numbers" href="{{ renderPage(currentPageFav + 1) }}">
                                                            <i class="icon-arrow-2"></i>
                                                        </a>
                                                    </li>
                                                </ul>
                                            {% endif %}
                                        </div>
									</div>
								</div>
							</div>
						{% else %}
							<div class="aler">Không có BĐS nào trong bộ sưu tập</div>
						{% endif %}
        			</div>
        		</div>		
        	</div>
        </div>
    </div>
</section>
<!-- POpup create collection-->
<div class="modal fade modal-popup modal-login" id="popup-create-collection" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="modal-body">
                <h4 class="h4-title">Tạo bộ sưu tập mới</h4>
                <div class="bl-input form-horizontal">
                    <div class="row">
                        <form id="form-collection" class="form-collection">
                            <input name="id" type="hidden" class="form-control" value="0"/>
                            <input name="dealId" type="hidden" class="form-control"/>
                            <input name="leadId" type="hidden" class="form-control"/>
                            <input name="social_uid" type="hidden" class="form-control"/>
                            <div class="col-sm-12">
                                <div class="form-group">
                                    <div class="bl-div div-collection">
                                        <input name="name" type="text" class="form-control" placeholder="Tên bộ sưu tập"/>
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm-12">
                                <div class="form-group">
                                    <div class="bl-div div-introduce">
                                        <input name="description" type="text" class="form-control" placeholder="Giới thiệu ngắn về bộ sưu tập (tối đa 100 chữ)"/>
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm-12">
                                <div class="form-group">
                                    <div class="div-upload">
                                        <a class="text-img">Chọn ảnh đại diện ( tối đa 3M )</a>
                                        <img id="show-photo" onerror="this.src='/assets/images/listing-no-image.jpg'" class="img-responsive">
                                    </div>
                                    <input name="file" data-target="#show-photo" class="hidden" type="file" value="http://cdn.vietnamgroove.vn/basket/img_1447146018.jpg" class="form-control"/>
                                    <input name="photo" id="photo" type="hidden" value="http://cdn.vietnamgroove.vn/basket/img_1447146018.jpg" class="form-control"/>
                                </div>
                            </div>
                            <div class="col-sm-12 bl-button text-center">
                                <div class="form-group">
                                    <button type="button" class="btn btn-login" id="add-collection">Tạo mới</button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<!-- popup share v5 -->
<div class="modal fade modal-popup modal-detail modal-v5 popup-shared-detail" id="popup-shared-collection" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <button type="button" id="close-popup" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="modal-body">
                <h3>Chia sẻ bất động sản qua:</h3>
                <div class="bl-a-shared">
                    <a class="message" id="fb-message" data-url=""><i class="ic ic-mess"></i></a>
                    <a class="facebook btn-share" id="fb-share" data-href=""><i class="ic ic-fb"></i></a>
                    <a id="share-mail" class="mail" title="Share by Email"><i class="ic ic-mail"></i></a>
                    <a class="zalo-share-button" data-href="" data-oaid="310578488608053699" data-layout="3" data-color="blue" data-customize="false"><i class="ic ic-zalo"></i></a>
                </div>
            </div>
        </div>
    </div>
</div>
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
<div class="modal modal-popup modal-confirm" id="modal-confirm-delete-like" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="text-center modal-content">
            <div class="modal-body">
                <input type="hidden" id="delete-like" value=""/>
                <p class="p-text">Bạn muốn bỏ BĐS này khỏi bộ sưu tập?</p>
                <button class="btn btn-delete" id="btn-del-like">Xóa</button>
                <button class="btn btn-comback" data-dismiss="modal" aria-label="Close">Trở về</button>
            </div>
        </div>
    </div>
</div>
<!-- Modal register đlx -->
<div id="register-collection" class="modal modal-popup modal-detail modal-register-full-tour fade" role="dialog">
    <div class="modal-dialog">
        <!-- Modal content-->
        <div class="modal-content">
            <div class="modal-body">
                <button type="button" class="close" data-dismiss="modal"></button>
                <h4 class="modal-title">Đăng ký xem nhà</h4>
                <input type="hidden" id="list-ids" data-id="" data-link="" data-price="" data-district="" data-listingtype="" data-property_type="" data-bathroom="" data-bedroom="" data-stamptype=""/>
                <div class="form-tuvan">
                    <div class="form-content">
                        <div class="form-info" id="form-info">
                            <label class="input-inset form-group">
                                <i class="ic ic-user"></i>
                                <input name="name" id="customer-name" type="text" class="input" placeholder="{{ user ? "Nhập họ tên khách hàng (*)" : "Nhập họ tên (*)" }}" value="{{ user['type_user'] !== 4 ? user['name'] : '' }}" {{ user['type_user'] !== 4 and user["name"] ? "disabled" : "" }} />
                            </label>
                            <label class="input-inset form-group">
                                <i class="ic ic-email"></i>
                                <input name="email" id="customer-email" type="text" class="input" placeholder="{{ user ? "Nhập email khách hàng" : "Nhập email" }}" value="{{ user['type_user'] !== 4 ? user['email'] : '' }}" {{ user['type_user'] !== 4 and user["email"] ? "disabled" : "" }} />
                            </label>
                            <label class="input-inset form-group">
                                <i class="ic ic-phone"></i>
                                <input name="phone" id="customer-phone" type="text" class="input" placeholder="{{ user ? "Nhập số điện thoại khách hàng (*)" : "Nhập số điện thoại (*)" }}" value="{{ user['type_user'] !== 4 ? user['phone'] : '' }}" {{ user['type_user'] !== 4 and user["phone"] ? "disabled" : "" }} />
                            </label>
                            <label class="datetime-input-icon form-group">
                                <span>
                                    <span>
                                        <i class="ic input-inset ic-date"></i>
                                    </span>
                                </span>
                                <input title="Bạn vui lòng chọn trong 14 ngày gần nhất" name="date" id="request-date" class="input" placeholder="dd / mm / yyyy" />
                            </label>
                            <button id="btnSendInfo" class="btn btn-3 send-request-top"><i class="ic ic-car"></i>Đặt ngay</button>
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
                    <p class="p-noted">Khi bạn gửi yêu cầu. Chúng tôi sẽ liên hệ lại để tư vấn cho bạn hoàn toàn miễn phí</p>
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
                    <p class="p-noted">Khi bạn gửi yêu cầu. Chúng tôi sẽ liên hệ lại để tư vấn cho bạn hoàn toàn miễn phí</p>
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
<!-- popup lưu bst another account -->
<div class="modal modal-popup modal-save-collection" id="modal-save-collection-newaccount" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="text-center modal-content">
            <div class="modal-body">
                <p class="p-text">Lưu bộ sưu tập</p>
                <div class="input-bst">
                    <i class="ic-save-bst"></i> 
                    <input class="a-save-bst name-collection" type="text" value="{{ detailCollection.basketName }}"/>
                </div>
                <div class="gr-btn">
                    <button class="btn btn-create" id="btn-create-new-collection">Tạo</button>
                    <button class="btn btn-comback" data-dismiss="modal" aria-label="Close">Hủy</button>
                </div>

            </div>
        </div>
    </div>
</div>
<script src="https://sp.zalo.me/plugins/sdk.js"></script>