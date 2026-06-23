<div class="bl-content">
    <div class="my-account-page">
        <div id="bl-child-header-mobile" class="header-mobile bl-header-page">
            <div class="bl-inline col-10 text-left">
                <a href="{{backLink}}" class="a-back"></a>
            </div>
            <div class="bl-inline col-80 text-center">
                <p class="p-title">Quản lý khách hàng</p>
            </div>
            <div class="bl-inline col-10 text-right col-dropdown">
                <a id="dLabel1" class="a-dropdown"  data-toggle="dropdown" aria-haspopup="true" aria-expanded="false"></a>
                <ul class="dropdown-menu" aria-labelledby="dLabel1">
                    <li id="find-by-date"><a href="javascript:;" data-toggle="modal" data-target="#popup-customer-calendar">Tìm theo ngày</a></li>
                    <li id="find-by-name"><a href="javascript:;" data-toggle="modal" data-target="#popup-customer-search">Tìm theo tên</a></li>
                </ul>
            </div>
        </div>
        <div class="bl-my-account">
            <div class="bl-table">
                <div class="bl-customer-info">
                    <div class="bl-customer-filter">
                        <ul class="nav nav-tabs" role="tablist">
                            <li role="presentation" class="active"><a href="#customer-1" aria-controls="" role="tab" data-toggle="tab">Khách Mua</a></li>
                            <li class="hidden" role="presentation"><a href="#customer-2" aria-controls="" role="tab" data-toggle="tab">Khách Bán</a></li>
                        </ul>
                    </div>

                    <!-- Tab panes -->
                    <div class="tab-content">
                        <div role="tabpanel" class="tab-pane active" id="customer-1">
                            <div class="bl-table-chart">
                                <div class="bl-border col-chart">
                                    <div class="bl-header">
                                        <h3>Trạng thái & Số lượng giao dịch</h3>
                                    </div>
                                    <div id="piechart" class="piechart"></div>
                                    <div class="bl-status status-customer">
                                        <p class="p-info pay-complete">Đã thanh toán: {{ chart['PAYMENT_COMPLETED'].amount|default('0') }}</p>
                                        <p class="p-info pay-pending">Chờ thanh toán: {{ chart['PAYMENT_PENDING'].amount|default('0') }}</p>
                                        <p class="p-info contract">Ký hợp đồng: {{ chart['CLOSING'].amount|default('0') }}</p>
                                        <p class="p-info deposit">Đặt cọc: {{ chart['DEPOSIT'].amount|default('0') }}</p>
                                        <p class="p-info negotiate">Thương lượng: {{ chart['NEGOTIATING'].amount|default('0') }}</p>
                                        <p class="p-info see">Đi xem: {{ chart['TOURING'].amount|default('0') }}</p>
                                        <p class="p-info advisory">Tư vấn: {{ chart['CONSULT'].amount|default('0') }}</p>
                                        <p class="p-info">Hủy: {{ chart['PENDING'].amount|default('0') }}</p>
                                    </div>
                                </div>
                                <div class="bl-border col-finance">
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
                            <div class="bl-table block-customer">
                                <div class="bl-header">
                                    <h3>Danh sách khách mua</h3>
                                    <div class="pull-right bl-filter">
                                        <div class="bl-status bl-filter-status">
                                            <div id="dLabel2" type="text" class="form-control" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                                                Lọc
                                            </div>
                                            <div class="dropdown-menu" aria-labelledby="dLabel2">
                                                <ul>
                                                    <li class="filter-status-mobile filter-all" data-code='all' >
                                                        <a href="javascript:;"><p class="p-info all">Tất cả</p></a>
                                                    </li>
                                                    <li class="filter-status filter-payment-completed" data-code='payment_completed' >
                                                        <a href="javascript:;"><p class="p-info pay-complete">Đã thanh toán</p></a>
                                                    </li>
                                                    <li class="filter-status filter-payment-pending" data-code='payment_pending' >
                                                        <a href="javascript:;"><p class="p-info pay-pending">Chờ thanh toán</p></a>
                                                    </li>
                                                    <li class="filter-status-mobile filter-closing" data-code='closing'>
                                                        <a href="javascript:;"><p class="p-info contract">Ký hợp đồng</p></a>
                                                    </li>
                                                    <li class="filter-status-mobile filter-deposit" data-code='deposit'>
                                                        <a href="javascript:;"><p class="p-info deposit">Đặt cọc</p></a>
                                                    </li>
                                                    <li class="filter-status-mobile filter-negotiate" data-code='negotiating'>
                                                        <a href="javascript:;"><p class="p-info negotiate">Thương lượng</p></a>
                                                    </li>
                                                    <li class="filter-status-mobile filter-touring" data-code='touring'>
                                                        <a href="javascript:;"><p class="p-info see">Đi xem</p></a>
                                                    </li>
                                                    <li class="filter-status-mobile filter-consult" data-code='consult'>
                                                        <a href="javascript:;"><p class="p-info advisory">Tư vấn</p></a>
                                                    </li>
                                                    <li class="filter-status-mobile filter-pending" data-code='pending'>
                                                        <a href="javascript:;"><p class="p-info">Hủy</p></a>
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="infos-buyer">
                                    {% for buyer in buyerLists %}
                                        <div class="bl-table">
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
                                                    <p><a class="total-listing" data-toggle="modal" data-target="#popup-management-customer" data-leadId="{{ buyer.leadId }}" data-dealId="{{ buyer.dealId }}" data-customerName="{{ buyer.customerName }}" data-typeName="{{ buyer.typeName }}" data-initialBudgetFixedVnd="{{ buyer.initialBudgetFixedVnd }}" data-districtName="{{ buyer.districtName }}">{{ buyer.totalListing }} BĐS</a></p>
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

    <div class="modal fade modal-customer" id="popup-customer-search" tabindex="-1" role="dialog" aria-labelledby="myModalLabel">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-body">
                    <div class="bl-input-popup bl-input-search">
                        <input type="text" name="customerName" id="customerName" class="form-control" placeholder="Tìm theo tên" />
                        <span class="search-by-name-mobile"><i class="fa fa-search"></i></span>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="modal fade modal-customer" id="popup-customer-calendar" tabindex="-1" role="dialog" aria-labelledby="myModalLabel">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-body">
                    <div class="bl-input-popup bl-calendar">
                        <div class="div-choose-date">
                            <div class="row">
                                <div class="col-xs-6">
                                    <div class="row">
                                        <label class="col-xs-12 control-label">Từ ngày</label>
                                        <div class="col-xs-12">
                                            <input type="text" name="fromDate" id="fromDate" class="form-control select-date" placeholder="Từ ngày">
                                        </div>
                                    </div>
                                </div>
                                <div class="col-xs-6">
                                    <div class="row">
                                        <label class="col-xs-12 control-label">Đến ngày</label>
                                        <div class="col-xs-12">
                                            <input type="text" name="toDate" id="toDate" class="form-control select-date" placeholder="Đến ngày">
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-button">
                        <button id="manage-apply-mobile" class="btn btn-apply">Áp dụng</button>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<div class="modal modal-popup fade" id="popup-management-customer" tabindex="-1" role="dialog" aria-labelledby="myModalLabel">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-body">
                <button type="button" class="close" data-dismiss="modal" aria-label="Close"></button>
                <div class="bl-info-customer">
                    <h4 class="h4-title">Thông tin khách hàng</h4>
                    <input type="hidden" id="is-mobile" value="1"/>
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
