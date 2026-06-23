<div class="group-item mb-10">

	<div class="group-tag">
		<div class="">
			<div class="item secw ">
				<h4 class="title">
					<a href="{{ renderListingLink(buy_rent) }}">{{ buy_rent.title|default('--') }}</a>
				</h4>
				<div class="wcontent">
					<a href="{{ renderListingLink(buy_rent) }}" class="img tRes">
						<amp-img src="{{ buy_rent.photo.link }}" width="100" height="100" layout="responsive" alt="{{ buy_rent.title|default('--') }}"></amp-img>
						<span class="count">{{ buy_rent.numberOfPhoto }}
							hình</span>
					</a>
					<div class="divtext">
						<div class="imeta-2">
							<span>{{ buy_rent.formatPrice }}</span>
							<span>{{ buy_rent.formatSize }}</span>
							<div class="price2">{{buy_rent.formatUnitPrice}}</div>
						</div>
						<div class="imeta-3">
							<span>
								<i class="icon-compass"></i>
								<strong>{{ buy_rent.directionName }}</strong>
							</span>
						</div>
						<div class="imeta-3">
							<span>
								<i class="icon-bed"></i>
								<strong>{{buy_rent.bedRooms}}</strong>
							</span>
							<span>
								<i class="icon-tub"></i>
								<strong>{{buy_rent.bathRooms}}</strong>
							</span>
						</div>
						<div class="label">
							<span class="label-1">{{ buy_rent.listingTypeName }}</span>
						</div>
					</div>

				</div>
			</div>
		</div>
		<!-- <a href="02_list.php" class="viewall"><i class="icon-arrow-2"></i> </a> -->
	</div>

</div>
