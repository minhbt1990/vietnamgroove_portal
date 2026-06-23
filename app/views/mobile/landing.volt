<script type="text/javascript">
    var dialogWindowsType = "{{ pageInfo.listingTypeId == 1 ? 'rao bán' : 'cho thuê' }}";
    var list_name;
</script>
<div class="bl-content landing-mobile">
    <div class="bl-banner">
        <div class="bl-text">
            <h2>Thuê bất động sản</h2>
            <p>Bạn đang muốn mua nhà riêng, chung cư/căn hộ, đất nền hay các dự án, khu dân cư hot nhất hiện nay? Với tổng số hơn [Số lượng listing] bất động sản đang được giao dịch, vietnamgroove mang đến cho bạn nhiều sự lựa chọn phù hợp với nhu cầu, được chọn lọc và thẩm định.</p>
        </div>
    </div>
    <div class="bl-land-rent">
        <div class="bl-title">
            <a href="/thue/nha/hcm?src=rent_hot_box_more">
                <h3 class="bl-inline h3-title">Bất động sản cho thuê</h3>
                <span class="bl-inline a-readmore"></span>
            </a>
        </div>
        <script type="text/javascript">
            list_name = "Bất động sản cho thuê";
        </script>
        {% include 'mobile/_scrollable_listings' with ["listings" : renthomes, 'type':'rent_hot'] %}
    </div>
    <div class="bl-project-rent">
        <div class="bl-title">
            <a href="/thue/can-ho-chung-cu?src=rent_project_box_more">
                <h3 class="bl-inline h3-title">Dự án cho thuê</h3>
                <span class="bl-inline a-readmore"></span>
            </a>
        </div>
        <script type="text/javascript">
            list_name = "Dự án cho thuê";
        </script>
        {% include 'mobile/_scrollable_listings_ccch' with ["listings" : rentprojects, 'type':'rent_project'] %}
    </div>
    <div class="bl-land-hightlight">
        <div class="bl-title">
            <a href="">
                <h3 class="bl-inline h3-title">Bất động sản cho thuê theo quận</h3>
                <span class="bl-inline a-readmore"></span>
            </a>
        </div>
        {% include 'mobile/_hot_districts_thue.volt' %}
    </div>
</div>

