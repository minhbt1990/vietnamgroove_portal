<div class="item secw ">
	<a href="{{ renderListingLink(same_project) }}" class="title">{{ same_project.title }}</a>
	<div class="imeta-1">
		<span>{{ same_project.districtName }}</span>
		<span>{{ same_project.cityName }}</span>
	</div>


	<div class="wcontent">
		<a href="{{ renderListingLink(same_project) }}" class="img tRes">
			<amp-img src="{{ same_project.photo.link }}" width="100" height="100" layout="responsive" alt=""></amp-img>
			<span class="count">{{ same_project.numberOfPhoto }}
				hình</span>
		</a>
		<div class="divtext">
			<div class="imeta-2">
				<span>{{ same_project.formatPrice }}</span>
				<span>{{ same_project.formatSize }}</span>
				<div class="price2">{{listing.formatUnitPrice}}</div>
			</div>
			<div class="imeta-3">
				<span>
					<i class="icon-compass"></i>
					<strong>{{ same_project.directionName|default('--') }}</strong>
				</span>
			</div>
			<div class="imeta-3">
				<span>
					<i class="icon-bed"></i>
					<strong>{{same_project.bedRooms|default('--')}}</strong>
				</span>
				<span>
					<i class="icon-tub"></i>
					<strong>{{same_project.bathRooms|default('--')}}</strong>
				</span>
			</div>
			<div class="label">
				<span class="label-1">{{ same_project.listingTypeName }}</span>
			</div>
		</div>
	</div>


</div>
