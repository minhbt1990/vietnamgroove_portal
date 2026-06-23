<h2 class="wtitle">{{ listings[0].listingTypeId === 1 ? 'BĐS BÁN' : 'BĐS cho THUÊ' }}
  <a class="sharing-right btnModal btn-share-social" id="share-prop" data-modal="shareModal" onClick="openModaShare(this);return false;">
      <i class="icon icon-share"></i>
  </a>
</h2>
{% for index, listing in listings %}
  {% include "indexnew/mobile/_listing_block_detail_project.volt" %}
{% endfor %}
<a href="{{ renderLinkProject(listings[0])}}/{{listings[0].listingTypeId == 1 ? 'ban' : 'thue'}}" id="btn-all-{{ listings[0].listingTypeId === 1 ? 'buy' : 'rent' }}" class="btn viewall">Xem tất cả</a>