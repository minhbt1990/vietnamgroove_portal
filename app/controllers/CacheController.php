<?php

use Phalcon\Http\Request;
class CacheController extends ControllerBase
{
	function locationSlugAction(){
		IndexServices::cacheLocationSlug();
		$this->setJsonResponse([
			"message"=>"Cached",
			"result" => TRUE,
			"code" => 200
		]);
	}

	public function listingDetailAction($id){
		// echo "jdlfjkdf";die();
		ListingDetailService::cacheDetail($id);
		$this->setJsonResponse([
			"message"=>"Cached",
			"result" => TRUE,
			"code" => 200
		]);
	}
}