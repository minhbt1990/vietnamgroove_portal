<div class="container-incentives">
    <ol class="p-path">
        <li itemprop="itemListElement" itemscope itemtype="http://schema.org/ListItem">
            <a itemprop="item" href="/">
                <span itemprop="name">Trang chủ</span>
            </a>
            <meta itemprop="position" content="1" />
        </li>
        <li itemprop="itemListElement" itemscope itemtype="http://schema.org/ListItem">
            <span itemprop="item"><strong itemprop="name">Ưu đãi Ký gửi BĐS độc quyền</strong></span>
            <meta itemprop="position" content="2" />
        </li>
    </ol>
    <div class="content-incentives">
        {% if (device == 'page-mobile') %}
            <img class="img-incentives" src="/assets/modules/landingpages-mkt/uudai/images/mobile.jpg" />
            <a class='link-image a-mobile' href='https://vietnamgroove.vn/tin-tuc/dang-tin-doc-quyen-nhan-goi-ho-tro-50-trieu'></a>
        {% else %}
            <img class="img-incentives" src="/assets/modules/landingpages-mkt/uudai/images/desktop.jpg" />
            <a class='link-image' href='https://vietnamgroove.vn/tin-tuc/dang-tin-doc-quyen-nhan-goi-ho-tro-50-trieu'></a>
        {% endif %}
    </div>
    <div class="box-dang-ky form-uudai">
        <div class="col">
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
        </div>
        <div class="send-request">
            <button type="button" class="btn btn-request">GỞI YÊU CẦU</button>
        </div>
    </div>
</div>
