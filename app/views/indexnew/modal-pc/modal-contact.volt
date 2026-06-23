<div id="contactModal" class="myModal form-contact">
	<span class="btnModal overlay"></span>
	<div class="container ">
		<div class="contentModal ">
			<span class="btnModal btn-close"><i class="icon-close"> </i></span>
			<form class="form-contact-2" onsubmit="event.preventDefault();">
				<div class="form-title text-center">Hãy để chúng tôi liên hệ với bạn!</div>
				<div class="cl6  text-center mb-40">Giúp bạn tìm kiếm BĐS theo tiêu chí</div>
				<div class="mb-20 text-center">
					<label class="radio">
						<input type="radio" name="ftc_type_listing" checked id="ftc-buy-request" is="0"
							class="btn btn-buy ftc_type_listing" data-value="0" value="1"> <span></span> Mua
					</label> &nbsp; &nbsp;
					<label class="radio ">
						<input type="radio" name="ftc_type_listing" id="ftc-rent-request" is="1"
							class="btn btn-rent ftc_type_listing" data-value="1" value="2"> <span></span> Thuê
					</label>
				</div>
				<div class="row">
					<div class="col-6 form-group">
						<label class="input-inset">
							<i class="icon-user2"></i>
							<input class="input form-control" type="text" id="ftc-info-name" name="name"
								placeholder="{{ user ? 'Tên khách hàng' : 'Họ và tên' }}" />
						</label>
					</div>
					<div class="col-6 form-group">
						<select class="select form-control" name="district" id="ftc-info-district">
							<option value="">Quận/Huyện</option>
							{% for district in districtspop %}
							<option value="{{ district.districtId }}">{{ district.districtName }}</option>
							{% endfor %}
						</select>
					</div>
					<div class="col-6 form-group">
						<label class="input-inset">
							<i class="icon-phone1"></i>
							<input class="input form-control" type="text" id="ftc-info-phone" name="phone"
								placeholder="{{ user ? 'Số điện thoại khách hàng' : 'Số điện thoại' }}" />
						</label>
					</div>
					<div class="col-6 form-group">
						<div class="dropdown dropdown-property" id="ftc-info-request">
                            <button class="btn dropdown-toggle" type="button" id="dropdown-property-request" data-toggle="dropdown" aria-haspopup="true" aria-expanded="true">
                                Nhà riêng
                            </button>
                            <input type="text" class="ftc-info-request-val" name="_request" value="" style="visibility: hidden;position: absolute;" />
                            <div class="dropdown-menu dropdown-menu-property" aria-labelledby="dropdown-property-request">
                                <div class="panel-group" id="property-request" role="tablist" aria-multiselectable="true">
                                    {% for cat in propertyTypes[1] %}
                                        <div class="panel panel-default">
                                            <div class="panel-heading" role="tab" id="heading{{cat.categoryTypeId}}">
                                                <h4 class="panel-title">
                                                    <a role="button" data-toggle="collapse" class="propTypeHead" data-parent="" href="#collapse{{cat.categoryTypeId}}" aria-expanded="false" aria-controls="collapse{{cat.categoryTypeId}}">{{cat.categoryTypeName}}</a>
                                                </h4>
                                            </div>
                                            <div id="collapse{{cat.categoryTypeId}}" class="panel-collapse collapse" role="tabpanel" aria-labelledby="heading{{cat.categoryTypeId}}">
                                                <div class="panel-body">
                                                    <ul class="ul-check-radio i-radio">
                                                        {% for propType in cat.propertyTypes %}
                                                            <li class="property-type-radio">
                                                                <input type="radio" class="propTypeVal{{propType.propertyTypeId}}buy" {{ propType.propertyTypeId == 11 ? 'checked' : '' }}  name="propTypeVal" value="{{propType.propertyTypeId}}"/>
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
					<div class="col-6 form-group">
						<label class="input-inset">
							<i class="icon-mail-2"></i>
							<input class="input form-control" type="email" id="ftc-info-email" name="email"
								placeholder="{{ user ? 'Email khách hàng' : 'Email' }}" />
						</label>
					</div>
				</div>

				<button id="ftc-send-infos-popup" class="btn  btn170">Liên hệ ngay</button>
			</form>
		</div>
	</div>
