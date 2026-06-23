<script src="https://maps.googleapis.com/maps/api/js?key={{ keysGoogle }}&libraries=places" async defer></script>
<!--NHU CẦU-->
<section class="bl-content">
    <div class="trade-center-page">
        <div id="maps" class="bl-map" frameborder="0" style="border:0;width:100%;height:480px;" allowfullscreen >
        </div>
        <div class="container-fluid">
            <div class="bl-trade-center">
                <div class="row">
                    <div class="col-sm-12 col-title">
                        <div class="row">
                            <div class="col-sm-4">&nbsp;</div>
                            <div class="col-sm-8">
                                <h1 class="h1-title">Thông tin liên hệ</h1>
                            </div>
                        </div>
                    </div>
                    <div class="col-sm-12">
                        <div class="row">
                            <div class="col-sm-4 col-left">
                                <div class="col-1-tc">
                                    <h3 class="h-title">Tìm kiếm online</h3>
                                    <div class="blocks block-1">
                                        <p class="p-head">Hỗ trợ live chat</p>
                                        <p>24h mỗi ngày/ 7 ngày trong tuần</p>
                                    </div>
                                    <div class="blocks block-2">
                                        <p class="p-head">Truy cập tìm kiếm tại website</p>
                                        <p><a href="https://www.vietnamgroove.vn">www.vietnamgroove.vn</a></p>
                                    </div>
                                    <div class="blocks block-3">
                                        <p class="p-head">Email</p>
                                        <p><a class="mailto" href="mailto:cskh@vietnamgroove.com?Subject=Liên hệ" itemprop="email">cskh@vietnamgroove.com</a></p>
                                    </div>
                                </div>
                                <div class="col-2-tc">
                                    <h3 class="h-title">Liên hệ hotline</h3>
                                    <p><a href="tel:*4663" itemprop="telephone">*4663</a></p>
                                </div>
                            </div>
                            <div class="col-sm-8 col-right">
                                <div class="col-3-tc">
                                    <h2 class="h-title">Trụ sở chính, trung tâm giao dịch</h2>
                                    <div class="row">
                                        <div class="col-sm-12">
                                            <div class="row row-select">
                                                <div class="col-sm-5">
                                                    <select id="selectedCity" class="form-control">
                                                        <option value="1">Tp. Hồ Chí Minh</option>
                                                    </select>
                                                </div>
                                                <div class="col-sm-7">
                                                    <select id="selectedDistrict" class="form-control">
                                                        <option value="">Chọn Quận/ Huyện</option>
                                                        {% for district in tcDistricts %}
                                                            <option value="{{ district.districtId }}">{{ district.districtName }}</option>
                                                        {% endfor %}
                                                    </select>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="tc-by-district">
                                        {% for item in tradeCenters %}
                                            <div id="block-deal-{{item.tcId}}" class="block-deal block-deal-{{item.tcId}}">
                                                <h4><p id="station-{{item.tcId}}" class="station-click" data-id="{{item.tcId}}" data-latitude="{{ item.latitude }}" data-longitude="{{ item.longitude }}" data-fullname="{{ item.fullName }}" data-address="{{ item.address }}">{{ item.fullName }}</p></h4>
                                                {% if(item.shortDescription !== null) %}
                                                    <p class="p-about">{{ item.shortDescription }} <a id="more-{{item.tcId}}" class="more-infos" href="" data-id="{{item.tcId}}" data-toggle="modal" data-target="#myModal-{{item.tcId}}">xem thêm</a></p>
                                                {% endif %}
                                                <p><b>Địa chỉ:</b> {{ item.address }}</p>
                                                <p><b>Hotline:</b> *4663</p>
                                            </div>
                                        {% endfor %}
                                        <div class="block-deal">
                                            <h4><p class="text-none">4 trung tâm giao dịch mới đang hoàn thiện và sắp đi vào hoạt động</p></h4>
                                        </div>
                                        {% if (totalPages > 1) %}
                                            <div class="bl-pagination">
                                                <a class="{{ currentPage <= 1 ? 'hidden' : 'inactive' }}" href="{{ renderPage(currentPage - 1) }}">Previous</a>
                                                {{ renderPageLink(currentPage, totalPages) }}
                                                <a class="{{ currentPage == totalPages ? 'hidden' : 'paginate' }}" href="{{ renderPage(currentPage + 1) }}">Next</a>
                                            </div>
                                        {% endif %}
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="bl-work">
                    <h2 class="h2-title">Hoạt động tại các trung tâm giao dịch</h2>
                    <div class="bxslider">
                        <img src="/assets/modules/trade-center/images/dbp_3069.jpg" />
                        <img src="/assets/modules/trade-center/images/dbp_3075.jpg" />
                        <img src="/assets/modules/trade-center/images/lbb_3046.jpg" />
                        <img src="/assets/modules/trade-center/images/lbb_3048.jpg" />
                        <img src="/assets/modules/trade-center/images/lbb_3052.jpg" />
                        <img src="/assets/modules/trade-center/images/dbp_3060.jpg" />
                    </div>
                </div>
            </div>
        </div>
    </div>
    
</section>
