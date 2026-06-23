<div class="list-layout-0 owl-carousel s-nav nav-2" data-res="4,3,2,1" paramowl="margin=10">
    {% for listing in listings %}
        <div class="item">
            <a href="{{ renderListingLink(listing) }}" class="img tRes_82">
                <img class="owl-lazy" data-src="{{ listing.photo.link }}" alt="{{ listing.title }}">
                {% if(listing.is360 is defined and listing.is360) %}
                    <span class="i360 icon-i360"></span>
                {% endif %}
                <span class="count">{{ listing.numberOfPhoto }} hình</span>
            </a>
            <div class="divtext">
                <a href="{{ renderListingLink(listing) }}" class="title">{{ listing.title|default("--") }}</a>
                <a href="{{ renderListingLink(listing) }}">
                    <div class="imeta-1">
                        {{ listing.wardName }}, {{ listing.districtName }}
                    </div>
                    <div class="imeta-3">
						<span><i class="icon-compass"></i> <strong>{{ listing.directionName }}</strong></span>
						<span><i class="icon-bed"></i> <strong>{{ listing.bedRooms }}</strong></span>
						<span><i class="icon-tub"></i> <strong>{{ listing.bathRooms }}</strong></span>
					</div>
                    <div class="label">
                        {% if (listing.stampType == 1 and listing.listingTypeId == 2) %}
                            <span class="label-2">Đã thuê</span>
                        {% elseif (listing.stampType == 1 and listing.listingTypeId == 1) %}
                            <span class="label-2">Đã bán</span>
                        {% else %}
                            <span class="label-1">{{ (listing.listingTypeId == 1) ? 'Bán' : 'Thuê' }}</span>
                        {% endif %}
						<div class="price2">{{ listing.formatUnitPrice }}</div>
					</div>
					<div class="wprice">
						<div class="imeta-2">
							<span>{{ listing.formatPrice }}</span>
                            <span>{{ listing.formatSize }}</span>
                        </div>
                        <div link="{{renderListingLink(listing)}}" 
                        listingid="{{listing.listingId}}" 
                        listingTypeId="{{ listing.listingTypeId }}" 
                        propertyTypeName="{{ listing.propertyTypeName }}"
                        price="{{ listing.priceVnd }}" bathroom="{{ listing.bathRooms }}" 
                        bedroom="{{ listing.bedRooms }}" stamptype="{{ listing.stampType }}" 
                        neighborhood="{{ listing.districtName }}"
                        object='{"id":{{listing.listingId}} }' 
                        class="btnlike 
                        {{ listing.stampType == 1 ? 'hidden' : '' }}
                        {{in_array(listing.listingId, cartFav) ? 'active' : '' }} save-listing save-listing-{{listing.listingId}}">
                            <span><i class="icon-like-1"></i></span>
                        </div>
					</div>
					
					{% if(listing.projectId != null) %}
						<div class="group">
							<a href="{{ renderLinkProject(listing) }}"> Dự án : <span class="cl1 w5">{{ listing.projectName }}</span></a>
						</div>
						<div class="imeta-3">
							<span>
								<a href="{{ renderLinkSearchProject(1, listing) }}">
									Bán: <strong class="cl1">{{ listing.numberOfListingForSale|default(0) }}</strong>
								</a> -
								<a href="{{ renderLinkSearchProject(2, listing) }}">
									Thuê: <strong class="cl1">{{ listing.numberOfListingForRent|default(0) }}</strong>
								</a>
							</span>
						</div>
					{% endif %}
                </a>
            </div>
            <a href="{{ renderListingLink(listing) }}">
                {% if (listing.stampType == 5) %}
                    <div class="special"> <span>Đặc biệt</span> </div>
                {% elseif (listing.stampType == 1 and listing.listingTypeId == 2) %}
                    <div class="special"> <span>Đã thuê</span> </div>
                {% elseif (listing.stampType == 1 and listing.listingTypeId == 1) %}
                    <div class="special"> <span>Đã bán</span> </div>
                {% endif %}
            </a>
        </div>
    {% endfor %}
</div>