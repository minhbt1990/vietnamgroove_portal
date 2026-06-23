<div class="pages">
    {% if (totalPages > 1) %}
        <ul class="page-numbers aver-buy-paging">
            {{ renderPagingPricingAdvertising(currentPage, totalPages, isCity) }}
        </ul>
    {% endif %}
</div>
<!-- page sẽ đến, page hiện tại, tổng page, isCity -->