
<div class="bl-utilities entainment">
    <a class="amenity-sub-item" data-id="0"><img class="ic" width="20" height="20" data="0" src="/assets/modules/detail/images/all.svg"/>Tất cả</a>
    {% for amenity in amenities %}
    <!-- <a href=""><i class="ic ic-utilities-1"></i>{{amenity.typeName}}</a> -->
    <a class="amenity-sub-item" reference="{{amenity.typeId}}" data-id="{{amenity.typeId}}"><img class="ic" width="20" height="20" src="/assets/modules/landingpages-mkt/pricing/pc/icons-maps/{{amenity.icon}}"/>{{amenity.typeName}}</a>
    {% endfor %}
</div>