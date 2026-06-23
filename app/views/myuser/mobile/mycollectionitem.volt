<div class="bl-listings media"  data-item='{{ item|json_encode }}'>
	<div class="bl-inline col-40">
		<a href="/bo-suu-tap/chi-tiet/{{ item.basketId }}" class="view-detail" >
			<img src="{{ item.photo }}" onerror="this.src='/assets/images/collection-no-img.jpg'" alt="vietnamgroove"/>
		</a>
	</div>
	<div class="bl-inline col-60 div-info-listing">
        <h4 class="title-listing"><a href="/bo-suu-tap/chi-tiet/{{ item.basketId }}">{{ item.basketName }}</a></h4>
		<p class="p-posted">BĐS: <span>{{ item.numberOfListings }}</span></p>
        {% if(item.countLiveListings > 0) %}
            <button class="btn-register btn-popup-booking" data-ids="{{ item.listingIdsStr }}" data-items="{{ item.countLiveListings }}">Đặt lịch xem</button>
        {% endif %}
		<div class="bl-button-group">
			{% if(item.numberOfListings > 0) %}
                <button class="btn btn-share" onclick="openModal('#popup-shared-collection', '{{ item.link }}', '/bo-suu-tap/chi-tiet/{{ item.basketId }}');return false;"></button>
            {% endif %}
			<button class="btn btn-edit"></button>
			<button class="btn btn-recycle"></button>
		</div>
	</div>
</div>
