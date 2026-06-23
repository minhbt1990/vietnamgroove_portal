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

<div class="div-hover">
    {% if !listing.isOwner and listing.useDefaultPhoto %}
        <div class="item">
            <a class="img tRes_60">
                <img class="owl-lazy" 
                src="/assets/images/Property_Default_Portrait.jpg" 
                data-src="/assets/images/Property_Default_Portrait.jpg" 
                alt="{{ listing.title }}"  
                onerror="this.src='/assets/images/Property_Default_Portrait.jpg'"> 
            </a>
        </div>
    {% else %}
        {% if(listing.photos|length > 0) %}
            {% if(listing.photos|length == 1) %}
                <!-- 1 hình -->
                <div class="item img-1">
                    <a class="img tRes_60" onclick="openModal('#popup-images-detail', 'tab-images', 0);">
                        <img src="{{ listing.photos[0].link }}"
                        data-src="{{ listing.photos[0].link }}" 
                        onerror="this.src='/assets/images/listing-no-image-detail.jpg'" 
                        title="{{ listing.photos[0].caption ? listing.photos[0].caption : 'vietnamgroove'}}" alt="{{ listing.title }}"> 
                    </a>
                </div>
            {% elseif (listing.photos|length == 2) %}
                <!-- 2 hình -->
                <div class="item img-2">
                    <div class="row row-img">
                        {% for index, photo in listing.photos if index < 2 %}
                            <div class="col-md-6 col-padding">
                                <div class="item">
                                    <a class="img tRes_60" onclick="openModal('#popup-images-detail', 'tab-images', {{ index }});">
                                        <img src="{{ photo.link }}" 
                                        data-src="{{ photo.link }}" 
                                        onerror="this.src='/assets/images/listing-no-image-detail.jpg'" 
                                        title="{{ photo.caption ? photo.caption : 'vietnamgroove'}}" alt="{{ listing.title }}"> 
                                    </a>
                                </div>
                            </div>
                        {% endfor %}
                    </div>
                </div>
            {% elseif (listing.photos|length == 3) %}
                <!-- 3 hình -->
                <div class="item img-3">
                    <div class="row row-img">
                        {% for index, photo in listing.photos if index < 3 %}
                            <div class="col-md-4 col-padding">
                                <div class="item">
                                    <a class="img tRes_60" onclick="openModal('#popup-images-detail', 'tab-images', {{ index }});">
                                        <img src="{{ photo.link }}" 
                                        data-src="{{ photo.link }}" 
                                        onerror="this.src='/assets/images/listing-no-image-detail.jpg'" 
                                        title="{{ photo.caption ? photo.caption : 'vietnamgroove'}}" alt="{{ listing.title }}"> 
                                    </a>
                                </div>
                            </div>
                        {% endfor %}
                    </div>
                </div>
            {% elseif (listing.photos|length == 4) %}
                <!-- 4 hình -->
                <div class="item img-4">
                    <div class="row row-img">
                        <div class="col-md-6 col-padding col-img-1">
                            <div class="item">
                                <a class="img tRes_60" onclick="openModal('#popup-images-detail', 'tab-images', 0);">
                                    <img src="{{ listing.photos[0].link }}" 
                                    data-src="{{ listing.photos[0].link }}" 
                                    onerror="this.src='/assets/images/listing-no-image-detail.jpg'" 
                                    title="{{ listing.photos[0].caption ? listing.photos[0].caption : 'vietnamgroove'}}" alt="{{ listing.title }}"> 
                                </a>
                            </div>
                        </div>
                        <div class="col-md-6 col-padding col-img-3">
                            <div class="row row-img">
                                <div class="col-md-12 col-padding col-top">
                                    <div class="row row-img">
                                        <div class="col-md-6 col-padding">
                                            <div class="item">
                                                <a class="img tRes_60" onclick="openModal('#popup-images-detail', 'tab-images', 1);">
                                                    <img src="{{ listing.photos[1].link }}" 
                                                    data-src="{{ listing.photos[1].link }}" 
                                                    onerror="this.src='/assets/images/listing-no-image-detail.jpg'" 
                                                    title="{{ listing.photos[1].caption ? listing.photos[1].caption : 'vietnamgroove'}}" alt="{{ listing.title }}"> 
                                                </a>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-padding">
                                            <div class="item">
                                                <a class="img tRes_60" onclick="openModal('#popup-images-detail', 'tab-images', 2);">
                                                    <img src="{{ listing.photos[2].link }}" 
                                                    data-src="{{ listing.photos[2].link }}" 
                                                    onerror="this.src='/assets/images/listing-no-image-detail.jpg'" 
                                                    title="{{ listing.photos[2].caption ? listing.photos[2].caption : 'vietnamgroove'}}" alt="{{ listing.title }}"> 
                                                </a>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-12 col-padding col-bottom">
                                    <div class="item">
                                        <a class="img tRes_60" onclick="openModal('#popup-images-detail', 'tab-images', 3);">
                                            <img src="{{ listing.photos[3].link }}" 
                                            data-src="{{ listing.photos[3].link }}" 
                                            onerror="this.src='/assets/images/listing-no-image-detail.jpg'" 
                                            title="{{ listing.photos[3].caption ? listing.photos[3].caption : 'vietnamgroove'}}" alt="{{ listing.title }}"> 
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            {% else %}
                <!-- default : 5 hình -->
                <div class="item img-5">
                    <div class="row row-img">
                        <div class="col-md-6 col-padding col-img-1">
                            <div class="item">
                                <a class="img tRes_60" onclick="openModal('#popup-images-detail', 'tab-images', 0);">
                                    <img src="{{ listing.photos[0].link }}" 
                                    data-src="{{ listing.photos[0].link }}"
                                    onerror="this.src='/assets/images/listing-no-image-detail.jpg'" 
                                    title="{{ listing.photos[0].caption ? listing.photos[0].caption : 'vietnamgroove'}}" alt="{{ listing.title }}"> 
                                </a>
                            </div>
                        </div>
                        <div class="col-md-6 col-padding col-img-4">
                            <div class="row row-img">
                                {% for k, photo in listing.photos %}
                                    {% if k > 0 and k < 5 %}
                                        <div class="col-md-6 col-padding">
                                            <div class="item">
                                                <a class="img tRes_60" onclick="openModal('#popup-images-detail', 'tab-images', {{ k }});">
                                                    <img src="{{ photo.link }}" 
                                                    data-src="{{ photo.link }}"
                                                    onerror="this.src='/assets/images/listing-no-image-detail.jpg'" 
                                                    title="{{ photo.caption ? photo.caption : 'vietnamgroove'}}" alt="{{ listing.title }}"> 
                                                </a>
                                            </div>
                                        </div>
                                    {% endif %}
                                {% endfor %}
                            </div>
                        </div>
                    </div>
                </div>
            {% endif %}
        {% else %}
            <!-- listing này ko có hình nào, dùng hình default của Prozy -->
            <div class="item">
                <a class="img tRes_60">
                    <img src="/assets/images/listing-no-image-detail.jpg" onerror="this.src='/assets/images/listing-no-image-detail.jpg'" title="vietnamgroove" alt="vietnamgroove"> 
                </a>
            </div>
        {% endif %}
    {% endif %}
</div>