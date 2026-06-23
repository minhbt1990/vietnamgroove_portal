<div class="row row-apartment">
    {% for listing in listings %}
        {% include "indexnew/_listing_block_grid.volt" %}
    {% endfor %}
</div>

<!-- paging -->
<div class="pages">
    {% if (totalPages > 1) %}
        <ul class="page-numbers">
            <li class="{{ currentPage <= 1 ? 'hidden' : '' }}">
                <a class="prev page-numbers" href="{{ renderPage(currentPage - 1) }}">
                    <i class="icon-arrow-2 ix"></i>
                </a>
            </li>
            {{ renderPageLink(currentPage, totalPages, null) }}
            <li class="{{ currentPage == totalPages ? 'hidden' : '' }}">
                <a class="next page-numbers" href="{{ renderPage(currentPage + 1) }}">
                    <i class="icon-arrow-2"></i>
                </a>
            </li>
        </ul>
    {% endif %}
</div>