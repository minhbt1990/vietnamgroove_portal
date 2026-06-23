<div class="col-sm-3 col-left">
	<!--ACCOUnt-->
	<div class="bl-info-account">
		<div class="bl-avatar text-center">
			<a href="#">
                <div class="bl-img" style="background: url('{{ user['photo'] }}');background-position: center;">
                    <span class="span-camera"></span>
                </div>
			</a>
		</div>
        <p class="p-name">
        	<b>{{user['name']}}</b>
            {% if(user['facebookUid'] !== null)  %}
                <img src="/assets/images/version-4/icons/icon-facebook-desk.png" />
            {% endif %}
        </p>
		{% if(user['createdDate']) %}
            <p class="p-member">Thành viên từ {{ date('d/m/Y', user['createdDate']/1000) }}</p>
        {% endif %}
        {% if(user['type_user'] == 3 or user['type_user'] == 2) %}
            <button class="btn btn-line btn-orange">Chủ nhà</button>
        {% else %}
            <button class="btn btn-line btn-orange">{{ user['profileStatusName'] }}</button>
        {% endif %}
	</div>

	<!--tab menu acccount-->
	<ul class="nav nav-info" role="tablist">
		<li role="presentation" class="li-1">
			<a href="/tai-khoan">
				Thông tin cá nhân
			</a>
		</li>
		<li role="presentation" class="li-3">
			<a href="/tin-dang">
				BĐS ký gửi
			</a>
		</li>
		<li role="presentation active" class="li-4">
			<a href="/bo-suu-tap">
				Bộ sưu tập
			</a>
		</li>
		<li role="presentation" class="li-2">
			<a href="/quan-ly-khach-hang">
				Quản lý khách hàng
			</a>
		</li>
        <li role="presentation active" class="li-5">
			<a href="javascript:;" onclick="userChangePass();">
				Đổi mật khẩu
			</a>
		</li>
		<li role="presentation" class="li-6">
			<a href="/dang-xuat">Đăng xuất</a>
		</li>
	</ul>
</div>