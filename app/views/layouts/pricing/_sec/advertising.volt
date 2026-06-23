<div class="widget-content">
    <h3 class="ht">
        <span class="t1 type-advertising">BÁN</span> - Giá BĐS đang rao {{ title }}
    </h3>
    <div class="wfilter items-3 clearfix">
        <ul class="menu">
            <li id="advertise-buying" class="active listingtype-advertising" data-listingtype="1"><a>Giá bán</a></li>
            <li id="advertise-renting" class="listingtype-advertising" data-listingtype="2"><a>Giá thuê</a></li>
        </ul>
        {% if (pageSEO.onlyCity) %}
            <div class="item">
                <select id="select-advertise-district" class="select">
                    <option value="">Quận</option>
                    {% for index, district in locations if index > 0 %}
                        <option value="{{ district.id }}">{{ district.name }}</option>
                    {% endfor %}
                </select>
            </div>
        {% endif %}
        <div class="item">
            <select id="advertising-property" class="select">
                <option value="1693">Căn hộ</option>
                <option value="1695" selected>Nhà riêng - Hẻm</option>
                <option value="1696">Nhà riêng - Mặt tiền</option>
                <option value="1694">Đất</option>
            </select>
        </div>
        <div class="item">
            <select id="advertising-hierarchy" class="select">
                {% for index, channelType in channelTypes %}
                    {% if index == 2 %}
                        {% for key, item in channelType.childs %}
                            <option {{ item.id == 1698 ? 'selected' : '' }} value="{{ item.id }}">{{ item.name }}</option>
                        {% endfor %}
                    {% endif %}
                {% endfor %}
            </select>
        </div>
    </div>
    <div class="table-responsive">
        <table class="datatable table table-line width-3" id="bl-content-advertising">
			<thead>
				<tr>
					<th class="c1">Đường</th>
					{% if (pageSEO.onlyCity) %}
						<th class="c2">Quận</th>
					{% endif %}
					<th class="c4"><div class="sortby up">Giá trung bình<span class="dv text-price-aver-m">(Triệu VNĐ/m2)</span></div></th>
					<th class="c4"><div class="sortby down">Giá giao dịch <span class="dv text-price-aver">(Triệu VNĐ)</span></div></th>
					<th class="c5">Loại hình bđs</th>
					<th class="c5">Phân cấp</th>
				</tr>
			</thead>
            <tbody>
				{% for index, adv in advertisings %}
					<tr>
						<td>{{ adv.streetName }}</td>
						{% if (pageSEO.onlyCity) %}
							<td>{{ adv.districtName }}</td>
						{% endif %}
						<td>{{ adv.midPrice.value }}<span class="percent-medium {{ adv.midPrice.isUp ? 'up' : (adv.midPrice.compare === '0%' ? 'up' : 'down') }}">{{ adv.midPrice.compare }}<i class="icon-arrow-9"></i></span></td>
						<td>{{ adv.closingPrice.value }}<span class="percent-medium {{ adv.closingPrice.isUp ? 'up' : (adv.closingPrice.compare === '0%' ? 'up' : 'down') }}">{{ adv.closingPrice.compare }}<i class="icon-arrow-9"></i></span></td>
						<td>{{ adv.propertyTypeName }}</td>
						<td>{{ adv.hierarchyTypeName }}</td>
					</tr>	
				{% endfor %}
			</tbody>
        </table>
    </div>
</div>

<select id="advertising-hierarchy-1693" class="select hidden">
	{% for index, channelType in channelTypes %}
		{% if index == 0 %}
			{% for key, item in channelType.childs %}
				<option value="{{ item.id }}" {{ item.id == 1690 ? 'selected' : '' }}>{{ item.name }}</option>
			{% endfor %}
		{% endif %}
	{% endfor %}
</select>
<select id="advertising-hierarchy-1694" class="select hidden">
	{% for index, channelType in channelTypes %}
		{% if index == 1 %}
			{% for key, item in channelType.childs %}
				<option value="{{ item.id }}" {{ item.id == 1699 ? 'selected' : '' }}>{{ item.name }}</option>
			{% endfor %}
		{% endif %}
	{% endfor %}
</select>
<select id="advertising-hierarchy-1695" class="select hidden">
	{% for index, channelType in channelTypes %}
		{% if index == 2 %}
			{% for key, item in channelType.childs %}
				<option value="{{ item.id }}" {{ item.id == 1698 ? 'selected' : '' }}>{{ item.name }}</option>
			{% endfor %}
		{% endif %}
	{% endfor %}
</select>
<select id="advertising-hierarchy-1696" class="select hidden">
	{% for index, channelType in channelTypes %}
		{% if index == 3 %}
			{% for key, item in channelType.childs %}
				<option value="{{ item.id }}" {{ item.id == 1701 ? 'selected' : '' }}>{{ item.name }}</option>
			{% endfor %}
		{% endif %}
	{% endfor %}
</select>
