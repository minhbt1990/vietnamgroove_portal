<div class="col-12 col-sm-6 col-md-6 col-lg-4 c-row-list1__card1 quickview-wrapper efch ef-img-b">
	<div class="content1">
		<div class="box1 btn-modal">
			<div class="c-row-list1__img1 tRes_68" data-id="{{ listing.listingId }}"
				onclick="getListingDetailModal(event);">
				<img src="{{ listing.photo.link }}" alt="img" />
			</div>

			<div class="box1__item1">
				<ul>
					<li>
						<i><img src="/assets/landing-pages/fast/images/compass.svg" alt=""></i>
						<span>{{ listing.directionName }}</span>
					</li>

					<li>
						<i class="icon icon-ruler"></i>
						<span>{{ listing.formatSize }}</span>
					</li>

					<li>
						<i class="icon icon-furniture"></i>
						<span>{{ listing.bedRooms }}</span>
					</li>

					<li>
						<i class="icon icon-bathroom"></i>
						<span>{{ listing.bathRooms }}</span>
					</li>
				</ul>
			</div>
			<div class="btn-quickview">
				<img class="icon1" src="/assets/landing-pages/fast/images/property.png" alt="property"
					data-id="{{ listing.listingId }}" onclick="getListingDetailModal(event);">
			</div>
		</div>


		<div class="info1">
			<h4 class="info1__title1 btn-modal" data-id="{{ listing.listingId }}"
				onclick="getListingDetailModal(event);">
				{{ listing.title }}
			</h4>

			<div class="info1__box1">
				<p>
					{{ listing.streetName }}, {{ listing.wardName }}, {{ listing.districtName }}, {{ listing.cityName }}
				</p>
			</div>

			<div class="info1__box2">
				<p class="info1__price">Giá <strong>{{ listing.formatPrice }}</strong></p>
				<a class="c-btn1 btn-modal" 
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