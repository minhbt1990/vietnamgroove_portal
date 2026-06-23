<!--NHU CẦU-->
<div class="bl-content">
	<div class="agentpage">
        <!--banner agentpage-->
        <div class="banner-agentpage">
            <div class="container">
                <div class="row-banner">
                    <h2>Đối tác môi giới của vietnamgroove</h2>
                    {% if(user['type_user'] == 3 or user['type_user'] == 2) %}
                        <div class="text-center">
                            <button id="register-contact-owner" class="btn btn-buy">Đăng ký ngay</button>
                        </div>
                    {% elseif (!user) %}
                        <div class="text-center">
                            <button id="register-contact-now" class="btn btn-buy">Đăng ký ngay</button>
                        </div>
                    {% endif %}
                </div>
            </div>
        </div>

        <!--become agentpage-->
        <div class="become-agentpage">
            <div class="container">
                <div class="container-new-agent">  
                    <h1 class="title-vietnamgroove">TRỞ THÀNH ĐỐI TÁC MÔI GIỚI CỦA vietnamgroove</h1>
                    <p>Hoàn thành sứ mệnh thắp lên giấc mơ an cư - lạc nghiệp cho khách hàng với tư cách của một Đối tác môi giới của vietnamgroove</p>
                    <div class="row">
                        <div class="col-md-6 col-left">
                            <h2 class="title-become-agent">Vấn đề của bạn</h2>
                            <ul class="list-become-agent">
                                <li>Thông tin bất động sản thiếu xác thực, gặp khó khăn trong việc tìm kiếm và giới thiệu cho khách hàng</li>
                                <li>Không có một cơ sở dữ liệu bất động sản tập trung</li>
                                <li>Chưa có một cộng đồng môi giới hoạt động minh bạch, hợp tác giao dịch chia sẻ lợi ích</li>
                            </ul>
                        </div>
                        <div class="col-md-6 col-right">
                            <h2 class="title-become-agent">vietnamgroove là giải pháp</h2>
                            <ul class="list-become-agent">
                                <li>Cung cấp sản phẩm xác thực, kết nối giao dịch với khách hàng có nhu cầu thực</li>
                                <li>Một cơ sở dữ liệu tập trung với thông tin xác thực, cập nhật liên tục thông tin về các bất động sản trên thị trường</li>
                                <li>Cộng đồng môi giới hoạt động dựa trên những quy định rõ ràng khi đăng ký tham gia, chia sẻ lợi ích chung một cách công bằng trong các giao dịch hợp tác</li>
                            </ul>
                        </div>
                    </div><!--#row-->         
                </div>
            </div>
            
        </div>

        <!--activity agentpage-->
        <div class="activity-agentpage">
            <div class="container">
                <div class="container-new-agent">
                    <h1 class="title-vietnamgroove">MÔI GIỚI HOẠT ĐỘNG NHƯ THẾ NÀO TRÊN vietnamgroove?</h1>
                    <div class="row">
                        <div class="div-body">
                            <div class="line-activity line-activity-left"></div>
                            <div class="col-md-6 col-left">
                                <p class="information-bds">Bạn cần tìm khách mua/thuê?</p>
                                <div class="media">
                                    <img class="media-object pull-left" src="/assets/modules/moi-gioi/images/icons/icon-agent-1.png" alt="Image">
                                    <div class="media-body">
                                        <p>Truy cập Cổng thông tin Môi giới</p>
                                    </div>
                                </div><!--#media-->
                                <div class="media">
                                    <img class="media-object pull-left" src="/assets/modules/moi-gioi/images/icons/icon-agent-2.png" alt="Image">
                                    <div class="media-body">
                                        <p>Ký gửi BĐS và chia sẻ BĐS Bất động sản với bạn bè và người quen trên mạng xã hội</p>
                                    </div>
                                </div><!--#media-->
                                <div class="media">
                                    <img class="media-object pull-left" src="/assets/modules/moi-gioi/images/icons/icon-agent-3.png" alt="Image">
                                    <div class="media-body">
                                        <p>Xác nhận lịch xem thực tế với khách thuê/mua từ vietnamgroove</p>
                                    </div>
                                </div><!--#media-->
                                <div class="media">
                                    <img class="media-object pull-left" src="/assets/modules/moi-gioi/images/icons/icon-agent-4.png" alt="Image">
                                    <div class="media-body">
                                        <p>Hỗ trợ khách thuê/mua giao dịch Bất động sản</p>
                                    </div>
                                </div><!--#media-->
                                <div class="media">
                                    <img class="media-object pull-left" src="/assets/modules/moi-gioi/images/icons/icon-agent-5.png" alt="Image">
                                    <div class="media-body">
                                        <p>Nhận hoa hồng khi giao dịch Bất động sản được ký kết</p>
                                    </div>
                                </div><!--#media-->
                            </div><!--#col-left-->
                        </div>
                        <div class="div-body">
                            <div class="line-activity line-activity-right"></div>
                            <div class="col-md-6 col-right">
                                <p class="information-bds">Bạn cần tìm bất động sản mua/thuê phù hợp?</p>
                                <div class="media">
                                    <img class="media-object pull-left" src="/assets/modules/moi-gioi/images/icons/icon-agent-1.png" alt="Image">
                                    <div class="media-body">
                                        <p>Truy cập Cổng thông tin Môi giới</p>
                                    </div>
                                </div><!--#media-->
                                <div class="media">
                                    <img class="media-object pull-left" src="/assets/modules/moi-gioi/images/icons/icon-agent-6.png" alt="Image">
                                    <div class="media-body">
                                        <p>Tìm kiêm thông tin Bất động sản phù hợp. Hoàn toàn miễn phí</p>
                                    </div>
                                </div><!--#media-->
                                <div class="media">
                                    <img class="media-object pull-left" src="/assets/modules/moi-gioi/images/icons/icon-agent-3.png" alt="Image">
                                    <div class="media-body">
                                        <p>Đặt lịch xem thực tế các Bất động sản phù hợp với nhu cầu của khách thuê/mua</p>
                                    </div>
                                </div><!--#media-->
                                <div class="media">
                                    <img class="media-object pull-left" src="/assets/modules/moi-gioi/images/icons/icon-agent-7.png" alt="Image">
                                    <div class="media-body">
                                        <p>Làm việc cùng Đối tác môi giới của vietnamgroove khác để thương lượng hợp tác</p>
                                    </div>
                                </div><!--#media-->
                                <div class="media">
                                    <img class="media-object pull-left" src="/assets/modules/moi-gioi/images/icons/icon-agent-5.png" alt="Image">
                                    <div class="media-body">
                                        <p>Nhận hoa hồng khi giao dịch Bất động sản được ký kết</p>
                                    </div>
                                </div><!--#media-->
                            </div><!--#col-right-->
                        </div>
                    </div>
                </div>
            </div>
            
        </div>

        <!--why become agentpage-->
        <div class="why-become-agentpage">
            <div class="container">
                <div class="line-top"></div>
                <h1 class="title-vietnamgroove">VÌ SAO NÊN TRỞ THÀNH ĐỐI TÁC MÔI GIỚI CỦA vietnamgroove?</h1>
                <div class="row">
                    <div class="col-md-6 col-left">
                        <img src="/assets/modules/moi-gioi/images/img-persons.png" class="img-responsive" />
                    </div>
                    
                    <div class="div-body">
                        <div class="line"></div>
                        <div class="col-md-6 col-right">
                            <div class="media">
                                <img class="media-object pull-left" src="/assets/modules/moi-gioi/images/icons/icon-agent-8.png" alt="Image">
                                <div class="media-body">
                                    <h4 class="media-heading">Cơ hội</h4>
                                    <p>Hợp tác và kết nối, mở rộng mạng lưới cùng các Đối tác môi giới của vietnamgroove khác</p>
                                </div>
                            </div><!--#media-->
                            <div class="media">
                                <img class="media-object pull-left" src="/assets/modules/moi-gioi/images/icons/icon-agent-9.png" alt="Image">
                                <div class="media-body">
                                    <h4 class="media-heading">Hữu ích</h4>
                                    <p>Nâng cao kỹ năng chuyên môn, được hỗ trợ về công nghệ, học hỏi kinh nghiệm đúc kết từ trải nghiệm thực tế</p>
                                </div>
                            </div><!--#media-->
                            <div class="media">
                                <img class="media-object pull-left" src="/assets/modules/moi-gioi/images/icons/icon-agent-10.png" alt="Image">
                                <div class="media-body">
                                    <h4 class="media-heading">Kinh tế</h4>
                                    <p>Tìm kiếm - Ký gửi BĐS - quản lý thông tin bất động sản tập trung trên một kênh duy nhất</p>
                                </div>
                            </div><!--#media-->
                            <div class="media">
                                <img class="media-object pull-left" src="/assets/modules/moi-gioi/images/icons/icon-agent-11.png" alt="Image">
                                <div class="media-body">
                                    <h4 class="media-heading">Tiềm năng</h4>
                                    <p>Tiếp cận nhiều khách hàng tiềm năng có nhu cầu mua/thuê bất động sản có thật</p>
                                </div>
                            </div><!--#media-->
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!--agentpage-portal-->
        <div class="agentpage-portal">
            <div class="container">
                <div class="row-agentportal">
                    <div class="block-1">
                        <h3 class="title-agent-portal">CỔNG THÔNG TIN MÔI GIỚI</h3>
                        <p>Cổng thông tin Môi giới là cổng thông tin dành riêng cho các nhà môi giới đối tác vietnamgroove truy cập. Điểm đặc biệt của Cổng thông tin Môi giới:</p>
                        <ul>
                            <li>Tìm kiếm và cập nhật thông tin những BĐS bất động sản phân loại theo đúng khu vực, giá của từng nhu cầu môi giới</li>
                            <li>Quản lý các giao dịch bất động sản với khách hàng hoặc chủ sở hữu</li>
                            <li>Nhận cập nhật thông tin nhu cầu khách mua/ thuê từ vietnamgroove</li>
                            <li>Kết nối với các môi giới với các thông tin chi tiết về giao dịch, khu vực hoạt động của từng môi giới</li>
                        </ul>
                    </div>
                    {#<button id="register-agent" class="btn btn-agentpage-portal GAClick MPClick" cat="agentpage" label="Click-become-agent">Trở thành Đối tác môi giới của vietnamgroove</button>#}
                </div>
            </div>
        </div>
    </div>
</div>
<div class="modal modal-popup" id="check-phone" role="dialog">
	<div class="modal-dialog" role="document">
		<div class="modal-content">
			<div class="text-center modal-body">
                <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
				<form id="form-check-phone">
					<h3> Xác nhận thông tin</h3>
					<div class="form-group">
						<div class="div-fullname">
							<input type="text" name="name" class="form-control"  placeholder="Nhập tên"/>
						</div>
					</div>
					<div class="form-group">
						<div class="div-phone">
							<input type="text" name="phone" class="form-control"  placeholder="Nhập số điện thoại"/>
						</div>
					</div>
					<button type="button" class="btn send-check-phone">Gửi</button>
				</form>
			</div>
		</div>
	</div>
</div>
<div class="modal modal-popup" id="modal-send-otp" role="dialog">
	<div class="modal-dialog" role="document">
		<div class="modal-content">
			<div class="text-center modal-body">
                <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
				<form id="form-otp" class="form-otp">
					<h2>Xác Thực Tài Khoản</h2>
					<p class="p-send">Vui lòng nhập mã xác thực được gửi đến số điện thoại đã đăng ký để tiếp tục</p>
					<form method="post" action="/gui-otp">
						<input type="text" class="otp-item" name="otp_1">
						<input type="text" class="otp-item" name="otp_2">
						<input type="text" class="otp-item" name="otp_3">
						<input type="text" class="otp-item" name="otp_4">
						<input type="text" class="otp-item" name="otp_5">
						<input type="text" class="otp-item" name="otp_6">
						<button type="button" class="btn" id="confirm-otp">Xác thực</button>
					</form>
					<p class="p-re-send">Chưa nhận được mã xác minh ?
						<a href="javascipt:;" id="resend-otp"> Yêu cầu gửi lại</a>
					</p>
				</form>
			</div>
		</div>
	</div>
</div>
