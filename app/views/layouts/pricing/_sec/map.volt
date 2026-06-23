<div class="sec-b wrap-map">
    <div class="map-filter">
        <div class="owl-carousel_ owl-visible_ row grid-space-10" data-res="6,4,3,2" paramowl="margin=10">
            <?php 
                for ($i = 0; $i < count($amenitiesGroups); $i++) { 
                    $amenitiesGroup = $amenitiesGroups[$i];
            ?>
                <div class="col-md-2 toggleClass amenities-groups <?php if($i == 0) echo 'active actived-filter';  ?>" data-groupid="{{ amenitiesGroup.groupId }}">
                    <span class="toggle">{{ amenitiesGroup.groupName }}</span>
                    <ul>
                        <?php 
							for ($j = 0; $j < count($amenitiesGroup->amenitiesTypeList); $j++) { 
								$amenitiesType = $amenitiesGroup->amenitiesTypeList[$j];
						?>
                            <li>
                                <label class="checkbox">
                                    <input type="checkbox" class="amenities-type" value="{{ amenitiesType.typeId }}">
                                    <span></span>{{ amenitiesType.name }}
                                </label>
                            </li>
                        <?php } ?>
                    </ul>
                </div>
            <?php } ?>
        </div>
    </div>
    
	<div id="maps" class="bl-map" frameborder="0" style="border:0;width:100%;height:450px;" allowfullscreen></div>

	<div id="neighborhood-search" style="margin: 16px 0px;"></div>
</div>