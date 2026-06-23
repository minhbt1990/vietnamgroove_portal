<!-- paging -->
<div class="pages">
    {% if (totalPages > 1) %}
        <ul class="page-numbers">
            <li><a class="prev page-numbers" href="{{ renderPage(currentPage - 1) }}"><i class="icon-arrow-2 ix"></i></a></li>                
            {{ renderPageLink(currentPage, totalPages, null) }}
            <li><a class="next page-numbers" href="{{ renderPage(currentPage + 1) }}"><i class="icon-arrow-2"></i></a></li>
        </ul>	
    {% endif %}
</div>