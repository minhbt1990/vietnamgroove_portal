<?php

$loader = new \Phalcon\Loader();

/**
 * We're a registering a set of directories taken from the configuration file
 */
$loader->registerDirs(
    [
        $config->application->controllersDir,
        $config->application->modelsDir,
        $config->application->libraryDir,
        $config->application->servicesDir
    ]
)->register();


$router->add(
    '/',
    array(
        'controller' => 'indexnew',
        'action'     => 'index',
    )
);

$router->add(
    '/chi-tiet',
    array(
        'controller' => 'index',
        'action'     => 'detail',
        'id'         => "([0-9]+)"
    )
);