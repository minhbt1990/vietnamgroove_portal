<div id="tuvanModal" class="myModal form-dream-house">
    <span class="btnModal overlay"></span>
    <div class="container">
        <div class="contentModal">
            <span class="btnModal btn-close"><i class="icon-close"> </i></span>
            <div class="modal-heading" style="margin-bottom: 10px;"> <div class="text-left">Hãy để chúng tôi liên hệ với bạn!</div></div>
            <div class="form-contact" id="saveCusInfoPopup">
                <div class="mb-20">Giúp bạn tìm kiếm BĐS theo mong muốn</div>
                <div class="mb-10">
                    <label class="radio min100">
                        <input type="radio" name="type_listing" checked id="search-buy-request" is="0" class="btn-buy type_listing" data-value="0" value="1">
                        <span></span>Mua
                    </label>
                    <label class="radio">
                        <input type="radio" name="type_listing" id="search-rent-request" is="1" class="btn btn-rent type_listing" data-value="1" value="2">
                        <span></span>Thuê
                    </label>
                </div>
                <div class="form-group">
                    <input class="input form-control" type="text" id="info-name" name="name" placeholder="{{ user ? "Tên khách hàng" : "Họ và tên" }}" value="{{ currentCustomer and currentCustomer.name ? currentCustomer.name : '' }}" />
                </div>
                <div class="form-group">
                    <input class="input form-control" type="text" id="info-phone" name="phone" placeholder="{{ user ? "Số điện thoại khách hàng" : "Số điện thoại" }}" value="{{ currentCustomer and currentCustomer.phone ? currentCustomer.phone : '' }}" />
                </div>
                <div class="form-group">
                    <input class="input form-control" type="email" id="info-email" name="email" placeholder="{{ user ? "Email khách hàng" : "Email" }}" value="{{ currentCustomer and currentCustomer.email ? currentCustomer.email : '' }}" />
                </div>
                <div class="row grid-space-10">
                    <div class="col-6 form-group">
                        <select class="select form-control" name="district" id="info-district">
                            <option value="">Quận/Huyện</option>
                            {% for district in districtspop %}
                                <option value="{{ district.districtId }}">{{ district.districtName }}</option>
                            {% endfor %}
                        </select>
                    </div>
                    <div class="col-6 form-group">

                        <!-- <select class="select form-control" name="request" id="info-request">
                            <option value="11">Nhà riêng</option>
                            <option value="8">Chung cư - căn hộ</option>
                            <option value="13">Đất nền</option>
                            <option value="14">Đất nền dự án</option>
                        </select> -->

                        <div class="dropdown dropdown-property" id="info-request">

                            <button class="btn dropdown-toggle" type="button" id="dropdown-property-request" data-toggle="dropdown" aria-haspopup="true" aria-expanded="true">
                                Loại BDS
                            </button>

                            <input type="text" class="ftc-info-request-val" name="_request" value="" style="visibility: hidden;position: absolute;" />

                            <div class="dropdown-menu dropdown-menu-property" aria-labelledby="dropdown-property-request">
                                <div class="panel-group" id="property-request" role="tablist" aria-multiselectable="true">
                                    {% for cat in propertyTypes[1] %}
                                        <div class="panel panel-default">
                                            <div class="panel-heading" role="tab" id="heading{{cat.categoryTypeId}}">
                                                <h4 class="panel-title">
                                                    <a role="button" data-toggle="collapse" class="propTypeHead" data-parent="#property-request" href="#collapse{{cat.categoryTypeId}}" aria-expanded="false" aria-controls="collapse{{cat.categoryTypeId}}">{{cat.categoryTypeName}}</a>
                                                </h4>
                                            </div>
                                            <div id="collapse{{cat.categoryTypeId}}" class="panel-collapse collapse" role="tabpanel" aria-labelledby="heading{{cat.categoryTypeId}}">
                                                <div class="panel-body">
                                                    <ul class="ul-check-radio i-radio">
                                                        {% for propType in cat.propertyTypes %}
                                                            <li class="property-type-radio">
                                                                <input type="radio" class="propTypeVal{{propType.propertyTypeId}}buy" name="propTypeVal" value="{{propType.propertyTypeId}}">
                                                                <label for="">{{propType.propertyTypeName}}</label>
                                                            </li>
                                                        {% endfor %}
                                                    </ul>
                                                </div>
                                            </div>
                                        </div>
                                    {% endfor %}
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <button id="send-infos-popup" class="btn full btn-submit-info">Đăng ký</button>
            </div>
        </div>

        <!-- <select id="info-request-buy" class="form-control hidden">
            <option value="11">Nhà riêng</option>
            <option value="8">Chung cư - căn hộ</option>
            <option value="13">Đất nền</option>
            <option value="14">Đất nền dự án</option>
        </select>
        <select id="info-request-rent" class="form-control hidden">
            <option value="1">Chung cư - căn hộ</option>
            <option value="2">Nhà riêng</option>
        </select> -->

        <div class="dropdown dropdown-property hidden" id="info-request-buy">

            <button class="btn dropdown-toggle" type="button" id="dropdown-property-purchase" data-toggle="dropdown" aria-haspopup="true" aria-expanded="true">
                Loại BDS
            </button>

            <input type="text" class="ftc-info-request-val" name="_request" value="" style="visibility: hidden;position: absolute;" />

            <div class="dropdown-menu dropdown-menu-property" aria-labelledby="dropdown-property-purchase">
                <div class="panel-group" id="property-purchase" role="tablist" aria-multiselectable="true">
                    {% for cat in propertyTypes[1] %}
                        <div class="panel panel-default">
                            <div class="panel-heading" role="tab" id="heading_{{cat.categoryTypeId}}">
                                <h4 class="panel-title">
                                    <a role="button" data-toggle="collapse" class="propTypeHead" data-parent="#property-purchase" href="#collapse_{{cat.categoryTypeId}}" aria-expanded="false" aria-controls="collapse_{{cat.categoryTypeId}}">{{cat.categoryTypeName}}</a>
                                </h4>
                            </div>
                            <div id="collapse_{{cat.categoryTypeId}}" class="panel-collapse collapse" role="tabpanel" aria-labelledby="heading_{{cat.categoryTypeId}}">
                                <div class="panel-body">
                                    <ul class="ul-check-radio i-radio">
                                        {% for propType in cat.propertyTypes %}
                                            <li class="property-type-radio">
                                                <input type="radio"  class="_propTypeVal{{propType.propertyTypeId}}buy" name="propTypeVal" value="{{propType.propertyTypeId}}" />
                                                <label for="">{{propType.propertyTypeName}}</label>
                                            </li>
                                        {% endfor %}
                                    </ul>
                                </div>
                            </div>
                        </div>
                    {% endfor %}
                </div>
            </div>
        </div>
        <div class="dropdown dropdown-property hidden" id="info-request-rent">
            <button class="btn dropdown-toggle" type="button" id="dropdown-property-rent" data-toggle="dropdown" aria-haspopup="true" aria-expanded="true">
                Loại BDS
            </button>

            <input type="text" class="ftc-info-request-val" name="_request" value="" style="visibility: hidden;position: absolute;" />
            
            <div class="dropdown-menu dropdown-menu-property" aria-labelledby="dropdown-property-rent">
                <div class="panel-group" id="property-rent" role="tablist" aria-multiselectable="true">
                    {% for cat in propertyTypes[2] %}
                        <div class="panel panel-default">
                            <div class="panel-heading" role="tab" id="heading{{cat.categoryTypeId}}">
                                <h4 class="panel-title">
                                    <a role="button" data-toggle="collapse" class="propTypeHead" data-parent="#property-rent" href="#collapse{{cat.categoryTypeId}}" aria-expanded="false" aria-controls="collapse{{cat.categoryTypeId}}">{{cat.categoryTypeName}}</a>
                                </h4>
                            </div>
                            <div id="collapse{{cat.categoryTypeId}}" class="panel-collapse collapse" role="tabpanel" aria-labelledby="heading{{cat.categoryTypeId}}">
                                <div class="panel-body">
                                    <ul class="ul-check-radio i-radio">
                                        {% for propType in cat.propertyTypes %}
                                            <li class="property-type-radio">
                                                <input type="radio" class="propTypeVal{{propType.propertyTypeId}}rent" name="propTypeVal" value="{{propType.propertyTypeId}}" />
                                                <label for="">{{propType.propertyTypeName}}</label>
                                            </li>
                                        {% endfor %}
                                    </ul>
                                </div>
                            </div>
                        </div>
                    {% endfor %}
                </div>
            </div>
        </div>
    </div>
</div>