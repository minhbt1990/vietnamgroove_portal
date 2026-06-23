<div class="col-md-3 col-sm-4 col-left">
	<!--ACCOUnt-->
	<div class="bl-info-account">
		<div class="bl-avatar text-center">
			<a href="javascript:;" class="change-image-acount">
                <div class="bl-img" style="background: url('{{ user['photo']|default('/assets/modules/myaccount/images/avatar.png') }}');background-position: center;">
                    <span class="span-camera"></span>
                </div>
			</a>
			<input type="file" name="file-image-acount" class="hidden">
		</div>
        <p class="p-name">
            <b>{{user['name']}}</b>
            {% if(user['type_user'] == 3) %}
                (Chủ nhà)
            {% elseif(user['type_user'] == 2) %}
                (Tài khoản thường)
            {% elseif(user['type_user'] == 20) %}
                (Người mua)
            {% elseif(user['type_user'] == 22) %}
                (Người thuê)
            {% endif %}
            {% if(user['facebookUid'] !== null)  %}
                <img src="/assets/images/version-4/icons/icon-facebook-desk.png" />
            {% endif %}
        </p>
        {% if(user['createdDate']) %}
            <p class="p-member">Thành viên từ {{ date('d/m/Y', user['createdDate']/1000) }}</p>
        {% endif %}
        {% if(user['type_user'] == 3 or user['type_user'] == 2 or user['type_user'] == 20 or user['type_user'] == 22) %}
            {% if(user['lengthReqCooperation'] == 0) %}
                <a href="/moi-gioi" id="register-contact" class="register-contact">Đăng ký hợp tác</a>
            {% else %}
                Đăng ký hợp tác<span class="status-cooperation"> (Chờ xác nhận)</span>
            {% endif %}
        {% else %}
            <p class="btn-line btn-orange p-status-user">{{ user['profileStatusName'] }}</p>
            {% if(user['profileStatus'] == 7 and user['lengthReqCooperation'] == 0) %}
                <a href="javascript:;" id="stop-contact" class="stop-contact">Ngừng hợp tác</a>
            {% endif %}
            {% if(user['profileStatus'] == 8 and user['lengthReqCooperation'] == 0) %}
                <a href="javascript:;" id="request-contact" class="request-contact">Đăng ký hợp tác</a>
            {% endif %}
            {% if(user['lengthReqCooperation'] > 0) %}
                {% if(user['reqCooperation'].requestType == 39) %}
                    Hủy hợp tác<span class="status-cooperation"> (Chờ xác nhận)</span>
                {% elseif (user['reqCooperation'].requestType == 40) %}
                    Đăng ký hợp tác<span class="status-cooperation"> (Chờ xác nhận)</span>
                {% endif %}
            {% endif %}
        {% endif %}
	</div>

	<!--tab menu acccount-->
	<ul class="nav nav-info" role="tablist">
		<li role="presentation" class="li-7 {{ is_page == 'myaccount' ? 'active' : '' }}">
			<a href="/tai-khoan">
				Thông tin cá nhân
			</a>
		</li>
		<li role="presentation" class="li-3 {{ url_active == 'tin-dang' ? 'active' : '' }}">
			<a href="/tin-dang">
				BĐS ký gửi
			</a>
		</li>
		<li role="presentation active" class="li-4 {{ url_active == 'bo-suu-tap' ? 'active' : '' }}">
			<a href="/bo-suu-tap">
				Bộ sưu tập
			</a>
		</li>
		<li role="presentation active" class="li-8 {{ url_active == 'bo-tim-kiem' ? 'active' : '' }}">
			<a href="/bo-tim-kiem">
				Bộ tìm kiếm
			</a>
		</li>
        {% if(user['type_user'] == 4) %}
            <li role="presentation" class="li-2 {{ url_active == 'quan-ly-khach-hang' ? 'active' : '' }}">
                <a href="/quan-ly-khach-hang">
                    Quản lý khách hàng
                </a>
            </li>
        {% endif %}
        <li role="presentation active" class="li-5">
			<a href="javascript:;" onclick="userChangePass();">
				Đổi mật khẩu
			</a>
		</li>
        <li role="presentation" class="li-1 {{ is_page == 'mysetting' ? 'active' : '' }}">
			<a href="/tai-khoan/thong-bao">
				Cài đặt
			</a>
		</li>
		<li role="presentation" class="li-6">
			<a href="/dang-xuat">Đăng xuất</a>
		</li>
	</ul>
</div>