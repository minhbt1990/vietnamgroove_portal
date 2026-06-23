<div class="widget widget-related-bds">
    <h6 class="widget-title-2"><span>Dự án cùng khu vực</span></h6>
    <div class="widget-content">
        <div class="list-layout-3">
            {% for index, relatedProject in relatedProjects %}
                <div class="item">
                    <a href="{{ renderLinkProject(relatedProject) }}" class="img tRes_82">
                        {% if(index == 0) %}
                            <img src="{{ relatedProject.photo.link }}" alt="{{ relatedProject.projectName }}">
                        {% else %}
                            <img class="lazy-hidden" data-lazy-type="image" data-lazy-src="{{ relatedProject.photo.link }}" alt="{{ relatedProject.projectName }}">
                        {% endif %}
                        {% if(relatedProject.is360 is defined and relatedProject.is360) %}
                            <span class="i360 icon-i360"></span>
                        {% endif %}
                        {% if(relatedProject.numberOfPhoto) %}
                            <span class="count">{{ relatedProject.numberOfPhoto }} hình</span>
                        {% endif %}
                    </a>
                    <div class="divtext">
                        <a href="{{ renderLinkProject(relatedProject) }}" class="title">{{ relatedProject.projectName }}</a>
                        <div class="imeta-1">
                            {{ relatedProject.address }}
                        </div>
                        <div class="imeta-3">
                            <span>Quy mô: <strong>{{ listing.numberOfBlocks }}</strong> block, <strong>{{ listing.numberOfUnits }}</strong> căn hộ</span>
                        </div>
                        <div class="imeta-3">
                            <span>Năm xây dựng: {{ relatedProject.yearBuilt }}</span>
                        </div>
                        <div class="wprice-2">
                            Giá từ: <span class="cl1">{{ relatedProject.formatPrice }}</span>
                        </div>
                    </div>
                </div>
            {% endfor %}
        </div>
    </div>
</div>