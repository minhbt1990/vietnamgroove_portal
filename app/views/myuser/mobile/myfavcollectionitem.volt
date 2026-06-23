{% for index, item_fav in favList %}
	<div class="media" data-item='{{item_fav|json_encode}}'>
	<div class="row">
		<div class="col-md-4">
			<a href="{{renderListingLink(item_fav)}}?useDefaultPhoto=false">
				<img class="media-object img-responsive" src="{{item_fav.photos[0].link}}" onerror="this.src='/assets/images/listing-no-image.jpg'" alt="{{item_fav.title}}"/>
			</a>
		</div>
		<div class="col-md-8">
			<h4 class="media-heading">{{item_fav.title}}</h4>
			<p class="p-price">{{item_fav.formatPrice}}</p>
			<p class="p-district">{{item_fav.districtName}}</p>
			<div class="bl-button-group">
				<button class="btn btn-share"></button>
				<button class="btn btn-edit" listingid="{{ item.rlistingId }}"></button>
				<button class="btn btn-recycle btn-delete-fav"></button>
			</div>
			{% if(item_fav.listingTypeId ==1) %}
				<div class="div-type sell">Bán</div>
			{% else %}
				<div class="div-type lease">Cho thuê</div>
			{% endif %}
		</div>
	</div>
</div>
{% endfor %}