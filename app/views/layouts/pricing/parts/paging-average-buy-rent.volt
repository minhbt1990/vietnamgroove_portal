<div class="pages">
    {% if (totalPages > 1) %}
        <ul class="page-numbers aver-buy-paging">
            {{ renderPagingPricingAverage(currentPage, totalPages, isCity, listingType) }}
        </ul>
    {% endif %}
</div>
<!-- element, page sẽ đến, page hiện tại, tổng page, isCity, listingType -->