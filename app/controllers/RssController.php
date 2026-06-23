<?php

class RSSController extends ControllerBase
{

	public function initialize()
	{
		parent::initialize();
	}
	public function rssAction()
	{
		$listingTypeId = $this->request->get('listing_type');
		$propertyTypeId = $this->request->get('property_type');
		$districtId = $this->request->get('district');

		$dataPost = new \stdClass();
		$dataPost->listingTypeId = $listingTypeId;
		$dataPost->propertyTypeId = $propertyTypeId;
		$dataPost->districtId = $districtId;

		$rssFeeds = Listing::GetRSSFeeds($dataPost);

		header('Content-type: application/xml; charset=utf-8');
		echo $rssFeeds->data;
	}
}
