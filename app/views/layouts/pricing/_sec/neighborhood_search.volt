<div class="owl-carousel s-nav lists" data-res="8,6,5,3" paramowl="margin=20">
	<?php for ($i = 0; $i< count($places); $i++) { ?>
	<div class="item" onclick="focusMarker({{ i }});">
		<div class="img tRes">
			<img class="owl-lazy" data-src="<?= $places[$i]->photo->photoUrl ?? '/assets/images/listing-no-image.png' ?>">
		</div>
		<div class="title title-img-neigh">{{ places[i].name }}</div>
		<div class="category title-img-neigh">{{ places[i].typeName }}</div>
	</div>
	<?php } ?>
</div>

<script>
	var neighborhoodPlaces = {{ places | json_encode }};
</script>