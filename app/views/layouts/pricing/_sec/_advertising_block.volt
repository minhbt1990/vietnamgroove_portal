<tr>
    <th class="c1">Đường</th>
    {% if (isCity) %}
        <th class="c2">Quận</th>
    {% endif %}
    <th class="c4">Giá trung bình<span class="dv">(Triệu VNĐ/m2)</span></th>
    <th class="c4">Giá giao dịch <span class="dv">(Triệu VNĐ)</span></th>
    <th class="c5">Loại hình bđs</th>
    <th class="c5">Phân cấp</th>
</tr>

{% for index, adv in advertisings %}
    <tr>
        <td>{{ adv.streetName }}</td>
        {% if (isCity) %}
            <td>{{ adv.districtName }}</td>
        {% endif %}
        <td>{{ adv.midPrice.value }}<span class="percent-medium {{ adv.midPrice.isUp ? 'up' : (adv.midPrice.compare === '0%' ? 'up' : 'down') }}">{{ adv.midPrice.compare }}<i class="icon-arrow-9"></i></span></td>
        <td>{{ adv.closingPrice.value }}<span class="percent-medium {{ adv.closingPrice.isUp ? 'up' : (adv.closingPrice.compare === '0%' ? 'up' : 'down') }}">{{ adv.closingPrice.compare }}<i class="icon-arrow-9"></i></span></td>
        <td>{{ adv.propertyTypeName }}</td>
        <td>{{ adv.hierarchyTypeName }}</td>
    </tr>	
{% endfor %}