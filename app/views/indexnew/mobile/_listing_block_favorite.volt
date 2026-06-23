<div class="item secw listingId bl-listing-{{ listing.listingId }}" data-id="{{ listing.listingId }}" 
    data-link="{{renderListingLink(listing)}}">
    <h4 class="title"><a href="{{renderListingLink(listing)}}" >{{ listing.title }}</a></h4>
    <div class="imeta-1">
        <span>{{ listing.districtName }}</span>
        <span>{{ listing.cityName }}</span>
        <input link="{{renderListingLink(listing)}}" 
               listingid="{{listing.listingId}}" 
               id="checkbox{{listing.listingId}}" 
               type="checkbox" 
               class="checkboxListing {{ type == 'love' ? 'select' : '' }} hidden" 
               checked="checked" datalayerid="dataLayerMarketing{{listing.listingId}}"/>
        <label for="checkbox{{listing.listingId}}"  class="bl-check active ck_choose_listing"></label>
    </div>

    <div class="wcontent">
        <a href="{{renderListingLink(listing)}}" class="img tRes">
            <img class="lazy-hidden" data-lazy-type="image" 
            data-lazy-src="{{ listing.photos[0].link|default("/assets/images/listing-no-image.jpg")  }}"
            alt="{{ listing.photo.caption|default("vietnamgroove ảnh mặc định")  }}" onerror="this.src='/assets/images/listing-no-image.jpg'">
            {% if(listing.is360 is defined and listing.is360) %}
                <span class="i360 icon-i360"></span>
            {% endif %}
            <?php 
                $allImages = $listing->photos;
                if(!empty($user)){
                    if(!empty($listing->photoGcns)){
                        $allImages = array_merge($listing->photos, $listing->photoGcns);
                    }
                }
            ?>
            <span class="count">{{ allImages|length }} hình</span>
        </a>
        <div class="divtext">
            <div class="imeta-2">
                <span>{{ listing.formatPrice }}</span>
                <span>{{ listing.formatSize|default("--")}}</span>
            </div>   
            <div class="imeta-3">
                <span><i class="icon-compass"></i> 
                    {{ listing.directionName }}
                </span>
            </div>
            <div class="imeta-3">
                <span><i class="icon-bed"></i> <strong>{{ listing.bedRooms|default("--") }}</strong> </span>
                <span><i class="icon-tub"></i> <strong>{{ listing.bathRooms|default("--") }}</strong> </span>
            </div>
            {% for item in cart.scheduled %}
                {% if listing.listingId == item.id and item.scheduleTime %}
                <div class="imeta-3">
                    <span>Đặt lịch xem - {{ date('d/m/Y H:i', item.scheduleTime/1000) }}
                    </span>
                </div>
                {% endif %}
            {% endfor %}
            <div class="label">
                <span class="label-1">{{ (listing.listingTypeId === 1) ? 'Bán' : 'Thuê' }}</span>
            </div>      
            <div class="price2">{{ listing.formatUnitPrice }}</div>
        </div>
        <span class="btnlike active remove_wishlist remove_wishlist_{{listing.listingId}}" 
            listingid="{{ listing.listingId }}">
            <i class="icon-like-1"></i>
		</span>
	</div>
	
	{% if(listing.projectId != null) %}
	<div class="group">
		<a href="{{ renderLinkProject(listing) }}">
			Dự án : <span class="cl1">{{ listing.projectName }}</span>
		</a>
		<br />
		<a href="{{ renderLinkSearchProject(1, listing) }}">
			Bán: <strong class="cl1">{{ listing.numberOfListingForSale|default(0) }}</strong>
		</a> -
		<a href="{{ renderLinkSearchProject(2, listing) }}">
			Thuê: <strong class="cl1">{{ listing.numberOfListingForRent|default(0) }}</strong>
		</a>
	</div>
	{% endif %}

    {% if (listing.stampType == 5) %}
        <div class="special"> <span>Đặc biệt</span> </div>
    {% endif %}

</div>