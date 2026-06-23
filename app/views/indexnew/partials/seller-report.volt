<div class="div-title">Báo cáo tình trạng BĐS của bạn</div>
<p class="p-text">
    Các hoạt động liên quan đến BĐS của bạn so sánh với các BĐS khác trong cùng khu vực
</p>
<p class="p-text date">
    Từ {{ date("d/m/Y", data.startDate / 1000) }} - Đến {{ date("d/m/Y", data.endDate / 1000) }}
</p>
<div class="bl-slider">
    <p class="p-note"><span></span> BĐS của bạn</p>
    <div class="slider">
        <p class="p-span">
            <span class="span-title">Min</span>
            <span class="span-title">Lượt xem online</span>
            <span class="span-title">Max</span>
        </p>
        <div class="bg-chart">
            <span class="span-number left">{{ renderNumberShorten(data.minOfView) }}</span>
            <span class="span-number right">{{ renderNumberShorten(data.maxOfView) }}</span>
        </div>
        <div class="slider-blue" style="width: {{ data.percentOfView }}%">
            <span>{{ renderNumberShorten(data.numberOfView) }}</span>
        </div>
    </div>
    <div class="slider">
        <p class="p-span">
            <span class="span-title color-tsp">Min</span>
            <span class="span-title">Đặt lịch xem</span>
            <span class="span-title color-tsp">Max</span>
        </p>
        <div class="bg-chart">
            <span class="span-number left">{{ data.minOfBook }}</span>
            <span class="span-number right">{{ renderNumberShorten(data.maxOfBook) }}</span>
        </div>
        <div class="slider-blue" style="width: {{ data.percentOfBook }}%">
            <span>{{ renderNumberShorten(data.numberOfBook) }}</span>
        </div>
    </div>
    <div class="slider">
        <p class="p-span">
            <span class="span-title color-tsp">Min</span>
            <span class="span-title">Thương lượng</span>
            <span class="span-title color-tsp">Max</span>
        </p>
        <div class="bg-chart">
            <span class="span-number left">{{ data.minOfNegotiate }}</span>
            <span class="span-number right">{{ renderNumberShorten(data.maxOfNegotiate) }}</span>
        </div>
        <div class="slider-blue" style="width: {{ data.percentOfNegotiate }}%">
            <span>{{ renderNumberShorten(data.numberOfNegotiate) }}</span>
        </div>
    </div>
</div>
<div class="bl-review">
    <p class="p-text">Đánh giá từ khách hàng đi xem thực tế</p>
    <table class="table-review">
        <thead>
            <tr>
                <th>Đặc điểm đánh giá</th>
                <th>Điểm đánh giá</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td>Đường đi vào</td>
                <td class="td-star">
                    {{ data.scoreReviewOfStreet }} <i class="ic ic-star"></i>
                </td>
            </tr>
            <tr>
                <td>Vị trí, mặt tiền nha</td>
                <td class="td-star">
                    {{ data.scoreReviewOfPosition }} <i class="ic ic-star"></i>
                </td>
            </tr>
            <tr>
                <td>Kiến trúc nhà</td>
                <td class="td-star">
                    {{ data.scoreReviewOfHouseArchitecture }}
                    <i class="ic ic-star"></i>
                </td>
            </tr>
            <tr>
                <td>Giá trị căn nhà</td>
                <td class="td-star">
                    {{ data.scoreReviewOfHouseValue }}
                    <i class="ic ic-star"></i>
                </td>
            </tr>
            <tr>
                <td>Môi trường sống</td>
                <td class="td-star">
                    {{ data.scoreReviewOfSLifeEnv }} <i class="ic ic-star"></i>
                </td>
            </tr>
        </tbody>
    </table>
</div>
<button class="btn btn-report" onclick=" window.open('/user/listing-report/{{ data.listingId }}','_blank')">
    <i class="ic ic-report"></i>Xem báo cáo chi tiết
</button>