<script type="text/javascript">
    var options = {{ options|json_encode }};
</script>
<div class="sec-breadcrumbs" >
    <div class="container">
        <div class="breadcrumbs">
            <a class="item" href="">Cho thuê căn hộ</a>
            <span class="item">BĐS</span>
            <span class="item">HCM</span>
        </div>
    </div>
</div>
<main id="main" class="feature-project-page">
	<div class="bl-slideshow owl-carousel s-dots s-auto s-loop" paramowl="autospeed=3000" data-res="1,1,1,1">
		{% for index, project in popularProjects %}
			{% if project.photo.link %}
				<div class="bl-img">
					<a href="javascript:void(0)" class="img">
						<img src="{{ project.photo.link }}" alt="{{ project.projectName }}" onerror="this.src='/assets/images/Property_Default.jpg'"/>
					</a>
				</div>
			{% endif %}
		{% endfor %}
	</div>
	<div class="listing-highlights">
        <h2 class="h1-title">Dự án nổi bật</h2>
        <div class="bl-listing-highlights">
			{% for index, listing in popularProjects %}
				<div class="col-10">
					{% include 'indexnew/_project_popular.volt' %}
				</div>
			{% endfor %}
        </div>
    </div>
    <div class="bl-100-project">
    	<h2 class="h1-title">{{ totalProjects }} Dự án Bất động sản</h2>
    	<div class="bl-selected-project">
			{% for index, project in topProjects %}
				{% include 'indexnew/mobile/_block_feature_project' with ['type':'search'] %}
			{% endfor %}
    		<div class="text-center custom-button">
    			<button class="btn-readmore" id="more-projects">Xem thêm dự án</button>
    		</div>
		</div>
    </div>
    <div class="bl-news">
    	<h2 class="h1-title">Tin tức liên quan</h3>
		<div class="row-news">
			{% for index, news in latestNews %}
				<div class="col-10">
					<div class="news">
						<div class="bl-img">
							<a href="{{ news.guid }}" class="img">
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
		<div class="p-lr-12">
			<a class="btn btn-readmore" href="/tin-tuc" title="Xem tất cả">Xem tất cả</a>
		</div>
    </div>
</main>