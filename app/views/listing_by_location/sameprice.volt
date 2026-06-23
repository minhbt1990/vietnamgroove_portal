<div class="bl-same-price">
    <div class="bl-title">
    	<h3 class="h3-title">CĂN HỘ CÙNG TẦM GIÁ</h3>
    	<button class="btn btn-allview">Xem tất cả</button>
    </div>
    <div class="row row-listing">
    	{% for index, listing in listings %}
            {% include "indexnew/_listing_block_layout_related.volt" %}
        {% endfor %}
    </div>
</div>