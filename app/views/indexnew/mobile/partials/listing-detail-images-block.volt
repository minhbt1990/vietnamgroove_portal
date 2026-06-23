
<div class="div-hover">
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

    {% if !listing.isOwner and listing.useDefaultPhoto %}
        <div class="item">
            <a class="img tRes_60">
                <img src="/assets/images/Property_Default_Portrait.jpg" data-src="/assets/images/Property_Default_Portrait.jpg" alt="{{ listing.title }}" onerror="this.src='/assets/images/Property_Default_Portrait.jpg'"> 
            </a>
        </div>
    {% else %}
        {% if (listing.photos|length) === 1 %}
            <div class="item" onclick="openModal('#popup-images-detail', 'tab-images', 0);">
                <a class="img tRes_60">
                    <img src="{{ listing.photos[0].link }}" title="{{ listing.photos[0].caption ? listing.photos[0].caption : 'vietnamgroove'}}" alt="{{ listing.title }}" onerror="this.src='/assets/images/Property_Default_Portrait.jpg'"> 
                </a>
            </div>
        {% else %}
            <div class="row row-listing syn-slider-1 owl-carousel s-loop owl-per s-dots s-auto s-nav owl-loaded owl-drag" paramowl="margin=0" >
                {% for index,photo in listing.photos %}
                    {% if index === 0 and img360 %}
                        <div class="item image-360 bl-360-thumpnail {{ index === 0 ? "active" : ""}}" data-index="{{ index }}" onclick="openModal('#popup-images-detail', 'tab-images360', 0);">
                            <a class="img tRes_60">
                                <span class="i360 icon-i360 "></span>
                                <img src="{{ photo.link }}" title="{{ photo.caption ? photo.caption : 'vietnamgroove'}}" alt="{{ listing.title }}" onerror="this.src='/assets/images/Property_Default_Portrait.jpg'"/> 
                            </a>
                        </div>
                    {% else %}
                        <div class="item {{ index === 0 ? "active" : ""}}" data-index="{{ index }}">
                            <a class="img tRes_60" onclick="openModal('#popup-images-detail', 'tab-images', {{ index }});">
                                <img src="{{ photo.thumb500x375Link }}" title="{{ photo.caption ? photo.caption : 'vietnamgroove'}}" alt="{{ listing.title }}" onerror="this.src='/assets/images/Property_Default_Portrait.jpg'"> 
                            </a>
                        </div>
                    {% endif %}
                {% endfor %}
            </div>
        {% endif %}
    {% endif %}
</div>