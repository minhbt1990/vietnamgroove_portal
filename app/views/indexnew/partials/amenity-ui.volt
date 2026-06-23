<div class="tab-content entry-content" style="display: block;">
    <div class="row">
        <div class="col-md-5 col-utilities area">
            <div class="cttab-v1">
                <div class="tab-menu">
                    {% for amenity in amennities_groups %}
                        <div class="item amenity-item" reference="{{amenity.typeId}}" data-id="{{ amenity.typeId }}">
                            <span class="">{{ amenity.nameBr }}</span>
                        </div>
                    {% endfor %}
                </div>
                <div class="tab-content" id="list-sub-amenities">
                </div>
            </div>
        </div>
        <div class="col-md-7 col-map">
            <div class="bl-map">
                <div id="map" style="height: 100%;"></div>
            </div>
        </div>
    </div>
</div>