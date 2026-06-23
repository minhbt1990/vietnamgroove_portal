<form class="search-muaban group-range-prcie"   method="post"    action-xhr="https://example.com/subscribe"    target="_top" >    
  <div class="container pt-15 pb-15">
    <div class="row">
      <div class="col-12">
        <div  class="f-s-1">
          <input type="text" placeholder="Nhập địa điểm tìm kiếm"  class="input">
            <i class="icon-search-2"> </i>
        </div>            
      </div>  
      
      <div class="col-12">
        <div class="f-s-2 input-group">
          <div class="input-group-addon">Loại hình BĐS</div>
          <select class="select style-0">
            <option value="1">Căn hộ</option>
            <option value="2">Chung cư</option>
          </select>
        </div>            
      </div>  

      <div class="col-4 ">
        <label class="checkbox "> <input type="checkbox" checked="" > <span></span>  Đặc biệt</label>
      </div>  
      <div class="col-4 ">
        <label class="checkbox "> <input type="checkbox" checked="" > <span></span>  Đã thẩm định</label>
      </div>  
      <div class="col-4 ">
        <label class="checkbox "> <input type="checkbox"  > <span></span>  Đã bán</label>
      </div>  

      <div class="col-4 ">
        <select class="select style-0">
          <option value="1">Tp Hồ Chí Minh</option>
          <option value="2">---</option>
        </select>
      </div>  
      <div class="col-4 ">
        <select class="select style-0">
          <option value="1">Quận/ Huyện</option>
          <option value="2">---</option>
        </select>
      </div>            
      <div class="col-4 ">
        <select class="select style-0">
          <option value="1">Phường/ Xã</option>
          <option value="2">---</option>
        </select>
      </div>  

      <div class="col-12">
        <input type="text" placeholder="Nhập tên đường"  class="input style-0">
      </div>  

      <div class="col-6 ">
        <div class="input-group">
          <input  class="price-input-1 input" placeholder="Giá từ"  name=""  value="" type="number" >
          <span class="input-group-addon">Triệu</span>
        </div>        
      </div>    
      <div class="col-6 ">
        <div class="input-group">
          <input  class="price-input-2 input" placeholder="Giá đến"  name=""  value="" type="number" >
          <span class="input-group-addon">Triệu</span>
        </div>
      </div>    


      <div class="col-12 ">
        <span class="price-range-input" data-min="1" data-max="70" data-from="1" data-step="1"></span>
      </div>          
      <div class="col-6">
        <select class="select">
          <option value="1">Diện tích từ</option>
          <option value="2">---</option>
        </select>
      </div>            
      <div class="col-6">
        <select class="select">
          <option value="1">Diện tích đến</option>
          <option value="2">---</option>
        </select>
      </div>  

      <div class="col-6">
        <select class="select  style-0">
          <option value="1">Vị trí</option>
          <option value="2">---</option>
        </select>
      </div>            
      <div class="col-6">
        <select class="select  style-0">
          <option value="1">Hướng</option>
          <option value="2">---</option>
        </select>
      </div>  
    </div>
  </div>

  <amp-accordion class="acordion-search container">
    <section >
      <h4>Lọc nâng cao <span class="triangle"> <i class="icon-plus-2"></i>  </span></h4>
      <div>
        <div class="rowlabel label-100">
          <div class="item">
            <div class="title"> Số tầng: </div>
            <div class="text">
              <select class="select">
                <option>1</option>
                <option>2</option>
                <option>3</option>
              </select>               
            </div>
          </div>
          <div class="item">
            <div class="title"> Số phòng ngủ:  </div>
            <div class="text">
              <select class="select">
                <option>1</option>
                <option>2</option>
                <option>3</option>
              </select>                
            </div>
          </div>
          <div class="item">
            <div class="title"> Số phòng tắm:  </div>
            <div class="text">
              <select class="select">
                <option>1</option>
                <option>2</option>
                <option>3</option>
              </select>                
            </div>
          </div>
    
        </div>        
      </div>
    </section>
  </amp-accordion>

  <div class="container pb-15">
    <button class="btn btn-3">Tìm kiếm</button>
  </div>

</form>