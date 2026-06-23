<?php

use Phalcon\Http\Request;

class ApiController extends ControllerBase
{
	function callAction(...$variable)
	{
		$func = array_pop($variable);
		$func = lcfirst(str_replace(' ', '', ucwords(str_replace('-', ' ', $func))));
		return call_user_func_array(
			[
				$this,
				$func
			],
			$variable
		);
	}

	function getDistrictsByCity(int $cityId)
	{
		$districts = BasicInfo::DistrictsFromCity($cityId)->data;
		return $this->setJsonResponse($districts);
	}

	function getWardsByDistrict(int $districtId)
	{
		$districts = BasicInfo::WardsFromDistrict($districtId)->data;
		return $this->setJsonResponse($districts);
	}

	function getStreetsByWard(int $wardId)
	{
		$streets = BasicInfo::streetsFromWard($wardId)->data;
		return $this->setJsonResponse($streets);
	}

	function getSlug(int $propertyTypeId, int $cityId, $districtId, $wardId)
	{
		$seoObj = Seo::GetSlug($propertyTypeId, $cityId, $districtId, $wardId)->data;

		if ($seoObj) {
			return $this->setJsonResponse(array("result" => true, "slug" => $seoObj->slug));
		}
		return $this->setJsonResponse(array("result" => false));
	}

	function getStreetsByName()
	{
		if ($this->request->isPost()) {
			$streetName = $this->request->getPost("streetName");
			$street = Common::GetStreet($streetName)->data;
			return $this->setJsonResponse(array("result" => true, "street" => $street));
		}
		return $this->setJsonResponse(array("result" => false));
	}

