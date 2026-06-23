<script type="text/javascript">
    var propertyImages =
        [ {% for photo in project.photos %}
        {% if (photo.link != "/assets/images/listing-no-image.jpg" ) %}
        { w: 1024, h:768 ,src:'{{photo.link}}', title : '{{photo.caption}}' },
        {% endif %}
        {% endfor %} ];
</script>
<div class="bl-path">
    <a href="javascript:;" onclick="history.go(-1);"><div class="bl-inline pull-left div-back">Trở lại</div></a>
    <div class="bl-inline pull-right bl-save-posting" onclick="shareShowHide(this);">
        <p class="bl-inline">Chia sẻ</p>
        <div class="bl-inline bl-you-can">
            <a id="fb-share" href="javascript:;" class="icon-social facebook btn-share" data-href="{{renderLinkProject(project)}}">Facebook</a>
            <a id="fb-message" href="javascript:;" class="icon-social message">Messenger</a>
            <div class="icon-social zalo-share-button" data-href="" data-oaid="310578488608053699" data-layout="3" data-color="blue" data-customize=false>Zalo</div>
            <a href="mailto:?subject=Chia sẻ BĐS vietnamgroove&amp;body=Check out this site https://vietnamgroove.vn{{renderLinkProject(project)}}" title="Share by Email" class="icon-social mail">Email</a>
        </div>
    </div>
</div>
<div class="bl-content">
	<div class="bl-project-detail">
        <div class="bl-detail-listing">
            <div class="bl-name-project">
                <h1>{{ project.projectName }}</h1>
                <p class="p-address">{{ project.address }}</p>
            </div>
            <div class="bl-img bl-img-slider">
                <div class="bx-wrapper">
                    <div class="bx-viewport">
                        <div class="bxslider">
                            {% for index,photo in project.photos %}
                                <div class="div-img {{ index === 0 ? "active" : ""}}" data-index="{{ index }}">
                                    {% if index===0 %}
                                        <img src="{{ photo.link }}" onerror="this.src='/assets/images/listing-no-image.jpg'" 
                                        alt="cho thuê căn hộ chung cư {{ project.projectName }}">
                                    {% else %}
                                        <img class="lazy" src="/assets/images/listing-no-image-detail.jpg" 
                                        data-src="{{ photo.link }}" 
                                        alt="cho thuê căn hộ chung cư {{ project.projectName }}">
                                    {% endif %}
                                </div>
                            {% endfor %}
                        </div>
                    </div>
                    <div class="bx-controls">
                        <div class="bx-controls-direction">
                            <a class="bx-prev slick-prev" href="javascripts:;">Prev</a>
                            <a class="bx-next slick-next" href="javascripts:;">Next</a>
                        </div>
                    </div>
                </div>
                <input type="hidden" id="number-img-slide" value="{{ project.photos|length }}"/>
                <div class="bl-number-img"><span class='current_photo_index'>1</span>/{{ project.photos|length }}</div>
                <div class="bl-zoom"></div>
            </div>
            <div class="bl-img-project">
                <div class="bl-describe">
                    <p class="p-describe">Mô tả:</p>
                    <div class="bl-info-describe">
                        {{ project.description }}
                    </div>
                </div>
            </div>
            <div class="bl-info-project">
                {% if(project.amenities|length > 0) %}
                    <div class="blocks block-1">
                        <h2 class="bl-title">Tiện ích dự án:</h2>
                        <ul>
                            {% for item in project.amenities %}
                                <li>{{ item.amenityName }}{{ item.value != '' ? ': '~item.value : '' }}</li>
                            {% endfor %}
                        </ul>
                    </div>
                {% endif %}
                {% if(project.aroundAmenities|length > 0) %}
                    <div class="blocks block-1">
                        <h2 class="bl-title">Tiện ích xung quanh:</h2>
                        {% for item in project.aroundAmenities %}
                            <div class="bl-utility-around">
                                <p class="p-title">{{ item.amenityName }}</p>
                                <ul>
                                    {% for li in item.childs %}
                                        <li>{{ li.name }}{{ li.value != '' ? ": "~li.value~"m" : "" }}</li>
                                    {% endfor %}
                                </ul>
                            </div>
                        {% endfor %}
                    </div>
                {% endif %}
            </div>
        </div>
        <div class="bl-info-project bl-info-table">
            <div class="blocks block-2">
                {% for item in rentCosts %}
                    <div class="bl-table-project">
                        <h2 class="p-title">Tòa nhà {{ item.buildingName }}</h2>
                        <table class="table">
                            <thead>
                                <tr>
                                  <th>Số PN/ giá</th>
                                  <th width="70">Số căn</th>
                                  <th width="110">Block</th>
                                  <th></th>
                                </tr>
                            </thead>
                            <tbody>
                                {% for rent in item.rentCostList %}
                                    <tr>
                                        <td class="td-price">
                                            <p>{{ rent.bedRoomShortFormat }}</p>
                                            <p class="p-price">{{ rent.formatPrice }}</p>
                                        </td>
                                        <td>{{ rent.numberOfListings }}</td>
                                        <td>{{ rent.formatPosition }}</td>
                                        <td>
                                            <button class="btn btn-rent" data-district-id="{{ item.districtId }}" data-rlisting-ids="{{ rent.rlistingIds[0] }}" data-building-id='{{ item.buildingId }}' data-project-id="{{ project.projectId }}" data-bed-room="{{ rent.bedRoomNumber }}" data-min-price="{{ rent.minPrice }}" data-max-price="{{ rent.maxPrice }}" data-price-text="{{ rent.formatPrice }}" data-request-text="Thuê chung cư căn hộ">Thuê</button>
                                        </td>
                                    </tr>
                                {% endfor %}
                            </tbody>
                        </table>
                    </div>
                {% endfor %}
            </div>
        </div>
	</div>
    {% if(isTransferDashboard) %}
        {% set disable_rented = 'disabled-rented' %}
    {% else %}
        {% set disable_rented = '' %}
    {% endif %}
    <div class="bl-schedule">
        <button class="bl-inline btn btn-schedule {{ disable_rented }}" data-toggle="modal" data-target="#popup-schedule-rent">Thuê Ngay</button>
        <div class="bl-inline btn-group">
            <button class="btn btn-img btn-call">*4663</button>
        </div>
    </div>
