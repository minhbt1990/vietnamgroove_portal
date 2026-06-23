<div class="media" data-item='{{ item|json_encode }}'>
	<div class="row">
		<div class="col-md-4">
			<a href="/bo-suu-tap/chi-tiet/{{ item.basketId }}" class="view-detail">
				<img width="100%" class="img-responsive" src="{{ item.photo }}" onerror="this.src='/assets/images/collection-no-img.jpg'" alt="..."/>
			</a>
		</div>
		<div class="col-md-8">
            <h4 class="media-heading"><a href="/bo-suu-tap/chi-tiet/{{ item.basketId }}">{{ item.basketName }}</a></h4>
			<p class="p-posted">BĐS: <a href="/bo-suu-tap/chi-tiet/{{ item.basketId }}"><span>{{ item.numberOfListings }}</span></a></p>
			{% if(item.countLiveListings > 0) %}
                <button class="btn-register btn-popup-booking" data-ids="{{ item.listingIdsStr }}" data-items="{{ item.countLiveListings }}">Đăng ký xem nhà</button>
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
</div>
