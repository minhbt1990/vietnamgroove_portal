{% if(!pricing_chart.data) %}
    <div class="tab-content entry-content" style="display: block;">
        <p>vietnamgroove đang cập nhật dữ liệu.</p>
    </div>
{% else %}
    <div class="tab-content entry-content" style="display: block;">
        <div class="row">
            <div class="col-12">
                <div class="row">
                    <div class="col-6">
                        <p class="p-chart-area"><span id="currentTime1">{{pricing_chart.data.currentTime}}</span></p>
                    </div>
                    <div class="col-6">
                        <div class="div-see-calendar">
                            <p class="p-see">Xem theo</p>
                            <div class="dropdown dropdown-sort sort">
                                <button class="btn-select dropdown-toggle" type="button" id="dropdown-sort-menu" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">Tháng</button>
                                <div class="dropdown-menu" aria-labelledby="dropdown-sort-menu">
                                    <ul class="ul-check-radio i-radio">
                                        <li class="view-by">
                                            <input type="radio" checked="" id="sort1" name="sort" class="" value="MONTHLY">
                                            <label for="sort1" class="">Tháng</label>
                                        </li>
                                        <li class="view-by">
                                            <input type="radio" checked="" id="sort2" name="sort" class="" value="QUARTER">
                                            <label for="sort2" class="">Quý</label>
                                        </li>
                                        <li class="view-by">
                                            <input type="radio" checked="" id="sort3" name="sort" class="" value="YEARLY">
                                            <label for="sort3" class="">Nửa năm</label>
                                        </li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-12 div-chart-area">
                <div class="row">
                    <div class="col-6">
                        <div class="bl-info-chart price">
                            <p class="p-text">Đơn giá khu vực</p>
                            <div class="bl-tooltip">
                                <p class="p-info-i"><i class="ic ic-info"></i></p>
                                <div class="div-tooltip">
                                    Đơn giá khu vực được ước tính dựa trên các thuật toán tự động và cơ sở dữ liệu thị trường tại vietnamgroove. Đơn giá này không phải kết quả định giá chính thức và chỉ mang tính chất tham khảo. Để có kết quả định giá chính xác vui lòng liên hệ <a class="tel" href="tel:*4663">*4663</a>
                                </div>
                            </div>
                            <p class="p-text-price"><span id="chart_price">{{pricing_chart.data.average.price}}</span> triệu/m<sup>2</sup></p>
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="bl-info-chart percent">
                            <p class="p-text">Biến động <br> so với <span id="currentTime2" style="text-transform: lowercase;">tháng</span> trước</p>
                            <div class="bl-tooltip">
                                <p class="p-info-i"><i class="ic ic-info"></i></p>
                                <div class="div-tooltip">
                                    Biến động thị trường được thực hiện dựa trên các mô hình phân tích tự động của vietnamgroove. Biến động giá cả của tuyến đường hoặc khu vực bất động sản tọa lạc có thể ảnh hưởng đến giá của bất động sản, tuy nhiên giá trị bất động sản còn chịu ảnh hưởng của nhiều yếu tố khác. Để có kết quả định giá chính xác vui lòng liên hệ <a class="tel" href="tel:*4663">*4663</a>
                                </div>
                            </div>
                            <p class="{{pricing_chart.data.average.fluctuation < 0 ? 'p-text-percent-down' : 'p-text-percent'}}"><i class="{{pricing_chart.data.average.fluctuation < 0 ? 'arrow-down' : 'arrow-up'}}"></i><span id="chart_percent">{{pricing_chart.data.average.fluctuation}}</span>%</p>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-12 col-map">
                <span>Triệu VND/m2</span>
                <br/>
                <canvas id="chartContainer" width="500" height="350">
                </canvas>
                <p class="p-title-detail">{{pricing_chart.data.label}}</p>
            </div>
        </div>
    </div>
{% endif %}