<amp-lightbox id="thongbao-lightbox" layout="nodisplay">
  <div class="lightbox"  role="button" tabindex="0" tabindex="0">

      <div class="lightbox-content">
        <span class="btn-close" role="button" tabindex="0" on="tap:thongbao-lightbox.close"><i class="icon-close"> </i></span>

            <div class="modal-heading"> Đăng ký BĐS qua email</div>
            <form class="form-thongbao"    method="post"    action-xhr="https://example.com/subscribe"    target="_top" >
              <div class="row center">
                <div class="col-4">Tỉnh / TP</div>
                <div class="col-8">
                  <select class="select style-0">
                    <option value="1">HCM</option>
                    <option value="2">Hà Nội</option>
                  </select>            
                </div>
              </div>
              <div class="row center">
                <div class="col-4">Quận / Huyện </div>
                <div class="col-8">
                  <select class="select style-0">
                    <option value="1">1</option>
                    <option value="2">1</option>
                  </select>            
                </div>
              </div>
              <br>

              <h3 class="mg-0">Nhận email thông báo</h3>        
              <input class="input style-0" placeholder="Nhập họ tên">
              <input class="input style-0" placeholder="Nhập địa chỉ email nhận thông báo">
              <button class="btn  btn170">Đăng ký</button>
            </form>
      </div>

  </div>
</amp-lightbox>