</div>

<!-- <select id="ftc-info-request-buy" class="form-control hidden">
	<option value="11">Nhà riêng</option>
	<option value="8">Chung cư - căn hộ</option>
	<option value="13">Đất nền</option>
    <option value="14">Đất nền dự án</option>
</select>

<select id="ftc-info-request-rent" class="form-control hidden">
    <option value="1">Chung cư - căn hộ</option>
	<option value="2">Nhà riêng</option>
</select> -->

<div class="dropdown dropdown-property hidden" id="ftc-info-request-buy">

    <button class="btn dropdown-toggle" type="button" id="dropdown-property-purchase" data-toggle="dropdown" aria-haspopup="true" aria-expanded="true">
        Nhà riêng
    </button>
    <input type="text" class="ftc-info-request-val" name="_request" value="" style="visibility: hidden;position: absolute;" />
    
    <div class="dropdown-menu dropdown-menu-property" aria-labelledby="dropdown-property-purchase">
        <div class="panel-group" id="property-purchase" role="tablist" aria-multiselectable="true">
            {% for cat in propertyTypes[1] %}
                <div class="panel panel-default">
                    <div class="panel-heading" role="tab" id="heading_{{cat.categoryTypeId}}">
                        <h4 class="panel-title">
                            <a role="button" data-toggle="collapse" class="propTypeHead" data-parent="" href="#collapse_{{cat.categoryTypeId}}" aria-expanded="false" aria-controls="collapse_{{cat.categoryTypeId}}">{{cat.categoryTypeName}}</a>
                        </h4>
                    </div>
                    <div id="collapse_{{cat.categoryTypeId}}" class="panel-collapse collapse" role="tabpanel" aria-labelledby="heading_{{cat.categoryTypeId}}">
                        <div class="panel-body">
                            <ul class="ul-check-radio i-radio">
                                {% for index, propType in cat.propertyTypes %}
                                    <li class="property-type-radio">
                                        <input type="radio" class="_propTypeVal{{propType.propertyTypeId}}buy" {{ propType.propertyTypeId == 11 ? 'checked' : '' }} value="{{propType.propertyTypeId}}" name="propTypeVal">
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
<div class="dropdown dropdown-property hidden" id="ftc-info-request-rent">
    <button class="btn dropdown-toggle" type="button" id="dropdown-property-rent" data-toggle="dropdown" aria-haspopup="true" aria-expanded="true">
        Căn hộ
    </button>
    <input type="text" class="ftc-info-request-val" name="_request" value="" style="visibility: hidden;position: absolute;" />
    <div class="dropdown-menu dropdown-menu-property" aria-labelledby="dropdown-property-rent">
        <div class="panel-group" id="property-rent" role="tablist" aria-multiselectable="true">
            {% for cat in propertyTypes[2] %}
                <div class="panel panel-default">
                    <div class="panel-heading" role="tab" id="heading{{cat.categoryTypeId}}">
                        <h4 class="panel-title">
                            <a role="button" data-toggle="collapse" class="propTypeHead" data-parent="" href="#collapse{{cat.categoryTypeId}}" aria-expanded="false" aria-controls="collapse{{cat.categoryTypeId}}">{{cat.categoryTypeName}}</a>
                        </h4>
                    </div>
                    <div id="collapse{{cat.categoryTypeId}}" class="panel-collapse collapse" role="tabpanel" aria-labelledby="heading{{cat.categoryTypeId}}">
                        <div class="panel-body">
                            <ul class="ul-check-radio i-radio">
                                {% for propType in cat.propertyTypes %}
                                    <li class="property-type-radio">
                                        <input type="radio" class="propTypeVal{{propType.propertyTypeId}}rent" name="propTypeVal" {{ propType.propertyTypeId == 1 ? 'checked' : '' }} value="{{propType.propertyTypeId}}">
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