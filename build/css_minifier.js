var gulp = require('gulp');
var concat = require('gulp-concat');
var cleanCss = require('gulp-clean-css');
var csso = require('gulp-csso');
require('./config_css');

CSS_PAGES = CSS_CONFIG.CSS_PAGES;
common_css_scripts = CSS_PAGES.COMMONS;

minify_css = function(destination_folder, new_file_name, page_scripts){
	// console.log("...... " + destination_folder + "/" + new_file_name + ".css");
	// console.log(page_scripts);
	var myGulp = gulp.src(page_scripts);
	if(ENVIRONMENT == ENVIRONMENTS.PRODUCTION){
		myGulp = myGulp.pipe(concat(new_file_name+".css")).pipe(cleanCss());
	}else if(ENVIRONMENT == ENVIRONMENTS.DEV){
		myGulp = myGulp.pipe(concat(new_file_name+".css"));
	}
	myGulp.pipe(gulp.dest(destination_folder));
};



minify_css_desktop = function(new_file_name, page_scripts, exclude_scripts){
	// page_scripts = page_scripts.concat(CSS_PAGES.COMMON_DESKTOP);
    page_scripts = CSS_PAGES.COMMON_DESKTOP.concat(page_scripts);
    page_scripts = common_css_scripts.concat(page_scripts);
    
    // exlude unused scripts
    exclude_scripts.forEach(exclude_script => {
        let removeIndex = page_scripts.indexOf(exclude_script);
        if (removeIndex > -1) {
            page_scripts.splice(removeIndex, 1);
        }
    });

	minify_css(CSS_DESKTOP_DEST, new_file_name, page_scripts);
};

minify_css_mobile = function(new_file_name, page_scripts, exclude_scripts, version){
	let scripts = [].concat(CSS_PAGES.COMMON_MOBILE);
	if(version!==BUILD_VERSION){
		scripts = CSS_PAGES.COMMONS_FULL.concat(scripts);
	}
    page_scripts = scripts.concat(page_scripts);
    page_scripts = common_css_scripts.concat(page_scripts);
    // exlude unused scripts
    exclude_scripts.forEach(exclude_script => {
        let removeIndex = page_scripts.indexOf(exclude_script);
        if (removeIndex > -1) {
            page_scripts.splice(removeIndex, 1);
        }
    });

	minify_css(CSS_MOBILE_DEST, new_file_name, page_scripts, version);
};

buildCss = function (env) {
	ENVIRONMENT = env;
	for (let x in CSS_PAGES.PAGES) {
        let item = CSS_PAGES.PAGES[x];
        
		minify_css_desktop(
			item.output,
			item.desktopScripts,
			item.excludeDesktopScripts ? item.excludeDesktopScripts : []
        );
        
		minify_css_mobile(
			item.output,
			item.mobileScripts,
			item.excludeMobileScripts ? item.excludeMobileScripts : [],
			item.version ? item.version : null
		);
	}
};