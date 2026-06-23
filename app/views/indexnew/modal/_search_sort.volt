<div id="filterModal" class="modalFilter myModal">
    <span class="btnModal overlay"></span>
    <div class="container middle max220 max240">
        <div class="contentModal">
            <a class="btnModal btn-close"><i class="icon-close"> </i></a>
            <div class="row">
                {% if(listingTypeIdSearch == 1 or listingTypeIdSearch == 2) %}
                    <div class="col-12">
                        <label class="radio">
                            <input {{ orderType === 1 ? 'checked' : '' }} class="sort" name="groupFilter" type="radio" value="1">
                            <span></span>
                            <strong>Giá từ thấp đến cao</strong>
                        </label>
                    </div>
                    <div class="col-12">
                        <label class="radio">
                            <input {{ orderType === 2 ? 'checked' : '' }} class="sort" name="groupFilter" type="radio" value="2">
                            <span></span>
                            <strong>Giá từ cao xuống thấp</strong>
                        </label>
                    </div>
                    <div class="col-12">
                        <label class="radio">
                            <input {{ orderType === 3 ? 'checked' : '' }} class="sort" name="groupFilter" type="radio" value="3">
                            <span></span>
                            <strong>Diện tích từ nhỏ đến lớn</strong>
                        </label>
                    </div>
                    <div class="col-12">
                        <label class="radio">
                            <input {{ orderType === 4 ? 'checked' : '' }} class="sort" name="groupFilter" type="radio" value="4">
                            <span></span>
                            <strong>Diện tích từ lớn đến nhỏ</strong>
                        </label>
                    </div>
                    <div class="col-12">
                        <label class="radio">
                            <input {{ orderType === 5 ? 'checked' : '' }} class="sort" name="groupFilter" type="radio" value="5">
                            <span></span>
                            <strong>Mới nhất</strong>
                        </label>
                    </div>
                {% else %}
                    <div class="col-12">
                        <label class="radio">
                            <input {{ orderType === 5 ? 'checked' : '' }} class="sort" name="groupFilter" type="radio" value="5">
                            <span></span>
                            <strong>Mới nhất</strong>
                        </label>
                    </div>
                    <div class="col-12">
                        <label class="radio">
                            <input {{ orderType === 6 ? 'checked' : '' }} class="sort" name="groupFilter" type="radio" value="6">
                            <span></span>
                            <strong>Cũ nhất</strong>
                        </label>
                    </div>
                    <div class="col-12">
                        <label class="radio">
                            <input {{ orderType === 7 ? 'checked' : '' }} class="sort" name="groupFilter" type="radio" value="7">
                            <span></span>
                            <strong>Từ A đến Z</strong>
                        </label>
                    </div>
                    <div class="col-12">
                        <label class="radio">
                            <input {{ orderType === 8 ? 'checked' : '' }} class="sort" name="groupFilter" type="radio" value="8">
                            <span></span>
                            <strong>Từ Z đến A</strong>
                        </label>
                    </div>
                {% endif %}
                
            </div>
        </div>
    </div>
</div>
