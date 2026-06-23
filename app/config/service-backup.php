<?php
switch (ENV) {
    case "PRODUCTION":
        define('SERVER_NAME', 'http://vietnamgroove.vn/');
        define('SERVICE_URL', 'http://10.158.14.11:9090/v3/api/');
        define('SERVICE_AUTHOR_URL', 'http://10.158.14.11:8090/microservice-apigateways/');
        define('SERVICE_URL_LANDINGPAGE', 'http://10.158.14.11:8090/microservice-apigateways/api/v1/cmsportal/');
        define('SERVICE_URL_PORT_CMS', 'http://10.158.14.11:9090/v3/api/cms/');
        define('SERVICE_URL_LANDINGPAGE_SPECIAL', 'http://10.158.14.11:8074/');
        define('SERVICE_CAMPAIGN','http://10.158.14.11:8074/');
        define('SERVICE_FEED_FACE','http://10.158.14.11:8075/feedfacebook/getfile');
        define('SERVICE_SAM','http://10.158.14.45:9090/sam/api/');
        define('SERVICE_PRICING','http://10.158.14.45:9098/');
        define('SERVICE_NEWS','http://10.158.14.11:8071/');
        define('SERVICE_SEARCH_KEYWORD','http://10.158.14.46:3000/api/');
        define('SERVICE_URL_UPLOAD_IMAGE', 'http://cdn.vietnamgroove.vn:9090/file/api/');
        define('CACHE_PATH', '/var/www/html/cache/');
        define('GOOGLE_KEY', 'AIzaSyDJ2xydBginE0QUgScAZvYljT2-1SuEAWM');
        define('GOOGLE_KEY_GEO', 'AIzaSyC695BrDn_aJsuSE5_JzJ_Mu98wez7x_Js');
        break;

    case "TEST":
        define('SERVER_NAME', 'http://10.2.4.118/');
        define('SERVICE_URL', 'http://10.2.4.40:8080/v2/api/');
        //define('SERVICE_URL', 'http://10.158.14.11:9090/v3/api/');
        define('SERVICE_URL_LANDINGPAGE', 'http://10.158.14.19:8090/microservice-apigateways/api/v1/cmsportal/');
        define('SERVICE_URL_PORT_CMS', 'http://10.2.4.40:8080/v2/api/cms/');
        define('SERVICE_URL_LANDINGPAGE_SPECIAL', 'http://10.158.14.19:8074/');
        define('SERVICE_AUTHOR_URL', 'http://10.158.14.19:8090/microservice-apigateways/');
        define('SERVICE_CAMPAIGN','http://10.158.14.19:8074/');
        define('SERVICE_FEED_FACE','http://10.158.14.19:8075/feedfacebook/getfile');
        define('SERVICE_SAM','http://10.2.6.25:8081/vietnamgroove/api/'); // sam aws staging
        define('SERVICE_PRICING','http://10.2.5.171:8085/');
        define('SERVICE_NEWS','http://10.2.4.40:8101/');
        define('SERVICE_SEARCH_KEYWORD','http://10.2.5.171:8082/api/');
        define('SERVICE_URL_UPLOAD_IMAGE', 'http://10.2.4.118:8096/file/api/');
        //define('SERVICE_URL_UPLOAD_IMAGE', 'http://cdn.vietnamgroove.vn:9090/file/api/');
        define('CACHE_PATH', '/var/www/html/cache/');
        define('GOOGLE_KEY', 'AIzaSyD2mFGqxpEhKmZ7ZmwD4lzePXLiCtMqBYE');
        define('GOOGLE_KEY_GEO', 'AIzaSyC695BrDn_aJsuSE5_JzJ_Mu98wez7x_Js');
        break;
    case "DEV":
        define('SERVER_NAME', 'http://10.1.5.190/');
        define('SERVICE_URL', 'http://10.1.5.246:8080/v2/api/');
        define('SERVICE_URL_PORT_CMS', 'http://10.1.5.246:8080/v2/api/cms/');
        define('SERVICE_URL_LANDINGPAGE_SPECIAL', 'http://45.117.162.49:8074/');
        define('SERVICE_CAMPAIGN','http://45.117.162.49:8074/');
        define('SERVICE_FEED_FACE','http://45.117.162.49:8075/feedfacebook/getfile');
        //define('SERVICE_SAM','http://10.1.6.84:8081/vietnamgroove/api/');
        //define('SERVICE_SAM','http://10.1.6.84:8081/vietnamgroove/api/'); // dev aws SAM for seller report
        define('SERVICE_SAM','http://10.1.4.88:8082/vietnamgroove/api/'); // dev aws SAM for setting noti
        define('SERVICE_PRICING','http://10.1.6.84:8085/');
        define('SERVICE_NEWS','http://10.1.5.246:8101/');
        //define('SERVICE_SEARCH_KEYWORD','http://10.158.14.34:8082/');
        define('SERVICE_SEARCH_KEYWORD','http://10.1.6.84:8082/api/');
        define('SERVICE_URL_UPLOAD_IMAGE', 'http://10.1.5.190:8096/file/api/');
        define('CACHE_PATH', '/var/www/html/cache/');
        define('GOOGLE_KEY', 'AIzaSyD2mFGqxpEhKmZ7ZmwD4lzePXLiCtMqBYE');
        define('GOOGLE_KEY_GEO', 'AIzaSyC695BrDn_aJsuSE5_JzJ_Mu98wez7x_Js');
        break;
    default:
        define('SERVER_NAME', 'http://10.1.5.190/');
        //staging
        //define('SERVICE_URL', 'http://45.117.162.50:8080/v2/api/');
        //prod
        //define('SERVICE_URL', 'http://45.117.162.46:9090/v3/api/');
        //dev
        define('SERVICE_URL', 'http://10.1.5.246:8080/v2/api/');
        define('SERVICE_URL_PORT_CMS', 'http://10.1.5.246:8080/v2/api/cms/');
        define('SERVICE_URL_LANDINGPAGE_SPECIAL', 'http://45.117.162.49:8074/');
        define('SERVICE_CAMPAIGN','http://45.117.162.49:8074/');
        define('SERVICE_FEED_FACE','http://45.117.162.49:8075/feedfacebook/getfile');
        //prod
        //define('SERVICE_SAM','http://45.117.162.46:9090/sam/api/');
        // dev
        //define('SERVICE_PRICING','http://45.117.162.39:9098/'); // test
        define('SERVICE_PRICING','http://10.2.5.171:8085/'); // staging
        //define('SERVICE_SAM','http://10.1.4.88:8081/vietnamgroove/api/'); // dev aws
        define('SERVICE_SAM','http://10.2.6.25:8081/vietnamgroove/api/'); // staging aws
        //define('SERVICE_SAM','http://10.1.6.84:8081/vietnamgroove/api/'); // dev aws SAM for seller report
        //define('SERVICE_SAM','http://10.1.4.88:8082/vietnamgroove/api/'); // dev aws SAM for setting noti
        // đức
        //define('SERVICE_SAM','http://192.168.40.103:8080/vietnamgroove_sam_webservice/api/');
        define('SERVICE_NEWS','http://10.1.5.246:8101/'); // dev aws
        //define('SERVICE_NEWS','http://45.117.162.46:8071/'); // staging
        //define('SERVICE_SEARCH_KEYWORD','http://45.117.162.49:8082/');
        define('SERVICE_SEARCH_KEYWORD','http://10.1.6.84:8082/api/');
        define('SERVICE_URL_UPLOAD_IMAGE', 'http://10.1.5.190:8096/file/api/');
        define('CACHE_PATH', '/var/www/html/cache/');
        define('GOOGLE_KEY', 'AIzaSyD2mFGqxpEhKmZ7ZmwD4lzePXLiCtMqBYE');
        define('GOOGLE_KEY_GEO', 'AIzaSyC695BrDn_aJsuSE5_JzJ_Mu98wez7x_Js');
        break;
}
