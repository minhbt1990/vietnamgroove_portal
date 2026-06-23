<div class="bl-content">
	<div class="bds2019-page">
		<div class="bl-banner">
			<img src="/assets/images/landing-page/landingpage-v2/banner.jpg" alt="" class="img-responsive" />
			<div class="bl-text">
				<h1>LỰA CHỌN NGÔI NHÀ MƠ ƯỚC CÙNG vietnamgroove</h1>
				<div class="bl-table-center bl-href">
					<a href="tel:*4663" class="a-hotline">*4663</a>
				</div>
			</div>
		</div>
		<div class="bl-slogan">
			<div class="container-fluid">
				<h3 class="h3-title">Khám phá lý do Khách hàng chọn vietnamgroove là nơi đáng tin cậy để mua - bán nhà</h3>
			</div>
		</div>
		<div class="bl-utilities">
			<img src="/assets/images/landing-page/landingpage-v2/image.jpg" alt="" class="img-responsive" />
		</div>
		<div class="bl-bds">
			<div class="container-fluid">
				<h3 class="h3-title">XEM NGAY BẤT ĐỘNG SẢN HOT</h3>
				<div class="bl-tab">
					<div class="bl-table-center">
						<!-- Nav tabs -->
						<ul class="nav nav-tabs" role="tablist">
		                    <li id="tab-tan-binh" role="presentation" class="active"><a href="#tan-binh" aria-controls="" role="tab" data-toggle="tab">Quận Tân Bình</a></li>
		                    <li id="tab-tan-phu" role="presentation"><a href="#tan-phu" aria-controls="" role="tab" data-toggle="tab">Quận Tân Phú</a></li>
		                    <li id="tab-binh-tan" role="presentation"><a href="#binh-tan" aria-controls="" role="tab" data-toggle="tab">Quận Bình Tân</a></li>
		                    <li id="tab-quan-12" role="presentation"><a href="#quan-12" aria-controls="" role="tab" data-toggle="tab">Quận 12</a></li>
		                </ul>
					</div>
	                <!-- Tab panes -->
	                <div class="tab-content">
	                    <div role="tabpanel" class="tab-pane active" id="tan-binh">
	                        <div class="row">
                                {% for listing in listings %}
                                    <div class="col-xs-6">
                                        <div class="bl-listing">
                                            <a href="{{renderListingLink(listing)}}" class="">
                                                <div class="blocks">
                                                    <div class="bxslider-listing">
                                                        <img class="item-listings lazy" src="{{ listing.photo.link|default("/assets/images/listing-no-image.png") }}" data-src="{{ listing.photo.link|default("/assets/images/listing-no-image.png") }}" alt="{{ listing.title }}"  onerror="this.src='/assets/images/listing-no-image.png'"/>
                                                    </div>
                                                </div>
                                                <div class="block-info">
                                                    <div class="bl-value">
                                                        <div class="bl-inline bl-price">
                                                            <span class="span-price">{{ listing.formatPrice }}</span>
                                                            <span class="span-acreage">{{ listing.formatSize|default("--") }}</span>
                                                        </div>
                                                    </div>
                                                    <p>{{ listing.title|default("--") }}</p>

                                                    <div class="bl-info-listing">
                                                        <span class="elements bedroom">{{ listing.bedRooms|default("--") }}</span>
                                                        {% if(listing.directionName == 'Không xác định') %}
                                                            <span class="elements incense">--</span>
                                                        {% else %}
                                                            <span class="elements incense">{{ listing.directionName|default("--") }}</span>
                                                        {% endif %}
                                                    </div>
                                                </div>
                                            </a>
                                        </div>
                                    </div>
                                {% endfor %}
                                {#<div class="bl-table" style="display: none;">
		                        	<div class="bl-pagination">
	                                    <a class="hidden" href="">Previous</a>
	                                    <a class="current" href="">1</a>
	                                    <a class="paginate" href="">2</a>
	                                    <a class="paginate" href="">3</a>
	                                    <a class="paginate" href="">4</a>
	                                    <a class="paginate" href="">Next</a>
	                                </div>
                                </div>#}
	                        </div>
	                    </div>
	                    <div role="tabpanel" class="tab-pane" id="tan-phu"></div>
	                    <div role="tabpanel" class="tab-pane" id="binh-tan"></div>
                        <div role="tabpanel" class="tab-pane" id="quan-12"></div>
	                </div>
				</div>
			</div>
		</div>

	</div>
</div>
