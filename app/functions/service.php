<?php
use Phalcon\Http\Client\Request;
use GuzzleHttp\Promise;

class Service
{

    public static function GetLangSuffix() {
        return "/vi";
    }

    public static function GetEnvSuffix() {
        if(ENV=='PRODUCTION')
            return "/prod";
        return "/dev";

    }

    public static function Get($url, $includeLangSuffix = false)
    {
        $provider = Request::getProvider();

        $provider->setBaseUri(SERVICE_URL);

        $provider->header->set('Accept', 'application/json');

        if($includeLangSuffix) {
            $url.= Service::GetLangSuffix();
        }
        $response = (object)['body'];
        try{
            $response = $provider->get($url);
            if(ENV == "PRODUCTION") {
                $response->body = str_replace("http://", "https://", $response->body);
            }
        }catch(Exception $ex){
            // var_dump($ex);
            $response->body = '{"status":false,"dataResult":null,"data":null,"result":false,"timestamp":null,"code":500,"message":"Lỗi rồi"}';
        }
        return $response->body;
    }
    
    public static function GetPortalCms($url, $includeLangSuffix = false)
    {
        $provider = Request::getProvider();

        $provider->setBaseUri(SERVICE_URL_PORT_CMS);

        $provider->header->set('Accept', 'application/json');

        if($includeLangSuffix) {
            $url.= Service::GetLangSuffix();
        }
       
        $response = $provider->get($url);

        if(ENV == "PRODUCTION") {
            return str_replace("http://", "https://", $response->body);
        }
        else {
            return $response->body;
        }
    }
    
    public static function GetCacheCms($url, $includeLangSuffix = false){
        $cacheUrl = str_replace('/', '-', $url);
        $cacheUrl = str_replace('?', '-', $cacheUrl);
        $cacheUrl = str_replace('=', '-', $cacheUrl);
        $cacheUrl = str_replace('--', '-', $cacheUrl);
        
        $cache = App::getCache($cacheUrl);
        if($cache === null) {
            $response = Service::GetPortalCms($url, $includeLangSuffix);
            App::setCache($cacheUrl, $response);
            return $response;
        }
        else {
            return $cache;
        }
    }

    public static function GetCache($url, $includeLangSuffix = false)
    {
        return Service::Get($url, $includeLangSuffix);
    }
    
    public static function GetNews($url, $term, $limit, $includeLangSuffix = false)
    {
        $provider = Request::getProvider();
        
        $provider->setBaseUri(SERVICE_NEWS);

        $provider->header->set('Accept', 'application/json');

        if($includeLangSuffix) {
            $url.= Service::GetLangSuffix();
        }
        $url.= '?access_token=2OYLeOuHHWa6wLJxsctNQw==';
        if($term){
            $url.= '&termId='.$term;
        }
        if($limit){
            $url.= '&limit='.$limit;
        }
        try{
            $response = $provider->get($url);
            if(ENV == "PRODUCTION") {
                $response->body = str_replace("http://", "https://", $response->body);
            }
        }catch(Exception $ex){
            // var_dump($ex);
            $response->body = '{"status":false,"dataResult":null,"data":{"list":null},"result":false,"timestamp":null,"code":500,"message":"Lỗi rồi"}';
        }
        return $response->body;
    }

    public static function PostEmailCampaign($url, $parameter, $includeLangSuffix = false)
    {
        $provider = Request::getProvider();

        $provider->setBaseUri(SERVICE_CAMPAIGN);

        $provider->header->set('Accept', 'application/json');
        $provider->header->set('Content-Type', 'application/json');

        if($includeLangSuffix) {
            $url.= Service::GetLangSuffix();
        }
        $url.= Service::GetEnvSuffix();
        $response = $provider->post($url, json_encode($parameter));
        if(ENV == "PRODUCTION") {
            return str_replace("http://", "https://", $response->body);
        }
        else {
            return $response->body;
        }
        
    }
    
