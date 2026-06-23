<!-- popup share v5 -->
<div class="modal fade modal-popup modal-detail modal-v5 popup-shared-detail" id="popup-shared-detail" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <button type="button" id="close-popup" class="close" data-dismiss="modal" aria-label="Close"></button>
            <div class="modal-body">
                <h3>Chia sẻ bất động sản qua:</h3>
                <div class="bl-a-shared">
                    <a class="message" id="fb-message"><i class="ic ic-mess"></i></a>
                    <a class="facebook btn-share" id="fb-share" data-href="{{renderListingLink(listing)}}"><i class="ic ic-fb"></i></a>
                    <a href="mailto:?subject=Chia sẻ BĐS vietnamgroove&amp;body=https://vietnamgroove.vn{{renderListingLink(listing)}}" class="mail" title="Share by Email"><i class="ic ic-mail"></i></a>
                    <a class="zalo-share-button" data-href="" data-oaid="310578488608053699" data-layout="3" data-color="blue" data-customize="false"><i class="ic ic-zalo"></i></a>
                </div>
            </div>
        </div>
    </div>
</div>