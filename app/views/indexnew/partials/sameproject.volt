<div id="bl-same-project">
    <div class="cttab-v1 bl-same-project">
        <h2 class="h3-title">CĂN HỘ THUỘC DỰ ÁN</h2>
        <div class="tab-menu">
            {% if listing.numberOfListingForRent > 0 %}
                <div class="item active" id="rent" onclick="changeProjectListingType(2, 'rent');">
                    <span>Cho thuê ({{ listing.numberOfListingForRent }})</span>
                    <span class="get-total-listing" style="display: none;">{{ listing.numberOfListingForRent }}</span>
                </div>
            {% endif %}
            {% if listing.numberOfListingForSale > 0 %}
                <div class="item {{ listing.numberOfListingForRent == 0 ? 'active' : '' }}" id="buy" onclick="changeProjectListingType(1, 'buy');">
                    <span>Mua bán ({{ listing.numberOfListingForSale }})</span>
                    <span class="get-total-listing" style="display: none;">{{ listing.numberOfListingForRent }}</span>
                </div>
            {% endif %}
        </div>
        <div class="tab-content">
            {% if listing.numberOfListingForRent > 0 %}
            <div class="active" id="rent">
                <div class="tab-inner"></div>
            </div>
            {% endif %}
            {% if listing.numberOfListingForSale > 0 %}
                <div class="{{ listing.numberOfListingForRent == 0 ? 'active' : '' }}" id="buy">
                    <div class="tab-inner"></div>
                </div>
            {% endif %}
        </div>
    </div>
</div>