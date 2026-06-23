<!-- search keys of search mobile -->
<a class="a-listing a-sort btnModal" data-modal="searchModal"><i class="ic ic-sort"></i>Sort</a>
<div class="sa-listing">
    {% if(responeSearchBarKeys.listingTypeName) %}
        <a class="a-listing">{{ responeSearchBarKeys.listingTypeName }}</a>
    {% endif %}
    {% if(responeSearchBarKeys.propertyTypeName) %}
        <a class="a-listing">{{ responeSearchBarKeys.propertyTypeName }}</a>
    {% endif %}
    {% if(responeSearchBarKeys.districtName) %}
        <a class="a-listing">{{ responeSearchBarKeys.districtName }}</a>
    {% endif %}
    {% if(responeSearchBarKeys.wardName) %}
        <a class="a-listing">{{ responeSearchBarKeys.wardName }}</a>
    {% endif %}
    {% if(responeSearchBarKeys.streetName) %}
        <a class="a-listing">{{ responeSearchBarKeys.streetName }}</a>
    {% endif %}
    {% if(responeSearchBarKeys.price) %}
        <a class="a-listing">{{ responeSearchBarKeys.price }}</a>
    {% endif %}
    {% if(responeSearchBarKeys.unitPrice) %}
        <a class="a-listing">{{ responeSearchBarKeys.unitPrice }}</a>
    {% endif %}
    {% if(responeSearchBarKeys.size) %}
        <a class="a-listing">{{ responeSearchBarKeys.size }}</a>
    {% endif %}
    {% if(responeSearchBarKeys.directionName) %}
        <a class="a-listing">{{ responeSearchBarKeys.directionName }}</a>
    {% endif %}
    {% if(responeSearchBarKeys.statusListingName) %}
        <a class="a-listing">{{ responeSearchBarKeys.statusListingName }}</a>
    {% endif %}
    {% if(responeSearchBarKeys.statusProjectProgressName) %}
        <a class="a-listing">{{ responeSearchBarKeys.statusProjectProgressName }}</a>
    {% endif %}
    {% if(responeSearchBarKeys.bedRoom) %}
        <a class="a-listing">{{ responeSearchBarKeys.bedRoom }} phòng ngủ</a>
    {% endif %}
    {% if(responeSearchBarKeys.bathRoom) %}
        <a class="a-listing">{{ responeSearchBarKeys.bathRoom }} phòng tắm</a>
    {% endif %}
    {% if(responeSearchBarKeys.floor) %}
        <a class="a-listing">{{ responeSearchBarKeys.floor }} tầng</a>
    {% endif %}
    {% if(responeSearchBarKeys.yearBuilt) %}
        <a class="a-listing">Năm: {{ responeSearchBarKeys.yearBuilt }}</a>
    {% endif %}
    {% if(responeSearchBarKeys.virtual) %}
        <a class="a-listing">3D Tour</a>
    {% endif %}
    {% if(responeSearchBarKeys.isRoadFront) %}
        <a class="a-listing">{{ responeSearchBarKeys.isRoadFront == 1 ? 'Mặt tiền' : 'Hẻm' }}</a>
    {% endif %}
</div>