<script type="text/javascript">
    var list_name;
</script>
<div class="landingpage for-rent-content">
    <div class="bl-land-rent bl-vietnamgroove-1" id="bat-dong-san-cho-thue">
        <div class="container-fluid">
            <div class="bl-title">
                <h3 class="bl-inline title-h2"><a href="/thue/nha/hcm?src=rent_hot_box_more">Bất động sản cho thuê</a></h3>
                <a href="/thue/nha/hcm?src=rent_hot_box_more" class="a-readmore">Xem thêm</a>
            </div>
            <script type="text/javascript">
                list_name = "Bất động sản cho thuê";
            </script>
            <div id="bdsforrent-by-location"></div>
            <div class="home-ow-item">
                {% include 'index/_scrollable_listings' with ['isFirstLoad':true,"listings" : renthomes, 'type':'rent_hot'] %}
            </div>
        </div>
    </div>
    <div class="bl-project-rent  bl-vietnamgroove-1">
        <div class="container-fluid">
            <div class="bl-title">
                <h3 class="bl-inline title-h2"><a href="/thue/can-ho/hcm?src=rent_project_box_more">Dự án cho thuê</a></h3>
                <a href="/thue/can-ho/hcm?src=rent_project_box_more" class="a-readmore">Xem thêm</a>
            </div>
            <script type="text/javascript">
                list_name = "Dự án cho thuê";
            </script>
            <div class="home-ow-item">
                {% include 'index/_scrollable_listings_ccch' with ['isFirstLoad':true,"listings" : rentprojects, 'type':'rent_project'] %}
            </div>
        </div>
    </div>
    <div class="bl-land-hightlight  bl-vietnamgroove-1">
        <div class="container-fluid">
            <div class="bl-title">
                <h3 class="bl-inline title-h2">Bất động sản cho thuê theo quận</h3>
            </div>
            
        </div>
        {% include 'index/_hot_districts_thue.volt' %}
    </div>
</div>