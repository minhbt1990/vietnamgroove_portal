{% include 'layouts/utility/header.volt' %}
<main class="l-main">
    <section class="p-top1 group-ef lazy-hidden">
        <div class="p-top1__box1">
            <div class="container">
                <div class="c-box1">
                    <div class="container">
                        <div class="c-box1__img1 efch-1 ef-img-r">
                            <img src="/assets/modules/landingpages-mkt/utility/images/img1.png" alt="img1.png">
                        </div>

                        <section class="c-box1__box1">
                            <h2 class="c-box1__title1 efch-2 ef-img-l">vietnamgroove đánh giá tiện ích khu vực như thế nào?</h2>
                        </section>
                    </div>
                </div>
            </div>
        </div>

        <div class="p-top1__box2">
            <div class="container">
                <div class="text1 efch-2 ef-img-t">
                    <p>Dựa trên những nghiên cứu sâu về hành vi người dùng và thói quen tìm kiếm bất động sản, Chấm điểm tiện ích được thiết kế giúp người dùng dễ dàng tìm kiếm hoặc lựa chọn các tiêu chí tìm kiếm.</p>
                    <p>Nhiệm vụ của vietnamgroove là cung cấp sự hiểu biết thực tế và chi tiết hơn về những gì mà Bạn – những vị khách hàng tương lai sẽ trải nghiệm – sẽ sống ở một ngôi nhà trên một con đường trong một khu phố sẽ như thế nào.</p>
                </div>
                <article class="box1 efch-3 ef-img-t">
                    <h3 class="c-title1">Cách thức chấm điểm tiện ích</h3>
                    <div class="box1_text1">
                        <p>Đội ngũ Thẩm định kết hợp cùng Chuyên viên Bất động sản am hiểu tường tận từng khu vực của vietnamgroove đã thực hiện hàng nghìn cuộc khảo sát thực tế và nghiên cứu chuyên sâu mọi ngõ ngách để có cơ sở đánh giá - xếp hạng các tiện ích này.</p>
                        <p>Điểm tiện ích của tài sản (nhà) được tính bằng tổng điểm đạt được chia tổng điểm tất cả hạng mục tiện ích hiện có. Tùy vào mục đích hoặc nhu cầu sử dụng mà điểm đánh giá sẽ khác nhau. Theo đó, điểm đánh giá dựa trên 4 nhu cầu chính</p>
                    </div>
                </article>
            </div>
        </div>

        <div class="p-top1__box3">
            <div class="container">
                <div class="c-box1 group-ef lazy-hidden">
                    <div class="container">
                        <div class="c-box1__box1">
                            <div class="c-row-list1">
                                <div class="row">
                                    <?php
                                    $arr1 = ['iconmoon-key', 'iconmoon-shop', 'iconmoon-insurance', 'iconmoon-building'];
                                    $arr2 = ['Mua để ở','Mua để kinh doanh', 'Mua để cho thuê', 'Mua để làm văn phòng'];
                                    $arr3 = ['Phải đáp ứng các tiêu chí như: mong muốn ở lâu dài, hàng xóm thân thiện, không ngập lụt, môi trường sống trong lành, nhiều cây xanh, yên tĩnh, an ninh, gần các siêu thị - trường học – bệnh viện,…',
                                    'Là những nơi cần: gần trường học, gần các khu vui chơi giải trí – mua sắm, gần các khu ăn uống và các tiện ích khác,…',
                                    'Phải có những yếu tố: môi trường sống trong lành, an ninh, gần các khu vui chơi giải trí trung tâm thành phố,…',
                                    'Phải đảm bảo các tiêu chí về: gần các khu hành chính, gần các ngân hàng, TTTM, ít kẹt xe, gần các khu ăn uống và tiện ích khác,…'];
                                    for($i = 0; $i < 4; $i++):
                                    ?>
                                    <div class="col-sm-6 col-md-6 list1_card1 efch ef-img-t">
                                        <section class="list1_inner">
                                            <h3 class="list1_title1">
                                                <i class="icon <?php echo $arr1[$i]; ?>"></i>
                                                <span class="text1"><?php echo $arr2[$i]; ?></span>
                                            </h3>

                                            <div class="list1_text1">
                                                <?php echo $arr3[$i]; ?>
                                            </div>
                                        </section>
                                    </div>
                                    <?php endfor; ?>
                                </div>
                            </div>
                        </div>

                        <div class="c-box1__img1 efch-1 ef-img-l">
                            <img src="/assets/modules/landingpages-mkt/utility/images/img2.png" alt="img2.png">
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="p-top2 group-ef lazy-hidden">
        <div class="container">
            <article class="p-top2__text1 efch-3 ef-img-t">
                <div class="container">
                    <h3 class="c-title1">Cách thức chấm điểm tiện ích</h3>
                    <p>Với ưu thế dữ liệu lớn - big data, vietnamgroove liên tục bổ sung các đánh giá mới về tiện ích từng Quận, nhờ đó Bạn - những vị khách hàng thông thái sẽ có cái nhìn tổng quan về khu vực hoặc Quận/ Huyện mà bạn muốn Mua - Thuê và Đầu tư. Các tiện ích chính mà vietnamgroove nghiên cứu/khảo sát bao gồm: </p>
                </div>
            </article>

            <div class="c-carousel1 c-carousel1-js">
                <div class="owl-carousel">
                    <?php 
                    $colors = ['icon_color1','icon_color2','icon_color3','icon_color4','icon_color5','icon_color6'];
                    $arr1 = ['iconmoon-file', 'iconmoon-book', 'iconmoon-medal', 'iconmoon-camera', 'iconmoon-5', 'iconmoon-6'];
                    $arr2 = ['Hành chính & Tài chính', 'Giáo dục', 'Sức khỏe & Y tế', 'Giải trí & Mua sắm', 'Ăn uống', 'Tiện ích khác'];
                    $arr3 = [
                    ['Uỷ ban nhân nhân', 'Đồn Công An', 'PCCC', 'Ngân hàng', 'Phòng công chứng'],
                    ['Trường mẫu giáo','Tiểu học', 'Trung học cơ sở', 'Trung học phổ thông', 'Đại học & Cao đẳng', 'Trung tâm giáo dục khác'],
                    ['Bệnh viện','Nhà thuốc', 'Phòng khám', 'Nha khoa'],
                    ['Trung tâm thương mại', 'Siêu thị', 'Chợ', 'Rạp chiếu phim', 'Khu vui chơi', 'Công viên'], 
                    ['Nhà hàng', 'Quán ăn', 'Quán nhậu', 'Cafe/Dessert', 'Tiệm bánh','Bar & Club'],
                    ['Gym Center', 'Spa & Messmage', 'Hair & Nail Salon', 'Khách sạn', 'Cây xăng'],
                    ];
                    for($i = 0; $i < 6; $i++): ?>
                    <a class="list1_card1 efch ef-img-t">
                        <article class="list1_info1">
                            <i class="icon <?php echo $arr1[$i] .' '.$colors[$i]; ?>"></i>
                            <h3 class="list1_title1"><?php echo $arr2[$i]; ?></h3>
                            <ul class="list1_child1">
                                <?php
                                foreach($arr3[$i] as $item):
                                ?>
                                <li><?php echo $item; ?></li>
                                <?php endforeach; ?>
                            </ul>
                        </article>
                    </a>
                    <?php endfor; ?>
                </div>
            </div>
        </div>
    </section>
</main>

{% include 'layouts/utility/footer.volt' %}