<!--NHU CẦU-->
<div class="bl-content">
    <input type="hidden" id="pos" value="{{ pos }}"/>
    <div class="main-page career" id="career">
        <div class="bl-banner">
            <p class="job-p-text"></p>
            <p class="p-register">Đăng ký và gửi CV theo mẫu bên dưới website <br> Liên hệ: <b>0934.064.486</b> - Email: <a href="mailto:tuyendung@vietnamgroove.com?Subject=Liên hệ" class="color-orange">tuyendung@vietnamgroove.com</a></p>
        </div>
        <div class="content-nghe-nghiep">
            <div class="bl-career-5">
                <div class="container-fluid">
                    <div class="text-center">
                        <h2 class="title-career">vietnamgroove Tuyển Dụng</h2>
                    </div>
                    <div class="panel-group" id="panel-career" role="tablist" aria-multiselectable="true">
                        {% for index,listing in listings %}
                            <div class="panel panel-default">
                                <div class="panel-heading" role="tab" id="headingOne">
                                    <h4 class="panel-title">
                                        <a role="button" data-toggle="collapse" data-parent="#panel-career" href="#collapse{{ index }}" aria-expanded="{{index==0?'true':'false'}}" aria-controls="collapse{{ index }}">
                                            {{ listing.name }} <span>( {{ listing.items|length }} cơ hội việc làm )</span>
                                        </a>
                                    </h4>
                                </div>
                                <div id="collapse{{ index }}" class="panel-collapse  {{index==0?'in':'collapse'}}" role="tabpanel" aria-labelledby="heading{{ index }}">
                                    <div class="panel-body">
                                        <ul>
                                            {% if(is_array(listing.items) or is_object(listing.items)) %}
                                                {% for item in listing.items %}
                                                    <li>
                                                        <p>{{ item.name }} <a class="open-position" href="javascript:;" data-url="{{ name(item.name) }}-{{ item.id }}" data-name="{{ strid(item.name) }}">Chi tiết</a></p>
                                                    </li>
                                                {% endfor %}
                                            {% endif %}
                                        </ul>
                                    </div>
                                </div>
                            </div>
                        {% endfor %}
                    </div>
                </div>
            </div>
            <div class="bl-career-1">
                <div class="container-fluid">
                    <div class="text-center">
                        <h2 class="title-career">Văn Phòng Làm Việc</h2>
                    </div>
                    <div class="row">
                        <div class="col-sm-4">
                            <img src="/assets/modules/nghe-nghiep/images/version-4/img-1.png" alt="" />
                        </div>
                        <div class="col-sm-4">
                            <img src="/assets/modules/nghe-nghiep/images/version-4/img-2.png" alt="" />
                        </div>
                        <div class="col-sm-4">
                            <img src="/assets/modules/nghe-nghiep/images/version-4/img-3.png" alt="" />
                        </div>
                        <div class="col-sm-4">
                            <img src="/assets/modules/nghe-nghiep/images/version-4/img-4.png" alt="" />
                        </div>
                        <div class="col-sm-4">
                            <div class="col-info-company">
                                <p class="p-text-1">Địa Chỉ Văn Phòng:</p>
                                <p class="p-address">Trụ sở: Tầng 5, Tòa Nhà Flemington, Số 182, Lê Đại Hành, Phường 15, Quận 11, Thành phố Hồ Chí Minh</p>
                                <p class="p-center">Trung tâm giao dịch: <a href="/diem-giao-dich" style="color: #fff">26 Trung Tâm ở các Quận, Huyện</a></p>
                            </div>
                        </div>
                        <div class="col-sm-4">
                            <img src="/assets/modules/nghe-nghiep/images/version-4/img-5.png" alt="" />
                        </div>
                        <div class="col-sm-4">
                            <img src="/assets/modules/nghe-nghiep/images/version-4/img-6.png" alt="" />
                        </div>
                        <div class="col-sm-4">
                            <img src="/assets/modules/nghe-nghiep/images/version-4/img-7.png" alt="" />
                        </div>
                        <div class="col-sm-4">
                            <img src="/assets/modules/nghe-nghiep/images/version-4/img-8.png" alt="" />
                        </div>
                    </div>
                </div>
            </div>
            <div class="bl-career-2">
                <div class="container-fluid">
                    <div class="text-center">
                        <h2 class="title-career">Giới Thiệu</h2>
                    </div>
                    <div class="bl-white">
                        <div class="row">
                            <div class="col-sm-4">
                                <h2 class="title-career-2">Giới Thiệu</h2>
                                <div class="slider-scroll">
                                    <p>vietnamgroove là công ty dịch vụ bất động sản tiên phong ứng dụng công nghệ thông tin kết hợp với dịch vụ tư vấn pháp lý, tài chính đem đến trải nghiệm mua – bán nhà khép kín, an toàn và hiệu quả.</p>
                                    <p>vietnamgroove có đội ngũ luật sư cung cấp thông tin về pháp lý và quy hoạch, chuyên viên tư vấn tài chính, xu hướng đầu tư trước khi xem nhà thực tế. Nhằm giúp khách hàng đủ thông tin để đưa ra quyết định mua bán nhà an toàn và tiết kiệm thời gian.</p>
                                    <p>vietnamgroove đã và đang xây dựng chuỗi 26 trung tâm giao dịch bất động sản phủ rộng nhiều nơi tại Tp Hồ Chí Minh, kết hợp với xe đưa đón khách hàng đi xem nhà, công chứng và đặt cọc. Đem đến trải nghiệm giao dịch tiện lợi nhất</p>
                                    <p>vietnamgroove khác biệt so với thị trường ở quy trình hóa giao dịch bất động sản đảm bảo việc giao dịch diễn ra an toàn, hiệu quả nhất. vietnamgroove đặt mục tiêu đến 2020 chiếm lĩnh thị trường mua bán nhà phố cả nước, góp phần nâng cao sự </p>
                                </div>
                            </div>
                            <div class="col-sm-8">
                                <iframe class="iframe-video" src="https://www.youtube.com/embed/1zRTA-bVy8o" width="100%" height="400" frameborder="0" allow="autoplay; encrypted-media" allowfullscreen></iframe>
                            </div>
                        </div>
                    </div>
                    <div class="bl-white">
                        <div class="row">
                            <div class="col-sm-8">
                                <div class="bl-banner-2">
                                    <h2><span>vietnamgroove</span> Là Công Ty Dịch Vụ Bất Động Sản</h2>
                                    <p>Tiên phong ứng dụng công nghệ thông tin kết hợp với dịch vụ tư vấn pháp lý, tài chính đem đến trải nghiệm Mua - Bán nhà khép kín, an toàn và hiệu quả</p>
                                </div>
                            </div>
                            <div class="col-sm-4">
                                <h2 class="title-career-2">Cách Thức Hoạt Động:</h2>
                                <p class="p-col-text">vietnamgroove có công nghệ hỗ trợ, dịch vụ chuyên nghiệp, các chuyên gia tư vấn bất động sản, đội ngũ luật sư tư vấn pháp lý, giúp việc giao dịch bất động sản trở nên an toàn và hiệu quả nhất.</p>
                            </div>
                        </div>
                    </div>
                    <div class="row bl-value">
                        <div class="col-sm-4">
                            <div class="bl-white">
                                <h2 class="title-career-2">Sứ Mệnh</h2>
                                <ul>
                                    <li>- Nâng cao tính minh bạch trong giao dịch bất động sản tại Việt Nam</li>
                                    <li>- Nâng tầm trải nghiệm về giao dịch an toàn, hiệu quả và nhanh nhất trên thị trường bất động sản Việt Nam</li>
                                </ul>
                            </div>
                        </div>
                        <div class="col-sm-4">
                            <div class="bl-white">
                                <h2 class="title-career-2">Giá Trị Cốt Lõi</h2>
                                <ul>
                                    <li>- Giúp mọi người mua ngôi nhà an toàn</li>
                                    <li>- Trợ giúp Người bán nhà được giá</li>
                                    <li>- Đóng góp vào sự phát triển thị trường bất động sản Việt Nam</li>
                                </ul>
                            </div>
                        </div>
                        <div class="col-sm-4">
                            <div class="bl-white">
                                <h2 class="title-career-2">Ứng Cử Viên Lý Tưởng</h2>
                                <ul>
                                    <li>- Thích công nghệ, yêu bất động sản</li>
                                    <li>- Thích thử thách, mê khám phá</li>
                                    <li>- Mê kiếm tiền, thích thăng tiến</li>
                                    <li>- Yêu Sài Gòn, thích môi trường làm việc quốc tế</li>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="bl-career-3">
                <div class="container-fluid">
                    <div class="text-center">
                        <h2 class="title-career">Con Người</h2>
                    </div>
                    <div class="bl-white">
                        <div class="row">
                            <div class="col-sm-8">
                                <img src="/assets/modules/nghe-nghiep/images/version-4/img-vietnamgroove.jpg" alt="" />
                            </div>
                            <div class="col-sm-4 col-director">
                                <h2 class="title-career-3">Mr. John Le</h2>
                                <p class="p-director">Nhà sáng lập vietnamgroove</p>
                                <p class="p-quote">"vietnamgroove mang lại cho bạn cơ hội trải nghiệm môi trường làm việc chuyên nghiệp mang phong cách quốc tế tại Việt Nam. Ở vietnamgroove, bạn tự do tư duy sáng tạo và thể hiện tài năng của mình. Hãy cùng nhau làm việc, thảo luận và mang lại kết quả tốt nhất cho khách hàng, tạo ra những giá trị cho xã hội”</p>
                            </div>
                        </div>
                    </div>
                    <div class="bl-white">
                        <div class="row">
                            <div class="col-sm-4">
                                <h2 class="title-career-3">Nhân viên vietnamgroove</h2>
                                <p class="p-quote">“vietnamgroove có một môi trường sáng tạo, năng động, phù hợp với những người trẻ như mình. Đặc biệt, vietnamgroove luôn trân trọng những ý kiến, đóng góp của nhân viên để xây dựng quy trình, hệ thống ngày một tốt hơn.” <br> “Tại vietnamgroove, mình rất ấn tượng về môi trường làm việc, các sếp tạo điều kiện để phát huy hết khả năng của mình, đồng nghiệp trẻ trung và luôn giúp đỡ nhau.” <br> “Được công ty hỗ trợ rất nhiều trong công việc, từ khách mua, khách bán và hệ thống phần mềm nên mình bán được rất nhiều nhà và thu nhập rất cao”</p>
                            </div>
                            <div class="col-sm-8">
                                <iframe class="iframe-video" src="https://www.youtube.com/embed/jZRFwZ3RTf4?ecver=2" width="100%" height="400" frameborder="0" allow="autoplay; encrypted-media" allowfullscreen></iframe>
                            </div>
                        </div>
                    </div>
                    <div class="bl-white">
                        <div class="row">
                            <div class="col-sm-8">
                                <iframe class="iframe-video" src="https://www.youtube.com/embed/H0LB_0aJohg?ecver=2" width="100%" height="400" frameborder="0" allow="autoplay; encrypted-media" allowfullscreen></iframe>
                            </div>
                            <div class="col-sm-4 col-why">
                                <h2 class="title-career-3">Tại Sao Chọn vietnamgroove</h2>
                                <ul>
                                    <li>- Được làm việc trong những ngành hot nhất thị trường: bất động sản và công nghệ</li>
                                    <li>- Môi trường làm việc hiện đại, chuyên nghiệp, năng động và thân thiện</li>
                                    <li>- Công ty phát triển nhanh, có nhiều cơ hội học hỏi và thăng tiến</li>
                                    <li>- Lương, thưởng dựa trên năng lực và sự đóng góp</li>
                                    <li>- Được tham gia các hoạt động đào tạo, team building của công ty</li>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="bl-career-4">
                <div class="container-fluid">
                    <div class="text-center">
                        <h2 class="title-career">Phúc Lợi Công Ty</h2>
                    </div>
                    <div class="row">
                        <div class="col-sm-4">
                            <div class="bl-white">
                                <h3 class="h3-title h3-title-1">Bonus</h3>
                            </div>
                        </div>
                        <div class="col-sm-4">
                            <div class="bl-white">
                                <h3 class="h3-title h3-title-2">Healthcare Plan</h3>
                            </div>
                        </div>
                        <div class="col-sm-4">
                            <div class="bl-white">
                                <h3 class="h3-title h3-title-3">Training</h3>
                            </div>
                        </div>
                        <div class="col-sm-4">
                            <div class="bl-white">
                                <h3 class="h3-title h3-title-4">Team Activities</h3>
                            </div>
                        </div>
                        <div class="col-sm-4">
                            <div class="bl-white">
                                <h3 class="h3-title h3-title-5">Awards</h3>
                            </div>
                        </div>
                        <div class="col-sm-4">
                            <div class="bl-white">
                                <h3 class="h3-title h3-title-6">Paid Leave</h3>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

