<section class="bl-content">
    <div class="my-account-page">
        <div class="container-fluid">
        	<div class="bl-my-account">
        		<div class="row">
			        <input type="hidden" id="pageIndex" value="{{ pageIndex }}">
			        <input type="hidden" id="numberItem" value="{{ numberItem }}">
			        <input type="hidden" id="totalItems" value="{{ totalItems }}">
			        <input type="hidden" id="totalPages" value="{{ totalPages }}">
					{% include 'myuser/sidebar.volt' %}
        			<div class="col-md-9 col-sm-8 col-right">
        				<!-- Tab panes -->
						<div class="tab-content">
							<div role="tabpanel" class="tab-pane" id="tab-1">Thông tin cá nhân</div>
							<div role="tabpanel" class="tab-pane" id="tab-2">
								BĐS yêu thích
							</div>
							<div role="tabpanel" class="tab-pane active" id="tab-3">
								<div class="bl-header-tab">
									<h3>BĐS ký gửi ({{ totalItems }})</h3>
									<p>Những BĐS đã được tạo</p>
								</div>
								<div class="bl-listings">
									
								</div>
							</div>
							<div role="tabpanel" class="tab-pane" id="tab-4">
								Bộ sưu tập
							</div>
						</div>
        			</div>
        		</div>		
        	</div>
        </div>
    </div>
    <div class="ajax-loading text-center" style="display: none; padding: 5px;  position: fixed; top: 40%; left: 50%; z-index: 999;">
        <img src="/assets/images/loading.svg" style="margin-bottom: 10px"/>
        <div style="font-size: 14px; font-weight: bold">Đang tải thêm dữ liệu...</div>
    </div>
</section>
<!-- popup share v5 -->
<div class="modal fade modal-popup modal-detail modal-v5 popup-shared-detail" id="popup-shared-detail" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <button type="button" id="close-popup" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="modal-body">
                <h3>Chia sẻ bất động sản qua:</h3>
                <div class="bl-a-shared">
                    <a class="message" id="fb-message" data-url=""><i class="ic ic-mess"></i></a>
                    <a class="facebook btn-share" id="fb-share" data-href=""><i class="ic ic-fb"></i></a>
                    <a href="" id="share-mail" class="mail" title="Share by Email"><i class="ic ic-mail"></i></a>
                    <a class="zalo-share-button" data-href="" data-oaid="310578488608053699" data-layout="3" data-color="blue" data-customize="false"><i class="ic ic-zalo"></i></a>
                </div>
            </div>
        </div>
    </div>
</div>
<script src="https://sp.zalo.me/plugins/sdk.js"></script>