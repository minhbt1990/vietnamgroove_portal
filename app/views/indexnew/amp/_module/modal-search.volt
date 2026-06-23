<amp-lightbox id="search-lightbox" layout="nodisplay" scrollable>
	<div class="lightbox modalSearch" role="button" tabindex="0" tabindex="0">
		<div class="lightbox-content ">
			<span class="btn-close" role="button" tabindex="0" on="tap:search-lightbox.close">
				<i class="icon-close"></i>
			</span>
			<div class="heading">Tìm kiếm bất động sản</div>
			<amp-selector class="tabs-with-flex" role="tablist">
				<div id="tab1" role="tab" aria-controls="tabpanel1" option selected>
					<span>Mua bán</span>
				</div>
				<div id="tabpanel1" role="tabpanel" aria-labelledby="tab1">{% include 'indexnew/amp/_module/search-buy.volt' %}</div>
				<div id="tab2" role="tab" aria-controls="tabpanel2" option>
					<span>Cho thuê</span>
				</div>
				<div id="tabpanel2" role="tabpanel" aria-labelledby="tab2">{% include 'indexnew/amp/_module/search-rent.volt' %}</div>
				<div id="tab3" role="tab" aria-controls="tabpanel3" option>
					<span>Dự án</span>
				</div>
				<div id="tabpanel3" role="tabpanel" aria-labelledby="tab3">{% include 'indexnew/amp/_module/search-project.volt' %}</div>
			</amp-selector>
		</div>
	</div>
</amp-lightbox>
