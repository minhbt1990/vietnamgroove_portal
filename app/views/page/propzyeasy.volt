{% if (device == 'page-mobile') %}
    {% set col = 'col-1' %}
{% else %}
    {% set col = 'col-2' %}
{% endif %}
<div class="container-easy">
    <ol class="p-path">
        <li itemprop="itemListElement" itemscope itemtype="http://schema.org/ListItem">
            <a itemprop="item" href="/">
                <span itemprop="name">Trang chủ</span>
            </a>
            <meta itemprop="position" content="1" />
        </li>
        <li itemprop="itemListElement" itemscope itemtype="http://schema.org/ListItem">
            <span itemprop="item"><strong itemprop="name">Với vietnamgroove, mọi thứ Easy</strong></span>
            <meta itemprop="position" content="2" />
        </li>
    </ol>
    <div class="banner-top">
        <img class="img-top" src="/assets/modules/vietnamgrooveeasy/images/easy-banner.jpg" alt="">
    </div>
    <div class="content-easy {{ col }}">
        <div class="constrained">
            <div class="row">
                <div class="col-md-6">
                    <p class="text-img">BẠN MUỐN BÁN BẤT ĐỘNG SẢN</p>
                    <a href="https://vietnamgroove.vn/ky-gui-bds"><img class="img-block" src="/assets/modules/vietnamgrooveeasy/images/easy-2.jpg" alt=""></a>
                    <div class="row-5">
                        <img class="item-1" src="/assets/modules/vietnamgrooveeasy/images/icon_listing_1.png" alt="">
                        <p class="text">Bạn không biết phải làm sao để tiếp cận người mua một cách hiệu quả.</p>
                    </div>
                    <div class="row-5">
                        <img class="item-1" src="/assets/modules/vietnamgrooveeasy/images/icon_listing_2.png" alt="">
                        <p class="text">Chúng tôi có hàng ngàn khách hàng đang chờ mua bất động sản của bạn.</p>
                    </div>
                </div>
                <div class="col-md-6">
                    <p class="text-img">BẠN MUỐN MUA BẤT ĐỘNG SẢN</p>
                    <a href="https://vietnamgroove.vn/mua"><img class="img-block" src="/assets/modules/vietnamgrooveeasy/images/easy-3.jpg" alt=""></a>
                    <div class="row-5">
                        <img class="item-1" src="/assets/modules/vietnamgrooveeasy/images/icon_listing_3.png" alt="">
                        <p class="text">Bạn tự tìm kiếm, phải đi gặp nhiều người, đi xem thực tế nhiều sản phẩm.</p>
                    </div>
                    <div class="row-5">
                        <img class="item-1" src="/assets/modules/vietnamgrooveeasy/images/icon_listing_4.png" alt="">
                        <p class="text">Nhưng điều đó sẽ làm bạn tốn nhiều thời gian, công sức và đôi khi không an toàn cho bạn.</p>
                    </div>
                </div>
            </div>
            {% if (device == 'page-mobile') %}
                <p class="text-7-mobile">Hãy cho chúng tôi biết thông tin, nhân viên tư vấn của vietnamgroove sẽ liên hệ và giải đáp mọi thắc mắc của bạn.</p>
            {% else %}
                <div class="hold-text">
                    <p class="text-7">Hãy cho chúng tôi biết thông tin, nhân viên tư vấn của vietnamgroove sẽ liên hệ và giải đáp mọi thắc mắc của bạn.</p>
                </div>
            {% endif %}
            <div class="box-dang-ky form-request">
                <div class="form-group fullname">
                    <input type="text" class="form-control name" id="name" name="name" placeholder="Họ tên(*):" onblur="this.placeholder = 'Họ tên(*):';" onfocus="this.placeholder = '';" data-bv-field="name">
                </div>
                <div class="form-group phone-contact">
                    <input type="text" class="form-control phone" id="phone" name="phone" placeholder="Số điện thoại(*):" onblur="this.placeholder = 'Số điện thoại(*):';" onfocus="this.placeholder = '';" data-bv-field="phone">
                </div>
                <div class="form-group email-contact">
                    <input type="email" class="form-control email" id="email" name="email" placeholder="Email:" onblur="this.placeholder = 'Email:';" onfocus="this.placeholder = '';" data-bv-field="email">
                </div>
                <div class="form-group demand-contact">
                    <textarea name="demand" rows="4" class="form-control demand" id="demand" placeholder="Nhu cầu của bạn:" onblur="this.placeholder = 'Nhu cầu của bạn:';" onfocus="this.placeholder = '';"></textarea>
                </div>
                <div class="send-request">
                    <button type="button" class="btn btn-request">GỞI YÊU CẦU</button>
                </div>
            </div>

        </div>
    </div>
</div>
<style type="text/css">
.banner-top{
    z-index: 5
}
</style>
