{% if isSearch %}
    {% if currentPage < totalPages %}
        <link rel="next" href="{{ renderPage(currentPage+1) }}">
    {% endif %}
    {% if currentPage > 1 %}
        <link rel="prev" href="{{ renderPage(currentPage-1) }}">
    {% endif %}
{% endif %}