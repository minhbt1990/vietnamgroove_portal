var gulp = require('gulp');
require('./build/js_minifier');
require('./build/css_minifier');



BUILD_VERSION = "1.0";

ENVIRONMENTS = {
	"DEV": 'DEV', // môi trường dev chỉ có gom lại thành 1 file chứ không có minify giúp dev build nhanh hơn
	"PRODUCTION": 'PRODUCTION' // môi trường production có thao tác minify. Khi build sẽ tốn nhiều thời gian hơn vì phải minify source code đầu ra.
}

// Thiết lập môi trường build
ENVIRONMENT = ENVIRONMENTS.DEV;

gulp.task('build-js', function(){
	try{
		return buildJs(ENVIRONMENTS.DEV);
	}catch(ex){
		console.log(ex);
	}
	return false;
});

gulp.task('build', [
	'build-js',
	'build-css'
]);


gulp.task('build-css', function(){
	try{
		return buildCss(ENVIRONMENTS.DEV);
	}catch(ex){
		console.log(ex);
	}
	return false;
});

gulp.task('compile-js', function(){
	buildJs(ENVIRONMENTS.PRODUCTION);
})

gulp.task('compile', [
	'compile-js',
	'compile-css'
]);

gulp.task('compile-css', function(){
	buildCss(ENVIRONMENTS.PRODUCTION);
})

gulp.task('watch', function() {
	console.log("Start watching...");
	ENVIRONMENT = ENVIRONMENTS.DEV;
	gulp.watch([
		'./public/assets/**/**/*.js',
		'./public/assets/js/**/*.js',
		'./public/assets/modules/**/*.js', 
		'!./public/assets/js/app/**/*.js', 
		'!./public/assets/js/app/*.js'
	], ['build-js']);

	gulp.watch([
		'./public/assets/**/**/*.css',
		'./public/assets/modules/**/*.css', 
		'!./public/assets/css/app/**/*.css', 
		'!./public/assets/css/app/*.css'
	], ['build-css']);
});