    /**
     * Post data from form of landing page marketing
     */
    public static function PostLandingMkt($url, $parameter, $includeLangSuffix = false)
    {
        $provider = Request::getProvider();

        $provider->setBaseUri(SERVICE_URL_PORT_CMS);

        $provider->header->set('Accept', 'application/json');
        $provider->header->set('Content-Type', 'application/json');

        $response = $provider->post($url, json_encode($parameter));
        if(ENV == "PRODUCTION") {
            return str_replace("http://", "https://", $response->body);
        }
        else {
            return $response->body;
        }
        
    }
    
    public static function Post($url, $parameter, $includeLangSuffix = false)
    {
        $provider = Request::getProvider();

        $provider->setBaseUri(SERVICE_URL);

        $provider->header->set('Accept', 'application/json');
        $provider->header->set('Content-Type', 'application/json');

        if($includeLangSuffix) {
            $url.= Service::GetLangSuffix();
        }

        $response = $provider->post($url, json_encode($parameter));
        if(ENV == "PRODUCTION") {
            return str_replace("http://", "https://", $response->body);
        }
        else {
            return $response->body;
        }
        
    }
    
    public static function Delete($url, $isAuthen = true)
    {
        $provider = Request::getProvider();

        $provider->setBaseUri(SERVICE_SAM);

        $provider->header->set('Accept', 'application/json');
        
        if (isset($_SESSION['user'])){
            $url.= "?access_token=".$_SESSION['user']->accessToken;
        }
        $response = $provider->delete($url);
        if($response->header->statusCode !== 200) {
            echo "Status:".$response->header->statusCode."\r\n";
            echo "Code: ".$response->header->statusCode."\r\n";
            echo "URL: ".$url."\r\n";
            echo "Delete data:".json_encode($parameter);
            exit();
        }
        if(ENV == "PRODUCTION") {
            return str_replace("http://", "https://", $response->body);
        }
        else {
            return $response->body;
        }
    }
    
    public static function PostSam($url, $parameter, $isAuthen = true)
    {
        $provider = Request::getProvider();

        $provider->setBaseUri(SERVICE_SAM);

        $provider->header->set('Accept', 'application/json');
        $provider->header->set('Content-Type', 'application/json');

        if($isAuthen){
            if (isset($_SESSION['user'])){
                $url.= "?access_token=".$_SESSION['user']->accessToken;
            } else if (isset($parameter->access_token)){
                $url.= "?access_token=".$parameter->access_token;
                unset($parameter->access_token);
            }
        }

        $response = $provider->post($url, json_encode($parameter));
        if(ENV == "PRODUCTION") {
            return str_replace("http://", "https://", $response->body);
        }
        else {
            return $response->body;
        }
    }
    
    public static function PutSam($url, $parameter)
    {
        $provider = Request::getProvider();

        $provider->setBaseUri(SERVICE_SAM);

        $provider->header->set('Accept', 'application/json');
        $provider->header->set('Content-Type', 'application/json');

        if(isset($_SESSION['user']))
            $url.= "?access_token=".$_SESSION['user']->accessToken;

        $response = $provider->put($url, json_encode($parameter));

        if(ENV == "PRODUCTION") {
            return str_replace("http://", "https://", $response->body);
        }
        else {
            return $response->body;
        }
    }
    
    public static function GetSam($url)
    {
        $provider = Request::getProvider();

        $provider->setBaseUri(SERVICE_SAM);

        $provider->header->set('Accept', 'application/json');
        $provider->header->set('Content-Type', 'application/json');

        if(isset($_SESSION['user']))
            $url.= "?access_token=".$_SESSION['user']->accessToken;
        
        $response = $provider->get($url);
        //var_dump(SERVICE_SAM.$url); die();
        if(ENV == "PRODUCTION") {
            return str_replace("http://", "https://", $response->body);
        }
        else {
            return $response->body;
        }
        
    }
    
