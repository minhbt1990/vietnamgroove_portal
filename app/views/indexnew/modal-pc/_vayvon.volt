<div id="vayvonModal" class="myModal"> 
    <span class="btnModal overlay"></span>
    <div class="container ">
        <div class="contentModal ">
            <span class="btnModal btn-close"><i class="icon-close"> </i></span>
            <div class="modal-heading">Khả năng vay vốn</div>
            <form class="row form-vayvon form-my-loans">
                <div class="col-6">
                    <label class="rowlabel">
                        <span class="title">Tuổi của bạn:</span>
                        <select id="loan-age-range" class="select">
                            {% for index, age in bankInfo.bankAgeRange %}
                                <option {{age.isDefault ? "selected" : ""}} value="{{ age.id }}" id="age-{{ age.id }}">{{ age.name }}</option>
                            {% endfor %}
                        </select>
                    </label>
                </div>
                <div class="col-6">
                    <label class="rowlabel">
                        <span class="title">Công việc hiện tại</span>
                        <select id="loan-current-job" class="select">
                            {% for index, job in bankInfo.bankCurrentPosition %}
                                <option value="{{ job.id }}" id="current-job-{{ job.id }}" {{job.isDefault ? "selected" : ""}}>{{ job.name }}</option>
                            {% endfor %}
                        </select>
                    </label>
                </div>
                <div class="col-6">
                    <label class="rowlabel">
                        <span class="title">Tổng thu nhập</span>
                        <select id="loan-monthly-money" class="select">
                            {% for index, money in bankInfo.bankMonthlyIncome %}
                                <option value="{{ money.id }}" id="monthly-money-{{ money.id }}" {{money.isDefault ? "selected" : ""}}>{{ money.name }}</option>
                            {% endfor %}
                        </select>
                    </label>
                </div>
                <div class="col-6">
                    <label class="rowlabel">
                        <span class="title">Nhận lương qua</span>
                        <select id="loan-payment-menthod" class="select">
                            {% for index, payment in bankInfo.bankPaymentMethod %}
                                <option value="{{ payment.id }}" id="payment-method-{{ payment.id }}" {{payment.isDefault ? "selected" : ""}}>{{ payment.name }}</option>
                            {% endfor %}
                        </select>
                    </label>
                </div>
                <div class="col-12">
                    <span class="title">Thông tin cá nhân</span>
                    <div class="form-group">
                        <input name="name" id="loan-name" type="text" class="input" placeholder="Họ tên" />
                    </div>
                    <div class="form-group">
                        <input name="phone" id="loan-phone" type="text" class="input" placeholder="Số điện thoại" />
                    </div>
                    <div class="form-group">
                        <input name="email" id="loan-email" type="text" class="input" placeholder="Email" />
                    </div>
                </div>
                <div class="col-12">
                    <button id="btnRequestInfo" class="btn btn170">Đăng ký vay</button>
                </div>
            </form>
        </div>
    </div>
</div>