<div class="bl-listing bl-listing-{{ listing.rlistingId }}">
    <a href="{{renderListingLink(listing)}}">
        <div class="blocks">
            <div class="bxslider-listing">
                <div class="bl-rose">Hoa hồng <span>{{ listing.formatCommission }}</span></div>
                <img src="{{ listing.photo.link }}" alt="{{ listing.photo.caption|default("vietnamgroove ảnh mặc định")  }}" onerror="this.src='/assets/images/listing-no-image.png'" />
                <div class="bl-like active"></div>
                <input link="{{renderListingLink(listing)}}" listingid="{{listing.rlistingId}}" id="checkbox{{listing.rlistingId}}" type="checkbox" class="checkboxListing {{ type == 'love' ? 'select' : '' }} hidden" checked="checked" datalayerid="dataLayerMarketing{{listing.rlistingId}}" datalayerEco="dataLayerEcommerce{{listing.rlistingId}}" />
                <label for="checkbox{{listing.rlistingId}}"  class="bl-check active"></label>
            </div>
        </div>

        <div class="block-info">
            <div class="bl-value">
                <div class="bl-inline bl-price">
                    <span class="span-price">{{ listing.formatPrice }}</span>
                    <span class="span-acreage">{{ listing.displayFormatSize|default("--")}}</span>
                </div>
                <div class="bl-inline pull-right bl-district">{{ listing.districtName }}</div>
            </div>
            <div class="bl-title-listing">
                <p>{{ listing.title }}</p>
                <div class="col-dropdown-listing">
                    <a class="a-dropdown" id="dropdownMenu1" data-toggle="dropdown" aria-haspopup="true" aria-expanded="true"></a>
                    <ul class="dropdown-menu" aria-labelledby="dropdownMenu1">
                        <li><a href="#">Bỏ yêu thích</a></li>
                        <li><a href="#">Xóa BĐS</a></li>
                        <li><a href="#">Chia sẻ BĐS</a></li>
                        <li><a href="#">So sánh BĐS</a></li>
                        <li><a href="#">Đặt lịch xem</a></li>
                    </ul>
                </div>
            </div>
            <div class="bl-info-listing">
                <span class="elements bedroom">{{ listing.bedRooms|default("--") }}</span>
                <span class="elements bathroom">{{ listing.bathRooms|default("--") }}</span>
                <span class="elements incense">{{ listing.directionName|default("--") }}</span>
            </div>
        </div>
    </a>
</div>