    public static function GetSamParams($url, $parameters)
    {
        $provider = Request::getProvider();

        $provider->setBaseUri(SERVICE_SAM);

        $provider->header->set('Accept', 'application/json');
        $provider->header->set('Content-Type', 'application/json');

        if(isset($_SESSION['user'])){
            $url.= "?access_token=".$_SESSION['user']->accessToken;
            if($parameters){
                $url.= '&sortType='.$parameters;
            }
        } else {
            if($parameters){
                $url.= '?sortType='.$parameters;
            }
        }
        
        $response = $provider->get($url);
        //var_dump(SERVICE_SAM.$url); die();
        if(ENV == "PRODUCTION") {
            return str_replace("http://", "https://", $response->body);
        }
        else {
            return $response->body;
        }
        
    }
    
    public static function GetSamSellerReport($url)
    {
        $provider = Request::getProvider();

        $provider->setBaseUri(SERVICE_SAM);

        $provider->header->set('Accept', 'application/json');
        $provider->header->set('Content-Type', 'application/json');
        
        $response = $provider->get($url);
        if(ENV == "PRODUCTION") {
            return str_replace("http://", "https://", $response->body);
        }
        else {
            return $response->body;
        }
        
    }
    
    public static function PostFile($url, $parameter, $includeLangSuffix = false)
    {
        $provider = Request::getProvider();

        $provider->setBaseUri(SERVICE_URL);
        $provider->header->set('Content-Type', 'multipart/form-data');

        if($includeLangSuffix) {
            $url.= Service::GetLangSuffix();
        }

        $response = $provider->post($url, $parameter);
        if(ENV == "PRODUCTION") {
            return str_replace("http://", "https://", $response->body);
        }
        else {
            return $response->body;
        }

    }

    public static function PostLandingPage($url, $parameter,$access = false)
    {
        $provider = Request::getProvider();
        $provider->setBaseUri(SERVICE_URL_LANDINGPAGE_SPECIAL);
        $provider->header->set('Content-Type', 'application/json');
        if($access) {
            $url.= '?access='.$access;
        }
        $response = $provider->post($url, json_encode($parameter));
        if(ENV == "PRODUCTION") {
            return str_replace("http://", "https://", $response->body);
        }
        else {
            return $response->body;
        }
    }
    
    public static function PostFileImg($url, $parameter, $includeLangSuffix = false)
    {
        $provider = Request::getProvider();

        $provider->setBaseUri(SERVICE_URL_UPLOAD_IMAGE);

        $provider->header->set('Content-Type', 'multipart/form-data');
        
        if($includeLangSuffix) {
            $url.= Service::GetLangSuffix();
        }
        
        $response = $provider->post($url, $parameter);
        if($response->header->statusCode !== 200) {
            echo "Code: ".$response->header->statusCode."\r\n";
            echo "URL: ".$url."\r\n";
            echo "Post data:".json_encode($parameter);
            exit();
        }
        if(ENV == "PRODUCTION") {
            return str_replace("http://", "https://", $response->body);
        }
        else {
            return $response->body;
        }

    }

    public static function PostSeach($url, $parameter, $includeLangSuffix = false)
    {
        $provider = Request::getProvider();

        $provider->setBaseUri(SERVICE_SEARCH_KEYWORD);
        $provider->header->set('Accept', 'application/json');
        $provider->header->set('Content-Type', 'application/json');

        $url.="?keystored=VtYKJLKTEaERowzC3AnQOf7Mwm2Uez%2B9QfZh0RYGX08%3D";
        $response = $provider->post($url, json_encode($parameter));
        if(ENV == "PRODUCTION") {
            return str_replace("http://", "https://", $response->body);
        }
        else {
            return $response->body;
        }
    }

    public static function GetSeach($url)
    {
        $provider = Request::getProvider();

        $provider->setBaseUri(SERVICE_SEARCH_KEYWORD);
        $provider->header->set('Accept', 'application/json');
        $provider->header->set('Content-Type', 'application/json');

        $url.="?keystored=VtYKJLKTEaERowzC3AnQOf7Mwm2Uez%2B9QfZh0RYGX08%3D";

        try{
            $response = $provider->get($url);
            if(ENV == "PRODUCTION") {
                $response->body = str_replace("http://", "https://", $response->body);
            }
        }catch(Exception $ex){
            // var_dump($ex);
            $response->body = '{"status":false,"dataResult":null,"data":{"list":null},"result":false,"timestamp":null,"code":500,"message":"Lỗi rồi"}';
        }
        return $response->body;
    }

