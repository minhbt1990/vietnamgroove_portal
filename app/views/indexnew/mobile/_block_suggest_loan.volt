{% set needToPayBefore = listing.price - suggestLoan %}
{% set interestMustPay = suggestLoan * bankInfo.banks[0].interestedRate * maturity / 100 %}
{% set payPerMonth = str_replace('/tháng', '', loan.payPerMonthFormat) %}

<div class="bankLoanBody">
    <div class="acordion-detail box-collapse">
        <div id="khoan-vay" class="bl-loan">
            <div class="bl-info-loan">
                <div class="row wrangeprice list-item">
                    <div class="col-md-12">
                        <div class="row">
                            <div class="col-12 text">Giá trị bất động sản</div>
                            <div class="col-12">
                                <div class="input-group">
                                    <input type="text" name="" class="input price-1 money-format" value="{{ listing.price }}" disabled="">
                                    <div class="input-group-addon">VNĐ</div>
                                </div>
                            </div>                                  
                        </div>
                    </div>
                    <div class="col-md-12">
                        <div class="row">
                            <div class="col-12 text">Khoản vay</div>
                            <div class="col-12">
                                <div class="form-group input-group">
                                    <input name="money" type="text" class="input price-1 money-format suggest-loan" 
                                    value="{{ suggestLoan }}" max="{{ suggestLoan }}" onkeyup="onChangeInput(event)"/>
                                    <div class="input-group-addon">VNĐ</div>
                                </div>
                            </div>                                  
                        </div>
                    </div>
                    <div class="col-md-12">
                        <div class="row">
                            <div class="col-12 text">Thời hạn vay (Năm)</div>
                            <div class="col-12">
                                <div class="input-group">
                                    <select id="loan-year" class="select">
                                        {% for index, year in bankInfo.banks[0].bankMaturityYears %}
                                            <option {{maturity == year.value ? "selected" : ""}} value="{{year.value}}"> {{year.name}} </option>
                                        {% endfor %}
                                    </select>
                                </div>
                            </div>                                  
                        </div>
                    </div>
                    <div class="col-md-12">
                        <div class="row">
                            <div class="col-8">
                                <div class="row">
                                    <div class="col-12 text">Ngân hàng</div>
                                    <div class="col-12">
                                        <select id="select-bank" class="select">
                                            {% for bank in bankInfo.banks %}
                                            <option years='{{bank.bankMaturityYears|json_encode}}' rate="{{bank.interestedRate}}" value="{{bank.bankId}}">{{bank.bankCode}}</option>
                                            {% endfor %}}
                                        </select>
                                    </div> 
                                </div>
                            </div>
                            <div class="col-4">
                                <div class="row">
                                    <div class="col-12 text">Lãi suất</div>
                                    <div class="col-12 p-l-0">
                                        <div class="input-group">
                                            <input id="loanRate" name="" class="input laisuat" value="{{bankInfo.banks[0].interestedRate}}" type="" disabled="">
                                            <div class="input-group-addon">%</div>
                                        </div>
                                    </div>
                                </div>
                            </div>                                 
                        </div>
                    </div>
                </div>
            </div>
            <div class="bl-result">
                <div class="div-title">Kết quả</div>
                <div class="bl-chart">
                    <div class="row">
                        <div class="col-6 chart-container">
                            <div id="chart"></div>
                            <div class="total-amount-must-pay">{{ renderNumberShortenWithStyle(needToPayBefore + suggestLoan + interestMustPay) }}</div>
                        </div>
                        <div class="col-6 total-chart">
                            <div class="row">
                                <div class="col-md-12 col-text payAsBegin">
                                    <div class="row">
                                        <div class="col-12 text text-right">Cần trả trước:</div>
                                        <div class="col-12 text bold orange text-right money-format">{{ needToPayBefore }}</div>
                                        <div class="display-none">{{ needToPayBefore }}</div>
                                    </div>
                                </div>
                                <div class="col-md-12 col-text originalPay">
                                    <div class="row">
                                        <div class="col-12 text text-right">Gốc cần trả:</div>
                                        <div class="col-12 text bold blue text-right money-format">{{ suggestLoan }}</div>
                                        <div class="display-none">{{ suggestLoan }}</div>
                                    </div>
                                </div>
                                <div class="col-md-12 col-text interestPay">
                                    <div class="row">
                                        <div class="col-12 text text-right">Lãi cần trả:</div>
                                        <div class="col-12 text bold blue-2 text-right money-format">{{ interestMustPay }}</div>
                                        <div class="display-none">{{ interestMustPay }}</div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="bl-price">
                    <div class="row">
                        <div class="col-4 text-price">Thanh toán hàng tháng:</div>
                        <div class="col-8 p-l-0 text-right">
                            <span class="pull-right price">
                                <span id="payPerMonth" class="price-3 payPerMonth">{{ payPerMonth }} </span>  
                            </span> 
                        </div>
                    </div>
                    
                </div>
                <div class="bl-btn-register">
                    <a data-modal="vayvonModal" class="btn btnModal">Đăng kí vay</a>
                </div>
            </div>
        </div>

        <!-- <div id="khoan-vay" class="tab" >
            <div class="tab-title" >
                Tính toán Trả góp 
                <span class="pull-right cl1">
                    <span id="payPerMonth" class="price-3 payPerMonth">{{ loan.payPerMonthFormat }} </span>    
                </span>
                <span class="triangle"> <i class="icon-arrow-2 ib"></i>  </span>
            </div>
            <div class="tab-content entry-content" style="display: block;">
                <div class="row wrangeprice list-item">
                    <div class="col-6 text">Ngân hàng</div>
                    <div class="col-6 ">
                        <select id="select-bank" class="select">
                            {% for bank in bankInfo.banks %}
                            <option years='{{bank.bankMaturityYears|json_encode}}' rate="{{bank.interestedRate}}" value="{{bank.bankId}}">{{bank.bankCode}}</option>
                            {% endfor %}}
                        </select>
                    </div>
                    <div class="col-6 text">Kì hạn <span class="small">(Năm)</span></div>
                    <div class="col-6">
                        <select id="loan-year" class="select">
                            {% for index, year in bankInfo.banks[0].bankMaturityYears %}
                                <option {{year.isDefault ? "selected" : ""}} value="{{year.value}}"> {{year.name}} </option>
                            {% endfor %}
                        </select>
                    </div>
                    <div class="col-6 text">Lãi suất <span class="small">(Năm)</span></div>
                    <div class="col-6 ">
                        <div class="input-group">
                            <input id="loanRate" name="" class="input laisuat" value="{{bankInfo.banks[0].interestedRate}}" type="" disabled="">
                            <div class="input-group-addon">%</div>
                        </div>
                    </div>
                    <div class="col-6 text">Giá</div>
                    <div class="col-6 ">
                        <div class="input-group">
                            <input type="text" name="" class="input price-1" value="{{ listing.formatPrice }}" disabled="">
                            <div class="input-group-addon">đ</div>
                        </div>
                    </div>
                    <div class="col-6 text">Khoản vay</div>
                    <div class="col-6">
                        <div class="form-group input-group">
                            <input id="money" name="money" type="text" class="form-control input" 
                            value="{{ suggestLoan }}" max="{{ suggestLoan }}" onkeyup="onChangeInput(event)"/>
                        </div>
                    </div>
                </div>
                <div class="wbtn text-center">
                    <a data-modal="vayvonModal" class="btn btnModal">Đăng kí vay</a>
                </div>
            </div>
        </div> -->
    </div>
</div>