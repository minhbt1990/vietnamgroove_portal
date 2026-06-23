{% if(collection)%}
    <div class="modal modal-popup modal-login" id="popup-select-collection" tabindex="-1" role="dialog">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
                <div class="modal-body">
                    <h4 class="h4-title">Thêm BĐS Vào Bộ Sưu Tập</h4>
                    <input type="hidden" name="value-add" value="0">
                    <div class="show-add-new">
                        <a class="btn-add btn-show-add-form" role="button" href="#input-collection" >
                            Tạo bộ sưu tập mới
                        </a>
                    </div>
                    <div class="slider-scroll bl-folder">
                        {% for index, item in collection.list %}
                            <div class="item" data-id="{{item.basketId}}">
                                <img onerror="this.src='/assets/images/collection-no-img.jpg'" class="img-responsive" src="{{item.photo}}">
                                <span class="name-basket">{{item.basketName}}</span> (<b class="count" data-count="{{item.numberOfListings}}">{{item.numberOfListings}}</b>)
                                <div class="bl-inline pull-right bl-radio">
                                    <input type="radio" id="listingType{{item.basketId}}" name="collection" class="pull-right" data-id="{{item.basketId}}">
                                    <label for="listingType{{item.basketId}}"></label>
                                </div>
                            </div>
                        {% endfor %}
                    </div>
                    <div class="text-center">
                        <div class="btn btn-login finish-collection">Xong</div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="modal modal-popup modal-login" id="popup-add-collection" tabindex="-1" role="dialog">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
                <div class="modal-body">
                    <h4 class="h4-title">Tạo Bộ Sưu Tập</h4>
                    <input type="hidden" name="value-add" value="0">
                    <div class="show-add-new">
                        <div id="input-collection">
                            <div class="row">
                                <div class="col-sm-12">
                                    <input type="text" name="short-name-collection" placeholder="Nhập bộ sưu tập mới" class="form-control">
                                </div>                             
                            </div>
                        </div>
                    </div>
                    <div class="text-center">
                        <div class="btn btn-login add-to-collection">Tạo</div>
                    </div>
                </div>
            </div>
        </div>
    </div>
{% endif %}