<div class="item secw ">
	<a href="{{ renderListingLink(same_price) }}" class="title">{{ same_price.title }}</a>
	<div class="imeta-1">
		<span>{{ same_price.districtName }}</span>
		<span>{{ same_price.cityName }}</span>
	</div>


	<div class="wcontent">
		<a href="{{ renderListingLink(same_price) }}" class="img tRes">
			<amp-img src="{{ same_price.photo.link }}" width="100" height="100" layout="responsive" alt=""></amp-img>
			<span class="count">{{ same_price.numberOfPhoto }}
				hình</span>
		</a>
		<div class="divtext">
			<div class="imeta-2">
				<span>{{ same_price.formatPrice }}</span>
				<span>{{ same_price.formatSize }}</span>
				<div class="price2">{{listing.formatUnitPrice}}</div>
			</div>
			<div class="imeta-3">
				<span>
					<i class="icon-compass"></i>
					<strong>{{ same_price.directionName|default('--') }}</strong>
				</span>
			</div>
			<div class="imeta-3">
				<span>
					<i class="icon-bed"></i>
					<strong>{{same_price.bedRooms|default('--')}}</strong>
				</span>
				<span>
					<i class="icon-tub"></i>
					<strong>{{same_price.bathRooms|default('--')}}</strong>
				</span>
			</div>
			<div class="label">
				<span class="label-1">{{ same_price.listingTypeName }}</span>
			</div>
		</div>
	</div>


</div>
