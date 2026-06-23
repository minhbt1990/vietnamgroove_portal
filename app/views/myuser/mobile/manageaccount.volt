<div class="manage-account-mobile">
	<!--ACCOUnt-->
	<div class="bl-info-account">
		<div class="bl-avatar text-center">
			<a>
                <div class="bl-img" style="background: url('{{ user['photo']|default('/assets/modules/myaccount/images/avatar.png') }}');background-position: center;"></div>
			</a>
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
    <div class="container">
		<ul class="menu-block ">
			<li><a href="/tai-khoan">
				<span><i class="glyphicon glyphicon-user"></i>Thông tin cá nhân</span> <i class="icon-arrow-2"></i></a> 
			</li>
			<li><a href="/tin-dang">
				<span><i class="icon-edit-2"></i>BĐS ký gửi</span> <i class="icon-arrow-2"></i></a>
			</li>
			<li><a href="/bo-suu-tap">
				<span><i class="icon-folder-3"></i>Bộ sưu tập</span> <i class="icon-arrow-2"></i></a>
			</li>
            {% if(user['type_user'] == 4) %}
                <li>
                    <a href="/quan-ly-khach-hang"><span><i class="glyphicon glyphicon-stats"></i>Quản lý khách hàng</span> <i class="icon-arrow-2"></i></a>
                </li>
            {% endif %}
			<li>
				<a href="/bo-tim-kiem" id=""><span><i class="icon-search"></i>Bộ Tìm Kiếm</span> <i class="icon-arrow-2"></i></a>
			</li>
			<li>
				<a onclick="userChangePass();"><span><i class="icon-lock"></i>Đổi mật khẩu </span><i class="icon-arrow-2"></i></a>
			</li>
            <li><a href="/tai-khoan/thong-bao">
				<span><i class="glyphicon glyphicon-cog"></i>Cài đặt</span> <i class="icon-arrow-2"></i></a> 
			</li>
			<li>
				<a id="sign-out"><span><i class="glyphicon glyphicon-log-out"></i>Đăng xuất</span> <i class="icon-arrow-2"></i></a>
			</li>
		</ul>
	</div>
</div>
