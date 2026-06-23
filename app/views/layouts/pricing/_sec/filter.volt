<section class="sec-filter" >
    <div class="container">
        <div class="box-shadow">
            <div class="max750">
                <div class="row">
                    <div class="col-md-4">
                      <div class="title">Thành phố</div>
                      <select title="Chọn TP" name="" class="selectpicker"  data-live-search="true" data-hide-disabled="true" data-actions-box="true" data-count-selected-text="Đã chọn" data-selected-text-format="count>1">
                        <?php for($i=1;$i<=7;$i++){
                          echo '<option value="'.$i.'">Thành phố '.$i.'</option>';
                        }?>
                      </select>   
                    </div>  
                    <div class="col-md-4">
                        <div class="title">Quận</div>
                      <select title="Tất cả quận huyện" name="" class="selectpicker"  data-live-search="true" data-hide-disabled="true" data-actions-box="true" data-count-selected-text="Đã chọn" data-selected-text-format="count>1">
                        <?php for($i=1;$i<=7;$i++){
                          echo '<option value="'.$i.'">Quận '.$i.'</option>';
                        }?>
                      </select>            
                    </div>       
                    <div class="col-md-4">
                        <div class="title">Đường</div>
                      <select title="Tất cả đường" name="" class="selectpicker"  data-live-search="true" data-hide-disabled="true" data-actions-box="true" data-count-selected-text="Đã chọn" data-selected-text-format="count>1">
                        <?php for($i=1;$i<=7;$i++){
                          echo '<option value="'.$i.'">Đường '.$i.'</option>';
                        }?>
                      </select>            
                    </div> 
                </div>
            </div>
        </div>
    </div>
</section>