	function dangTin()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Listing::PostListing($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	function getRandomListing(int $propertyTypeId, $currencyCode)
	{
		$randomListing = Listing::GetRandomListing($propertyTypeId, $currencyCode)->data;

		if ($randomListing) {
			return $this->setJsonResponse(array("result" => true, "random" => $randomListing));
		}
		return $this->setJsonResponse(array("result" => false));
	}

	function getTopView($currencyCode)
	{
		$topView = Listing::GetTopView($currencyCode)->data;

		if ($topView) {
			return $this->setJsonResponse(array("result" => true, "topview" => $topView));
		}
		return $this->setJsonResponse(array("result" => false));
	}

	public function calculateLoan()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$post->paidPerMonth = null;
			$response = Listing::Calculate($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	function service()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Listing::PostService($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	public function datLichXem()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$post->affiliateCode  = intval($this->session->get("mkid"));
			if (isset($_SESSION['user'])) {
				$post->name = $_SESSION['user']->name;
				$post->phone = $_SESSION['user']->phone;
				$post->isLogged = true;
			} else {
				$post->isLogged = false;
			}
			$post->sourceId = 2;

			$response = Listing::PostRequest($post);

			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	public function forgotPassword()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Common::ForgotPassword($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	public function resetPassword()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Common::ResetPassword($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	public function userChangePassword()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Common::ChangePassword($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	public function emailCampaign()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Common::PostEmailCampaign($post);

			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	public function landingMkt()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Common::PostLandingMkt($post);

			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	public function tuVanVay()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$post->affiliateCode  = intval($this->session->get("mkid"));
			$response = Listing::PostRequestLoanInfo($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	public function lienHe()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = BasicInfo::CustomerContact($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	public function drawSearch()
	{
		if ($this->request->isPost()) {
			$data = $this->request->getJsonRawBody(false);
			$dataPost = new stdClass();
			$dataPost->filter = $data->options;
			$dataPost->additional->paging->limit = 12;
			$dataPost->additional->paging->page = $data->current_page;
			$dataPost->additional->ordering->name = null;
			$dataPost->additional->ordering->operator = null;
			$dataPost->additional->ordering->orderType = $data->sort;
			$response = Listing::SearchSam($dataPost);
			$dataView = [
				"listings" => $response->data->list,
				'total' => $response->data->totalProperties,
				"totalPages" => $response->data->totalPages,
				"currentPage" => $data->current_page,
				"listingTypeList" => $data->options->listingTypeList,
				"propertyList" => $data->options->propertyList
			];
			$response->data->html_listing = $this->view->getPartial("index/_get_listing_block", $dataView);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	public function keywordSearch()
	{
		if ($this->request->isPost()) {
			$data = $this->request->getJsonRawBody(false);
			$response = Listing::keywordSearch($data);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	public function trackingKeywordSearch()
	{
		if ($this->request->isPost()) {
			$data = $this->request->getJsonRawBody(false);
			$data->ip = App::getCurrentClientIp();
			$response = Listing::trackingKeywordSearch($data);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}


	public function popupBanDo($listingIds)
	{
		$listings = Listing::ListDetail(array("rIds" => explode(",", $listingIds)))->data;
		//return $this->setJsonResponse($listings);
		$this->view->setRenderLevel(\Phalcon\Mvc\View::LEVEL_ACTION_VIEW);
		$this->view->setVars(array("listings" => $listings));
		$this->view->start();
		$this->view->render('index', '_scrollable_listings');
		$this->view->finish();
		$html = $this->view->getContent();

		return $html;
	}

	public function getListingBlock()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$this->view->setRenderLevel(\Phalcon\Mvc\View::LEVEL_ACTION_VIEW);
			$this->view->setVars(array("listings" => $post));
			$this->view->setVars(array("showCompare" => true));
			$this->view->start();
			// if(IS_IPAD || IS_MOBILE)
			if (IS_MOBILE)
				$this->view->render('mobile', 'detail_pin');
			else
				$this->view->render('index', 'detail_pin');
			$this->view->finish();
			$html = $this->view->getContent();
			return $html;
		}
		return false;
	}

	public function detailCompare()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$listings = Listing::DetailCompare(array("rIds" => $post->listId))->data;
			//return $this->setJsonResponse($listings);
			$this->view->setRenderLevel(\Phalcon\Mvc\View::LEVEL_ACTION_VIEW);
			$this->view->setVars(array("listings" => $listings));
			$this->view->start();
			// if(IS_IPAD || IS_MOBILE)
			if (IS_MOBILE)
				$this->view->render('mobile', 'compare_list');
			else
				$this->view->render('index', 'compare_list');
			$this->view->finish();
			$html = $this->view->getContent();
			return $html;
		}
		return 'false';
	}

	public function shareEmailFav()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Common::PostEmailFav($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	public function sendDataJobfair()
	{
		if ($this->request->isPost()) {
			$post = $_POST;
			$post['mailTos'] = "";
			$contents = new \CURLFile(realpath($_FILES['file']['tmp_name']), $_FILES['file']['type']);
			$post['file'] = $contents;
			$response = Common::SendJobfair($post);

			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	public function getWardDistrict()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Common::PostWardDistrict($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	public function batDongSanDocQuyen()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Common::SendRealEstatePrivate($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	public function sendDataRegisterHackathon()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Common::sendDataRegisterHackathon($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	/* Check Acount */
	public function checkAcount()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			//$response = Common::PostEmailFav($post);
			return $this->setJsonResponse($post);
		}
		return $this->setJsonResponse(array("result" => false));
	}
	// get my listings
	public function renderMyListingsByType()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$page = $post->page ?? 0;
			$numberItem = $post->numberItem ?? 0;
			$dataPost = $post->dataPost ?? [];
			$myListings = Common::getMyListings($page, $numberItem, $dataPost)->data;
			$this->view->partial('myuser/mylisting_detail', ['myListings' => $myListings->list]);
		}
	}
	public function renderMyListingsByTypeMobile()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$page = $post->page ?? 0;
			$numberItem = $post->numberItem ?? 0;
			$dataPost = $post->dataPost ?? [];
			$myListings = Common::getMyListings($page, $numberItem, $dataPost)->data;
			$this->view->partial('myuser/mobile/mylisting_detail', ['myListings' => $myListings->list]);
		}
	}
	/* Check Acount */
	public function login()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Authen::login($post);
			if ($response->result) {
				$userInfo = $response->data;
				$this->saveSession('user', $userInfo);
				// @TODO: Server should save info for user .login
				$reponse_profile = Authen::getProfile();
				if ($reponse_profile->result) {
					$userInfo->profile = $reponse_profile->data;
					$userInfo->profile_code = $reponse_profile->code;
					$this->saveSession('user', $userInfo);
				} else {
					$userInfo->profile = false;
					$userInfo->profile_code = $reponse_profile->code;
					$this->saveSession('user', $userInfo);
				}
				if ($post->type == 'normal') {
					if (isset($post->remenber_pass) && $post->remenber_pass)
						$this->saveCookie('remenber_pass', json_encode($post));
					else
						$this->destroyCookie('remenber_pass');
				}
                if($this->session->has("sessionToken")){
                    $this->destroySession('sessionToken');
                }
			} else {
				if ($response->code == 402) {
					$data_login = (object) [
						'phone' => $response->data->phone,
						'email' => $response->data->email
					];
					$this->saveSession('info_active', $data_login);
				}
			}
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}
	public function logout()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Authen::logout($post);
			if ($response->result) {
				return $this->setJsonResponse(array("result" => true));
			} else {
				return $this->setJsonResponse(array("result" => false));
			}
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}
	public function register()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Authen::register($post);
			if ($response->result) {
				$this->saveSession('info_active', $response->data);
			} else {
				if ($response->code == 402) {
					$data_login = (object) [
						'phone' => $response->data->phone,
						'email' => $response->data->email
					];
					$this->saveSession('info_active', $data_login);
				}
			}
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}
	public function resendOtp()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Authen::resendOtp($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}
	public function confirmOtp()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Authen::confirmOtp($post);
			if ($response->result) {
				$this->destroySession('info_active');
			}
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}
	public function updateProfile()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Myuser::updateProfile($post);
			if ($response->result) {
				$infoUser = Myuser::getUserByToken($_SESSION['user']->accessToken);
				if ($infoUser->result) {
					// Log is redirect from dashboard
					$infoUser = $infoUser->data;
					$infoUser->accessToken = $_SESSION['user']->accessToken;
					$reponse_profile = Authen::getProfile();
					$this->destroySession('user');
					if ($reponse_profile->result) {
						$infoUser->profile = $reponse_profile->data;
						$infoUser->profile_code = $reponse_profile->code;
						$this->saveSession('user', $infoUser);
					} else {
						$infoUser->profile = false;
						$infoUser->profile_code = $reponse_profile->code;
						$this->saveSession('user', $infoUser);
					}
				}
			}
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}
	public function updateAvatar()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Myuser::updataAvatar($post);
			if ($response->result) {
				$infoUser = Myuser::getUserByToken($_SESSION['user']->accessToken);
				if ($infoUser->result) {
					// Log is redirect from dashboard
					$infoUser = $infoUser->data;
					$infoUser->accessToken = $_SESSION['user']->accessToken;
					$reponse_profile = Authen::getProfile();
					$this->destroySession('user');
					//var_dump($infoUser); die();
					if ($reponse_profile->result) {
						$infoUser->photo = $reponse_profile->data->photo;
						$infoUser->profile = $reponse_profile->data;
						$infoUser->profile_code = $reponse_profile->code;
						$this->saveSession('user', $infoUser);
					} else {
						$infoUser->profile = false;
						$infoUser->profile_code = $reponse_profile->code;
						$this->saveSession('user', $infoUser);
					}
				}
			}
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}
	/* Collection */
	public function addCollection()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Myuser::addCollection($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}
	public function updateCollection()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Myuser::updateCollection($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}
	public function deleteCollection()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Myuser::deleteCollection($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}
	public function addListingToCollection($id)
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Myuser::addListToCollection($id, $post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}
	public function deleteListingInCollection($id)
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Myuser::deleteListInCollection($id, $post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	/**
	 * Course for user
	 */
	/* Check Acount */
	public function registerCourse()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Myuser::registerCourse($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	public function checkPhone()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Myuser::checkPhone($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}


	/**
	 * upload Image
	 */
	public function upload()
	{
		$type = 'portal';
		if (isset($_GET['type'])) {
			$type = $_GET['type'];
		}
		$files = $this->request->getUploadedFiles();
		if (count($files) > 0 && $_FILES) {
			$file_name = $_FILES['file']['tmp_name'];
			$file_type = $_FILES['file']['type'];
			$acceptedFileTypes = [
				"image/jpeg",
				"image/png",
				"image/gif"
			];
			if ($_FILES['file']['error'] == 0) {
				if (in_array($_FILES['file']['type'], $acceptedFileTypes)) {
					$postfields = [
						"file" => new \CURLFile(realpath($file_name), $file_type, $_FILES['file']['name']),
						"type" => $type
					];
					$data = Service::PostFileImg('upload', $postfields);
				} else {
					$data['message'] = 'File ảnh không hợp lệ';
					$data['result'] = false;
				}
			} else {
				$data['message'] = 'Upload hình bị lỗi';
				$data['result'] = false;
			}

			echo json_encode($data);
		}
		$this->view->disable();
	}

	function dangTinAgent()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Common::PostListingAgent($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	function dangTinQuickly()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Common::PostListingNew($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	function sendSmsApp()
	{
		$postData = $this->request->getJsonRawBody(false);
		$result = Common::SendSms($postData);
		return $this->setJsonResponse($result);
	}

	function getTc()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Common::getTc($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	function getBuyerList()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Common::getBuyerList(1, 50, $post)->data;
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	function getBuyerChart()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$buyer_chart = Common::getBuyerChart($post)->data;
			$chartData = [];
			foreach ($buyer_chart->list as $chartItem) {
				$chartData[$chartItem->code] = $chartItem;
			}
			return $this->setJsonResponse($chartData);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	function getBuyerDetailListing($page = 1)
	{
		if ($this->request->isPost()) {
			$this->view->currentPage = $page;
			$item = 10;
			// if(IS_MOBILE || IS_IPAD)
			if (IS_MOBILE)
				$item = 5;
			$post = $this->request->getJsonRawBody(false);
			$response = Common::getBuyerDetailListing($this->view->currentPage, $item, $post);
			if ($response->result) {
				return $this->setJsonResponse($response);
			}
		}
		return $this->setJsonResponse(array("result" => false));
	}

	function getBuyerDetail()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Common::getBuyerDetail($post);
			if ($response->result) {
				return $this->setJsonResponse($response);
			}
		}
		return $this->setJsonResponse(array("result" => false));
	}

	function registerContact()
	{
		$response = Common::GetRegisterContact();
		if ($response->result) {
			$infoUser = Myuser::getUserByToken($_SESSION['user']->accessToken);
			if ($infoUser->result) {
				// Log is redirect from dashboard
				$infoUser = $infoUser->data;
				$infoUser->accessToken = $_SESSION['user']->accessToken;
				$reponse_profile = Authen::getProfile();
				$this->destroySession('user');
				if ($reponse_profile->result) {
					$infoUser->profile = $reponse_profile->data;
					$infoUser->profile_code = $reponse_profile->code;
					$this->saveSession('user', $infoUser);
				} else {
					$infoUser->profile = false;
					$infoUser->profile_code = $reponse_profile->code;
					$this->saveSession('user', $infoUser);
				}
			}
			return $this->setJsonResponse(array("result" => true, "response" => $response));
		}
		return $this->setJsonResponse(array("result" => false));
	}

	function stopOrRequestContact()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$post->sourceId = 1107;
			$response = Common::PostStopOpenContact($post);
			if ($response->result) {
				$infoUser = Myuser::getUserByToken($_SESSION['user']->accessToken);
				if ($infoUser->result) {
					// Log is redirect from dashboard
					$infoUser = $infoUser->data;
					$infoUser->accessToken = $_SESSION['user']->accessToken;
					$reponse_profile = Authen::getProfile();
					$this->destroySession('user');
					if ($reponse_profile->result) {
						$infoUser->profile = $reponse_profile->data;
						$infoUser->profile_code = $reponse_profile->code;
						$this->saveSession('user', $infoUser);
					} else {
						$infoUser->profile = false;
						$infoUser->profile_code = $reponse_profile->code;
						$this->saveSession('user', $infoUser);
					}
				}
				return $this->setJsonResponse(array("result" => true, "response" => $response));
			}
		}
		return $this->setJsonResponse(array("result" => false));
	}

	function requestFindHome()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			if (isset($_SESSION['user'])) {
				$post->isLogged = true;
			} else {
				$post->isLogged = false;
			}
			$response = Common::RequestFindHome($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	function verifyRecaptcha($responseCode)
	{
		$postData = [
			'response' => $responseCode,
			'secret' => '6Lcq5NoUAAAAAGQ2EMsEsBBwPTyNR87kC0QcIXsU'
		];
		$provider = \Phalcon\Http\Client\Request::getProvider();
		$provider->setBaseUri('https://www.google.com/recaptcha/api/');
		$provider->header->set('Accept', 'application/json');
		$provider->header->set('Content-Type', 'application/json');
		// echo json_encode($postData); die();
		$response = json_decode(file_get_contents('https://www.google.com/recaptcha/api/siteverify?' . http_build_query($postData)));
		// var_dump($response) ; die();
		return $this->setJsonResponse($response);
	}

	function getBranchByBank(int $id)
	{
		$response = Common::getBranchByBank($id);
		return $this->setJsonResponse($response);
	}
    
	function getTcByDistrict()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Common::getTradeCenter($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	function getAllTc($page = 1)
	{
		$this->view->currentPage = $page;
		$item = 10;
		// if(IS_MOBILE || IS_IPAD)
		if (IS_MOBILE)
			$item = 5;
		$dataSend['districtIds'] = null;
		$dataSend['numberItem'] = $item;
		$dataSend["page"] = $this->view->currentPage;
		$dataSend['isPagination'] = false;

		$allTc = Common::getTradeCenter($dataSend)->data;
		$locations = [];
		foreach ($allTc->list as $key => $tc) {
			$locations[] = [$tc->fullName, $tc->latitude, $tc->longitude, $key + 1, $tc->address, $tc->tcId, $tc->photos, $tc->description];
		}
		$this->response->setHeader('Access-Control-Allow-Origin', '*');
		$this->response->setHeader('Access-Control-Allow-Headers', 'X-Requested-With');
		return $this->setJsonResponse(array("result" => true, "locations" => $locations));
	}

	function updateListing()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Common::PutUpdateListing($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	function listingsExist(int $rlistingId)
	{
		$response = Listing::Exist($rlistingId);
		if ($response) {
			return $this->setJsonResponse(array("result" => true, "response" => $response));
		}
		return $this->setJsonResponse(array("result" => false));
	}

	function getBedroomByBuiding(int $buildingId)
	{
		$bedrooms = Listing::BedroomsFromBuilding($buildingId);
		return $this->setJsonResponse($bedrooms);
	}

	function saveSearch()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Common::PostSaveSearch($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	function delSearch($id)
	{
		if ($id) {
			$response = Listing::DeleteSearch($id);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	function shareSocial()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Common::PostShareSocial($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	// render more listing
	function renderMoreListing()
	{
		if ($this->request->isPost()) {
            $listId = [];
            if(!empty($_COOKIE["mycompare"])){
                $myCompare = json_decode($_COOKIE["mycompare"]);
                if(!empty($myCompare)) {
                    for ($i=0; $i < count($myCompare); $i++){
                        $listId[$i] = $myCompare[$i]->listingId;
                    }
                }
            }
            
			$dataPost = $this->request->getJsonRawBody(false);
			if ($dataPost->filter->listingTypeList == '1' || $dataPost->filter->listingTypeList == '2') {
				// mua/thuê
				$result =  Listing::SearchListing($dataPost)->data;
				$this->view->partial('indexnew/mobile/_listing_block', ['listings' => $result->list, 'compareIds' => $listId]);
			} else {
				// dự án
				$result =  Listing::GetHomeProjectListings($dataPost)->data;
				$this->view->partial('indexnew/mobile/_more_project_block', ['listings' => $result->list, 'typePrice' => $dataPost->filter->typePrice]);
			}
		}
	}

	// email subcribe v4
	public function subcribeEmailNews()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Listing::SubcribeEmailNews($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	// render-listing-hot-district
	public function renderListingHotDistrict()
	{
		if ($this->request->isPost()) {
			$data = $this->request->getJsonRawBody(false);
			$dataPost = new stdClass();
            $dataPost->filter = new stdClass();
			$dataPost->filter->listingTypeList = '1';
			$dataPost->filter->propertyList = '11';
			$dataPost->filter->statusListing = null;
			$dataPost->filter->districtIds = $data->districtId;
            $dataPost->additional = new stdClass();
            $dataPost->additional->paging = new stdClass();
			$dataPost->additional->paging->limit = 24;
			$dataPost->additional->paging->page = 1;
			$dataPost->additional->ordering->name = null;
			$dataPost->additional->ordering->operator = null;
			$dataPost->additional->ordering->orderType = 5;
			$result = Listing::GetHomeListingsHotDistrict($dataPost)->data;

			$this->view->partial('indexnew/_more_listing_block_home', ['listings' => $result->list]);
		}
	}
    
	// render-listing-buy-district
	public function renderListingBuyOrRentDistrict()
	{
		if ($this->request->isPost()) {
			$data = $this->request->getJsonRawBody(false);

			$dataSend = new stdClass();
			$dataSend->filter->listingTypeList = $data->listingTypeList;
			$dataSend->filter->districtIds = $data->districtId ? strval($data->districtId) : null;
			if ($data->listingTypeList == '1') {
				// danh sách bđs bán
				$dataSend->filter->propertyList = '11,13,8,14';
			} else {
				// danh sách bđs thuê
				$dataSend->filter->propertyList = '1,2';
			}
			$dataSend->filter->latitude = null;
			$dataSend->filter->longitude = null;
			$dataSend->additional->paging->limit = 24;
			$dataSend->additional->paging->page = 1;
			$dataSend->additional->ordering->name = null;
			$dataSend->additional->ordering->operator = null;
			$dataSend->additional->ordering->orderType = 5;
            
			$result = Listing::GetHomeListings($dataSend)->data;
			$this->view->partial('indexnew/_more_listing_block_by_type', ['listings' => $result->list]);
		}
	}

	function getSearchSlug()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Common::GetSearchSlug($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	function renderFilterListingRent()
	{
		if ($this->request->isPost()) {
			$data = $this->request->getJsonRawBody(false);

			$options = $this->getDefaultSearchOptions();

			$options->listingTypeList = '2';
			$options->propertyList = strval($data->propertyType);
			$options->districtIds = strval($data->district);
			$options->minPrice = $data->minPrice;
			$options->maxPrice = $data->maxPrice;

			$dataPost = new stdClass();
			$dataPost->filter = $options;
			$dataPost->additional->paging->limit = 48;
			$dataPost->additional->paging->page = 1;
			$dataPost->additional->ordering->name = null;
			$dataPost->additional->ordering->operator = null;
			$dataPost->additional->ordering->orderType = 5;

			$result =  Listing::SearchListing($dataPost)->data;
			$this->view->partial('layouts/fast/_listing_item_container', ['listings' => $result->list, 'total' => $result->totalItems]);
		}
	}

	function renderModalListingDetailRent()
	{
		if ($this->request->isPost()) {
			$data = $this->request->getJsonRawBody(false);

			$listing = Listing::GetDataDetailListing(strval($data->listingId))->data;
			$this->view->partial('layouts/fast/_listing_modal', ['listing' => $listing]);
		}
	}

	function registerServicePromotion() {
        if ($this->request->isPost()) {
            $post = $this->request->getJsonRawBody(false);
            $response = Common::RegisterServicePromotion($post);
            return $this->setJsonResponse($response);
        }
        return $this->setJsonResponse(array("result" => false));
	}
	
	function resendOTPV4() {
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Authen::resendOtpV4($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array('result' => false));
    }
    
    function getSuggestLoan() {
        if ($this->request->isPost()) {
            $data = $this->request->getJsonRawBody(false);

			$dataPostCalculate = new stdClass();
			$dataPostCalculate->paidPerMonth = null;
			$dataPostCalculate->bankId = $data->bankInfo->banks[0]->bankId;
			$dataPostCalculate->loanAmount = intval($data->loanAmount);
			$dataPostCalculate->maturity = $data->bankInfo->banks[0]->bankMaturityYears[0]->value;
			if ($data->maturity) {
				$dataPostCalculate->maturity = intval($data->maturity);
			}

			// call api
			$loan = Listing::Calculate($dataPostCalculate)->data;
			if (IS_MOBILE) {
				$this->view->partial('indexnew/mobile/_block_suggest_loan', 
					['listing' => $data->listing, 'bankInfo' => $data->bankInfo, 'suggestLoan' => $loan->loanAmount, 'loan' => $loan, 'maturity' => $dataPostCalculate->maturity]
				);
			} else {
				$this->view->partial('indexnew/_block_suggest_loan', 
					['listing' => $data->listing, 'bankInfo' => $data->bankInfo, 'suggestLoan' => $loan->loanAmount, 'loan' => $loan, 'maturity' => $dataPostCalculate->maturity]
				);
			}
		}
	}
	
	public function getStreetsPricingChart() {
		if ($this->request->isPost()) {
			$data = $this->request->getJsonRawBody(false);

			$streets = Listing::GetStreetsPricingChart($data->districtId);
			if ($streets->result) {
				$streets = $streets->data;
			}

			return $this->setJsonResponse($streets);
		}
	}

	public function getPricingChartCity() {
		if ($this->request->isPost()) {
			$dataPost = $this->request->getJsonRawBody(false);

			$chartData = Listing::GetPricingChartCity($dataPost);
			if ($chartData->result) {
				$chartData = $chartData->data;
			}

			return $this->setJsonResponse($chartData);
		}
	}

	public function getPricingChartDistrict() {
		if ($this->request->isPost()) {
			$dataPost = $this->request->getJsonRawBody(false);

			$chartData = Listing::GetPricingChartDistrict($dataPost);
			if ($chartData->result) {
				$chartData = $chartData->data;
			}

			return $this->setJsonResponse($chartData);
		}
	}

	public function getPricingTopChartStreet() {
		if ($this->request->isPost()) {
			$dataPost = $this->request->getJsonRawBody(false);

			$chartData = Listing::GetPricingTopChartStreet($dataPost);
			if ($chartData->result) {
				$chartData = $chartData->data;
			}

			return $this->setJsonResponse($chartData);
		}
	}

	public function getPricingColumnChartStreet() {
		if ($this->request->isPost()) {
			$dataPost = $this->request->getJsonRawBody(false);

			$chartData = Listing::GetPricingColumnChartStreet($dataPost);
			if ($chartData->result) {
				$chartData = $chartData->data;
			}

			return $this->setJsonResponse($chartData);
		}
	}

	function getAdvertisingPricingChart()
	{
		if ($this->request->isPost()) {
			$page = intval($_POST['page']);
			$length = intval($_POST['length']);
			$dataPost = $_POST['dataPost'];

			$advertising = Listing::GetAdvertisingPricingChart($dataPost, $page, $length);
			if ($advertising->result) {
				echo json_encode($advertising->data, JSON_PRETTY_PRINT | JSON_UNESCAPED_UNICODE);
			}
		}
	}

    function getNeighborhoodSearch() {
        if ($this->request->isPost()) {
			$dataPost = $this->request->getJsonRawBody(false);
            $neighborhoodSearch = Listing::GetNeighborhoodSearch($dataPost);
            if ($neighborhoodSearch->result && count($neighborhoodSearch->data->list)) {
				$this->view->partial('layouts/pricing/_sec/neighborhood_search', ['places' => $neighborhoodSearch->data->list]);
            }
		}
	}

	function getAveragePricingChart()
	{
		if ($this->request->isPost()) {
			$page = intval($_POST['page']);
			$length = intval($_POST['length']);
			$dataPost = $_POST['dataPost'];

			$averages = Listing::GetAveragePricingChart($dataPost, $page, $length);
			if ($averages->result) {
				echo json_encode($averages->data, JSON_PRETTY_PRINT|JSON_UNESCAPED_UNICODE);
			}
		}
	}

	function getNeighborListingPricingChart()
	{
		if ($this->request->isPost()) {
			$page = intval($_POST['page']);
			$length = intval($_POST['length']);
			$dataPost = $_POST['dataPost'];
			
			$vicinity = Listing::GetVicinityPricingChart($dataPost, $page, $length);
			if ($vicinity->result) {
				echo json_encode($vicinity->data, JSON_PRETTY_PRINT|JSON_UNESCAPED_UNICODE);
			}
		}
	}
    
    function getPagingAdvertisingPricingChart($page, $item, $isCity){
        if ($this->request->isPost()) {
			$dataPost = $this->request->getJsonRawBody(false);
            $advertisings = Listing::GetAdvertisingPricingChart($dataPost,$page, $item);
            if ($advertisings->result) {
				$this->view->partial('layouts/pricing/_sec/_content_advertising', ['advertisings' => $advertisings->data->list, 'isCity' => $isCity]);
            }
		}
    }

	function phoneSubscribe()
	{
		if ($this->request->isPost()) {
			$dataPost = $this->request->getJsonRawBody(false);
	
			$response = Listing::PhoneSubscribe($dataPost);
			return $this->setJsonResponse($response);
		}
        return $this->setJsonResponse(array("result" => false));
	}
    
    public function subscribePhonePricing()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			

			$response = Listing::PhoneSubscribePricing($post);

			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}
    
    // render-listing-hot-home-mobile
    public function renderListingHotHomeMobile()
	{
		if ($this->request->isPost()) {
			$data = $this->request->getJsonRawBody(false);
			$dataPost = new stdClass();
            $dataPost->filter = new stdClass();
            $dataPost->additional = new stdClass();
            $dataPost->additional->paging = new stdClass();
            $dataPost->additional->ordering = new stdClass();

            $dataPost->filter->listingTypeList = $data->listingTypeList;
            $dataPost->filter->propertyList = $data->propertyList;
            $dataPost->filter->latitude = $data->lat;
            $dataPost->filter->longitude = $data->long;
            if($data->listingTypeList == '1,2' && $data->lat == null && $data->lat == null){
                $dataPost->filter->districtIds = 1;
            }

            $dataPost->additional->paging->limit = 4;
            $dataPost->additional->paging->page = 1;
            $dataPost->additional->ordering->name = null;
            $dataPost->additional->ordering->operator = null;
            $dataPost->additional->ordering->orderType = 5;
            
            $result = Listing::GetHomeListings($dataPost)->data;
			$this->view->partial('indexnew/mobile/_more_block_hot_home', ['listings' => $result->list]);
		}
	}

	public function requestService()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Listing::PostRequestService($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}
    
    public function updateInfosOwner(){
        if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Listing::PostUpdateInfosOwner($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
    }
    
    public function updateStatusSettingNoti()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Common::PutUpdateStatusSettingNoti($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}
    
	public function requestProjectDetail() {
        if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Listing::PostRequestProjectDetail($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

	public function listingInProject(){
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);

			$project =  new stdClass();
			$project->projectName = $post->projectName;
			$project->projectId = $post->projectId;
			$project->districtName = $post->districtName;
			$urlDetailProject = App::renderLinkProject($project);

			$respones = Listing::GetRentBuyListingsForDetailProjectPage($post);

			$view = 'indexnew/_listing_block_layout_related';
			if (IS_MOBILE) {
				$view = 'indexnew/mobile/_listing_block_layout_related';
			} 

			$this->view->partial($view, [
				'listings' => $respones->data->list,
				'urlDetailProject' => $urlDetailProject . '/danh-sach-can-ho',
			]);
		}
	}
	
	public function listingSamePrice(){
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);

			$dataPostListing = new stdClass();
			$dataPostListing->filter = new stdClass();
			$dataPostListing->additional = new stdClass();
			$dataPostListing->additional->paging = new stdClass();
			$dataPostListing->additional->ordering = new stdClass();
	
			$dataPostListing->filter->listingId = $post->listingId;
			$dataPostListing->filter->listingTypeList = $post->listingTypeId;
			$dataPostListing->filter->propertyList = $post->propertyList;
	
			$dataPostListing->filter->statusListing = $post->statusListing;
			$dataPostListing->filter->cityIds = $post->cityIds;
			$dataPostListing->filter->districtIds = $post->districtIds;
	
			$dataPostListing->additional->paging->limit = 8;
			$dataPostListing->additional->paging->page = 1;
	
			$dataPostListing->additional->ordering->name = null;
			$dataPostListing->additional->ordering->operator = null;
			$dataPostListing->additional->ordering->orderType = 1;
			
			$respones = Listing::GetSamePriceListings($dataPostListing);

			$view = 'indexnew/_listing_block_layout_related';
			if (IS_MOBILE) {
				$view = 'indexnew/mobile/_listing_block_layout_related';
			} 
	
			$this->view->partial($view, [
				'listings' => $respones->data->list,
			]);
		}
	}

	public function getSellerReport() {
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			
			$statusId = $post->statusId;

        	$response = Listing::GetSellerReport($post->listingid);
	
			$this->view->partial('indexnew/partials/seller-report', [
				'data' => $response->data,
				'statusId' => $statusId
			]);
		}
	}

	public function moreListingsInProject($projectId, $type, $page) {
        $dataPost = new stdClass();
        $dataPost->projectId = $projectId;
        $dataPost->page = $page;
        $dataPost->listingTypeId = ($type == RENT_TYPE_ID ? RENT_TYPE_ID : BUY_TYPE_ID);
        $dataPost->numberItem = IS_MOBILE ? 6 : 12;

        $sortText = $this->request->get("sapxep");
        $dataPost->orderType = null;
        if(!empty($sortText)) {
            $_orderType = intval($sortText);
            if($_orderType > 0 && $_orderType < 9) {
                $dataPost->orderType = $_orderType;
            }
        }

        $respones = Listing::GetRentBuyListingsForDetailProjectPage($dataPost);
        
        $listId = [];
        if(!empty($_COOKIE["mycompare"])){
            $myCompare = json_decode($_COOKIE["mycompare"]);
            if(!empty($myCompare)) {
                for ($i=0; $i < count($myCompare); $i++){
                    $listId[$i] = $myCompare[$i]->listingId;
                }
            }
        }
        
        if($respones->result){
			$this->view->partial('indexnew/mobile/_block_apartments_in_project', [
				'listings' => $respones->data->list,
                'compareIds' => $listId
			]);
        }
	}

    public function getPricingChartData()
    {
        if ($this->request->isPost()) {
            $post = $this->request->getJsonRawBody(false);
            $dataType = $post->dataType;
            $numberOfItem = $post->numberOfItem;
            $listingId = $post->listingId;

            $dataPost = array (
                'dataType' => $dataType ?? 'MONTHLY',
                'numberOfItem' => $numberOfItem ?? 13,
            );
            $respones = Listing::GetPricingChartData($listingId, $dataPost);
            if ($respones->result) {
                $chartData = $respones->data;
            }

        }
        return $this->setJsonResponse($chartData);
    }

    public function getPricingChartUI() {

        if ($this->request->isPost()) {
            $post = $this->request->getJsonRawBody(false);
            $dataType = $post->dataType;
            $numberOfItem = $post->numberOfItem;
            $listingId = $post->listingId;
            $device = $post->device;

            $dataPost = array (
                'dataType' => $dataType,
                'numberOfItem' => $numberOfItem,
            );
            $pricing_chart = Listing::GetPricingChartData($listingId, $dataPost);
            if ($device=="web") {
                //$respones = $respones->data;
                $pricing_chart->data->html_listing = $this->view->getPartial('indexnew/partials/pricing-chart', [
                    'pricing_chart' => $pricing_chart
                ]);
			    return $this->setJsonResponse($pricing_chart);
            } else if ($device=="mobile") {
                $pricing_chart->data->html_listing = $this->view->getPartial('indexnew/mobile/partials/pricing-chart', [
                    'pricing_chart' => $pricing_chart
                ]);
			    return $this->setJsonResponse($pricing_chart);
            }

        }
        return $this->setJsonResponse(array("result" => false));
    }
    
    public function renderTokenMapsPlanning()
	{
		$response = Common::GetTokenMapsPlanning();
		if ($response->result) {
			$this->saveSession('sessionToken', $response->data);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}

    public function getAmenityUI() {
        if ($this->request->isPost()) {
            $post = $this->request->getJsonRawBody(false);
            $device = $post->device;
            $amennities_group = Listing::GetAmenitiesGroup();
            //$this->view->amennities_group = $amennities_group->data->list;
            
            if ($device=="web") {
                //$respones = $respones->data;
                $amennities_group->data->html_amenity = $this->view->getPartial('indexnew/partials/amenity-ui', [
                    'amennities_groups' => $amennities_group->data->list
                ]);
                return $this->setJsonResponse($amennities_group);
            } else if ($device=="mobile") {
                $amennities_group->data->html_amenity = $this->view->getPartial('indexnew/mobile/partials/amenity-ui', [
                    'amennities_groups' => $amennities_group->data->list
                ]);
                return $this->setJsonResponse($amennities_group);
            }
        }
        return $this->setJsonResponse(array("result" => false));
    }

    public function getListSubAmenities()
    {
        if ($this->request->isPost()) {
            $post = $this->request->getJsonRawBody(false);
            $lat = $post->lat;
            $lng = $post->long;
            $parent_id = $post->parent_id;
            $device = $post->device;
            $respones = Listing::GetListSubAmenities($lat, $lng, $parent_id);
            if ($respones->result) {
                //$respones = $respones->data;
                if($device == "web") {
                    $respones->data->html_listing = $this->view->getPartial('indexnew/partials/list-sub-amenities', [
                        'amenities' => $respones->data->list
                    ]);
                } else if($device == "mobile") {
                    $respones->data->html_listing = $this->view->getPartial('indexnew/mobile/partials/list-sub-amenities', [
                        'amenities' => $respones->data->list
                    ]);
                }
			    return $this->setJsonResponse($respones);
            }
        }
        return $this->setJsonResponse(array("result" => false));
    }
    
    public function renderListingInCollection($idCol)
    {
        $listId = [];
        if(!empty($_COOKIE["mycompare"])){
            $myCompare = json_decode($_COOKIE["mycompare"]);
            if(!empty($myCompare)) {
                for ($i=0; $i < count($myCompare); $i++){
                    $listId[$i] = $myCompare[$i]->listingId;
                }
            }
        }
        
        $response = Myuser::getListingCollection($idCol,1,100);
        
        $listIdCollection = [];
        if(count($response->data->list) > 0){
            for ($i=0; $i < count($response->data->list); $i++){
                $listIdCollection[$i] = $response->data->list[$i]->listingId;
            }
        }
        
        $arrDiffCollection = array_diff($listIdCollection, $listId);
        
        if($response->result){
            $response->arrDiffColLength = count($arrDiffCollection);
            if (IS_MOBILE){
                $response->data->html_listing = $this->view->getPartial('indexnew/mobile/partials/listing_in_collection', [
                    'favLists' => $response->data->list, 
                    'total' => $response->data->totalItems, 
                    'compareIds' => $listId, 
                    'arrDiffCollection' => $arrDiffCollection,
                    'arrDiffColLength' => count($arrDiffCollection)
                ]);
            } else {
                $response->data->html_listing = $this->view->getPartial('indexnew/partials/listing_in_collection', [
                    'favLists' => $response->data->list, 
                    'total' => $response->data->totalItems, 
                    'compareIds' => $listId, 
                    'arrDiffCollection' => $arrDiffCollection,
                    'arrDiffColLength' => count($arrDiffCollection)
                ]);
            }
            return $this->setJsonResponse($response);
        }
        return $this->setJsonResponse(array("result" => false));
    }
    
    function deleteSocial()
	{
        $response = Listing::DeleteSocial();
        if($response->result){
            return $this->setJsonResponse($response);
        }
		return $this->setJsonResponse(array("result" => false));
	}
    
    public function getFilesPdf(int $listingId, int $page, int $items)
	{
		$filesPdf = Listing::GetFilesPdf($listingId, $page, $items);
		return $this->setJsonResponse($filesPdf);
	}
    
    // render more listing in list like
	public function renderMoreListingCollection()
	{
		if ($this->request->isPost()) {
			$dataPost = $this->request->getJsonRawBody(false);
            $dataPost->rIds = $this->view->cartFav;
            $respones = Listing::ListDetail($dataPost);
            if($respones->result){
                $this->view->favList = array_slice($respones->data, ($dataPost->page-1)*8, 8);
                $this->view->partial('myuser/mobile/_more_listing_collection', [
                    'favList' => $this->view->favList,
                ]);
            }
		}
	}
    
    public function renderMoreListingInDetailCollection()
	{
		if ($this->request->isPost()) {
			$dataPost = $this->request->getJsonRawBody(false);
            $respones = Myuser::getListingCollectionPage($dataPost->id,1,100, $this->view->sortType);
            if($respones->result){
                $this->view->favList = array_slice($respones->data->list, ($dataPost->page-1)*8, 8);
                $this->view->partial('myuser/mobile/_more_listing_collection', [
                    'favList' => $this->view->favList,
                ]);
            }
		}
	}
    
    public function cloneCollectionAnotherAccount()
	{
		if ($this->request->isPost()) {
			$post = $this->request->getJsonRawBody(false);
			$response = Myuser::cloneCollectionAnotherAccount($post);
			return $this->setJsonResponse($response);
		}
		return $this->setJsonResponse(array("result" => false));
	}
    
}
