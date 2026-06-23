<div class="tab-content entry-content" style="display: block;">
    <div class="bl-shadow">
        <div class="bl-info-utilities">
            <div class="dropdown dropdown-sort sort">
                <button class="btn-select dropdown-toggle" type="button" id="dropdown-sort-menu-2" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">Giải trí và mua sắm</button>
                <div class="dropdown-menu" aria-labelledby="dropdown-sort-menu">
                    <ul class="ul-check-radio i-radio">
                            {% for amenity in amennities_groups %}
                            <li class="amenity-item" data-id="{{ amenity.typeId }}">
                                <input type="radio" name="sort-utilities">
                                <label reference="{{amenity.typeId}}" for="sort-utilities1" data-id="{{ amenity.typeId }}">{{ amenity.name }}</label>
                            </li>
                            {% endfor %}
                    </ul>
                </div>
            </div>
            <div id="list-sub-amenities">
            </div>
        </div>
        <div class="bl-map">
            <div id="map" style="height: 100%;"></div>
        </div>
    </div>
</div>