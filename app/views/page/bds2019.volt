<section class="bl-content">
	<div class="bds2019-page">
		<div class="bl-banner">
			<img src="/assets/images/landing-page/landingpage-v2/banner.jpg" alt="" class="img-responsive" />
			<div class="bl-text">
				<h1>LỰA CHỌN NGÔI NHÀ MƠ ƯỚC CÙNG vietnamgroove</h1>
				<div class="bl-table-center bl-href">
					<a href="tel:*4663" class="a-hotline">*4663</a>
                    <a href="javascript:;" onclick="mybuttonNeed();" class="a-register">Đăng ký tư vấn</a>
				</div>
			</div>
		</div>
		<div class="bl-slogan">
			<div class="container-fluid">
				<h3 class="h3-title">Khám phá lý do Khách hàng chọn vietnamgroove <br> là nơi đáng tin cậy để mua - bán nhà</h3>
			</div>
		</div>
		<div class="bl-utilities">
			<img src="/assets/images/landing-page/landingpage-v2/image.jpg" alt="" class="img-responsive" />
		</div>
		<div class="bl-bds">
			<div class="container-fluid">
				<h3 class="h3-title">XEM NGAY BẤT ĐỘNG SẢN NỔI BẬT</h3>
				<div class="bl-tab">
					
					<div class="bl-table-center">
						<!-- Nav tabs -->
						<ul class="nav nav-tabs" role="tablist">
		                    <li id="tab-tan-binh" role="presentation" class="active"><a href="#tan-binh" aria-controls="" role="tab" data-toggle="tab">Quận Tân bình</a></li>
		                    <li id="tab-binh-tan" role="presentation"><a href="#binh-tan" aria-controls="" role="tab" data-toggle="tab">Quận Bình Tân</a></li>
		                    <li id="tab-tan-phu" role="presentation"><a href="#tan-phu" aria-controls="" role="tab" data-toggle="tab">Quận Tân Phú</a></li>
		                    {#<li id="tab-quan-4" role="presentation"><a href="#quan-4" aria-controls="" role="tab" data-toggle="tab">Quận 4</a></li>
                            <li id="tab-quan-7" role="presentation"><a href="#quan-7" aria-controls="" role="tab" data-toggle="tab">Quận 7</a></li>
                            <li id="tab-quan-8" role="presentation"><a href="#quan-8" aria-controls="" role="tab" data-toggle="tab">Quận 8</a></li>
                            <li id="tab-quan-1" role="presentation"><a href="#quan-1" aria-controls="" role="tab" data-toggle="tab">Quận 1</a></li>
                            <li id="tab-quan-3" role="presentation"><a href="#quan-3" aria-controls="" role="tab" data-toggle="tab">Quận 3</a></li>
                            <li id="tab-quan-phu-nhuan" role="presentation"><a href="#quan-phu-nhuan" aria-controls="" role="tab" data-toggle="tab">Quận Phú Nhuận</a></li>
                            <li id="tab-quan-11" role="presentation"><a href="#quan-11" aria-controls="" role="tab" data-toggle="tab">Quận 11</a></li>
                            <li id="tab-quan-10" role="presentation"><a href="#quan-10" aria-controls="" role="tab" data-toggle="tab">Quận 10</a></li>
                            <li id="tab-quan-5" role="presentation"><a href="#quan-5" aria-controls="" role="tab" data-toggle="tab">Quận 5</a></li>
                            <li id="tab-quan-6" role="presentation"><a href="#quan-6" aria-controls="" role="tab" data-toggle="tab">Quận 6</a></li>
                            <li id="tab-quan-2" role="presentation"><a href="#quan-2" aria-controls="" role="tab" data-toggle="tab">Quận 2</a></li>
                            <li id="tab-quan-9" role="presentation"><a href="#quan-9" aria-controls="" role="tab" data-toggle="tab">Quận 9</a></li>
                            <li id="tab-quan-thu-duc" role="presentation"><a href="#quan-thu-duc" aria-controls="" role="tab" data-toggle="tab">Quận Thủ Đức</a></li>
                            <li id="tab-quan-binh-thanh" role="presentation"><a href="#quan-binh-thanh" aria-controls="" role="tab" data-toggle="tab">Quận Bình Thạnh</a></li>
                            <li id="tab-quan-go-vap" role="presentation"><a href="#quan-go-vap" aria-controls="" role="tab" data-toggle="tab">Quận Gò Vấp</a></li>#}
                            <li id="tab-quan-12" role="presentation"><a href="#quan-12" aria-controls="" role="tab" data-toggle="tab">Quận 12</a></li>
		                </ul>
					</div>
                
	                <!-- Tab panes -->
	                <div class="tab-content">
	                    <div role="tabpanel" class="tab-pane active" id="tan-binh">
	                        <div class="row block-listing">
                                {% for listing in listings %}
                                    <div class="col-lg-3 col-md-4 col-sm-6">
                                        <div class="bl-listing">
                                            <a href="{{renderListingLink(listing)}}" class="">
                                                <div class="blocks">
                                                    <div class="bxslider-listing">
                                                        <img class="item-listings lazy" src="{{ listing.photo.link|default("/assets/images/listing-no-image.png") }}" data-src="{{ listing.photo.link|default("/assets/images/listing-no-image.png") }}" alt="{{ listing.title }}"  onerror="this.src='/assets/images/listing-no-image.png'" />
                                                    </div>
                                                </div>
                                                <div class="block-info">
                                                    <div class="bl-value">
                                                        <div class="bl-inline bl-price">
                                                            <span class="span-price">{{ listing.formatPrice }}</span>
                                                            <span class="span-acreage">{{ listing.formatSize|default("--") }}</span>
                                                        </div>
                                                        <div class="bl-inline pull-right bl-district">{{ listing.districtName }}</div>
                                                    </div>
                                                    <p>{{ listing.title|default("--") }}</p>
                                                    <div class="bl-info-listing">
                                                        <span class="elements bedroom">{{ listing.bedRooms|default("--") }}</span>
                                                        <span class="elements bathroom">{{ listing.bathRooms|default("--") }}</span>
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
	                        </div>
	                    </div>
	                    <div role="tabpanel" class="tab-pane" id="binh-tan"></div>
	                    <div role="tabpanel" class="tab-pane" id="tan-phu"></div>
                        <div role="tabpanel" class="tab-pane" id="quan-4"></div>
                        <div role="tabpanel" class="tab-pane" id="quan-7"></div>
                        <div role="tabpanel" class="tab-pane" id="quan-8"></div>
                        <div role="tabpanel" class="tab-pane" id="quan-1"></div>
                        <div role="tabpanel" class="tab-pane" id="quan-3"></div>
                        <div role="tabpanel" class="tab-pane" id="quan-phu-nhuan"></div>
                        <div role="tabpanel" class="tab-pane" id="quan-11"></div>
                        <div role="tabpanel" class="tab-pane" id="quan-10"></div>
                        <div role="tabpanel" class="tab-pane" id="quan-5"></div>
                        <div role="tabpanel" class="tab-pane" id="quan-6"></div>
                        <div role="tabpanel" class="tab-pane" id="quan-2"></div>
                        <div role="tabpanel" class="tab-pane" id="quan-9"></div>
                        <div role="tabpanel" class="tab-pane" id="quan-thu-duc"></div>
                        <div role="tabpanel" class="tab-pane" id="quan-binh-thanh"></div>
                        <div role="tabpanel" class="tab-pane" id="quan-go-vap"></div>
                        <div role="tabpanel" class="tab-pane" id="quan-12"></div>
	                </div>
				</div>
			</div>
		</div>

	</div>
</section>