</div>


<div class="modal modal-popup modal-project-schedule fade" id="popup-schedule-project" tabindex="-1" role="dialog" aria-labelledby="">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="inner" id="schedule-project">
                <h3 class="title-cart">Nhập thông tin của bạn</h3>
                <input type="hidden" id="rlisting-ids" value=""/>
                <input type="hidden" id="district-id" value=""/>
                <input type="hidden" id="building-id" value=""/>
                <input type="hidden" id="project-id" value=""/>
                <input type="hidden" id="bed-room" value=""/>
                <input type="hidden" id="min-price" value=""/>
                <input type="hidden" id="max-price" value=""/>
                <input type="hidden" id="price-text" value=""/>
                <input type="hidden" id="request-text" value="Thuê chung cư căn hộ"/>
                <div class="form-horizontal bl-info-customer">
                    <div class="form-group bl-input-new div-fullname">
                        <input name="name" id="customer-name" type="text" class="form-control-new" placeholder="{{ user ? "Tên khách hàng (*)" : "Tên (*)" }}" value="{{ user['type_user'] !== 4 ? user['name'] : '' }}" {{ user['type_user'] !== 4 and user["name"] ? "disabled" : "" }} />
                    </div>
                    <div class="form-group bl-input-new div-phone">
                        <input name="phone" id="customer-phone" type="text" class="form-control-new" placeholder="{{ user ? "Số điện thoại khách hàng (*)" : "Số điện thoại (*)" }}" value="{{ user['type_user'] !== 4 ? user['phone'] : '' }}" {{ user['type_user'] !== 4 and user["phone"] ? "disabled" : "" }} />
                    </div>
                    <div class="form-group bl-input-new div-email">
                        <input name="email" id="customer-email" type="text" class="form-control-new" placeholder="{{ user ? "Email khách hàng" : "Email" }}" value="{{ user['type_user'] !== 4 ? user['email'] : '' }}" {{ user['type_user'] !== 4 and user["email"] ? "disabled" : "" }} />
                    </div>
                </div>
                <div class="text-center">
                    <p class="error-put text-center" style="color: #a94442; "> </p>
                    <p>Khi bạn đặt lịch xem, chuyên viên vietnamgroove sẽ tư vấn và hỗ trợ bạn xem nhà miễn phí</p>
                    {% if(isTransferDashboard) %}
                        {% set disable_submit = 'disabled-rented' %}
                    {% else %}
                        {% set disable_submit = '' %}
                    {% endif %}
                    <button id="btn-schedule-project" class="btn btn-blue send-project {{ disable_submit }}">Đặt lịch xem</button>
                </div>
            </div>
        </div>
    </div>
