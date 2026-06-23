<script type="text/javascript">
    var options = {{ options|json_encode }};
</script>
<div class="sec-breadcrumbs" >
	<div class="container">
		<div class="breadcrumbs">
			<a class="item" href="/">Trang chủ</a> 
            <a class="item" href="/du-an/hcm">Dự án</a>
        </div>
	</div>
</div>
<div class="feature-project-page">
	<div class="bl-img">
		<div class="container owl-carousel s-dots s-auto s-loop" paramowl="autospeed=3000" data-res="1,1,1,1">
			{% for index, project in popularProjects %}
				{% if project.photo.link %}
				<a class="a-img" href="javascript:void(0)">
					<img src="{{ project.photo.link }}" alt="{{ project.projectName }}" onerror="this.src='/assets/images/Property_Default.jpg'"/>
				</a>
				{% endif %}
			{% endfor %}
		</div>
    </div>
        
    {% include 'indexnew/modal-pc/_search_on_top.volt' %}
        
    <div class="bl-highlights">
    	<div class="container">
    		<h3 class="title-highlights">DỰ ÁN NỔI BẬT</h3>
	        <div class="row row-highlights owl-carousel s-nav" data-res="3,2,2,1" paramowl="margin=20">
				{% for index, listing in popularProjects %}
					<div class="col-md-4 col-padding">
						{% include 'indexnew/_project_popular.volt' %}
					</div>
				{% endfor %}
	        </div>
    	</div>
    </div>
    <div class="bl-100-project">
    	<div class="container">
    		<h2 class="title-100">{{ totalProjects }} DỰ ÁN BẤT ĐỘNG SẢN</h2>
    	</div>
    	<div class="bl-selected-project">
			{% for index, project in topProjects %}
				{% include 'indexnew/_block_feature_project' with ['type':'search'] %}
			{% endfor %}
    		<div class="text-center">
    			<button class="btn-readmore" id="more-projects">Xem thêm dự án</button>
    		</div>
    	</div>
    </div>
    <div class="bl-news">
    	<div class="container">
			<div class="bl-title-readmore">
				<h3 class="title-news">Tin tức nổi bật</h3>
				<a class="btn btn-readmore" href="/tin-tuc" title="Xem tất cả">Xem tất cả</a>
			</div>
    		<div class="row row-news owl-carousel s-nav" data-res="3,2,2,1" paramowl="margin=20">
				{% for index, news in latestNews %}
    			<div class="col-md-4 col-padding">
    				<div class="news">
    					<div class="bl-img">
    						<a href="{{ news.guid }}" class="a-img">
    							<img src="{{ news.img_url }}" alt="{{ news.post_title }}" />
    						</a>
    					</div>
    					<div class="bl-text">
    						<p class="p-title">{{ news.post_title }}</p>
    						<p class="p-time">
    							<span class="sp-calendar">{{ date('d/m/Y', news.post_date/1000) }}</span>
								{% if news.views_count > 0 %}
								<span class="sp-view">{{ news.views_count }} &nbsp;</span>
								{% endif %}
    						</p>
    					</div>
    				</div>
    			</div>
				{% endfor %}
    		</div>
    	</div>
    </div>
</div>
