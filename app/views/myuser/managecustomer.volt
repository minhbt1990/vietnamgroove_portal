<section class="bl-content">
    <div class="my-account-page">
        <div class="container-fluid">
            <div class="bl-my-account">
                <div class="row">
                    {% include 'myuser/sidebar.volt' %}
                    <div class="col-md-9 col-sm-8 col-right col-right-customer">
                        <div class="bl-header">
                            <h3>Quản lý khách hàng</h3>
                        </div>
                        <div class="bl-customer-info">
                            <div class="bl-customer-filter">
                                <ul class="nav nav-tabs" role="tablist">
                                    <li role="presentation" class="active"><a href="#customer-1" aria-controls="" role="tab" data-toggle="tab">Khách Mua</a></li>
                                    <li role="presentation" class="hidden"><a href="#customer-2" aria-controls="" role="tab" data-toggle="tab">Khách Bán</a></li>
                                </ul>
                            </div>

                            <!-- Tab panes -->
                            <div class="tab-content">
                                <div role="tabpanel" class="tab-pane active" id="customer-1">
                                    <div class="bl-table-chart">
                                        <div class="row row-eq-height">
                                            <div class="col-md-8 col-sm-12 bl-border col-chart">
                                                <div class="bl-title-header">
                                                    <div class="col-sm-4">Trạng thái</div>
                                                    <div class="col-sm-3">Số giao dịch</div>
                                                    <div class="col-sm-5 text-center">Giá trị</div>
                                                </div>
                                                <div class="bl-info">
                                                    <div class="col-sm-4">
                                                        <div class="bl-status">
                                                            <p class="p-info pay-complete">Đã thanh toán</p>
                                                            <p class="p-info pay-pending">Chờ thanh toán</p>
                                                            <p class="p-info contract">Ký hợp đồng</p>
                                                            <p class="p-info deposit">Đặt cọc</p>
                                                            <p class="p-info negotiate">Thương lượng</p>
                                                            <p class="p-info see">Đi xem</p>
                                                            <p class="p-info advisory">Tư vấn</p>
                                                            <p class="p-info">Hủy</p>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-1 number-trade">
                                                        <p>{{ chart['PAYMENT_COMPLETED'].amount|default('0') }}</p>
                                                        <p>{{ chart['PAYMENT_PENDING'].amount|default('0') }}</p>
                                                        <p>{{ chart['CLOSING'].amount|default('0') }}</p>
                                                        <p>{{ chart['DEPOSIT'].amount|default('0') }}</p>
                                                        <p>{{ chart['NEGOTIATING'].amount|default('0') }}</p>
                                                        <p>{{ chart['TOURING'].amount|default('0') }}</p>
                                                        <p>{{ chart['CONSULT'].amount|default('0') }}</p>
                                                        <p>{{ chart['PENDING'].amount|default('0') }}</p>
                                                    </div>
                                                    <div class="col-sm-7">
                                                        <div id="piechart" class="piechart"></div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-4 col-sm-12 bl-border col-finance">
                                                <div class="bl-title-header">Thông tin tài chính</div>
                                                <div class="bl-info">
                                                    <div class="bl-pay-info">
                                                        <p>Chờ thanh toán:</p>
                                                        <p><b class="waiting-payment">{{ chart['PAYMENT_PENDING'].pendingValue|default('0') }}</b></p>
                                                    </div>
                                                    <div class="bl-pay-info">
                                                        <p>Đã thanh toán:</p>
                                                        <p><b class="paymented">{{ chart['PAYMENT_COMPLETED'].completedValue|default('0') }}</b></p>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="block-customer">
                                        <div class="bl-header">
                                            <h3>Danh sách khách mua</h3>
                                            <div class="pull-right bl-filter">
                                                <div class="bl-inline bl-calendar">
                                                    <input id="dLabel1" autocomplete="off" type="text" name="" class="form-control" placeholder="" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false" />
                                                    <span class="search-by-date" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false"><i class="fa fa-calendar"></i></span>
                                                    <div class="dropdown-menu filter-date" aria-labelledby="dLabel1">
                                                        <div class="div-choose-date">
                                                            <div class="col-sm-6">
                                                                <div class="row">
                                                                    <label class="col-sm-12 control-label">Từ ngày</label>
                                                                    <div class="col-sm-12">
                                                                        <input type="text" name="fromDate" id="fromDate" class="form-control select-date" placeholder="Từ ngày">
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="col-sm-6">
                                                                <div class="row">
                                                                    <label class="col-sm-12 control-label">Đến ngày</label>
                                                                    <div class="col-sm-12">
                                                                        <input type="text" name="toDate" id="toDate" class="form-control select-date" placeholder="Đến ngày">
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="col-sm-12 col-button">
                                                            <button id="manage-apply" class="btn btn-apply">Áp dụng</button>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="bl-inline bl-input-search">
                                                    <input type="text" name="customerName" id="customerName" class="form-control" placeholder="Tên khách hàng" />
                                                    <span class="search-by-name"><i class="fa fa-search"></i></span>
                                                </div>
                                                <div class="bl-inline bl-status bl-filter-status">
                                                    <div id="dLabel2" type="text" class="form-control" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                                                        <a href=""><p id="status-filter" class="p-info all">Trạng thái</p></a>
                                                        <span class="search-by-status"><i class="fa fa-angle-down"></i></span>
                                                    </div>
                                                    <div class="dropdown-menu" aria-labelledby="dLabel2">
                                                        <ul>
                                                            <li class="filter-status filter-all" data-code='all' data-color="all">
                                                                <a href="javascript:;"><p class="p-info all">Tất cả</p></a>
                                                            </li>
                                                            <li class="filter-status filter-payment-completed" data-code='payment_completed' data-color="pay-complete">
                                                                <a href="javascript:;"><p class="p-info pay-complete">Đã thanh toán</p></a>
                                                            </li>
                                                            <li class="filter-status filter-payment-pending" data-code='payment_pending' data-color="pay-pending">
                                                                <a href="javascript:;"><p class="p-info pay-pending">Chờ thanh toán</p></a>
                                                            </li>
                                                            <li class="filter-status filter-closing" data-code='closing' data-color="contract">
                                                                <a href="javascript:;"><p class="p-info contract">Ký hợp đồng</p></a>
                                                            </li>
                                                            <li class="filter-status filter-deposit" data-code='deposit' data-color="deposit">
                                                                <a href="javascript:;"><p class="p-info deposit">Đặt cọc</p></a>
                                                            </li>
                                                            <li class="filter-status filter-negotiate" data-code='negotiating' data-color="negotiate">
                                                                <a href="javascript:;"><p class="p-info negotiate">Thương lượng</p></a>
                                                            </li>
                                                            <li class="filter-status filter-touring" data-code='touring' data-color="see">
                                                                <a href="javascript:;"><p class="p-info see">Đi xem</p></a>
                                                            </li>
                                                            <li class="filter-status filter-consult" data-code='consult' data-color="advisory">
                                                                <a href="javascript:;"><p class="p-info advisory">Tư vấn</p></a>
                                                            </li>
                                                            <li class="filter-status filter-pending" data-code='pending' data-color="">
                                                                <a href="javascript:;"><p class="p-info">Hủy</p></a>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="row infos-buyer">
                                            {% for buyer in buyerLists %}
                                                <div class="col-lg-6 col-md-12 col-sm-12">
                                                    <div class="customer-info">
                                                        <p>
                                                            <b>Tên khách hàng:</b>
                                                            <span>{{ buyer.customerName }}</span>
                                                        </p>
                                                        <p>
                                                            <b>Ngân sách:</b>
                                                            <span>{{ buyer.initialBudgetFixedVnd }}</span>
                                                        </p>
                                                        <p>
                                                            <b>Vị trí BĐS:</b>
                                                            <span>{{ buyer.districtName }}</span>
                                                        </p>
                                                        <div class="bl-status bl-deposit">
                                                            {% if(buyer.code == 'CONSULT') %}
                                                                <p class="p-info advisory">Tư vấn</p>
                                                            {% elseif(buyer.code == 'TOURING') %}
                                                                <p class="p-info see">Đi xem</p>
                                                            {% elseif(buyer.code == 'NEGOTIATING') %}
                                                                <p class="p-info negotiate">Thương lượng</p>
                                                            {% elseif(buyer.code == 'CLOSING') %}
                                                                <p class="p-info contract">Ký hợp đồng</p>
                                                            {% elseif(buyer.code == 'PENDING') %}
                                                                <p class="p-info">Hủy</p>
                                                            {% elseif(buyer.code == 'DEPOSIT') %}
                                                                <p class="p-info deposit">Đặt cọc</p>
                                                            {% elseif(buyer.code == 'PAYMENT_COMPLETED') %}
                                                                <p class="p-info pay-complete">Đã thanh toán</p>
                                                            {% elseif(buyer.code == 'PAYMENT_PENDING') %}
                                                                <p class="p-info pay-pending">Chờ thanh toán</p>
                                                            {% endif %}
                                                            <p class="p-date">{{ date('d/m/Y', buyer.createdDate/1000) }}</p>
                                                            <a class="total-listing" data-toggle="modal" data-target="#popup-management-customer" data-leadId="{{ buyer.leadId }}" data-dealId="{{ buyer.dealId }}" data-customerName="{{ buyer.customerName }}" data-typeName="{{ buyer.typeName }}" data-initialBudgetFixedVnd="{{ buyer.initialBudgetFixedVnd }}" data-districtName="{{ buyer.districtName }}">{{ buyer.totalListing }} BĐS</a>
                                                        </div>
                                                    </div>
                                                </div>
                                            {% endfor %}
                                        </div>
                                        {% if (totalPages > 1) %}
                                            <div class="bl-pagination">
                                                <a class="{{ currentPage <= 1 ? 'hidden' : 'inactive' }}" href="{{ renderPage(currentPage - 1) }}">Previous</a>
                                                {{ renderPageLink(currentPage, totalPages) }}
                                                <a class="{{ currentPage == totalPages ? 'hidden' : 'paginate' }}" href="{{ renderPage(currentPage + 1) }}">Next</a>
                                            </div>
                                        {% endif %}
                                    </div>

                                </div>
                                <div role="tabpanel" class="tab-pane" id="customer-2">Khách bán</div>
                            </div>
                        </div>
                    </div>
                </div>		
            </div>
        </div>
    </div>

    <div class="modal modal-popup fade" id="popup-management-customer" tabindex="-1" role="dialog" aria-labelledby="myModalLabel">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
                <div class="modal-body">
                    <div class="bl-info-customer">
                        <h4 class="h4-title">Thông tin khách hàng</h4>
                        <input type="hidden" id="is-mobile" value="0"/>
                        <div class="div-info">
                            <p class="detail-customerName"><b>Tên khách:</b> Châu Thị Trang</p>
                            <p class="detail-typeName"><b>Nhu cầu:</b> Mua Nhà Chung Cư</p>
                            <p class="detail-initialBudgetFixedVnd"><b>Ngân sách:</b> 3 tỷ</p>
                            <p class="detail-districtName"><b>Khu vực:</b> Quận 3, Quận Phú Nhuận</p>
                        </div>
                    </div>
                    <div class="bl-listing-introduce">
                        <h4 class="h4-title detail-totalListing">Bất động sản giới thiệu (2)</h4>
                        <div class="div-listing-intro">
                            <div class="media">
                                <div class="media-left">
                                    <img class="detail-img" src="/assets/images/version-4/img-listing.jpg" alt="...">
                                </div>
                                <div class="media-body">
                                    <p class="detail-listing-id">Mã BĐS: 298311884</p>
                                    <p class="detail-listing-address">Địa chỉ: 89/4 đường số 4, phường 15, Quận Bình Tân</p>
                                    <p class="detail-listing-price">Giá: 2,85 tỷ</p>
                                    <p class="detail-listing-date">Ngày : 21/10/2108</p>
                                </div>
                                <div class="bl-set-calendar">Đặt lịch xem</div>
                            </div>
                        </div>
                        <div class="bl-pagination">
                            
                        </div>
                    </div>
                    <div class="bl-progress">
                        <h4 class="h4-title">Cập nhật tiến độ</h4>
                        <ul>
                            <li>
                                <p class="p-title">Đặt cọc</p>
                                <p>Ngày 23/11/2018: Chị Trang hoàn tất đặt cọc 200 triệu với chủ nhà</p>
                            </li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