</div>
                
<div class="modal modal-popup modal-project-schedule fade" id="popup-schedule-rent" tabindex="-1" role="dialog" aria-labelledby="">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="inner" id="schedule-project-rent">
                <h3 class="title-cart">Nhập thông tin của bạn</h3>
                <input type="hidden" id="rlisting-ids-rent" value=""/>
                <input type="hidden" id="district-id-rent" value=""/>
                <input type="hidden" id="building-id-rent" value=""/>
                <input type="hidden" id="project-id-rent" value="{{ project.projectId }}"/>
                <input type="hidden" id="bed-room-rent" value=""/>
                <input type="hidden" id="min-price-rent" value=""/>
                <input type="hidden" id="max-price-rent" value=""/>
                <input type="hidden" id="price-text-rent" value=""/>
                <input type="hidden" id="request-text-rent" value="Thuê chung cư căn hộ"/>
                <div class="form-horizontal bl-info-customer">
                    <div class="form-group bl-input-new div-fullname">
                        <input name="name" id="customer-name-rent" type="text" class="form-control-new" placeholder="{{ user ? "Tên khách hàng (*)" : "Tên (*)" }}" value="{{ user['type_user'] !== 4 ? user['name'] : '' }}" {{ user['type_user'] !== 4 and user["name"] ? "disabled" : "" }} />
                    </div>
                    <div class="form-group bl-input-new div-phone">
                        <input name="phone" id="customer-phone-rent" type="text" class="form-control-new" placeholder="{{ user ? "Số điện thoại khách hàng (*)" : "Số điện thoại (*)" }}" value="{{ user['type_user'] !== 4 ? user['phone'] : '' }}" {{ user['type_user'] !== 4 and user["phone"] ? "disabled" : "" }} />
                    </div>
                    <div class="form-group bl-input-new div-email">
                        <input name="email" id="customer-email-rent" type="text" class="form-control-new" placeholder="{{ user ? "Email khách hàng" : "Email" }}" value="{{ user['type_user'] !== 4 ? user['email'] : '' }}" {{ user['type_user'] !== 4 and user["email"] ? "disabled" : "" }} />
                    </div>
                    <div class="form-group bl-input-new div-building">
                        <select name="building" id="select-building" class="form-control-new">
                            <option value="">Chọn tòa nhà</option>
                            {% for item in rentCosts %}
                                <option value="{{ item.buildingId }}">{{ item.buildingName }}</option>
                            {% endfor %}
                        </select>
                    </div>
                    <div class="form-group bl-input-new div-building">
                        <select name="bedroom" id="select-bedroom" disabled class="form-control-new" title="Vui lòng chọn tòa nhà">
                            <option value="">Chọn số phòng ngủ</option>
                        </select>
                    </div>
                </div>
                <div class="text-center">
                    <p class="error-put text-center" style="color: #a94442; "> </p>
                    <p>Khi bạn đặt lịch xem, chuyên viên vietnamgroove sẽ tư vấn và hỗ trợ bạn xem nhà miễn phí</p>
                    {% if(isTransferDashboard) %}
                        {% set disable_submit = 'disabled-rented' %}
                    {% else %}
                        {% set disable_submit = '' %}
                    {% endif %}
                    <button id="btn-schedule-rent" class="btn btn-blue send-project {{ disable_submit }}">Đặt lịch xem</button>
                </div>
            </div>
        </div>
    </div>
</div>

<style>
.bl-img-slider .slick-slider {
    margin-left: 0px;
}

.bl-img-slider .slick-initialized .slick-slide{
    margin-right: 0px;
}
</style>
<script src="https://sp.zalo.me/plugins/sdk.js"></script>