
// Load more listings for project based on project ID, pafe number and listingTypeId
// Callback will call the parent's function with response data
var loadMoreListings = function (listingTypeId, projectId, page, callback) {
    $.ajax({
        url: `/api/more-listings-in-project/${listingTypeId}/${projectId}/${page}${$.query.toString()}`,
        type: "get"
    }).done(callback);
}

// Initial carousel
function initialCarousel() {
    var owl = $(this),
        responsive = owl.attr('data-res'),
        paramowl = owl.attr('paramowl');
    if (!paramowl) paramowl = '';

    if (!responsive) { responsive = '1,1,1,1'; }
    responsive = responsive.split(',');

    owl.imagesLoaded(function () {
        itemOwl(owl, responsive, paramowl);
    });
}

var startApp = function(){

    // Remove listingType parameter
    $.query = $.query.remove("listingType");
    window.history.pushState('object', document.title, `${window.location.pathname}${$.query.toString()}`);

    cttab();
    
    // Open tab if the user is watching 'Mua' tab
    App.Feature.getCookie('listingTypeId') == 1 && $(".bl-apartment-project .cttab-v1 .tab-menu").children().eq(1).click();

    // Handle user clicks
    $(".bl-apartment-project .tab-content .btn-readmore").on("click", function () {
        // Get data type and current page
        const type = $(this).data("type");
        const currentPage = parseInt($(this).data("page"));
        App.UI.showLoadding();
        loadMoreListings(projectId, type, currentPage+1, (response) => {
            $newBlocks = $(response);
            // Insert before loading more button
            $(this).before($newBlocks);
            if($('.btn-compare').hasClass('close')){
                $.each($(".item-listing.listing-card"), function (key, item) {
                    if(!$(item).hasClass('compare')){
                        // chỉ add class compare cho items vừa dc add vào khi click xem thêm
                        $(item).addClass('compare');
                        if(compareIds.includes(parseInt($(item).data('id')))){
                            $(item).addClass('actived');
                        }
                    }
                });
            }
            // Config all carousel instances inside the response data
            var carousels = $newBlocks.find(".owl-carousel");
            carousels.each(initialCarousel);

            // Increase current page number
            $(this).data("page", currentPage + 1);
            clickMore();
            App.UI.hideLoadding();
        });

    });

};