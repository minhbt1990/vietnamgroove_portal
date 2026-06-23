<section class="bl-content">
    <div class="my-account-page">
        <div class="container-fluid">
        	<div class="bl-my-account">
        		<div class="row">
					{% include 'myuser/sidebar.volt' %}
        			<div class="col-sm-9 col-right">
						<!-- Tab panes -->
						<div class="tab-content">
							<div role="tabpanel" class="tab-pane active" id="tab-1">
								<div class="bl-account">
									<h3 class="title color-primary">Bộ Tìm Kiếm</h3>
									<ul id="search-result" class="menu-block border-top ">
										{% for index, listing in listings %}
										<li class="item">
											<a href="{{ listing.linkSearch }}">
												<div class="text">
													<div class="title">Tìm kiếm: <strong>{{ listing.criteria_name }}</strong>
													</div>
													<div class="meta">Ngày tạo: {{ date('d/m/Y - H:i', listing.createdDate / 1000) }}</div>
												</div>
												<i class="icon-close close-btn del-search" data-id="{{ listing.id }}"></i>
											</a>
										</li>
										{% endfor %}
									</ul>
								</div>
							</div>
						</div>
        			</div>
        		</div>		
        	</div>
        </div>
    </div>
</section>
