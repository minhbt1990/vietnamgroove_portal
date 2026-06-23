<?php

/**
 * Created by PhpStorm.
 * User: dvquoc
 * Date: 9/13/2018
 * Time: 9:33 AM
 */
class Myuser {
    public static function getRlisting (int $page, int $num) {
        return json_decode(Service::GetSam(sprintf(LIST_COLLECTION,$page,$num)));
    }
    public static function getList(int $page, int $num) {
        return json_decode(Service::GetSam(sprintf(LIST_COLLECTION,$page,$num)));
    }
    public static function addCollection($dataPost) {
        return json_decode(Service::PostSam(ADD_COLLECTION,$dataPost));
    }

    public static function updateCollection($dataPost) {
        return json_decode(Service::PutSam(ADD_COLLECTION,$dataPost));
    }


    public static function deleteCollection($dataPost) {
        return json_decode(Service::PostSam(DELETE_COLLECTION,$dataPost));
    }

    public static function addListToCollection($id,$dataPost) {
        return json_decode(Service::PostSam(sprintf(ADD_LIST_TO_COLLECTION,$id),$dataPost));
    }

    public static function deleteListInCollection($id,$dataPost) {
        return json_decode(Service::PostSam(sprintf(DELETE_LIST_IN_COLLECTION,$id),$dataPost));
    }

    public static function getCollection($id) {
        return json_decode(Service::GetSam(sprintf(GET_COLLECTION,$id)));
    }

    public static function getListingCollection(int $basketId, int $page, int $num) {
        return json_decode(Service::GetSam(sprintf(GET_LISTING_COLLECTION,$basketId,$page,$num)));
    }
    public static function getCourse($dataPost,int $page, int $num) {
        return json_decode(Service::PostSam(sprintf(GET_COURSE,$page,$num),$dataPost,false));
    }

    public static function registerCourse($dataPost) {
        return json_decode(Service::PostSam(REGISTER_COURSE,$dataPost));
    }
    public static function checkPhone($dataPost) {
        return json_decode(Service::PostSam(CHECK_PHOME,$dataPost,false));
    }

    public static function updateProfile($dataPost) {
        return json_decode(Service::PutSam(POST_UPDATE_PROFILE,$dataPost));
    }
    public static function updataAvatar($dataPost) {
        return json_decode(Service::PostSam(POST_UPDATE_AVATAR,$dataPost));
    }

    public static function getUserByToken($token) {
        return json_decode(Service::GetSam(sprintf(GET_USER_BY_TOKEN,$token)));
    }
    
    public static function getListingCollectionPage(int $basketId, int $page, int $num, $sortType) {
        return json_decode(Service::GetSamParams(sprintf(GET_LISTING_COLLECTION,$basketId,$page,$num), $sortType));
    }
    
    public static function cloneCollectionAnotherAccount($dataPost) {
        return json_decode(Service::PostSam(POST_CREATE_NEW_COLLECTION_ANOTHER_ACCOUNT,$dataPost));
    }
}