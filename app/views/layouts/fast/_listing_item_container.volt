<input type="hidden" id="total-respone" val="{{ total }}"/>
{% if(total > 0) %}
    <div class="owl-carousel s-dots s-auto_ s-height s-loop paging-bar" data-autospeed="2000" data-res="1,1,1,1,1"
		 data-margin="40,30,20,10,0">
		 <?php
		 	for ($i = 0; $i < count($listings); $i += 6) {
				if (count($listings) > $i) { ?>
					<div class="row item">
						<?php for ($index = $i; ($index < count($listings) && $index < ($i + 6)); $index++) {
							$listing = $listings[$index]; ?>
							{% include 'layouts/fast/_listing_item' with ["listing" : listing] %}
						<?php } ?>
					</div>
				<?php }
			}
		 ?>
    </div>
{% else %}
    <div class="no-result">
		<p class="text-no-result">{{ type == 'fast' ? 'Chúng tôi vẫn chưa đăng hết những nhà đang cho thuê. Hãy để dịch vụ tìm nhà siêu tốc vietnamgroove giúp bạn' : 'Chúng tôi vẫn chưa đăng hết những nhà đang rao bán. Hãy để dịch vụ tìm nhà như ý vietnamgroove giúp bạn' }}</p>
		<div class="p-top1__btn1" id="view-all-filter">
			<a class="c-btn1 btn-outline" onclick="$(document).scrollTop(0);">Đăng ký ngay</a>
		</div>
    </div>
{% endif %}