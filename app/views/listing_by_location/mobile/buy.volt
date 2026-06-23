<div class="for-sale-content">
    <div class="h-slide-1 secw mb-10 dataPropertyType">
        <div class="property-banner s-auto">
            <a class="col-4 item item-like" href="/mua/nha/hcm">
                <span class="img">
                    <i class="icon-nha"></i>
                </span>
                <span class="name">Nhà riêng</span>
            </a>
            <a class="col-4 item item-like" href="/mua/can-ho/hcm">
                <span class="img">
                    <i class="icon-can-ho"></i>
                </span>
                <span class="name">Căn hộ</span>
            </a>
            <a class="col-4 item item-like" href="/mua/dat-nen/hcm">
                <span class="img">
                    <i class="icon-dat-nen"></i>
                </span>
                <span class="name">Đất nền</span>
            </a>
            <a class="col-4 item item-like" href="/mua/dat-nen-du-an/hcm">
                <span class="img">
                    <i class="icon-dnda"></i>
                </span>
                <span class="name">Đất nền dự án</span>
            </a>
        </div>
    </div>	
    <div class="block-listings">
        <div class="list-layout-1 mb-10" >
            {% for index, listing in listings %}
                {% include 'indexnew/mobile/_listing_block' with ["listing" : listing, "index" : index, "isLast": loop.last, 'type':'buyhome'] %}
            {% endfor %}
        </div>
    </div>
</div>
