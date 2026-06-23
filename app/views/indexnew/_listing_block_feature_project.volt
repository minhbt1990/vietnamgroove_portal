<div class="col-md-4 col-padding">
    <div class="item-listing listing-card">
        <div class="bl-img">
            {% if(!listing.isOwner and listing.useDefaultPhoto) %}
                <a {{ type == 'search' ? 'target="_blank"' : '' }} href="{{ renderListingLink(listing) }}" class="img">
                    <img itemprop="image" class="owl-item {{ idx == 0 ? 'active' : '' }}" src="{{ listing.photo.link }}" alt="{{ listing.title }}" onerror="this.src='/assets/images/Property_Default.jpg'">
                </a>
            {% else %}
                <a {{ type == 'search' ? 'target="_blank"' : '' }} href="{{ renderListingLink(listing) }}" class="img">
                    <img itemprop="image" class="owl-item {{ idx == 0 ? 'active' : '' }}" src="/assets/images/Property_Default.jpg" alt="{{ listing.title }}" onerror="this.src='/assets/images/Property_Default.jpg'">
                </a>
            {% endif %}
            <div class="bl-floating-img">
                <span class="span-liked">
                    <i link="{{ renderListingLink(listing) }}" 
                       listingid="{{ listing.listingId }}" 
                       listingTypeId="{{ listing.listingTypeId }}" 
                       propertyTypeName="{{ listing.propertyTypeName }}"
                       price="{{ listing.priceVnd }}" bathroom="{{ listing.bathRooms }}" 
                       bedroom="{{ listing.bedRooms }}" stamptype="{{ listing.stampType }}" 
                       neighborhood="{{ listing.districtName }}"
                       object='{"id":{{ listing.listingId }} }' 
                       class="ic ic-like
                       {{ listing.stampType == 1 ? 'hidden' : '' }}
                       {{ in_array(listing.listingId, cartFav) ? 'active' : '' }} 
                       save-listing save-listing-{{ listing.listingId }}">
                    </i>
                </span>
                <div class="bl-img-effect">
                    {% if (listing.is360 is defined and listing.is360) %}
                        <span class="span-360"><i class="ic ic-360"></i></span>
                    {% endif %}

                    {% if(listing.vrLink <> null) %}
                        <span class="span-3d"><i class="ic ic-3d"></i></span>
                    {% endif %}
                </div>
            </div>
        </div>
        {% if (listing.stampType == 5 or (listing.stampType == 1 and (listing.listingTypeId == 2 or listing.listingTypeId == 1))) %}
            <div class="bl-special-custom">
                {% if (listing.stampType == 5) %}
                    <span>Đặc biệt</span>
                {% elseif (listing.stampType == 1 and listing.listingTypeId == 2) %}
                    <span>Đã thuê</span>
                {% elseif (listing.stampType == 1 and listing.listingTypeId == 1) %}
                    <span>Đã bán</span>
                {% endif %}
            </div>
        {% endif %}
        <div class="bl-info">
            <div class="bl-status">
                <span class="span-status">{{ (listing.listingTypeId == 1) ? 'Bán' : 'Thuê' }}</span>
            </div>
            
            <div class="bl-info-listing">
                <a {{ type == 'search' ? 'target="_blank"' : '' }} href="{{ renderListingLink(listing) }}">
                    <h3 class="h3-title-price">{{ listing.formatPrice }}{{ listing.listingTypeId == 2 ? '/tháng' : '' }}
                        {% if (listing.listingTypeId == 1) %}
                            <span>{{ listing.formatUnitPrice }}</span>
                        {% endif %}
                    </h3>
                </a>
                <a {{ type == 'search' ? 'target="_blank"' : '' }} href="{{ renderListingLink(listing) }}">
                    <p class="p-info-listing">{{ listing.title|default("--") }}</p>
                </a>
                <p class="p-location">
                    <i class="ic ic-address"></i> <a href="{{ renderListingLinkLevel(listing, 3) }}">{{ str_replace('Đường','Đ.',listing.streetName) }}</a>, <a href="{{ renderListingLinkLevel(listing, 2) }}">{{ listing.wardShortName }}</a>, <a href="{{ renderListingLinkLevel(listing, 1) }}">{{ listing.districtShortName }}</a>
                </p>
                <a {{ type == 'search' ? 'target="_blank"' : '' }} href="{{ renderListingLink(listing) }}">
                    <div class="bl-tilities">
                        <span><i class="ic ic-bath"></i>{{ listing.bathRooms|default("--") }}</span>
                        <span><i class="ic ic-bed"></i>{{ listing.bedRooms|default("--") }}</span>
                        <span><i class="ic ic-acreage"></i>{{ listing.formatSize|default("--") }}</span>
                        <span><i class="ic ic-compass"></i>{{ listing.directionName|default("--") }}</span>
                    </div>
                </a>
            </div>
            
            {% if listing.projectId != null %}
                <div class="bl-project">
                    <a class="link-project" href="{{ renderLinkProject(listing) }}">{{ listing.projectName }}</a>
                </div>
            {% endif %}
        </div>
    </div>
</div>