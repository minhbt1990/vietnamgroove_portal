<section class="sec-b">
    <div class="container"  >
        <div class="entry-head ">
            <h3 class="ht efch-1 ef-tx-t ">
                <span class="t1">Bất động sản</span> nổi bật {{ title }}
                <a target="_blank" href="{{ viewAll }}" class="dv">Xem tất cả</a>
            </h3>
        </div>
        <div class="list-layout-0 row list-item"  data-res="4,3,2,1" paramowl="margin=10">
            {% for index, listing in listingsHot %}
                <div class="col-md-3 col-sm-6">
                    <div class="item">
                        <a href="{{ renderListingLink(listing) }}" class="img tRes_70">
                            <img class="lazy-hidden" data-lazy-type="image" data-lazy-src="{{ listing.photo.link }}" alt="{{ listing.title }}">
                        </a>
                        <div class="divtext">
                            <a href="{{ renderListingLink(listing) }}" class="title">{{ listing.title|default("--") }}</a>
                            <div class="desc">{{ listing.shortAddress }}</div>
                        </div> 
                        <div class="wprice">
                            <span class="t1">{{ listing.formatPrice }}</span>
                            <span class="t2">{{ listing.formatUnitPrice }}</span>
                            <span class="t3 caprate">
                                <span class="caprate-text">T.suất sinh lợi</span><br>
                                {{ listing.formatCaprate }}
                                <span class="content">Tỉ suất sinh lợi <br>(Từ hoạt động cho thuê)</span>
                            </span>
                        </div>         
                    </div>
                </div>
            {% endfor %}
        </div>
    </div>
</section>
