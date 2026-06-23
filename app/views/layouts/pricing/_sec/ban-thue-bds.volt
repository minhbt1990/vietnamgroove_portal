<div class="row row-1 list-item">
    <div class="col-lg-6">
        <div class="widget-content">
            <h3 class="ht">
                <span class="t1">BÁN -</span> Loại BĐS / Giá trung bình
                <span class="dv">(Triệu VNĐ/m2)</span>
            </h3>
            <div class="table-responsive">
                <table class="datatable table table-1 width-1" id="bl-buy-aver">
					<thead>
						<tr>
							{% if (pageSEO.onlyCity) %}
								<th class="c1">Quận</th>
							{% else %}
								<th class="c1">Đường</th>
							{% endif %}
							<th class="c2">Đất</th>
							<th class="c3">Nhà mặt tiền</th>
							<th class="c4">Nhà hẻm</th>
							<th class="c5">Căn hộ</th>
						</tr>
					</thead>
					<tbody>
						{% for index, buyList in averageBuys %}
							<tr>
								<td class="title-name-aver">{{ str_replace('Đường', '', buyList.name) }}</td>
								<td>{{ buyList.landPrice.value }} <span class="percent-medium {{ buyList.landPrice.isUp ? 'up' : (buyList.landPrice.compare === '0%' ? 'up' : 'down') }}">{{ buyList.landPrice.compare }} <i class="icon-arrow-9"></i></span></td>
								<td>{{ buyList.facadePrice.value }} <span class="percent-medium {{ buyList.facadePrice.isUp ? 'up' : (buyList.facadePrice.compare === '0%' ? 'up' : 'down') }}">{{ buyList.facadePrice.compare }} <i class="icon-arrow-9"></i></span></td>
								<td>{{ buyList.alleyPrice.value }} <span class="percent-medium {{ buyList.alleyPrice.isUp ? 'up' : (buyList.alleyPrice.compare === '0%' ? 'up' : 'down') }}">{{ buyList.alleyPrice.compare }} <i class="icon-arrow-9"></i></span></td>
								<td>{{ buyList.apartmentPrice.value }} <span class="percent-medium {{ buyList.apartmentPrice.isUp ? 'up' : (buyList.apartmentPrice.compare === '0%' ? 'up' : 'down') }}">{{ buyList.apartmentPrice.compare }} <i class="icon-arrow-9"></i></span></td>
							</tr>
						{% endfor %}
					</tbody>
                </table>
            </div>
        </div>
    </div>

    <div class="col-lg-6">
        <div class="widget-content">
            <h3 class="ht">
                <span class="t1">THUÊ -</span> Loại BĐS / Giá trung bình
                <span class="dv">(Ngàn VNĐ/m2)</span>
            </h3>
            <div class="table-responsive">
                <table class="datatable table table-1 width-2" id="bl-rent-aver">
					<thead>
						<tr>
							{% if (pageSEO.onlyCity) %}
							<th class="c1">Quận</th>
							{% else %}
							<th class="c1">Đường</th>
							{% endif %}
                            <th class="c3">Nhà mặt tiền</th>
                            <th class="c4">Nhà hẻm</th>
                            <th class="c5">Căn hộ</th>
                        </tr>
					</thead>
					<tbody>
                        {% for index, rentList in averageRents %}
                            <tr>
                                <td class="title-name-aver">{{ str_replace('Đường', '', rentList.name) }}</td>
                                <td>{{ rentList.facadePrice.value }} <span class="percent-medium {{ rentList.facadePrice.isUp ? 'up' : (rentList.facadePrice.compare === '0%' ? 'up' : 'down') }}">{{ rentList.facadePrice.compare }} <i class="icon-arrow-9"></i></span></td>
                                <td>{{ rentList.alleyPrice.value }} <span class="percent-medium {{ rentList.alleyPrice.isUp ? 'up' : (rentList.alleyPrice.compare === '0%' ? 'up' : 'down') }}">{{ rentList.alleyPrice.compare }} <i class="icon-arrow-9"></i></span></td>
                                <td>{{ rentList.apartmentPrice.value }} <span class="percent-medium {{ rentList.apartmentPrice.isUp ? 'up' : (rentList.apartmentPrice.compare === '0%' ? 'up' : 'down') }}">{{ rentList.apartmentPrice.compare }} <i class="icon-arrow-9"></i></span></td>
                            </tr>
                        {% endfor %}
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>