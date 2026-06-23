<div class="group-tag">
    <div class="item">
        <div class="wcontent">
        <a href="{{renderListingLink(listing)}}{{tracking is defined ? tracking : null}}" class="img tRes_83">
            <img class="lazy-hidden" data-lazy-type="image" data-lazy-src="{{ listing.photo.link|default("/assets/images/listing-no-image.jpg") }}" alt="{{ listing.title }}">
            {% if(listing.vrLink <> null) %}
                <button class="button-3D"><i class="ic ic-3d"></i>3D Tour</button>
            {% endif %}
            <span class="count">{{ listing.numberOfPhoto }} hình</span>
        </a>  
        <div class="divtext title-divtext">
            <h3><a href="{{renderListingLink(listing)}}" class="title" listingid="{{ listing.listingId }}">{{ listing.title }}</a></h3>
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
			</div>
            <div class="imeta-2">
				{% if listing.listingTypeId === 2 %}
                <span>{{ listing.formatPrice }}/ tháng</span>
				{% else %}
                <span>{{ listing.formatPrice }}</span>
				{% endif %}
				<span>{{ listing.formatSize }}</span>
				<div class="price2">{{ listing.formatUnitPrice }}</div>
            </div>              
        </div>
        </div>
        <div class="wlike">
        <div onClick="bindCartAjax(this);"  link="{{renderListingLink(listing)}}"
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
            <i class="icon-like-1"></i>
        </div>
        </div>
    </div>
</div>