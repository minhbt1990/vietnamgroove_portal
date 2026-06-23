<div class="active">
    <div class="tab-inner">
        {% for amenity in amenities %}
        <div class="bl-content-item panel panel-default">

            <div class="panel-heading bl-title" role="tab" id="heading-{{amenity.typeId}}" style="padding-bottom: 10px;">
                <span role="button" data-toggle="collapse" data-parent="#accordion" href=".collapse-{{amenity.typeId}}" aria-expanded="true" aria-controls="collapse-{{amenity.typeId}}">
                    <img class="ic" width="30" height="30" src="/assets/modules/landingpages-mkt/pricing/pc/icons-maps/{{amenity.icon}}"/>  {{amenity.typeName}}
                </span>
            </div>

            <div id="" class="bl-detail panel-collapse collapse out collapse-{{amenity.typeId}}" role="tabpanel" aria-labelledby="heading-{{amenity.typeId}}">
              <div class="panel-body bl-detail">
                <ul>
                    {% for index, item in amenity.list %}
                    <li>
                        <p class="p-name amenity-sub-item" data-id="{{item.amenityId}}">{{item.name}}</p>
                    </li>
                    {% endfor %}
                </ul>
              </div>
            </div>
        </div>
        {% endfor  %}
    </div> 
</div>