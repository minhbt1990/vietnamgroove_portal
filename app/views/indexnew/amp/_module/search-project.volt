<form class="search-duan group-range-prcie"   method="post"    action-xhr="https://example.com/subscribe"    target="_top" >    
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



      <div class="col-6 ">
        <select class="select style-0">
          <option value="1">Tp Hồ Chí Minh</option>
          <option value="2">---</option>
        </select>
      </div>  
      <div class="col-6 ">
        <select class="select style-0">
          <option value="1">Quận/ Huyện</option>
          <option value="2">---</option>
        </select>
      </div> 


      <div class="col-6">
        <input type="text" placeholder="Nhập tên đường"  class="input style-0">
      </div>  
      <div class="col-6 ">
        <select class="select style-0">
          <option value="1">Năm bàn giao</option>
          <option value="2">1</option>
          <option value="2">2</option>
        </select>
      </div> 

      <div class="col-2">
        Giá:
      </div> 
      <div class="col-5">
            <label class="radio block">
              <input name="selectprice"   data-min="0" data-max="10"   data-step="1"  data-text="Tỉ"   type="radio" checked="" >
              <span></span>
              <strong>Giá bán</strong>
            </label>                  
      </div>
      <div class="col-5">
            <label class="radio block">
              <input name="selectprice"   data-min="0" data-max="30"   data-step="1" data-text="Triệu"  type="radio" >
              <span></span>
              <strong>Giá thuê</strong>
            </label>                
      </div>


      <div class="col-6 ">
        <div class="input-group">
          <input  class="price-input-1 input" placeholder="Giá từ"  name=""  value=""  type="number" >
          <span class="input-group-addon change-text-price">Tỉ</span>
        </div>        
      </div>    
      <div class="col-6 ">
        <div class="input-group">
          <input  class="price-input-2 input" placeholder="Giá đến"  name=""  value="" type="number" >
          <span class="input-group-addon change-text-price">Tỉ</span>
        </div>
      </div>   
      <div class="col-12 ">
        <span class="price-range-input" data-min="0" data-max="10" data-from="0" data-step="1"></span>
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
      <h4>Tiện ích <span class="triangle"> <i class="icon-plus-2"></i>  </span></h4>
      <div class="group-tienich">
        <label class="checkbox ">
          <input type="checkbox" checked>
          <span></span>
            Hồ hơi
        </label>                
        <label class="checkbox ">
          <input type="checkbox" checked>
          <span></span>
            Siêu thị
        </label>                
        <label class="checkbox ">
          <input type="checkbox" checked>
          <span></span>
            Rạp chiếu phim
        </label>                
        <label class="checkbox ">
          <input type="checkbox" >
          <span></span>
            Phòng gym
        </label>           
      </div>
    </section>
  </amp-accordion>

  <div class="container pb-15">
    <button class="btn btn-3">Tìm kiếm</button>
  </div>

</form>