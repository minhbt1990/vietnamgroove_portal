<?php

use Phalcon\Mvc\View;
use Phalcon\Mvc\View\Engine\Php as PhpEngine;
use Phalcon\Mvc\Url as UrlResolver;
use Phalcon\Mvc\View\Engine\Volt as VoltEngine;
use Phalcon\Mvc\Model\Metadata\Memory as MetaDataAdapter;
use Phalcon\Session\Adapter\Files as SessionAdapter;
use Phalcon\Flash\Direct as Flash;


/**
 * Shared configuration service
 */
$di->setShared('config', function () {
    return include APP_PATH . "/config/config.php";
});

/**
 * The URL component is used to generate all kind of urls in the application
 */
$di->setShared('url', function () {
    $config = $this->getConfig();

    $url = new UrlResolver();
    $url->setBaseUri($config->application->baseUri);

    return $url;
});

/**
 * Setting up the view component
 */
$di->setShared('view', function () {
    $config = $this->getConfig();

    $view = new View();
    $view->setDI($this);
    $view->setViewsDir($config->application->viewsDir);

    $view->registerEngines([
        '.volt' => function ($view) {
            $config = $this->getConfig();

            $volt = new VoltEngine($view, $this);

            // if(!ENABLE_CACHE) {
            $volt->setOptions([
                'compiledPath' => $config->application->cacheDir,
                'compiledSeparator' => '_',
                'compileAlways' => ENABLE_CACHE 
            ]);
            // } else {
            //     $volt->setOptions([
            //         'compiledPath' => $config->application->cacheDir,
            //         'compiledSeparator' => '_'
            //     ]);
            // }

            $volt->getCompiler()->addFunction(
                'renderPage',
                function($key)
                {
                    return @"App::renderPage({$key})";
                }
            );

            $volt->getCompiler()->addFunction(
                'renderPageFav',
                function($key)
                {
                    return @"App::renderPageFav({$key})";
                }
            );

            $volt->getCompiler()->addFunction(
                'renderPageLink','App::renderPageLink'
            );

            $volt->getCompiler()->addFunction(
                'renderPageLinkFav','App::renderPageLinkFav'
            );

            $volt->getCompiler()->addFunction(
                'renderListingLink','App::renderListingLink'
            );
            
            $volt->getCompiler()->addFunction(
                'renderListingLinkApartment','App::renderListingLinkApartment'
            );
            
            $volt->getCompiler()->addFunction(
                'renderLinkProject','App::renderLinkProject'
			);
			
			$volt->getCompiler()->addFunction(
                'renderLinkProjectWithIdAndName','App::renderLinkProjectWithIdAndName'
            );
            
            $volt->getCompiler()->addFunction(
                'renderLinkSearchProject','App::renderLinkSearchProject'
            );
            
            $volt->getCompiler()->addFunction(
                'renderListingSeoLink','App::renderListingSeoLink'
			);
			
            $volt->getCompiler()->addFunction(
                'renderLinkProjectDistrict','App::renderLinkProjectDistrict'
            );
			
            $volt->getCompiler()->addFunction(
                'renderLinkApartmentsInProject','App::renderLinkApartmentsInProject'
            );
            
            $volt->getCompiler()->addFunction(
                'intval','intval'
            );

            $volt->getCompiler()->addFunction(
                'round','round'
            );

            $volt->getCompiler()->addFunction(
                'renderRangeSize','App::renderRangeSize'
            );

            $volt->getCompiler()->addFunction(
                'renderRangePrice','App::renderRangePrice'
            );

            $volt->getCompiler()->addFunction(
                'in_array','in_array'
			);

			$volt->getCompiler()->addFunction(
                'isset','isset'
			);
			
			$volt->getCompiler()->addFunction(
                'strval','strval'
			);
			
			$volt->getCompiler()->addFunction(
                'explode','explode'
            );
            
            $volt->getCompiler()->addFunction(
                'priceValueSlide','App::priceValueSlide'
            );
            
            $volt->getCompiler()->addFunction(
                'renderPrice','App::renderPrice'
            );
            
            $volt->getCompiler()->addFunction(
                'renderPriceNotUnit','App::renderPriceNotUnit'
            );
            
            $volt->getCompiler()->addFunction(
                'sizeValueSlide','App::sizeValueSlide'
            );

            $volt->getCompiler()->addFunction(
                'renderSize','App::renderSize'
            );

            $volt->getCompiler()->addFunction(
                'renderSearchLink','App::renderSearchLink'
            );
            
            $volt->getCompiler()->addFunction(
                'slug','App::str2url'
            );
            
            $volt->getCompiler()->addFunction(
                'strid','App::str2id'
            );
            
            $volt->getCompiler()->addFunction(
                'name','App::str2name'
            );
            
            $volt->getCompiler()->addFunction(
                'substr','App::substr'
            );
            
            $volt->getCompiler()->addFunction(
                'array_chunk','array_chunk'
            );
            
            $volt->getCompiler()->addFunction(
                'str_replace','str_replace'
            );
            
            $volt->getCompiler()->addFunction(
                'preg_replace','preg_replace'
            );
            $volt->getCompiler()->addFunction(
                'strip_tags','strip_tags'
            );
            $volt->getCompiler()->addFunction(
                'is_array','is_array'
            );
            $volt->getCompiler()->addFunction(
                'is_object','is_object'
            );
            
            $volt->getCompiler()->addFunction(
                'renderPagingPricingAverage','App::renderPagingPricingAverage'
            );
            
            $volt->getCompiler()->addFunction(
                'renderPagingPricingAdvertising','App::renderPagingPricingAdvertising'
            );
			
            $volt->getCompiler()->addFunction(
                'renderNumberShorten','App::renderNumberShorten'
            );
            $volt->getCompiler()->addFunction(
                'renderNumberShortenWithStyle','App::renderNumberShortenWithStyle'
            );
            $volt->getCompiler()->addFunction(
                'renderPriceNotUnitRound','App::renderPriceNotUnitRound'
            );
            $volt->getCompiler()->addFunction(
                'renderListingLinkLevel','App::renderListingLinkLevel'
            );
            
            return $volt;
        },
        '.phtml' => PhpEngine::class

    ]);

    return $view;
});


/**
 * Database connection is created based in the parameters defined in the configuration file
 */
$di->setShared('db', function () {
    $config = $this->getConfig();

    $class = 'Phalcon\Db\Adapter\Pdo\\' . $config->database->adapter;
    $params = [
        'host'     => $config->database->host,
        'username' => $config->database->username,
        'password' => $config->database->password,
        'dbname'   => $config->database->dbname,
        'charset'  => $config->database->charset
    ];

    if ($config->database->adapter == 'Postgresql') {
        unset($params['charset']);
    }

    $connection = new $class($params);

    return $connection;
});


/**
 * If the configuration specify the use of metadata adapter use it or use memory otherwise
 */
$di->setShared('modelsMetadata', function () {
    return new MetaDataAdapter();
});

/**
 * Register the session flash service with the Twitter Bootstrap classes
 */
$di->set('flash', function () {
    return new Flash([
        'error'   => 'alert alert-danger',
        'success' => 'alert alert-success',
        'notice'  => 'alert alert-info',
        'warning' => 'alert alert-warning'
    ]);
});

/**
 * Start the session the first time some component request the session service
 */
$di->setShared('session', function () {
    ini_set('session.gc_maxlifetime', 86400);

    $session = new SessionAdapter();
    $session->start();

    return $session;
});

$di->set('cookies', function () {
    $cookies = new Phalcon\Http\Response\Cookies();
    $cookies->useEncryption(false);
    return $cookies;
});
