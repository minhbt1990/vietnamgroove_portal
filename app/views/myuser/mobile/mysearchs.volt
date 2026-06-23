<div class="manage-account-mobile">
	<!--Account-->
	<div class="bl-info-account">
		<div class="bl-avatar text-center">
			<a href="#">
                <div class="bl-img" style="background: url('{{ user['photo'] }}');background-position: center;"></div>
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
    
    <div class="container">
        <h3 class="title color-primary">Bộ Tìm Kiếm</h3>
        <ul id="search-result" class="menu-block border-top">
            {% for index, listing in listings %}
                <li class="item">
                    <a href="{{ listing.linkSearch }}">
                        <div class="text">
                            <div class="title">Tìm kiếm: <strong>{{ listing.criteria_name }}</strong></div> 
                            <div class="meta">Ngày tạo: {{ date('d/m/Y - H:i', listing.createdDate/1000) }}</div>
                        </div>
                        <i class="icon-close del-search" data-id="{{ listing.id }}"></i>
                    </a> 
                </li>
            {% endfor %}
        </ul>
    </div>
</div>
