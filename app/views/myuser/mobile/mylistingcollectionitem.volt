{% for index, item_fav in listings.list %}
	<div class="media" data-item='{{item_fav|json_encode}}'>
		<div class="row">
		<div class="col-md-4">
			<a href="#">
				<img class="media-object img-responsive" src="{{item_fav.photo.link}}" onerror="this.src='/assets/images/version-4/img-listing-2.jpg'" alt="{{item_fav.title}}"/>
			</a>
			<div class="div-text hidden">
				<p>Hoa hồng</p>
				<p class="p-rose">4.8 %</p>
			</div>
		</div>
		<div class="col-md-8">
			<h4 class="media-heading">{{item_fav.title}}</h4>
			<p class="p-price">{{item_fav.formatPrice}}</p>
			<p class="p-district">{{item_fav.districtName}}</p>
			<div class="bl-button-group">
				<button class="btn btn-share"></button>
				<button class="btn btn-edit"></button>
				<button class="btn btn-recycle btn-delete-listing"></button>
			</div>
			<p class="p-set-calendar">Đặt lịch xem - 20/12/2018 08:45 am</p>
			{% if(item_fav.listingTypeId ==1) %}
				<div class="div-type sell">Bán</div>
			{% else %}
				<div class="div-type lease">Cho thuê</div>
			{% endif %}
		</div>
	</div>
	</div>
{% endfor %}