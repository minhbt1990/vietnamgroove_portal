<tbody>
    <tr>
        {% if (isCity) %}
            <th class="c1">Quận</th>
        {% else %}
            <th class="c1">Đường</th>
        {% endif %}
        {% if(listingType == 1) %}
            <th class="c2">Đất</th>
        {% endif %}
        <th class="c3">Nhà mặt tiền</th>
        <th class="c4">Nhà hẻm</th>
        <th class="c5">Căn hộ</th>
    </tr>
    {% for index, buyList in averages %}
        <tr>
            <td class="title-name-aver">{{ str_replace('Đường', '', buyList.name) }}</td>
            {% if(listingType == 1) %}
                <td>{{ buyList.landPrice.value }} <span class="percent-medium {{ buyList.landPrice.isUp ? 'up' : (buyList.landPrice.isUp.compare === '0%' ? 'up' : 'down') }}">{{ buyList.landPrice.compare }} <i class="icon-arrow-9"></i></span></td>
            {% endif %}
            <td>{{ buyList.facadePrice.value }} <span class="percent-medium {{ buyList.facadePrice.isUp ? 'up' : (buyList.facadePrice.compare === '0%' ? 'up' : 'down') }}">{{ buyList.facadePrice.compare }} <i class="icon-arrow-9"></i></span></td>
            <td>{{ buyList.alleyPrice.value }} <span class="percent-medium {{ buyList.alleyPrice.isUp ? 'up' : (buyList.alleyPrice.compare === '0%' ? 'up' : 'down') }}">{{ buyList.alleyPrice.compare }} <i class="icon-arrow-9"></i></span></td>
            <td>{{ buyList.apartmentPrice.value }} <span class="percent-medium {{ buyList.apartmentPrice.isUp ? 'up' : (buyList.apartmentPrice.compare === '0%' ? 'up' : 'down') }}">{{ buyList.apartmentPrice.compare }} <i class="icon-arrow-9"></i></span></td>
        </tr>
    {% endfor %}
</tbody>