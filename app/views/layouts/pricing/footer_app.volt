<!-- Loại hình bđs: khi change tab Giá bán/Giá thuê -->
<select id="price-aver-property-buy" class="hidden">
    <option value='1693'>Căn hộ</option>
    <option value="1695" selected>Nhà riêng - Hẻm</option>
    <option value="1696">Nhà riêng - Mặt tiền</option>
    <option value="1694">Đất</option>
</select>
    
<select id="price-aver-property-rent" class="hidden">
    <option value="1693">Căn hộ</option>
    <option value="1695" selected>Nhà riêng - Hẻm</option>
    <option value="1696">Nhà riêng - Mặt tiền</option>
</select>
</div> <!--End #wrapper-->

{% for channel in channelsByType %}
    <select id="selCol-{{ channel.id }}" class="hidden">
        {% for index, child in channel.childs %}
        <option value="{{ child.code }}" {{ index === 0 ? 'selected' : '' }}>{{ child.name }}</option>
        {% endfor %}
    </select>
{% endfor %}

<style>
	
	@media only screen and (max-width: 767px){

		.wrap-chartjs{
			padding: 5px;
		}
		canvas.chartContainer{
			height: 400px;
		}
	}


</style>
{% if(haveResultData) %}
    <script type='text/javascript' src='/assets/modules/landingpages-mkt/pricing/pc/js/chart.js'></script> 
    <script type="text/javascript" src="/assets/modules/landingpages-mkt/pricing/pc/js/script_chart.js"></script>
    <script type="text/javascript" src="/assets/modules/landingpages-mkt/pricing/pc/js/pricing_owl.js"></script>
{% endif %}
<script type='text/javascript' src='/assets/modules/landingpages-mkt/pricing/pc/js/bootstrap.min.js'></script>
<script type="text/javascript" src="/assets/modules/landingpages-mkt/pricing/pc/js/bootstrap-select/bootstrap-select.min.js"></script>   
<script type='text/javascript' src='/assets/modules/landingpages-mkt/pricing/pc/js/owl.carousel.min.js'></script> 
<script type='text/javascript' src='/assets/modules/landingpages-mkt/pricing/pc/js/script.js'></script>
<script type='text/javascript' src='/assets/modules/landingpages-mkt/pricing/pc/js/jquery.dataTables.min.js'></script>
{{ assets.outputJs() }}


</body></html>