{% for listing in listings %}
    {% if(is_array(listing.items) or is_object(listing.items)) %}
        {% for item in listing.items %}
            <div class="modal fade modal-popup popup-tuyendung-content id-{{ item.id }}" id="popup-{{ strid(item.name) }}" role="dialog">
                <div class="modal-dialog modal-lg" role="document">
                    <div class="modal-content content-modal-tuyendung">
                        <button type="button" class="close close-pos" data-dismiss="modal" aria-label="Close"></button>
                        <div class="modal-body">
                            <p class="title-popup">{{ item.name }}</p>
                            <hr/>
                            <p class="content-tuyendung">
                                {{ item.content }}
                            </p>
                            <div class="submit-nop" data-id ="{{ item.id }}" data-title="{{ item.name }}" data-popup="popup-{{ strid(item.name) }}">NỘP HỒ SƠ</div>
                        </div>
                    </div>
                </div>
            </div>
        {% endfor %}
    {% endif %}
{% endfor %}

<div class="modal fade modal-popup popup-tuyendung-content" id="popup-infos-ungtuyen" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content content-modal-tuyendung">
            <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="modal-body">
                <p class="title-popup-ungtuyen">Ứng tuyển ngay</p>
                <hr/>
                <form class="form-apply" onsubmit="event.preventDefault();">
                    <input class="form-control" type="hidden" name="id" value=""/>
                    <div class="row">
                        <div class="col-md-6">
                            <div class="form-group">
                                <input class="form-control" type="text" name="lastname" placeholder="Họ (*)" />
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="form-group">
                                <input class="form-control" type="text" name="firstname" placeholder="Tên (*)" />
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="form-group">
                                <input class="form-control" type="email" name="email" placeholder="Email (*)" />
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="form-group">
                                <input class="form-control" type="text" name="phone" placeholder="Điện thoại (*)" />
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="form-group">
                                <input class="form-control" type="text" name="position" placeholder="Vị trí ứng tuyển (*)" />
                            </div>
                        </div>
                        <div class="col-md-6 col-upload">
                            <div class="row">
                                <div class="col-md-8">
                                    <p class="p-text"><b>Đính kèm hồ sơ (*)</b> <br>
                                        <span id="file-name">(định dạng .doc, .docx, <br/>.pdf nhỏ hơn 3mb)</span>
                                    </p>
                                    <div class="form-group text-file">
                                        <input class="form-control btn btn-upload" id="file-upload" type="file" name="file" />
                                    </div>
                                </div>
                                <div class="col-md-4">
                                        <button class="btn btn-upload" id="select-file">Chọn tập tin</button>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-12 text-center">
                            <button class="btn btn-apply">Ứng tuyển ngay</button>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
