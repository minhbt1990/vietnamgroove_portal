<div id="bl-same-project" class="bl-same">
    <h3 class="h3-title">Các căn hộ thuộc dự án</h3>
    <div class="cttab-v1 bl-same-project">
        <div class="tab-menu">
            {% if listing.numberOfListingForRent > 0 %}
            <div id="rent" class="item active" onclick="changeProjectListingType(2, 'rent');">
                <span class="">Cho thuê ({{ listing.numberOfListingForRent }})</span>
                <span class="get-total-listing" style="display: none;">{{ listing.numberOfListingForRent }}</span>
            </div>
            {% endif %}
            {% if listing.numberOfListingForSale > 0 %}
            <div id="buy" class="item {{ listing.numberOfListingForRent == 0 ? 'active' : '' }}" onclick="changeProjectListingType(1, 'buy');">
                <span class="">Mua bán ({{ listing.numberOfListingForSale }})</span>
                <span class="get-total-listing" style="display: none;">{{ listing.numberOfListingForRent }}</span>
            </div>
            {% endif %}
        </div>
        <div class="tab-content">
            {% if listing.numberOfListingForRent > 0 %}
            <div id="rent" class="active">
                <div class="tab-inner "></div>
            </div>
            {% endif %}
            {% if listing.numberOfListingForSale > 0 %}
            <div id="buy" class="{{ listing.numberOfListingForRent == 0 ? 'active' : '' }}">
                <div class="tab-inner"></div>
            </div>
            {% endif %}
        </div>
    </div>
    <div class="p-lr-12">
        <a href="{{ renderLinkProject(listing) }}/danh-sach-can-ho"><button class="btn btn-allview">Xem tất cả</button></a>
    </div>
</div>