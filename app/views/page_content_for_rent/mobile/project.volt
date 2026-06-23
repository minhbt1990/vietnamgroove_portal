<div class="for-project-content">
    <div class="list-layout-1 list-layout-1-4 mb-10" >
        {% for index, listing in listings %} 
            <div class="group-item mb-10">
                <div class="item t-item secw ">
                    <h3 class="title"><a href="{{ renderLinkProject(listing) }}" >{{ listing.projectName }}</a></h3>
                    <div class="imeta-1">{{ listing.address }}</div>  
                    <div class="wcontent">
                        <a class="img tRes" href="{{ renderLinkProject(listing) }}">
							{% if(index == 0) %}
								<img class="lazy-hidden" src="{{ listing.photo.link }}" alt="{{ listing.projectName }}">
							{% else %}
								<img class="lazy-hidden" data-lazy-type="image" data-lazy-src="{{ listing.photo.link }}" alt="{{ listing.projectName }}">
							{% endif %}

                            <span class="count">{{ listing.numberOfPhoto }} hình</span>
                        </a>
                        <div class="divtext">
                            <div class="imeta-3">
                                <span>Quy mô: <strong>{{ listing.numberOfBlocks }}</strong> block, <strong>{{ listing.numberOfUnits }}</strong> căn hộ</span>
                            </div>
                            <div class="imeta-3">
                                <span>Năm xây dựng: <strong>{{ listing.yearBuilt }}</strong></span>
                            </div>
                            <div class="imeta-3">
                                <span>Giá từ: <strong class="cl1">{{ listing.formatPrice }}</strong></span>
							</div>
							<div class="imeta-3">
								<span>
									<a href="{{ renderLinkSearchProject(1, listing) }}">
										Bán: <strong class="cl1">{{ listing.numberOfListingForSale|default(0) }}</strong>
									</a> -
									<a href="{{ renderLinkSearchProject(2, listing) }}">
										Thuê: <strong class="cl1">{{ listing.numberOfListingForRent|default(0) }}</strong>
									</a>
								</span>
							</div>
                            <div class="imeta-3">
                                <span>Tiến độ: <strong>{{ listing.statusName }}</strong></span>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- listing of rent -->
                {% if(listing.listingsForRent|length > 0) %}
                    <div class="group-tag">
                        <div class="owl-carousel" paramowl="margin=0" >
                            {% for index1, rentListing in listing.listingsForRent %}
                                <div class="item secw ">
                                    <h4 class="title"><a href="{{ renderListingLink(rentListing) }}">{{ rentListing.title }}</a></h4>
                                    <div class="wcontent">
                                        <a href="{{ renderListingLink(rentListing) }}" class="img tRes">
                                            {% if(index == 0) %}
												<img class="lazy-hidden" src="{{ rentListing.photo.link }}" alt="{{ rentListing.title }}">
											{% else %}
												<img class="lazy-hidden" data-lazy-type="image" data-lazy-src="{{ rentListing.photo.link }}" alt="{{ rentListing.title }}">
											{% endif %}

                                            {% if(rentListing.is360) %}
                                                <span class="i360 icon-i360"></span>
                                            {% endif %}
                                            <span class="count">{{ rentListing.numberOfPhoto }} hình</span>
                                        </a>  
                                        <div class="divtext">
                                            <div class="imeta-2">
                                                <span>{{ rentListing.formatPrice }}</span>
                                                <span>{{ rentListing.formatSize }}</span>
                                            </div>   
                                            <div class="imeta-3">
                                                <span><i class="icon-compass"></i> <strong>{{ rentListing.directionName }}</strong></span>
                                            </div>   
                                            <div class="imeta-3">
                                                <span><i class="icon-bed"></i> <strong>{{ rentListing.bedRooms }}</strong> </span>
                                                <span><i class="icon-tub"></i> <strong>{{ rentListing.bathRooms }}</strong> </span>
                                            </div>
                                            <div class="label">
                                                {% if (rentListing.stampType == 1 and rentListing.listingTypeId == 2) %}
                                                    <span class="label-2">Đã thuê</span>
                                                {% elseif (rentListing.stampType == 1 and rentListing.listingTypeId == 1) %}
                                                    <span class="label-2">Đã bán</span>
                                                {% else %}
                                                    <span class="label-1">{{ (rentListing.listingTypeId == 1) ? 'Bán' : 'Thuê' }}</span>
                                                {% endif %}
                                                <div class="price2">{{ rentListing.formatUnitPrice }}</div>
                                            </div>      
                                        </div>
                                    </div>
                                    <div class="wlike">
                                        <div link="{{renderListingLink(rentListing)}}" 
                                        listingid="{{rentListing.listingId}}" 
                                        object='{"id":{{rentListing.listingId}} }' 
                                        class="btnlike 
                                        {{ rentListing.stampType == 1 ? 'hidden' : ''  }}
                                        {{in_array(rentListing.listingId, cartFav) ? 'active' : '' }} save-listing save-listing-{{rentListing.listingId}}">
                                            <span><i class="icon-like-1"></i></span>
                                        </div>
                                    </div>
                                </div>
                            {% endfor %}
                        </div>
                        <a href="{{ renderLinkSearchProject(2,listing) }}" class="viewall">
							<i class="icon-arrow-1"></i>
							<i class="icon-arrow-1"></i>
						</a>
                    </div>
                {% endif %}
                <!-- listing of sale -->
                {% if(listing.listingsForSale|length > 0) %}
                    <div class="group-tag">
                        <div class="owl-carousel  s-auto" paramowl="margin=0" >
                            {% for index1, saleListing in listing.listingsForSale %}
                                <div class="item secw ">
                                    <h4 class="title"><a href="{{ renderListingLink(saleListing) }}" >{{ saleListing.title }}</a></h4>
                                    <div class="wcontent">
                                        <a href="{{ renderListingLink(saleListing) }}" class="img tRes">
                                            {% if(index == 0) %}
												<img class="lazy-hidden" src="{{ saleListing.photo.link }}" alt="{{ saleListing.title }}">
											{% else %}
												<img class="lazy-hidden" data-lazy-type="image" data-lazy-src="{{ saleListing.photo.link }}" alt="{{ saleListing.title }}">
											{% endif %}
											
                                            {% if(saleListing.is360) %}
                                                <span class="i360 icon-i360"></span>
                                            {% endif %}
                                            <span class="count">{{ saleListing.numberOfPhoto }} hình</span>
                                        </a>  
                                        <div class="divtext">
                                            <div class="imeta-2">
                                                <span>{{ saleListing.formatPrice }}</span>
                                                <span>{{ saleListing.formatSize }}</span>
                                            </div>   
                                            <div class="imeta-3">
                                                <span><i class="icon-compass"></i> <strong>{{ saleListing.directionName }}</strong></span>
                                            </div>   
                                            <div class="imeta-3">
                                                <span><i class="icon-bed"></i> <strong>{{ saleListing.bedRooms }}</strong> </span>
                                                <span><i class="icon-tub"></i> <strong>{{ saleListing.bathRooms }}</strong> </span>
                                            </div>
                                            <div class="label">
                                                {% if (saleListing.stampType == 1 and saleListing.listingTypeId == 2) %}
                                                    <span class="label-2">Đã thuê</span>
                                                {% elseif (saleListing.stampType == 1 and saleListing.listingTypeId == 1) %}
                                                    <span class="label-2">Đã bán</span>
                                                {% else %}
                                                    <span class="label-1">{{ (saleListing.listingTypeId == 1) ? 'Bán' : 'Thuê' }}</span>
                                                {% endif %}
                                                <div class="price2">{{ saleListing.formatUnitPrice }}</div>
                                            </div>      
                                        </div>
                                    </div>
                                    <div class="wlike">
                                        <div link="{{renderListingLink(saleListing)}}" 
                                        listingid="{{saleListing.listingId}}" 
                                        object='{"id":{{saleListing.listingId}} }' 
                                        class="btnlike 
                                        {{ saleListing.stampType == 1 ? 'hidden' : ''  }}
                                        {{in_array(saleListing.listingId, cartFav) ? 'active' : '' }} save-listing save-listing-{{saleListing.listingId}}">
                                            <span><i class="icon-like-1"></i></span>
                                        </div>
                                    </div>
                                </div>
                            {% endfor %}
                        </div>
                        <a href="{{ renderLinkSearchProject(1,listing) }}" class="viewall">
							<i class="icon-arrow-1"></i>
							<i class="icon-arrow-1"></i>
						</a>
                    </div>
                {% endif %}
            </div>
        {% endfor %}
    </div>
</div>
