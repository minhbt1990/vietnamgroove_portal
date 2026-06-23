<ol class="p-path" itemscope itemtype="http://schema.org/BreadcrumbList">
    <li itemprop="itemListElement" itemscope itemtype="http://schema.org/ListItem">
        <a itemprop="item" href="/?src=breadcrumb">
            <span itemprop="name">Trang chủ</span>
        </a>
        <meta itemprop="position" content="1" />
    </li>
     {% for index, breadcrumb in breadcrumbs %}
        {% if !loop.last %}
            <li itemprop="itemListElement" itemscope itemtype="http://schema.org/ListItem">
                <a itemprop="item" href="{{ breadcrumb['href'] }}?src=breadcrumb">
                    <span itemprop="name">{{ breadcrumb['text'] }}</span>
                </a>
                <meta itemprop="position" content="{{ index+2 }}" />
            </li>
        {% else %}
            {% if breadcrumb['href'] is defined %}
                <li itemprop="itemListElement" itemscope itemtype="http://schema.org/ListItem">
                    <a itemprop="item" href="{{ breadcrumb['href'] }}?src=breadcrumb">
                        {% if(breadcrumb['ward']) %}
                            <span itemprop="name">{{ breadcrumb['ward'] }}</span>
                        {% else %}
                            <span itemprop="name">{{ breadcrumb['text'] }}</span>
                        {% endif %}
                    </a>
                    <meta itemprop="position" content="{{ index+2 }}" />
                </li>
            {% else %}
                {% if(breadcrumbs|length > 2) %}
                    {% if(isSearch) %}
                        {% if(breadcrumb['ward']) %}
                            <li itemprop="itemListElement" itemscope itemtype="http://schema.org/ListItem">
                                <span itemprop="item"><strong itemprop="name">{{ breadcrumb['ward'] }}</strong></span>
                                <meta itemprop="position" content="{{ index+2 }}" />
                            </li>
                        {% endif %}
                    {% endif %}
                {% else %}
                    <li itemprop="itemListElement" itemscope itemtype="http://schema.org/ListItem">
                        <span itemprop="item"><strong itemprop="name">{{ breadcrumb['text'] }}</strong></span>
                        <meta itemprop="position" content="{{ index+2 }}" />
                    </li>
                {% endif %}
            {% endif %}
        {% endif %}
     {% endfor  %}
</ol>