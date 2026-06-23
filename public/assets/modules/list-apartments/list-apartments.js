var startApp = function(){

    // Handle user changes tab
    $(".bl-apartment .cttab-v1 .item").on("click", function () {
        const type = $(this).data("type") == '1' ? 1 : 2;
        const currentPage = parseInt($(this).data("page"));
        App.Feature.setCookie('listingTypeId', type);
        
        // Update link
        const currentPath = window.location.pathname;
        const queryString = decodeURIComponent($.query.toString());
        if (currentPage > 1) {
            if (/\/p\d+$/.test(currentPath)) {
                const newPath = currentPath.replace(new RegExp(/\/p\d+$/), `/p${currentPage}`);
                window.history.pushState('object', document.title, `${newPath}${queryString}`);
            } else {
                window.history.pushState('object', document.title, `${currentPath}/p${currentPage}${queryString}`);
            }
        } else {
            if (/\/p\d+$/.test(currentPath)) {
                const newPath = currentPath.replace(new RegExp(/\/p\d+$/), ``);
                window.history.pushState('object', document.title, `${newPath}${queryString}`);
            }
        }
    });
    // Open tab if the user is watching 'Mua' tab
    App.Feature.getCookie('listingTypeId') == 1 && $(".bl-apartment .cttab-v1 .tab-menu").children().eq(1).click();

};