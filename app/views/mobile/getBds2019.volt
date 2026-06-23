{% for listing in listings %}
    <div class="col-xs-6">
        <div class="bl-listing">
            <a href="{{renderListingLink(listing)}}" class="">
                <div class="blocks">
                    <div class="bxslider-listing">
                        <img class="item-listings lazy" src="{{ listing.photo.link|default("/assets/images/listing-no-image.png") }}" data-src="{{ listing.photo.link|default("/assets/images/listing-no-image.png") }}" alt="{{ listing.title }}"  onerror="this.src='/assets/images/listing-no-image.png'"/>
                    </div>
                </div>
                <div class="block-info">
                    <div class="bl-value">
                        <div class="bl-inline bl-price">
                            <span class="span-price">{{ listing.formatPrice }}</span>
                            <span class="span-acreage">{{ listing.formatSize|default("--") }}</span>
                        </div>
                    </div>
                    <p>{{ listing.title|default("--") }}</p>

                    <div class="bl-info-listing">
                        <span class="elements bedroom">{{ listing.bedRooms|default("--") }}</span>
                        {% if(listing.directionName == 'Không xác định') %}
                            <span class="elements incense">--</span>
                        {% else %}
                            <span class="elements incense">{{ listing.directionName|default("--") }}</span>
                        {% endif %}
                    </div>
                </div>
            </a>
        </div>
    </div>
{% endfor %}