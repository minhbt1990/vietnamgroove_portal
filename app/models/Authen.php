<?php

/**
 * Created by PhpStorm.
 * User: dvquoc
 * Date: 9/13/2018
 * Time: 9:33 AM
 */
class Authen {
    public static function register($dataPost) {
        return json_decode(Service::PostSam(POST_REGISTER,$dataPost));
    }
    public static function confirmOtp($dataPost) {
        return json_decode(Service::PostSam(POST_CONFIRM_OTP,$dataPost,false));
    }
    public static function resendOtp($dataPost) {
        return json_decode(Service::PostSam(POST_RESEND_OTP,$dataPost,false));
    }
    public static function login($dataPost) {
        return json_decode(Service::PostSam(POST_LOGIN,$dataPost));
    }
    public static function logout($dataPost) {
        return json_decode(Service::PostSam(POST_LOGOUT,$dataPost));
    }
    public static function comfirmMail($token) {
        return json_decode(Service::GetSam(sprintf(COMFIRM_EMAIL,$token)));
    }
    public static function getProfile() {
        return json_decode(Service::GetSam(GET_PROFILE));
	}
	public static function resendOtpV4($dataPost) {
        return json_decode(Service::PostSam(POST_RESEND_OTP_V4,$dataPost,false));
    }
    
    public static function GetInfosUserFromListingId($listingId)
    {
      return json_decode(Service::GetSam(sprintf(GET_INFOS_USER_AUTOFILL, $listingId)) );
    }
    
    public static function GetSettingNoti()
    {
      return json_decode(Service::GetSam(sprintf(GET_SETTING_NOTI)) );
    }
}