{% for listing in myListings %}
	<div class="media">
		<div class="media-left">
            {% if(listing.statusCode == 'LIVE' or listing.statusCode == 'HAS_TRADED') %}
                <a href="{{renderListingLink(listing)}}?useDefaultPhoto=false">
                    <img class="media-object" src="{{listing.photo.thumb375x250Link|default('/assets/images/listing-no-image.jpg')}}" alt="{{listing.photo.caption}}"/>
                </a>
            {% else %}
                <img class="media-object" src="{{listing.photo.thumb375x250Link|default('/assets/images/listing-no-image.jpg')}}" alt="{{listing.photo.caption}}"/>
            {% endif %}
			<div class="div-text">{{listing.statusName}}</div>
		</div>
		<div class="media-body">
            <h4 class="media-heading"><a href="{{renderListingLink(listing)}}?useDefaultPhoto=false">{{listing.title}}</a></h4>
            {% if(listing.isOwner) %}
                <div class="bl-isOwner">Chính chủ</div>
            {% endif %}
			<p class="p-price">{{listing.formatPrice}}</p>
			<p class="p-district">{{listing.districtName}}</p>
			<div class="bl-button-group">
				{% if(listing.statusCode == 'LIVE' or listing.statusCode == 'HAS_TRADED') %}
					<a class="btn btn-share" onclick="openModal('#popup-shared-detail', '{{ 'https://vietnamgroove.vn' ~ renderListingLink(listing)}}', '{{ renderListingLink(listing)}}');return false;"></a>
				{% endif %}
			</div>
		</div>
	</div>
{% endfor %}