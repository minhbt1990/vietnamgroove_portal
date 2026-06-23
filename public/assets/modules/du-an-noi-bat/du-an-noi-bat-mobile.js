var counter = 2;
var loadMoreProjects = function () {
    $.ajax({
        url: `/more-feature-projects/block-number-${counter++}`,
        type: "get"
    }).done(function (response) {
        $newBlocks = $(response);
        // Insert before loading more button
        $(".bl-selected-project .text-center").before($newBlocks);

        // 
        $newBlocks.find("[class*='cttab'] .tab-menu > div").click(function () {
            var index = $(this).data('index'),
                menu = $(this).parent(),
                content = menu.parent().children('.tab-content');
            if (index >= 0) {
            } else { index = $(this).index(); }
            menu.children().removeClass('active');
            content.children().removeClass('active');
            $(this).addClass('active');
            content.children(':eq(' + index + ')').addClass('active');
        });

    });
}

function initEvent() {
    $(document).on('click', '.bl-selected-project .bl-project-a .cttab-v1 .tab-menu .item', function() {
        const type = $(this).data("type") == '1' ? 1 : 2;
        App.Feature.setCookie('listingTypeId', type);

        return false
    })
    $(document).on('click', '.btn-readmore', function() {
        const type = $(this).parents(".cttab-v1").find('.tab-menu .item.active').data("type") == '1' ? 1 : 2;
        App.Feature.setCookie('listingTypeId', type);
    })
}

var startApp = function () {
    initEvent()

    // reset listingTypeId if any
    if (App.Feature.getCookie('listingTypeId')) {
        App.Feature.setCookie('listingTypeId', null)
    }
    
    // Handle user clicks on load more projects button
    $("#more-projects").on("click", function () {
        loadMoreProjects();
    });
    cttab();
};