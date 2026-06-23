<link rel="stylesheet" href="/assets/modules/gia-tot-moi-ngay/gia-tot-moi-ngay.css">

<div class="bl-content">
	<div class="main" {{ device == 'page-mobile' ? "style ='width: 100%; margin-top: 50px;'" :  '' }}>
		<ol class="p-path">
			<li itemprop="itemListElement" itemscope itemtype="http://schema.org/ListItem">
				<a itemprop="item" href="/">
					<span itemprop="name">Trang chủ</span>
				</a>
				<meta itemprop="position" content="1" />
			</li>
			<li itemprop="itemListElement" itemscope itemtype="http://schema.org/ListItem">
				<span itemprop="item"><strong itemprop="name">Nhà tốt mỗi ngày</strong></span>
				<meta itemprop="position" content="2" />
			</li>
		</ol>
		<img src="/assets/modules/gia-tot-moi-ngay/images/{{image}}">
		{% for key, link in links %}
			<a target="_BLANK" class="product" href="{{link.url}}" style="top: {{ link.top }}%; left: {{ link.left }}%;">
			</a>
		{% endfor %}
	</div>

</div>
