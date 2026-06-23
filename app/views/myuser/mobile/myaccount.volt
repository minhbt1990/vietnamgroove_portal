<script type="text/javascript">
	var userType = {{accountInfo.userTypeId}};
</script>

<div class="bl-content">
    <div class="my-account-page">
    	<div class="bl-my-account">
			<div class="form-horizontal bl-account">
				<div class="bl-table col-title">
                    <a class="a-back" onclick="window.history.back();return false;"></a>
                    <label class="bl-inline col-100 control-label">Thông tin cá nhân</label>
				</div>
				<form id="form-my-acount" class="">
					<div class="bl-table bl-info-account">
						<div class="bl-avatar text-center change-image-acount">
							<div class="bl-img" style="background: url('{{accountInfo.photo|default('/assets/modules/myaccount/images/avatar.png')}}');background-position: center;">
								<span class="span-camera"></span>
								<input name="image" id="image" type="text" class="form-control-new hidden" value="{{accountInfo.photo}}"/>
							</div>
						</div>
						<input type="file" name="file-image-acount" class="hidden">
					</div>
					<div class="bl-table form-group">
						<label class="bl-inline col-100 control-label">Họ và tên</label>
						<div class="bl-inline col-100">
							<div class="bl-input-new div-fullname">
							  	<input name="name" id="name" type="text" class="form-control-new" placeholder="Họ và tên" value="{{accountInfo.name}}"/>
							</div>
						</div>
					</div>
					<div class="bl-table form-group">
						<label class="bl-inline col-100 control-label">Ngày sinh</label>
						<div class="bl-inline col-100">
							<div class="bl-input-new bl-datetime div-birthday">
							  	<input name="birthday" id="birthday" type="text" class="form-control-new" placeholder="Ngày sinh" value="{{ accountInfo.birthDay ? accountInfo.birthDay : '' }}">
							</div>
						</div>
					</div>
					<div class="bl-table form-group">
						<label class="bl-inline col-100 control-label">Giới tính</label>
						<div class="bl-inline col-100">
							<div class="bl-input-new div-sex">
								<select name="gender" id="gender" class="form-control-new">
                                    <option value="">Giới tính</option>
                                    <option {{ accountInfo.gender=='male'? 'selected="selected"' : '' }} value="male">Nam</option>
                                    <option {{ accountInfo.gender=='female'? 'selected="selected"' : '' }} value="female">Nữ</option>
								</select>
							</div>
						</div>
					</div>
					<div class="bl-table form-group">
						<label class="bl-inline col-100 control-label">Email</label>
						<div class="bl-inline col-100">
							<div class="bl-input-new div-email">
							  	<input name="email" id="email" type="text" class="form-control-new" placeholder="Email" value="{{accountInfo.email}}" />
							</div>
						</div>
					</div>
					<div class="bl-table form-group">
						<label class="bl-inline col-100 control-label">Số điện thoại</label>
						<div class="bl-inline col-100">
							<div class="bl-input-new div-phone">
							  	<input name="phone" id="phone" type="text" class="form-control-new" placeholder="Số điện thoại"  value="{{accountInfo.phone}}" readonly />
							</div>
						</div>
					</div>
                    {% if(accountInfo.facebookUid) %}
                        <div class="bl-table form-group">
                            <label class="bl-inline col-100 control-label">Tài khoản facebook liên kết</label>
                            <div class="bl-inline col-100">
                                <div class="bl-input-new div-fb">
                                    <span>Bạn đã liên kết tài khoản với vietnamgroove</span>
                                    <a class="a-close-link cancel-contact-fb" data-fbid="{{ accountInfo.facebookUid }}">Hủy liên kết</a>
                                </div>
                            </div>
                        </div>
                    {% endif %}
					{% if accountInfo.userTypeId == 4 %}
						<div class="bl-table form-group hidden">
								<label class="bl-inline col-100 control-label">Latitude</label>
								<div class="bl-inline col-100">
									<div class="bl-input-new div-latitude">
										<input type="text" name="latitude" id="latitude" value="{{accountInfo.latitude}}">
									</div>
								</div>
						</div>
						<div class="bl-table form-group hidden">
								<label class="bl-inline col-100 control-label">Longitude</label>
								<div class="bl-inline col-100">
									<div class="bl-input-new div-longitude">
										<input type="text" name="longitude" id="longitude" value="{{accountInfo.longitude}}">
									</div>
								</div>
						</div>
						<div class="bl-table form-group">
                            <label class="bl-inline col-100 control-label">Địa chỉ</label>
                            <div class="bl-inline col-100">
                                <div class="bl-input-new div-address">
                                    <input type="text" name="address" id="address" class="form-control-new" value="{{accountInfo.address}}">
                                </div>
                            </div>
						</div>
						<div class="bl-table form-group">
                            <label class="bl-inline col-100 control-label">CMND</label>
                            <div class="bl-inline col-100">
                                <div class="bl-input-new div-idNo">
                                    <input type="text" name="idNo" id="idNo" class="form-control-new" value="{{accountInfo.idNo}}">
                                </div>
                            </div>
						</div>
						<div class="bl-table form-group">
                            <label class="bl-inline col-100 control-label">Ngày cấp CMND</label>
                            <div class="bl-inline col-100">
                                <div class="bl-input-new div-issuedDate">
                                    <input type="text" name="issuedDate" id="issuedDate" class="form-control-new" value="{{accountInfo.issuedDate}}">
                                </div>
                            </div>
						</div>
						<div class="bl-table form-group">
                            <label class="bl-inline col-100 control-label">Nơi cấp CMND</label>
                            <div class="bl-inline col-100">
                                <div class="bl-input-new div-issuedPlace">
                                    <input type="text" name="issuedPlace" id="issuedPlace" class="form-control-new" value="{{accountInfo.issuedPlace}}">
                                </div>
                            </div>
						</div>
					{% endif %}
					<!-- userTypeId = 3 : Owner -->
					<!-- userTypeId = 4 : Agent -->
					{% if accountInfo.userTypeId == 4 %}
                    <div class="bl-table form-group">
                        <label class="bl-inline col-100 control-label">Tên ngân hàng</label>
                        <div class="bl-inline col-100">
                            <div class="bl-input-new not-icon">
                                <select name="bankName" id="bankName" class="form-control-new">
                                    <option value="">Tên ngân hàng</option>
                                    {% for bank in banks %}
                                        {% set selected = '' %}
                                        {% if(bank.id == accountInfo.agentBankInfos['0'].bankId) %}
                                            {% set selected = "selected" %}
                                        {% endif %}
                                        <option {{selected}} value="{{bank.id}}">{{bank.name}}</option>
                                    {% endfor %}
                                </select>
                            </div>
                        </div>
                    </div>
                    <div class="bl-table form-group">
                        <label class="bl-inline col-100 control-label">Chi nhánh</label>
                        <div class="bl-inline col-100">
                            <div class="bl-input-new not-icon">
                                <select name="bankBranch" id="bankBranch" class="form-control-new">
                                    <option value="">Chi nhánh</option>
                                    {% for branch in branchs %}
                                        {% set selected = '' %}
                                        {% if(branch.branchId == accountInfo.agentBankInfos['0'].branchId) %}
                                            {% set selected = "selected" %}
                                        {% endif %}
                                        <option {{selected}} value="{{branch.branchId}}">{{branch.name}}</option>
                                    {% endfor %}
                                </select>
                            </div>
                        </div>
                    </div>
                    <div class="bl-table form-group">
                        <label class="bl-inline col-100 control-label">Số tài khoản</label>
                        <div class="bl-inline col-100">
                            <div class="bl-input-new not-icon">
                                <input name="bankNumber" id="bankNumber" type="text" class="form-control-new" placeholder="Số tài khoản" value="{{ accountInfo.agentBankInfos['0'].accountNumber }}" />
                            </div>
                        </div>
                    </div>
					<div class="bl-table col-titles">
						<label class="bl-inline col-100 control-label">Thông tin môi giới</label>
					</div>
					<div class="hidden more-info-acount">
						<input type="text" name="listingTypeIds" id="listingTypeIds" value="{{accountInfo.listingTypeIds|json_encode}}">
					</div>
					<div class="agent">
						<div class="bl-table form-group">
							<label class="bl-inline col-30 control-label">Hình thức</label>
							<div class="bl-inline col-70">
								<div class="">
									<div class="bl-radio">
                                        <input type="radio" name="listingType" id="listingType" value="1" class="listingType" checked>
                                        <label for="listingType">
                                            Bán
                                        </label>
                                    </div>
                                </div>
							</div>
						</div>
					</div>
					<div class="agent">
						<div class="bl-table form-group">
							<label class="bl-inline col-30 control-label">Thâm niên</label>
							<div class="bl-inline col-70">
								<input name="experience" id="experience" type="text" class="form-control" placeholder="Nhập thâm niên" value="{{accountInfo.experience}}" />
							</div>
						</div>
					</div>
					<div class="agent">
						<div class="bl-table form-group">
							<label class="bl-inline col-30 control-label">Tự giới thiệu</label>
							<div class="bl-inline col-70">
								<input name="aboutMe" id="aboutMe" type="text" class="form-control" placeholder="Nhập lời giới thiệu" value="{{accountInfo.aboutMe}}" />
							</div>
						</div>
					</div>
					<div class="agent col-agent">
						<div class="bl-table form-group">
							<label class="bl-inline col-40 control-label">Bạn là môi giới tự do?</label>
							<div class="bl-inline col-30">
								<div class="bl-radio pull-right">
                                    <input type="radio" name="employmentType" id="listingType-6" value="3" class="employmentType" {{ accountInfo.employmentType == 3 ? 'checked' : '' }}>
                                    <label for="listingType-6">
                                        Phải
                                    </label>
                                </div>
							</div>
							<div class="bl-inline col-30">
								<div class="bl-radio pull-right">
                                    <input type="radio" name="employmentType" id="listingType-7" value="1" class="employmentType" {{ accountInfo.employmentType != 3 ? 'checked' : '' }}>
                                    <label for="listingType-7">
                                        Không
                                    </label>
                                </div>
							</div>
						</div>
					</div>
					<div class="agent col-customer last-item">
						<div class="bl-table form-group">
							<label class="bl-inline col-100 control-label">
								<span>Tôi đồng ý tư vấn khách hàng có nhu cầu bất động sản trong khu vực </span>(Không cần chọn nếu bạn muốn chỉ phục vụ khách hàng có nhu cầu với BĐS mà mình tự đăng)
							</label>

							<div class="bl-table col-district">
								<label class="bl-inline col-30 control-label"><b>Quận</b></label>
								<div class="bl-inline col-70">
									<select id="districtIds" name="districtIds[]" multiple="multiple">
                                        {% for district in districtsList %}
                                            {% set selected = '' %}
                                            {% if(district.districtId in currentDistricts) %}
                                                {% set selected = "selected" %}
                                            {% endif %}
                                            <option {{selected}} value="{{district.districtId}}">{{district.districtName}}</option>
                                        {% endfor %} 
                                    </select>
								</div>
							</div>
						</div>
					</div>

					<div class="agent hidden">
						<div class="bl-table form-group">
							<label class="bl-inline col-30 control-label">Đã ký hợp tác</label>
							<div class="bl-inline col-30">
                                <div class="bl-radio pull-right">
                                    <input type="radio" name="listingType1" id="listingType-3" value="1" class="listingType1" {% if accountInfo.profileStatus.profileStatus == 17 %} checked {% endif %}>
                                    <label for="listingType-3">
                                       	Có
                                    </label>
                                </div>
                            </div>
                            <div class="bl-inline col-30">
                                <div class="bl-radio pull-right">
                                    <input type="radio" name="listingType1" id="listingType-4" class="listingType1" {% if accountInfo.profileStatus.profileStatus != 17 %} checked {% endif %}>
                                    <label for="listingType-4">
                                        Không
                                    </label>
                                </div>
                            </div>
						</div>
					</div>
					{% endif %}
					<div class="bl-table agent text-center">
						<button type="button" class="btn btn-save">Lưu</button>
					</div>
				</form>
			</div>
    	</div>
    </div>
</div>
