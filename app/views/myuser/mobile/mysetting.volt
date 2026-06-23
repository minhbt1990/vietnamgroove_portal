<div class="bl-content">
    <div class="mysetting">
	    <h3 class="title-info">Nhận thông báo</h3>
        {% for infoSettingNoti in infoSettingNotis %}
        <div class="block-info-setting info-1">
            <h4 class="title">{{ infoSettingNoti.name }}</h4>
            <p class="p-text">{{ infoSettingNoti.desc }}</p>
            <div class="bl-div">
                <div class="bl-inline div-text">{{ infoSettingNoti.notificationText }}</div>
                <div class="bl-inline div-switch">
                    <label class="bl-switch">
                        <input class="setting-noti" data-id="{{ infoSettingNoti.id }}" type="checkbox" {{ infoSettingNoti.active ? 'checked' : '' }}>
                        <span class="slider round"></span>
                    </label>
                </div>
            </div>
        </div>
    {% endfor %}
    </div>
</div>