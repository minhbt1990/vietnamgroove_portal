<script type="text/javascript">
    var list_name;
</script>
<section class="bl-content for-rent-content">
    <div class="landingpage">
        {#<div class="search-in-detailt fixed margin-top-64" id="search-in-detailt">
            {% include 'index/_search_bar.volt' %}   
        </div>#}
        <div class="bl-banner">
            <div class="container-fluid">
                <div class="bl-text">
                    <h2>Thuê bất động sản</h2>
                    <p>Bạn đang muốn mua nhà riêng, chung cư/căn hộ, đất nền hay các dự án, khu dân cư hot nhất hiện nay?<br>Với tổng số hơn [Số lượng listing] bất động sản đang được giao dịch, vietnamgroove mang đến cho bạn nhiều <br> sự lựa chọn phù hợp với nhu cầu, được chọn lọc và thẩm định.</p>
                </div>
            </div>
        </div>
        <div class="bl-land-rent">
            <div class="container-fluid">
                <div class="bl-title">
                    <h3 class="bl-inline h3-title"><a href="/thue/nha/hcm?src=rent_hot_box_more">Bất động sản cho thuê</a></h3>
                    <a href="/thue/nha/hcm?src=rent_hot_box_more" class="a-readmore">Xem thêm</a>
                </div>
                <script type="text/javascript">
                    list_name = "Bất động sản cho thuê";
                </script>
                <div class="home-ow-item">
                    {% include 'index/_scrollable_listings' with ['isFirstLoad':true,"listings" : renthomes, 'type':'rent_hot'] %}
                </div>
            </div>
        </div>
        <div class="bl-project-rent">
            <div class="container-fluid">
                <div class="bl-title">
                    <h3 class="bl-inline h3-title"><a href="/thue/can-ho-chung-cu?src=rent_project_box_more">Dự án cho thuê</a></h3>
                    <a href="/thue/can-ho-chung-cu?src=rent_project_box_more" class="a-readmore">Xem thêm</a>
                </div>
                <script type="text/javascript">
                    list_name = "Dự án cho thuê";
                </script>
                <div class="home-ow-item">
                    {% include 'index/_scrollable_listings_ccch' with ['isFirstLoad':true,"listings" : rentprojects, 'type':'rent_project'] %}
                </div>
            </div>
        </div>
        <div class="bl-land-hightlight">
            <div class="container-fluid">
                <div class="bl-title">
                    <h3 class="bl-inline h3-title">Bất động sản cho thuê theo quận</h3>
                </div>
                
            </div>
            {% include 'index/_hot_districts_thue' with ["full_width" : "container-fluid"] %}
        </div>
    </div>
</section>
