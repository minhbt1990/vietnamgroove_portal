<div class="for-rent-content">
    <div class="h-slide-1 secw mb-10 dataPropertyType">
        <div class="row"  >
            <div class="col-6">
                <a class="item item-like" href="/thue/nha/hcm">
                    <span class="img">
                        <i class="icon-nha"></i>
                    </span>
                    <span class="name">Nhà riêng</span>
                </a>
            </div>
            <div class="col-6">
                <a class="item item-like" href="/thue/can-ho/hcm">
                    <span class="img">
                        <i class="icon-can-ho"></i>
                    </span>
                    <span class="name">Căn hộ</span>
                </a>
            </div>
        </div>
    </div>		
    <div class="block-listings">
        <div class="list-layout-1 mb-10">
            {% for index, listing in listings %}
                {% include 'indexnew/mobile/_listing_block' with ["listing" : listing, "index" : index, "isLast": loop.last, 'type':'renthome'] %}
            {% endfor %}
        </div>
    </div>
</div>
