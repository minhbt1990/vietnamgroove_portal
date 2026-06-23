<span class="close-modal"></span>
<div class="contentModal">
	<div class="innerModal news-single">
		<span class="close-modal"><i class="icon-close" aria-hidden="true"></i></span>

		<div class="row grid-space-0">
			<div class="col-12 col-md-5 c-row-list1__card1">
				<h4 class="info1__title1 hidden-md hidden-lg visible-xs">
					{{ listing.title }}
				</h4>
				<div class="hidden-md hidden-lg visible-xs label">
					<span class="label-1">{{ listing.listingTypeName }}</span>
                    {% if(listing.useRightTypeName) %}
                        <span class="label-1">{{ listing.useRightTypeName }}</span>
                    {% endif %}
					{% if listing.stampType == 6 or listing.stampType == 5 %}
                        <span class="label-2">Đã xác thực</span>
					{% elseif (listing.stampType == 7) %}
                        <span class="label-2">Đang xác thực</span>
					{% endif %}
					<span class="label-3">ID: {{ listing.listingId }}</span>
				</div>

				<div class="wrap-syn-owl">
					<div class="wrap-syn-1">
						<div class="syn-slider-1 owl-carousel style-arrow-2 s-loop s-nav_">
							{% for photo in listing.photos %}
                                <div class="item">
                                    <div class="tRes_70">
                                        <img src="{{ photo.thumb500x375Link }}" alt="feature Slide" />
                                    </div>
                                    <div class="box1__item1">
                                        <ul>
                                            <li>
                                                <i><img src="/assets/landing-pages/fast/images/compass.svg"></i>
                                                <span>{{ listing.directionName }}</span>
                                            </li>
                                            <li><i class="icon icon-ruler"></i><span>{{ listing.formatSize }}</span></li>
                                            <li><i class="icon icon-furniture"></i><span>{{ listing.bedRooms }}</span></li>
                                            <li><i class="icon icon-bathroom"></i><span>{{ listing.bathRooms }}</span></li>
                                        </ul>
                                    </div>
                                </div>
							{% endfor %}
						</div>
					</div>
					<div class="wrap-syn-2">
						<div class="syn-slider-2 owl-carousel s-nav_" data-res="5,4,3,3,2" data-margin="10,10,10,10,10"
							paramowl="dot=.custom-dot||nav=.custom-nav||in=slideInLeft||out=fadeOut||autospeed=2000||margin=10,10,10,10,10||arrows=icon-arrow-3||start=0">
							{% for photo in listing.photos %}
                                <div class="item">
                                    <div class="tRes_70">
                                        <img src="{{ photo.thumb375x250Link }}" alt="thumb-img" />
                                    </div>
                                </div>
							{% endfor %}
						</div>
					</div>
				</div>

				<ul class="listing-utility">
					<li>Chiều dài: {{ listing.sizeLength }}</li>
					<li>Hẻm: {{ listing.formatAlley }}</li>
					<li>Phòng ngủ: {{ listing.bedRooms }}</li>
					<li>Hướng: {{ listing.directionName }}</li>

					<li>Chiều rộng: {{ listing.sizeWidth }}</li>
					<li>Tầng: {{ listing.formatNumberFloor }}</li>
					<li>Phòng tắm: {{ listing.bathRooms }}</li>
					<li>Giấy tờ: {{ listing.useRightTypeName }}</li>
				</ul>
			</div>
			<div class="col-12 col-md-7 prop-text">
				<h4 class="info1__title1 hidden-xs">{{ listing.title }}</h4>
				<div class="label hidden-xs">
					<span class="label-1">{{ listing.listingTypeName }}</span>
                    {% if(listing.useRightTypeName) %}
                        <span class="label-1">{{ listing.useRightTypeName }}</span>
                    {% endif %}
					{% if listing.stampType == 6 or listing.stampType == 5 %}
                        <span class="label-2">Đã xác thực</span>
					{% elseif (listing.stampType == 7) %}
                        <span class="label-2">Đang xác thực</span>
					{% endif %}
					<span class="label-3">ID: {{ listing.listingId }}</span>
				</div>

				<div class="description mb-25 readmore-block">
					<h5 class="title">Thông tin chi tiết</h5>
					<hr />
					{{ listing.description }}
				</div>
				<div class="info1__box2">
					<p class="info1__price">Giá <strong>{{ listing.formatPrice }} - {{ listing.formatSize }}</strong></p>
					<a class="c-btn1 btn-booking"
                        data-modal="popup" data-listing-link="{{ renderListingLink(listing) }}"
                        data-listing-id="{{ listing.listingId }}" data-listing-type-id="{{ listing.listingTypeId }}"
                        data-property-type-id="{{ listing.propertyTypeId }}" data-district-id="{{ listing.districtId }}"
                        data-price="{{ listing.priceVnd }}" data-property-type-name="{{ listing.propertyTypeName }}" 
                        data-district-name="{{ listing.districtName }}" data-stamp-type="{{ listing.stampType }}" 
                        data-bathroom="{{ listing.bathRooms }}" data-bedroom="{{ listing.bedRooms }}"
                        onclick="setBookingData(event,this);">
						Đặt lịch xem
					</a>
				</div>
			</div>
		</div>
	</div>
</div>