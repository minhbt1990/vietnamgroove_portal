<?php
date_default_timezone_set('Asia/Ho_Chi_Minh');
require_once __DIR__ . '/../vendor/autoload.php';

// Handle redirect in some cases
function redirect301($url) {
    header("HTTP/1.1 301 Moved Permanently");
    header("Location: $url");
    exit();
}
function startsWith($haystack, $needle)
{
    $length = strlen($needle);
    return (substr($haystack, 0, $length) === $needle);
}

function endsWith($haystack, $needle)
{
    $length = strlen($needle);
    return $length === 0 ||
        (substr($haystack, -$length) === $needle);
}

use Phalcon\Di\FactoryDefault;

ini_set('display_errors', 0);
error_reporting(E_ALL);
ini_set('memory_limit', '-1');

define('BASE_PATH', dirname(__DIR__));
define('APP_PATH', BASE_PATH . '/app');
define('VENDOR_PATH', BASE_PATH . '/vendor');
$debug = new \Phalcon\Debug();
$debug->listen();



try {
    if($_SERVER['SERVER_NAME'] == 'vn.vietnamgroove.com' || $_SERVER['SERVER_NAME'] == 'vietnamgroove.com.vn') {
        header('Location: https://vietnamgroove.vn'.$_SERVER['REQUEST_URI']);
    }
    $actual_link = (isset($_SERVER['HTTPS']) ? "https" : "http") . "://$_SERVER[HTTP_HOST]$_SERVER[REQUEST_URI]";
    if(substr($actual_link, -1) == "/" && $_SERVER['REQUEST_URI']!= "/"){
        $newURL = substr($actual_link, 0, -1);
        header("HTTP/1.1 301 Moved Permanently");
        header('Location: '.$newURL);
        die;
    }
    
    /**
     * The FactoryDefault Dependency Injector automatically registers
     * the services that provide a full stack framework.
     */
    $di = new FactoryDefault();

    /**
     * Detect environment
     */

    include APP_PATH . '/config/environment.php';

    /**
     * Handle routes
     */
    include APP_PATH . '/config/router.php';

    /**
     * Read services
     */
    include APP_PATH . '/config/services.php';

    /**
     * Read constants
     */
    include APP_PATH . '/config/constants.php';
    
    /**
     * Read env services
     */
    include APP_PATH . '/config/env-services.php';

    /**
     * Read services
     */
    include APP_PATH . '/config/apis.php';

    /**
     * Read relate to connect with Java server
     */
    include APP_PATH . '/functions/service.php';

    /**
     * Read app function
     */
    include APP_PATH . '/functions/app.php';

    /**
     * Get config service for use in inline setup below
     */
    $config = $di->getConfig();

    /**
     * Include Autoloader
     */
    include APP_PATH . '/config/loader.php';

    /**
     * Handle the request
     */
    $application = new \Phalcon\Mvc\Application($di);
    
    if(strpos($_SERVER['REQUEST_URI'], 'gia-nha-dat/hcm')){
        echo $application->handle()->getContent();
    } else {
        echo str_replace(["\n","\r","\t"], '', preg_replace('/[ \t]+(?!="|\')/', ' ', $application->handle()->getContent()));
    }
    
    //echo str_replace(["\n","\r","\t"], '', $application->handle()->getContent());
} catch (\Exception $e) {
    if(ENV != 'PRODUCTION'){
        echo $e->getMessage() . '<br>';
        echo '<pre>' . $e->getTraceAsString() . '</pre>';
    } else {
        include 'index.html';
    }
}
