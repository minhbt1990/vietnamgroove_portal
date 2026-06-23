<div id="vayvonModal" class="myModal"> 
    <span class="btnModal overlay"></span>
    <div class="container ">
        <div class="contentModal ">
            <span class="btnModal btn-close"><i class="icon-close"> </i></span>
            <div class="modal-heading">Khả năng vay vốn</div>
            <form id="form-my-loans" class="row form-vayvon form-my-loans bv-form" >
                <div class="col-6">
                    <label class="rowlabel">
                        <span class="title">Tuổi của bạn:</span>
                        <select id="ages" class="form-control select">
                            {% for index, age in bankInfo.bankAgeRange %}
                                <option value="{{ age.id }}">{{ age.name }}</option>
                            {% endfor %}
                        </select>
                    </label>
                </div>
                <div class="col-6">
                    <label class="rowlabel">
                        <span class="title">Công việc hiện tại</span>
                        <select id="positions" class="form-control select">
                            {% for index, job in bankInfo.bankCurrentPosition %}
                                <option value="{{ job.id }}">{{ job.name }}</option>
                            {% endfor %}
                        </select>
                    </label>
                </div>
                <div class="col-6">
                    <label class="rowlabel">
                        <span class="title">Tổng thu nhập</span>
                        <select id="income" class="form-control select">
                            {% for index, money in bankInfo.bankMonthlyIncome %}
                                <option value="{{ money.id }}">{{ money.name }}</option>
                            {% endfor %}
                        </select>
                    </label>
                </div>

                <div class="col-6">
                    <label class="rowlabel">
                        <span class="title">Nhận lương qua</span>
                        <select id="payment-method" class="form-control select">
                            {% for index, payment in bankInfo.bankPaymentMethod %}
                                <option value="{{ payment.id }}">{{ payment.name }}</option>
                            {% endfor %}
                        </select>
                    </label>
                </div>

                <div class="col-12 form-group">
                    <span class="title">Thông tin cá nhân</span>
                    <div class="form-group">
                        <input name="name"  id="loan-name" type="text" class="input " placeholder="Họ tên" />
                    </div>
                    <div class="form-group">
                        <input name="phone" id="loan-phone" type="text" class="input " placeholder="Số điện thoại" />
                    </div>
                    <div class="form-group">
                        <input name="email" id="loan-email" type="text" class="input " placeholder="Email" />
                    </div>
                </div>

                <div class="col-12">
                    <a href="javascript:;" class="btn btn170" id="btnRequestInfo">Đăng ký vay</a>
                </div>
            </form>
        </div>
    </div>
</div>