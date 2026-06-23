<div class="group-item mb-10">
    <div class="group-tag">
        <div paramowl="margin=0" >
            <div class="item secw">
                <h4 class="title"><a href="{{renderListingLink(listing)}}{{tracking}}" class="btn-share-id" listingid="{{ listing.listingId }}">{{ listing.title }}</a></h4>
                <div class="wcontent">
                    <a href="{{renderListingLink(listing)}}{{tracking}}" class="img tRes">
                        <img class="lazy-hidden" data-lazy-type="image" data-lazy-src="{{ listing.photo.link|default("/assets/images/listing-no-image.jpg") }}" alt="{{ listing.title }}">
                        {% if(listing.vrLink <> null) %}
                            <div class="bl-icons">
                                <span class="ic ic-3d"></span>
                            </div>
                        {% endif %}
                        <span class="count">{{ listing.numberOfPhoto }} hình</span>
                    </a>
                    <div class="divtext">
                        <div class="imeta-2">
                            {% if listing.listingTypeId === 2 %}
                                <span>{{ listing.formatPrice }}</span>
                            {% else %}
                                <span>{{ listing.formatPrice }}</span>
                            {% endif %}
                            <span>{{ listing.formatSize }}</span>
                        </div>
                        <div class="imeta-3">
                            <span><i class="icon-compass"></i> <strong>{{ listing.directionName }}</strong></span>
                        </div>   
                        <div class="imeta-3">
                            <span><i class="icon-bed"></i> <strong>{{ listing.bedRooms }}</strong> </span>
                            <span><i class="icon-tub"></i> <strong>{{ listing.bathRooms }}</strong> </span>
                        </div>
                        <div class="label">
                            {% if (listing.stampType == 1 and listing.listingTypeId == 2) %}
                                <span class="label-2">Đã thuê</span>
                            {% elseif (listing.stampType == 1 and listing.listingTypeId == 1) %}
                                <span class="label-2">Đã bán</span>
                            {% else %}
                                <span class="label-1">{{ (listing.listingTypeId == 1) ? 'Bán' : 'Thuê' }}</span>
                            {% endif %}
                        </div>      
                        <div class="price2">{{ listing.formatUnitPrice }}</div>
                    </div>
                </div>
                <div class="wlike">
                    <div onClick="bindCartAjax(this);"  link="{{renderListingLink(listing)}}"
                        listingid="{{listing.listingId}}"
                        listingTypeId="{{ listing.listingTypeId }}" 
                        propertyTypeName="{{ listing.propertyTypeName }}"
                        price="{{ listing.priceVnd }}" bathroom="{{ listing.bathRooms }}" 
                        bedroom="{{ listing.bedRooms }}" stamptype="{{ listing.stampType }}" 
                        neighborhood="{{ listing.districtName }}"
                        object='{"id":{{listing.listingId}} }'
                        class="btnlike 
                        {{ listing.stampType == 1 ? 'hidden' : ''  }}
                        {{in_array(listing.listingId, cartFav) ? 'active' : '' }} save-listing save-listing-{{listing.listingId}}">
                        <i class="icon-like-1"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
