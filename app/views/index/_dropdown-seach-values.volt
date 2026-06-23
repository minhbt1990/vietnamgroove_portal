<div class="dropdown-menu">
	<a class="dropdown-item-input col-sm-12">
	    <input class="col-sm-5" type="text" id="{{valueType}}-from"  placeholder="Từ"> <span class="col-sm-1">-</span><input class="col-sm-5" type="text" id="{{valueType}}-to" placeholder="Đến">
	</a>
	{{#each obj}}
	    <a value="{{ value }}" class="value-item dropdown-item" style="display: none;">{{ name }}</a>
	{/each}} 
</div>