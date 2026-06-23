var gulp = require('gulp');
var uglify = require('gulp-uglify');
var minify = require('gulp-minify');
var concat = require('gulp-concat');
require('./config_js');


JS_PAGES = CONFIG.JS_PAGES;
common_scripts = JS_PAGES.commons;
common_mobile_scripts = JS_PAGES.commons_mobile;

minify_js = function(destination_folder, new_file_name, page_scripts){
	// console.log("...... " + destination_folder + "/" + new_file_name+"-min.js");
	var myGulp = gulp.src(page_scripts);
	if(ENVIRONMENT == ENVIRONMENTS.PRODUCTION){
		myGulp = myGulp.pipe(concat(new_file_name+".js")).pipe(minify({
			'noSource': true
		}));
	}else if(ENVIRONMENT == ENVIRONMENTS.DEV){
		myGulp = myGulp.pipe(concat(new_file_name+"-min.js"));
	}
	myGulp.pipe(gulp.dest(destination_folder));
};

minify_js_desktop = function(new_file_name, page_scripts, exclude_scripts){
	page_scripts = common_scripts.concat(page_scripts);
	page_scripts = page_scripts.concat([
		'./public/assets/js/app-commons.js',
		'./public/assets/js/app-desktop.js'
	]);
    
    // exlude unused scripts
    exclude_scripts.forEach(exclude_script => {
        let removeIndex = page_scripts.indexOf(exclude_script);
        if (removeIndex > -1) {
            page_scripts.splice(removeIndex, 1);
        }
    });

	minify_js(JS_DESKTOP_DEST, new_file_name, page_scripts);
};

minify_js_mobile = function(new_file_name, page_scripts, exclude_scripts){
    page_scripts = common_mobile_scripts.concat(page_scripts);
	page_scripts = page_scripts.concat([
		'./public/assets/js/app-commons.js',
		'./public/assets/js/app-mobile.js'
	]);
    
    // exlude unused scripts
    exclude_scripts.forEach(exclude_script => {
        let removeIndex = page_scripts.indexOf(exclude_script);
        if (removeIndex > -1) {
            page_scripts.splice(removeIndex, 1);
        }
    });
	minify_js(JS_MOBILE_DEST, new_file_name, page_scripts);
};

buildJs = function(env){
	ENVIRONMENT = env;
	console.log("Building desktop js...");
	for(let x in JS_PAGES.desktop){
        var item = JS_PAGES.desktop[x];
        minify_js_desktop(item.output, item.pageScripts, item.excludeScripts ? item.excludeScripts : []);
	}

	console.log("Building mobile js...");
	for(let x in JS_PAGES.mobile){
        var item = JS_PAGES.mobile[x];
        minify_js_mobile(item.output, item.pageScripts, item.excludeScripts ? item.excludeScripts : []);
	}
};