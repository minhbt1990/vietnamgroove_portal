{% for index, item_fav in favList %}
	<div class="col-md-4">
		<div class="item-listing item-status">
			<div class="bl-img">
				<a href="{{renderListingLink(item_fav)}}" class="img">
					<img src="{{ item_fav.photos[0].link }}" onerror="this.src='/assets/images/listing-no-image.jpg'" alt="{{item_fav.title}}"/>
				</a>
				<div class="bl-floating-img">
					<span class="span-liked">
						<i class="ic ic-like active"></i>
					</span>
				</div>
			</div>
			<div class="bl-info">
				<div class="bl-status">
					<span class="span-status sell">{{ (item_fav.listingTypeId == 2) ? 'Thuê' : 'Bán' }}</span>
                    {% if item_fav.stampType == 6 or item_fav.stampType == 5  %}
                        <span class="span-status verified tooltip-stamtype">Đã xác thực</span>
                    {% elseif (item_fav.stampType == 7) %}
                        <span class="span-status verifying tooltip-stamtype">Đang xác thực</span>
                    {% endif %}
				</div>
				<div class="bl-info-listing">
					<a target="_blank" href="{{ renderListingLink(item_fav) }}">
						<h2 class="h3-title-price">{{ item_fav.formatPrice }}{{ item_fav.listingTypeId == 2 ? '/tháng' : '' }} 
                            {% if (item_fav.listingTypeId == 1) %}
                                <span>{{ item_fav.formatUnitPrice }}</span>
                            {% endif %}
                        </h2>
						<p class="p-info-listing">{{ item_fav.title|default("--") }}</p>
						<p class="p-location"> <i class="ic ic-address"></i> {{ str_replace('Đường','Đ.',item_fav.streetName) }}, {{ item_fav.wardShortName }}, {{ item_fav.districtShortName }} </p>
						<div class="bl-tilities">
							<span><i class="ic ic-bath"></i>{{ item_fav.bathRooms|default("--") }}&nbsp;</span>
                            <span><i class="ic ic-bed"></i>{{ item_fav.bedRooms|default("--") }}&nbsp;</span>
                            <span><i class="ic ic-acreage"></i>{{ item_fav.formatSize|default("--") }}</span>
                            <span><i class="ic ic-compass"></i>{{ item_fav.directionName|default("--") }}</span>
						</div>
					</a>
					{% if(item_fav.projectId != null) %}
                        <div class="bl-project">
                            <a href="{{ renderLinkProject(item_fav) }}">{{ item_fav.projectName }}</a>
                        </div>
                    {% endif %}
				</div>
                {% if(item_fav.latestSchedule) %}
                    <p class="set-calendar">
                        <span style="display: none;">Rất tiếc! Bạn đã bỏ lỡ BĐS này.</span>
                        <span style="display: none;" class="col-orange">Sắp bỏ lỡ. Đặt lịch xem ngay.</span>
                        <span>Đặt lịch xem - {{ date('d/m/Y H:i', item_fav.latestSchedule/1000) }}</span>
                    </p>
                {% endif %}
                <div class="dropdown dropdown-collection">
                    <button class="btn btn-default dropdown-toggle" type="button" id="dropdown-collection" data-toggle="dropdown" aria-haspopup="true" aria-expanded="true"><i class="ic-collection"></i></button>
                    <div class="dropdown-menu" aria-labelledby="dropdown-collection">
                        <ul>
                            <li>
                                <i class="ic ic-register"></i> Đăng kí xem nhà
                            </li>
                            <li>
                                <i class="ic ic-add"></i> Thêm vào bộ sưu tập
                            </li>
                            <li>
                                <i class="ic ic-share"></i> Chia sẻ BĐS
                            </li>
                        </ul>
                    </div>
                </div>
			</div>
		</div>
	</div>
{% endfor %}
