<script type="text/javascript">
    var arrDiffColLength = {{ arrDiffColLength }};
</script>
{% if(total > 0) %}
    {% if(arrDiffCollection|length > 0) %}
        <div class="tab-inner">
            <div class="row owl-carousel s-nav nav-2" data-res="4,3,2,1">
                {% for index, favListing in favLists %}
                    {% if(!in_array(favListing.listingId, compareIds)) %}
                        <div class="col-md-3 col-padding">
                            <div class="item-listing compare item-compare {{ in_array(favListing.listingId, compareIds) ? 'actived' : '' }}"
                                data-listingtypeid="{{ favListing.listingTypeId }}" data-id="{{favListing.listingId}}" 
                                data-img="{{ favListing.photo.link|default("/assets/images/Property_Default.jpg") }}" data-price="{{ favListing.formatPrice }}" 
                                data-address="{{ str_replace('Đường','Đ.',favListing.streetName) }}, {{ favListing.wardShortName }}, {{ favListing.districtShortName }}"
                                data-bathroom="{{ favListing.bathRooms|default("--") }}" data-bedroom="{{ favListing.bedRooms|default("--") }}"
                                data-size="{{ favListing.formatSize }}"
                                data-projectname="{{ favListing.projectName }}" data-projectlink="{{ favListing.projectName <> '' ? renderLinkProject(favListing) : '' }}" 
                                onclick="setOrUnSetCompare(this); return false;"
                            >
                                <div class="bl-img">
                                    <a href="{{ renderListingLink(favListing) }}" class="img">
                                        <img src="{{ favListing.photo.link }}" alt="vietnamgroove" />
                                    </a>
                                    <div class="bl-floating-img">
                                        <span class="span-liked">
                                            <i link="{{ renderListingLink(favListing) }}" 
                                                listingid="{{ favListing.listingId }}" 
                                                listingTypeId="{{ favListing.listingTypeId }}" 
                                                propertyTypeName="{{ favListing.propertyTypeName }}"
                                                price="{{ listing.priceVnd }}" bathroom="{{ listing.bathRooms }}" 
                                                bedroom="{{ listing.bedRooms }}" stamptype="{{ listing.stampType }}" 
                                                neighborhood="{{ listing.districtName }}"
                                                object='{"id":{{ favListing.listingId }} }' 
                                                class="ic ic-like
                                                {{ favListing.stampType == 1 ? 'hidden' : '' }}
                                                {{ in_array(favListing.listingId, cartFav) ? 'active' : '' }} 
                                                save-listing save-listing-{{ favListing.listingId }}">
                                            </i>
                                        </span>
                                        <div class="bl-img-effect">
                                            {% if (favListing.is360 is defined and favListing.is360) %}
                                                <span class="span-360"><i class="ic ic-360"></i></span>
                                            {% endif %}
                                            {% if(favListing.vrLink <> null) %}
                                                <span class="span-3d"><i class="ic ic-3d"></i></span>
                                            {% endif %}
                                        </div>
                                    </div>
                                </div>
                                <div class="bl-special">
                                    {% if (favListing.stampType == 5) %}
                                        <span>Đặc biệt</span>
                                    {% elseif (favListing.stampType == 1 and favListing.listingTypeId == 2) %}
                                        <span>Đã thuê</span>
                                    {% elseif (favListing.stampType == 1 and favListing.listingTypeId == 1) %}
                                        <span>Đã bán</span>
                                    {% endif %}
                                </div>
                                <div class="bl-info">
                                    <div class="bl-status">
                                        <span class="span-status">{{ favListing.listingTypeId == 1 ? 'Bán' : 'Thuê' }}</span>
                                    </div>
                                    <div class="bl-info-listing">
                                        <h3 class="h3-title-price">
                                            {{ favListing.formatPrice }} {{ favListing.listingTypeId == 2 ? '/tháng' : '' }}
                                            {% if (favListing.listingTypeId == 1) %}
                                                <span>{{ favListing.formatUnitPrice }}</span>
                                            {% endif %}
                                        </h3>
                                        <p class="p-info-listing">(ID: {{favListing.listingId}}) - {{ favListing.title|default("--") }}</p>
                                        <p class="p-location">
                                            <i class="ic ic-address"></i> {{ str_replace('Đường','Đ.',favListing.streetName) }}, {{ favListing.wardShortName }}, {{ favListing.districtShortName }}
                                        </p>
                                        <div class="bl-tilities">
                                            <span><i class="ic ic-bath"></i>{{ favListing.bathRooms|default("--") }}</span>
                                            <span><i class="ic ic-bed"></i>{{ favListing.bedRooms|default("--") }}</span>
                                            <span><i class="ic ic-acreage"></i>{{ favListing.formatSize|default("--") }}</span>
                                            <span><i class="ic ic-compass"></i>{{ str_replace('Không', 'Ko', favListing.directionName)|default("--") }}</span>
                                        </div>  
                                        {% if(favListing.projectId != null) %}
                                            <div class="bl-project">
                                                <a href="{{ renderLinkProject(favListing) }}">{{ favListing.projectName }}</a>
                                            </div>
                                        {% endif %}
                                    </div>
                                </div>
                            </div>
                        </div>
                    {% endif %}
                {% endfor %}
            </div>
        </div>
    {% else %}
        <div class="bl-not-bds">
            <p><i class="ic ic-i-yellow"></i>Tất cả BĐS trong BST này của Quý khách đã nằm trong danh sách so sánh</p>
        </div>
    {% endif %}
{% else %}
    <div class="bl-not-bds">
        <p><i class="ic ic-i-yellow"></i>Quý khách chưa có bất động sản nào trong bộ sưu tập này!</p>
    </div>
{% endif %}