    public static function getAsync($apis, $params)
    {
        $client_http = new \GuzzleHttp\Client(['base_uri' => SERVICE_URL]);
        $client_http_sam = new \GuzzleHttp\Client(['base_uri' => SERVICE_SAM]);
        foreach ($apis as $k=>$api) {
            if ($api['method']=='get') {
                if ($k == 'listing') {
                    $promises[$k] = $client_http_sam->getAsync($api['url']);
                } else {
                    $promises[$k] = $client_http->getAsync($api['url']);
                }
            } else if ($api['method']=='post') {
                $promises[$k] = $client_http->postAsync($api['url'], [
                    'headers' => [
                        'User-Agent' => 'API_Client/1.0',
                        'Accept'     => 'application/json',
                        'Content-Type' => 'application/json'
                    ],
                    'body' => json_encode($params[$k])
                ]);

            }
        }
       
        return Promise\settle($promises)->wait();
    }

    public static function deleteCache($key) {

    }

    public static function PostSamFeed($url, $parameter, $isAuthen = true)
    {
        $provider = Request::getProvider();

        $provider->setBaseUri(SERVICE_SAM);

        $provider->header->set('Accept', 'application/xml');
        $provider->header->set('Content-Type', 'application/xml');

        if($isAuthen){
            if (isset($_SESSION['user'])){
                $url.= "?access_token=".$_SESSION['user']->accessToken;
            } else if (isset($parameter->access_token)){
                $url.= "?access_token=".$parameter->access_token;
                unset($parameter->access_token);
            }
        }

        $response = $provider->post($url, json_encode($parameter));
        if(ENV == "PRODUCTION") {
            return str_replace("http://", "https://", $response->body);
        }
        else {
            return $response->body;
        }
	}

	public static function GetPricing($url)
    {
        $provider = Request::getProvider();

        $provider->setBaseUri(SERVICE_PRICING);
        
        $provider->header->set('Accept', 'application/json');
        $provider->header->set('Content-Type', 'application/json');

        $response = $provider->get($url);
        
        if(ENV == "PRODUCTION") {
            return str_replace("http://", "https://", $response->body);
        }
        else {
            return $response->body;
        }
        
    }
	
	public static function PostPricing($url, $parameter, $isAuthen = true)
    {
        $provider = Request::getProvider();

        $provider->setBaseUri(SERVICE_PRICING);

        $provider->header->set('Accept', 'application/json');
        $provider->header->set('Content-Type', 'application/json');

        $response = $provider->post($url, json_encode($parameter));
        if(ENV == "PRODUCTION") {
            return str_replace("http://", "https://", $response->body);
        }
        else {
            return $response->body;
        }
    }
    
    public static function GetFront($url)
    {
        $provider = Request::getProvider();

        $provider->setBaseUri(SERVICE_FRONT);

        $provider->header->set('Accept', 'application/json');
        $provider->header->set('Content-Type', 'application/json');

        if(isset($_SESSION['user']))
            $url.= "?access_token=".$_SESSION['user']->accessToken;
        
        $response = $provider->get($url);
        if(ENV == "PRODUCTION") {
            return str_replace("http://", "https://", $response->body);
        }
        else {
            return $response->body;
        }
    }
    
    public static function PostFront($url, $parameter, $isAuthen = true)
    {
        $provider = Request::getProvider();

        $provider->setBaseUri(SERVICE_FRONT);

        $provider->header->set('Accept', 'application/json');
        $provider->header->set('Content-Type', 'application/json');

        if($isAuthen){
            if (isset($_SESSION['user'])){
                $url.= "?access_token=".$_SESSION['user']->accessToken;
            } else if (isset($parameter->access_token)){
                $url.= "?access_token=".$parameter->access_token;
                unset($parameter->access_token);
            }
        }

        $response = $provider->post($url, json_encode($parameter));
        if(ENV == "PRODUCTION") {
            return str_replace("http://", "https://", $response->body);
        }
        else {
            return $response->body;
        }
    }
}