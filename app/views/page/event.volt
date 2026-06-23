<link rel="stylesheet" href="/assets/modules/event/event.css">
<script type="text/javascript">
    var definedScripts = ["/assets/modules/mobile-moigioi/mobile-moi-gioi.js"];
</script>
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
				<span itemprop="item"><strong itemprop="name">Gửi lời yêu thương</strong></span>
				<meta itemprop="position" content="2" />
			</li>
		</ol>
		<img src="/assets/modules/event/images/{{image}}">
		{% for key, link in links %}
			<a index="{{key}}" target="_BLANK" class="product" href="{{link.url}}" style="top: {{ link.top }}%; left: {{ link.left }}%;">
			</a>
		{% endfor %}
	</div>

</div>
