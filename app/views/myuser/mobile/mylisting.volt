<div id="bl-child-header-mobile" class="header-mobile bl-header-page">
    <div class="bl-inline col-10 text-left">
        <a href="{{backLink}}" class="a-back"></a>
    </div>
    <div class="bl-inline col-80 text-center">
        <p class="p-title">BĐS ký gửi ({{ totalItems }})</p>
    </div>
</div>
<div class="bl-content mobile-love">
    <input type="hidden" id="pageIndex" value="{{ pageIndex }}">
    <input type="hidden" id="numberItem" value="{{ numberItem }}">
    <input type="hidden" id="totalItems" value="{{ totalItems }}">
    <input type="hidden" id="totalPages" value="{{ totalPages }}">
    <div class="yeu-thich">
        <div class="bl-content-love">
            <div class="col-listing">
                
            </div>
        </div>
        <div class="ajax-loading text-center" style="display: none; padding: 5px;  position: fixed; top: 40%; left: 0%; z-index: 999;">
            <img src="/assets/images/loading.svg" style="margin-bottom: 10px"/>
            <div style="font-size: 14px; font-weight: bold">Đang tải thêm dữ liệu...</div>
        </div>
    </div>
</div>
<!-- popup share v5 -->
<div class="modal fade modal-popup modal-detail modal-v5 popup-shared-detail" id="popup-shared-detail" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <button type="button" id="close-popup" class="closed" data-dismiss="modal" aria-label="Close"></button>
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