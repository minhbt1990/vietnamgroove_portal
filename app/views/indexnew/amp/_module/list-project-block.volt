<div class="group-item mb-10">
	<div class="item t-item secw ">
		<h2 class="title ">
			<a href="{{ renderLinkProject(listing) }}">{{ listing.projectName|default("--") }}</a>
		</h2>
		<div class="imeta-1">{{ listing.address }}</div>
		<div class="wcontent">
			<a class="img tRes" href="{{ renderLinkProject(listing) }}">
				<amp-img src="{{ listing.photo.link ? listing.photo.link : '/assets/amp/images/blank.png' }}" width="100" height="100" layout="responsive" alt="{{ listing.projectName|default('--') }}"></amp-img>
				<span class="count">{{ listing.numberOfPhoto }}
					hình</span>
			</a>
			<div class="divtext">

				<div class="imeta-3">
					<span>Quy mô:
						<strong>{{ listing.numberOfBlocks }}</strong>
						block,
						<strong>{{ listing.numberOfUnits }}</strong>
						căn hộ</span>
				</div>
				<div class="imeta-3">
					<span>Năm xây dựng:
						<strong>{{ listing.yearBuilt }}</strong>
					</span>
				</div>
				<div class="imeta-3">
					<span>Giá từ:
						<strong class="cl1">{{ listing.formatPrice }}</strong>
					</div>
					<div class="imeta-3">
						<span>Bán:
							<strong class="cl1">{{ listing.numberOfListingForSale|default(0) }}</strong>
							- Thuê:
							<strong class="cl1">{{ listing.numberOfListingForRent|default(0) }}</strong>
						</span>
					</div>
					<div class="imeta-3">
						<span>Tiến độ:
							<strong>{{ listing.statusName }}</strong>
						</span>
					</div>
				</div>

			</div>

		</div>
		<!-- listing of rent -->
		{% if (listing.listingsForRent|length > 0) %}
			<div class="group-tag">
				<amp-carousel height="180" layout="fixed-height" autoplay type="slides">
					{% for index, rentListing in listing.listingsForRent %}
						<div class="item secw ">
							<h3 class="title ">
								<a href="{{ renderListingLink(rentListing) }}">{{ rentListing.title|default("--") }}</a>
							</h3>

							<div class="wcontent">
								<a href="{{ renderListingLink(rentListing) }}" class="img tRes">
									<amp-img src="{{ rentListing.photo.link }}" width="100" height="100" layout="responsive" alt="{{ rentListing.title|default('--') }}"></amp-img>
									{% if (rentListing.is360) %}
										<span class="i360 icon-i360"></span>
									{% endif %}
									<span class="count">{{ rentListing.numberOfPhoto }}
										hình</span>
								</a>
								<div class="divtext">
									<div class="imeta-2">
										<span>{{ rentListing.formatPrice }}</span>
										<span>{{ rentListing.formatSize }}</span>
										<div class="price2">{{rentListing.formatUnitPrice}}</div>
									</div>
									<div class="imeta-3">
										<span>
											<i class="icon-compass"></i>
											<strong>{{ rentListing.directionName }}</strong>
										</span>
									</div>
									<div class="imeta-3">
										<span>
											<i class="icon-bed"></i>
											<strong>{{ rentListing.bedRooms }}</strong>
										</span>
										<span>
											<i class="icon-tub"></i>
											<strong>{{ rentListing.bathRooms }}</strong>
										</span>
									</div>
									<div class="label">
										<span class="label-1">{{ rentListing.listingTypeId == 1 ? 'Bán' : 'Cho thuê' }}</span>
										<!-- <span class="label-2">Đã thẩm định</span> -->
									</div>
								</div>

							</div>
						</div>
					{% endfor %}
				</amp-carousel>
				
			</div>
		{% endif %}
		<!-- listing of sale -->
		{% if (listing.listingsForSale|length > 0) %}
			<div class="group-tag">
				<amp-carousel height="180" layout="fixed-height" autoplay type="slides">
					{% for index, saleListing in listing.listingsForSale %}
						<div class="item secw ">
							<h3 class="title ">
								<a href="{{ renderListingLink(saleListing) }}">{{ saleListing.title|default("--") }}</a>
							</h3>
							<div class="wcontent">
								<a href="{{ renderListingLink(saleListing) }}" class="img tRes">
									<amp-img src="{{ saleListing.photo.link }}" width="100" height="100" layout="responsive" alt="{{ saleListing.title|default('--') }}"></amp-img>
									<span class="count">{{ saleListing.numberOfPhoto }}
										hình</span>
								</a>
								<div class="divtext">
									<div class="imeta-2">
										<span>{{ saleListing.formatPrice }}</span>
										<span>{{ saleListing.formatSize }}</span>
										<div class="price2">{{listing.formatUnitPrice}}</div>
									</div>
									<div class="imeta-3">
										<span>
											<i class="icon-compass"></i>
											<strong>{{ saleListing.directionName }}</strong>
										</span>
									</div>
									<div class="imeta-3">
										<span>
											<i class="icon-bed"></i>
											<strong>{{ saleListing.bedRooms }}</strong>
										</span>
										<span>
											<i class="icon-tub"></i>
											<strong>{{ saleListing.bathRooms }}</strong>
										</span>
									</div>
									<div class="label">
										<span class="label-1">{{ saleListing.listingTypeId == 1 ? 'Bán' : 'Cho thuê' }}</span>
									</div>
								</div>

							</div>
						</div>
					{% endfor %}
				</amp-carousel>
				
			</div>
		{% endif %}
	</div>
