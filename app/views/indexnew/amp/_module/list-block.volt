<div class="item secw is-feature">
	<h2 class="title">
		<a href="{{ renderListingLink(listing) }}">{{ listing.title|default("--") }}</a>
	</h2>
	<div class="imeta-1">
		<span>{{ listing.districtName }}</span>
		<span>{{ listing.cityName }}</span>
	</div>
	<a href="{{ renderListingLink(listing) }}">
		<div class="wcontent">
			<div class="img tRes">
				<amp-img src="{{ listing.photo.link }}" width="100" height="100" layout="responsive" alt="{{ listing.title|default("--") }}"></amp-img>
				{% if (listing.is360 is defined and listing.is360) %}
					<span class="i360 icon-i360"></span>
				{% endif %}
				<span class="count">{{ listing.numberOfPhoto }} hình</span>
			</div>
			<div class="divtext">
				<div class="imeta-2">
					<span>{{ listing.formatPrice }}</span>
					<span>{{ listing.formatSize }}</span>
					<div class="price2">{{listing.formatUnitPrice}}</div>
				</div>
				<div class="imeta-3">
					<span>
						<i class="icon-compass"></i>
						<strong>{{ listing.directionName }}</strong>
					</span>
				</div>
				<div class="imeta-3">
					<span>
						<i class="icon-bed"></i>
						<strong>{{ listing.bedRooms }}</strong>
					</span>
					<span>
						<i class="icon-tub"></i>
						<strong>{{ listing.bathRooms }}</strong>
					</span>
				</div>
				<div class="labels">
					<span class="label-1">{{ listing.listingTypeId == 1 ? 'Bán' : 'Cho thuê' }}</span>
				</div>
			</div>
		</div>
	</a>

	{% if (listing.projectId != null) %}
		<div class="group">
			<a href="{{ renderLinkProject(listing) }}">
				Dự án :
				<span class="cl1">{{ listing.projectName }}</span>
			</a>
			{% if (listing.listingTypeId == 1) %}
				<br/>
				<a href="{{ renderLinkSearchProject(1, listing) }}">
					Bán:
					<strong class="cl1">{{ listing.numberOfListingForSale|default(0) }}</strong>
				</a>
			{% else %}
				<br/>
				<a href="{{ renderLinkSearchProject(2, listing) }}">
					Thuê:
					<strong class="cl1">{{ listing.numberOfListingForRent|default(0) }}</strong>
				</a>
			{% endif %}
		</div>
	{% endif %}

	{% if (listing.stampType == 5) %}
		<div class="special">
			<span>Đặc biệt</span>
		</div>
	{% elseif (listing.stampType == 1 and listing.listingTypeId == 2) %}
		<div class="special">
			<span>Đã thuê</span>
		</div>
	{% elseif (listing.stampType == 1 and listing.listingTypeId == 1) %}
		<div class="special">
			<span>Đã bán</span>
		</div>
	{% endif %}
</div>
