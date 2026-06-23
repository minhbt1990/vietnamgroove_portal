<script type="text/javascript">
    var userType = {{accountInfo.userTypeId}};
</script>

<section class="bl-content">
    <div class="my-account-page">
        <div class="container-fluid">
        	<div class="bl-my-account">
        		<div class="row">
					{% include 'myuser/sidebar.volt' %}
        			<div class="col-sm-9 col-right">
        				<!-- Tab panes -->
						<div class="tab-content">
							<div role="tabpanel" class="tab-pane active" id="tab-1">
								<div class="bl-account">
									<div class="row">
										<form id="form-my-acount" class="form-horizontal">
											<div class="col-sm-5">
												<div class="row">
												
													<div class="col-sm-12 hidden">
														<div class="form-group">
															<div class="col-sm-12">
																<label class="col-sm-12 control-label">Ảnh đại diện</label>
																<div class="div-avatar">
																 	<img class="media-object" src="{{accountInfo.photo ? accountInfo.photo : '/assets/images/version-4/img-avatar.png' }}" alt=""/></a>
																	<input name="image" id="image" type="text" class="form-control-new" value="{{accountInfo.photo}}"/>
																</div>
															</div>
														</div>
													</div>
													<div class="col-sm-12">
														<h3 class="title-info">Thông tin cá nhân</h3>
														<div class="form-group">
															<div class="col-sm-12">
																<label class="col-sm-12 control-label">Họ và tên</label>
																<div class="col-sm-12">
																	<div class="bl-input-new div-fullname">
																	  	<input name="name" id="name" type="text" class="form-control-new" placeholder="Họ và tên" value="{{accountInfo.name}}"/>
																	</div>
																</div>
															</div>
														</div>
													</div>
													<div class="col-sm-12">
														<div class="form-group">
															<div class="col-sm-12">
																<label class="col-sm-12 control-label">Ngày sinh</label>
																<div class="col-sm-12">
																	<div class="bl-input-new bl-datetime div-birthday">
		                                                                <input name="birthday" id="birthday" type="text" class="form-control-new" placeholder="Ngày sinh"  value="{{ accountInfo.birthDay ? accountInfo.birthDay : '' }}">
																	</div>
																</div>
															</div>
														</div>
													</div>
													<div class="col-sm-12">
														<div class="form-group">
															<div class="col-sm-12">
																<label class="col-sm-12 control-label">Giới tính</label>
																<div class="col-sm-12">
																	<div class="bl-input-new div-sex">
		                                                                <select name="gender" id="gender" class="form-control-new">
                                                                            <option value="">Giới tính</option>
                                                                            <option {{ accountInfo.gender=='male'? 'selected="selected"' : '' }} value="male">Nam</option>
                                                                            <option {{ accountInfo.gender=='female'? 'selected="selected"' : '' }} value="female">Nữ</option>
																		</select>
																	</div>
																</div>
															</div>
														</div>
													</div>
													<div class="col-sm-12">
														<div class="form-group">
															<div class="col-sm-12">
																<label class="col-sm-12 control-label">Email</label>
																<div class="col-sm-12">
																	<div class="bl-input-new div-email">
																	  	<input name="email" id="email" type="text" class="form-control-new" placeholder="Email" value="{{accountInfo.email}}" />
																	</div>
																</div>
																<!-- <label class="control-label label-active">Kích hoạt email tại đây</label> -->
															</div>
														</div>
													</div>
													<div class="col-sm-12">
														<div class="form-group">
															<div class="col-sm-12">
																<label class="col-sm-12 control-label">Số điện thoại</label>
																<div class="col-sm-12">
																	<div class="bl-input-new div-phone">
																	  	<input name="phone" id="phone" type="text" class="form-control-new" placeholder="Số điện thoại"  value="{{accountInfo.phone}}" readonly />
																	</div>
																</div>
															</div>
														</div>
													</div>
                                                    {% if(accountInfo.facebookUid) %}
                                                        <div class="col-sm-12">
                                                            <div class="form-group">
                                                                <div class="col-sm-12">
                                                                    <label class="col-sm-12 control-label">Tài khoản facebook liên kết</label>
                                                                    <div class="col-sm-12">
                                                                        <div class="bl-input-new div-fb">
                                                                            <span>Bạn đã liên kết tài khoản với vietnamgroove</span>
                                                                            <a class="a-close-link cancel-contact-fb" data-fbid="{{ accountInfo.facebookUid }}">Hủy liên kết</a>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    {% endif %}
													{% if accountInfo.userTypeId == 4 %}
														<div class="col-sm-12 hidden">
															<div class="form-group">
																<div class="col-sm-12">
																	<label class="col-sm-12 control-label">Latitude</label>
																	<div class="col-sm-12">
																		<div class="bl-input-new div-latitude">
																			<input type="text" name="latitude" id="latitude" value="{{accountInfo.latitude}}">
																		</div>
																	</div>
																</div>
															</div>
														</div>
														<div class="col-sm-12 hidden">
															<div class="form-group">
																<div class="col-sm-12">
																	<label class="col-sm-12 control-label">Longitude</label>
																	<div class="col-sm-12">
																		<div class="bl-input-new div-longitude">
																			<input type="text" name="longitude" id="longitude" value="{{accountInfo.longitude}}">
																		</div>
																	</div>
																</div>
															</div>
														</div>

														<div class="col-sm-12">
															<div class="form-group">
																<div class="col-sm-12">
																	<label class="col-sm-12 control-label">Địa chỉ</label>
																	<div class="col-sm-12">
																		<div class="bl-input-new div-address">
																			<input type="text" name="address" id="address" class="form-control-new" value="{{accountInfo.address}}">
																		</div>
																	</div>
																</div>
															</div>
														</div>
														
														<div class="col-sm-12 col-identity-card">
															<h3 class="title-info">Thông tin chứng minh nhân dân</h3>
															<div class="form-group">
																<div class="col-sm-12">
																	<label class="col-sm-12 control-label">CMND</label>
																	<div class="col-sm-12">
																		<div class="bl-input-new div-idNo">
																			<input type="text" name="idNo" id="idNo" class="form-control-new" value="{{accountInfo.idNo}}">
																		</div>
																	</div>
																</div>
															</div>
														</div>

														<div class="col-sm-12">
															<div class="form-group">
																<div class="col-sm-12">
																	<label class="col-sm-12 control-label">Ngày cấp CMND</label>
																	<div class="col-sm-12">
																		<div class="bl-input-new div-issuedDate">
																			<input type="text" name="issuedDate" id="issuedDate" class="form-control-new" value="{{accountInfo.issuedDate}}">
																		</div>
																	</div>
																</div>
															</div>
														</div>

														<div class="col-sm-12">
															<div class="form-group">
																<div class="col-sm-12">
																	<label class="col-sm-12 control-label">Nơi cấp CMND</label>
																	<div class="col-sm-12">
																		<div class="bl-input-new div-issuedPlace">
																			<input type="text" name="issuedPlace" id="issuedPlace" class="form-control-new" value="{{accountInfo.issuedPlace}}">
																		</div>
																	</div>
																</div>
															</div>
														</div>
													{% endif %}
													<!-- userTypeId = 3 : Owner -->
												</div>
											</div>
											<div class="col-sm-7">
												<!-- userTypeId = 4 : Agent -->
												{% if accountInfo.userTypeId == 4 %}
													<div class="hidden more-info-acount">
														<input type="text" name="listingTypeIds" id="listingTypeIds" value="{{accountInfo.listingTypeIds|json_encode}}">
													</div>
													
                                                    <div class="col-sm-12">
                                                    	<h3 class="title-info">Thông tin ngân hàng</h3>
                                                        <div class="form-group">
                                                            <div class="col-sm-12">
                                                                <label class="col-sm-12 control-label">Tên ngân hàng</label>
                                                                <div class="col-sm-12">
                                                                    <div class="bl-input-new not-icon">
                                                                        <select name="bankName" id="bankName" class="form-control-new">
                                                                            <option value="">Tên ngân hàng</option>
                                                                            {% for bank in banks %}
                                                                                {% set selected = '' %}
                                                                                {% if(bank.id == (isset(accountInfo.agentBankInfos) ? accountInfo.agentBankInfos['0'].bankId : null)) %}
                                                                                    {% set selected = "selected" %}
                                                                                {% endif %}
                                                                                <option {{selected}} value="{{bank.id}}">{{bank.name}}</option>
                                                                            {% endfor %}
                                                                        </select>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-12">
                                                        <div class="form-group">
                                                            <div class="col-sm-12">
                                                                <label class="col-sm-12 control-label">Chi nhánh</label>
                                                                <div class="col-sm-12">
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
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-12">
                                                        <div class="form-group">
                                                            <div class="col-sm-12">
                                                                <label class="col-sm-12 control-label">Số tài khoản</label>
                                                                <div class="col-sm-5">
                                                                    <div class="bl-input-new not-icon">
                                                                        <input name="bankNumber" id="bankNumber" type="text" class="form-control-new" placeholder="Số tài khoản" value="{{ (isset(accountInfo.agentBankInfos) ? accountInfo.agentBankInfos['0'].accountNumber : null) }}" />
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-12">
                                                        <div class="form-group">
                                                            <div class="col-sm-7">
                                                                <label class="col-sm-12 control-label">Hình thức</label>
                                                                <div class="col-sm-12">
                                                                    <div class="form-group">
                                                                        <div class="col-sm-4">
                                                                            <!-- listingTypes = 1 : Ban/mua -->
                                                                            <div class="bl-radio">
                                                                                <input type="radio" name="listingType" id="listingType-1" value="1" class="listingType" checked >
                                                                                <label for="listingType-1">
                                                                                    Bán
                                                                                </label>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <div class="col-sm-12 col-experience">
                                                    	<h3 class="title-info">Thông tin môi giới</h3>
                                                        <div class="form-group">
                                                            <div class="col-sm-12">
                                                                <label class="col-sm-12 control-label">Thâm niên</label>
                                                                <div class="col-sm-5">
                                                                    <div class="bl-input-new not-icon">
                                                                        <input name="experience" id="experience" type="text" class="form-control-new" placeholder="Thâm niên" value="{{accountInfo.experience}}" />
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-12">
                                                        <div class="form-group">
                                                            <div class="col-sm-12">
                                                                <label class="col-sm-12 control-label">Tự giới thiệu</label>
                                                                <div class="col-sm-12">
                                                                    <div class="bl-input-new not-icon">
                                                                        <input name="aboutMe" id="aboutMe" type="text" class="form-control-new" placeholder="Giới thiệu" value="{{accountInfo.aboutMe}}" />
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-12 col-agent">
                                                        <div class="form-group">
                                                            <div class="col-sm-12">
                                                                <label class="col-sm-12 control-label">Bạn là môi giới?</label>
                                                                <div class="col-sm-12">
                                                                    <div class="row">
                                                                        <div class="col-sm-5">
                                                                            <div class="bl-radio">
                                                                                <input type="radio" name="employmentType" id="listingType-6" value="1" class="employmentType" {% if accountInfo.employmentType == 1 %} checked {% endif %}>
                                                                                <label for="listingType-6">
                                                                                    Công ty
                                                                                </label>
                                                                            </div>
                                                                        </div>
                                                                        <div class="col-sm-5">
                                                                            <div class="bl-radio">
                                                                                <input type="radio" name="employmentType" id="employmentType" class="employmentType" value="3" {% if accountInfo.employmentType == 3 or accountInfo.employmentType == null %} checked {% endif %} >
                                                                                <label for="employmentType">
                                                                                    Môi giới tự do
                                                                                </label>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                                
                                                                <div class="col-sm-12 bl-company">
                                                                    <div class="form-group">
                                                                        <div class="col-sm-12">
                                                                            <div class="bl-input-new not-icon">
                                                                                <input name="company_name" id="company_name" type="text" class="form-control-new" placeholder="Tên công ty" value="{{isset(accountInfo.company) ? accountInfo.company.name : ''}}" />
                                                                            </div>
                                                                            <div class="bl-input-new not-icon form-group">
                                                                                <input name="company_address" id="company_address" type="text" class="form-control-new" placeholder="Địa chỉ" value="{{isset(accountInfo.company) ? accountInfo.company.address : ''}}"/>
                                                                            </div>
                                                                            <div class="bl-input-new not-icon form-group">
                                                                                <input name="company_phone" id="company_phone" type="text" class="form-control-new" placeholder="Điện thoại" value="{{isset(accountInfo.company) ? accountInfo.company.phone : ''}}"/>
                                                                            </div>
                                                                            <div class="bl-input-new not-icon form-group">
                                                                                <input name="company_email" id="company_email" type="text" class="form-control-new" placeholder="Email" value="{{isset(accountInfo.company) ? accountInfo.company.email : ''}}"/>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                                
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-12 col-customer">
                                                        <div class="form-group">
                                                            <div class="col-sm-12">
                                                                <label class="col-sm-12 control-label">
                                                                    <span>Tôi đồng ý tư vấn khách hàng có nhu cầu bất động sản trong khu vực </span>(Không cần chọn nếu bạn muốn chỉ phục vụ khách hàng có nhu cầu với BĐS mà mình tự đăng)</label>
                                                                <div class="col-sm-12">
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
												{% endif %}
											</div>
											<div class="col-sm-12">
												<div class="form-group">
													<div class="col-sm-2">
														<button type="button" class="btn btn-save">Lưu</button>
													</div>
												</div>
											</div>
										</form>
									</div>
								</div>
							</div>
							<div role="tabpanel" class="tab-pane" id="tab-2">
								BĐS yêu thích
							</div>
							<div role="tabpanel" class="tab-pane" id="tab-3">
								<div class="bl-header-tab">
									<h3>BĐS ký gửi</h3>
									<p>Những BĐS đã được tạo</p>
									<div class="btn-group">
										<button type="button" class="btn dropdown-toggle" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">Tất cả <span class="caret"></span></button>
										<ul class="dropdown-menu">
											<li><a href="#">Tất cả</a></li>
											<li><a href="#">Bán</a></li>
											<li><a href="#">Cho thuê</a></li> 
										</ul>
									</div>
								</div>
								<div class="bl-listings">
									<div class="media">
										<div class="media-left">
											<a href="#">
											 	<img class="media-object" src="/assets/images/version-4/img-listing-2.jpg" alt="..."/>
											</a>
											<div class="div-text">Tin đang rao</div>
										</div>
										<div class="media-body">
											<h4 class="media-heading">Nhà mới xây, tặng toàn bộ nội thất</h4>
											<p class="p-price"><b>5,6</b> tỷ</p>
											<p class="p-district">Quận 3</p>
											<div class="bl-button-group">
												<button class="btn btn-share"></button>
												<button class="btn btn-edit"></button>
												<button class="btn btn-recycle"></button>
											</div>
											<div class="div-type sell">Bán</div>
										</div>
									</div>
									<div class="media">
										<div class="media-left">
											<a href="#">
											 	<img class="media-object" src="/assets/images/version-4/img-listing-2.jpg" alt="..."/>
											</a>
											<div class="div-text">Tin đang kiểm duyệt</div>
										</div>
										<div class="media-body">
											<h4 class="media-heading">Nhà mới xây, tặng toàn bộ nội thất</h4>
											<p class="p-price"><b>5,6</b> tỷ</p>
											<p class="p-district">Quận 3</p>
											<div class="bl-button-group">
												<button class="btn btn-share"></button>
												<button class="btn btn-edit"></button>
												<button class="btn btn-recycle"></button>
											</div>
											<div class="div-type lease">Cho thuê</div>
										</div>
									</div>
									<div class="media">
										<div class="media-left">
											<a href="#">
											 	<img class="media-object" src="/assets/images/version-4/img-listing-2.jpg" alt="..."/>
											</a>
											<div class="div-text">Tin bị từ chối</div>
										</div>
										<div class="media-body">
											<h4 class="media-heading">Nhà mới xây, tặng toàn bộ nội thất</h4>
											<p class="p-price"><b>5,6</b> tỷ</p>
											<p class="p-district">Quận 3</p>
											<div class="bl-button-group">
												<button class="btn btn-share"></button>
												<button class="btn btn-edit"></button>
												<button class="btn btn-recycle"></button>
											</div>
											<div class="div-type lease">Cho thuê</div>
										</div>
									</div>
									<div class="media">
										<div class="media-left">
											<a href="#">
											 	<img class="media-object" src="/assets/images/version-4/img-listing-2.jpg" alt="..."/>
											</a>
											<div class="div-text">Tin đang rao</div>
										</div>
										<div class="media-body">
											<h4 class="media-heading">Nhà mới xây, tặng toàn bộ nội thất</h4>
											<p class="p-price"><b>5,6</b> tỷ</p>
											<p class="p-district">Quận 3</p>
											<div class="bl-button-group">
												<button class="btn btn-share"></button>
												<button class="btn btn-edit"></button>
												<button class="btn btn-recycle"></button>
											</div>
											<div class="div-type sell">Bán</div>
										</div>
									</div>
								</div>
								<nav aria-label="Page navigation">
									<ul class="pagination">
										<li>
											<a href="#" aria-label="Previous" class="prev">
												<span aria-hidden="true"></span>
											</a>
										</li>
										<li class="active"><a href="#">1</a></li>
										<li><a href="#">2</a></li>
										<li><a href="#">3</a></li>
										<li><a href="#">4</a></li>
										<li><a href="#">5</a></li>
										<li>
											<a href="#" aria-label="Next" class="next">
												<span aria-hidden="true"></span>
											</a>
										</li>
									</ul>
									</nav>
							</div>
							<div role="tabpanel" class="tab-pane" id="tab-4">
								Bộ sưu tập
							</div>
						</div>
        			</div>
        		</div>		
        	</div>
        </div>
    </div>
</section>
