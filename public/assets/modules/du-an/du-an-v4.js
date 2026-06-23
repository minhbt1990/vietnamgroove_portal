var startApp = function () {
    
    var url = window.location.href;
    $("#fb-like").click(function () {
        FB.ui({
            method: 'like',
            action_type: 'og.likes',
            action_properties: JSON.stringify({
                object: url
            })
        }, function (response) {
            console.log(response);
        });
    });
    $("#fb-message").click(function () {
        FB.ui(
            {
                method: 'send',
                link: url
            }, function (response) {});
    });
    
    // Check element is in viewport or not.
    $.fn.isInViewport = function() {
        var elementTop = $(this).offset().top;
        var elementBottom = elementTop + $(this).outerHeight();

        var viewportTop = $(window).scrollTop() + 121;
        var viewportBottom = viewportTop + $(window).height();

        return elementBottom > viewportTop && elementTop < viewportBottom;
    };

    var onActives = $("*[on-active]").toArray();
    function toggleActive() {
        let flag = false;
        onActives.forEach((e) => {
            if (flag === false && $(e).isInViewport()) {
                insideViewport(e);
                flag = true;
            } else {
                outsideViewport(e);
            }
        });
    }
    $(window).on('resize scroll', function() {
        toggleActive();
    });
    $("a.scrollspy").on("click", function () {
        const target = $(this).attr("href");
        $(`.acordion-detail ${target}`).addClass("show");
        $(`.acordion-detail ${target} .tab-content`).css({"display": "block"});
    });

    $("a.scrollspy.bds").on("click", function () {
        const target = $(this).attr("active-key") === 'rental' ? 1 : 2;
        $(`.bl-apartment-project .tab-menu .item:nth-child(${target})`).click();
    });
    setTimeout(() => {
        toggleActive();
    }, 500);

    $.fn.bootstrapValidator.validators.checkPhone = {
        validate: function (validator, $field, options) {
            var phone = $field.val();
            if (phone && phone.length == 10 && $field.val().substr(0,1) != '0') {
                return false;
            }
            return true;
        }
    };
    
    $("#btnSendInfo").click(function () {
        var projectId = $('#btnSendInfo').attr('projectId');
        var form = $(this).closest(".form-register-project");
        
        form.removeData('bootstrapValidator');
        form.bootstrapValidator({
            message: "Giá trị chưa đúng", excluded: [":hidden"], feedbackIcons: {
                valid: "glyphicon glyphicon-ok",
                invalid: "glyphicon glyphicon-remove",
                validating: "glyphicon glyphicon-refresh"
            },
            fields: {
                name: {
                    validators: {
                        notEmpty: {
                            message: 'Vui lòng nhập Họ và tên'
                        }
                    }
                },
                phone: {
                    validators: {
                        notEmpty: {
                            message: 'Vui lòng nhập số điện thoại'
                        },
                        stringLength: {
                            message: 'Vui lòng nhập số điện thoại hợp lệ',
                            min: 10,
                            max: 10
                        },
                        checkPhone : {
                            message: "Vui lòng nhập số điện thoại hợp lệ"
                        }
                    }
                },
                email: {
                    validators: {
                        emailAddress: {
                            message: 'Vui lòng nhập địa chỉ email hợp lệ'
                        }
                    }
                }
            }
        });
        var bootstrapValidator = form.data('bootstrapValidator');
        bootstrapValidator.validate();

        if (!bootstrapValidator.isValid()) {
            return;
        }

        let contactData = {};
        contactData.name = $('#contact-name').val();
        contactData.phone = $('#contact-phone').val();
        contactData.email = $('#contact-email').val();
        contactData.projectId = projectId;
        
        // fb tracking event
        let availability = '';
        if(dataProjectInfo.statusName == "Sắp mở bán"){
            availability = 'available_soon';
        } else {
            availability = 'for_sale';
        }
        fbq('track', 'Purchase', {
            content_type: ["home_listing", "product"],
            content_ids: [projectId],
            neighborhood: dataProjectInfo.districtName,
            availability : availability
        });

        App.UI.showLoadding();
        App.Feature.Post('/api/request-project-detail', contactData, function(response){
            App.UI.hideLoadding();
            if(response.result){
                $('#popup-thankyou').modal();
            } else{
                if (response.code == 405) {
                    App.UI.Error(response.message);
                } else {
                    App.UI.Error('Đã có lỗi xảy ra!');
                }
            }
        });
    });


    // If images are available
    if (filteredImages.length > 0) {
        const tabRef = filteredImages.reduce((a, b) => {
            if (!a[b[1]]) {
                a[b[1]] = [b];
            } else {
                a[b[1]].push(b);
            }
            return a;
        }, {});
        const modalImages = $("#popup-images-detail");
        const modalHeader = modalImages.find(".bl-nav ul");
        const modalBody = modalImages.find(".modal-body");
        const tabs = [];
        const contents = [];

        
        // Initial carousel
        function initialCarousel(owl) {
            var responsive = owl.attr('data-res'),
                paramowl = owl.attr('paramowl');
            if (!paramowl) paramowl = '';

            if (!responsive) { responsive = '1,1,1,1'; }
            responsive = responsive.split(',');

            owl.imagesLoaded(function () {
                itemOwl(owl, responsive, paramowl);
            });
        }

        // Active the tab and the matching content
        function activeTab(tab) {
            tabs.forEach((t, index) => {
                let content = contents[index];
                if (t === tab) {
                    t.addClass("active");
                    // Active the matching content
                    if (content) {
                        content.show();
                    } else {
                        content = $(`<div class="body-tab-${index} bl-img"></div>`);
                        const carousel = $(`<div class="row-photo row-banner owl-carousel owl-per owl-theme s-dots s-nav"></div>`);
                        filteredImages[index][3].forEach(image => {
                            carousel.append($(`<a href="javascript:void(0)" class="a-img"><img class="owl-item" src="${image.link}"></a>`));
                        });
                        content.show();
                        content.append(carousel);
                        modalBody.append(content);
                        contents[index] = content;
                        // TODO: Have to fix
                        setTimeout(() => {
                            initialCarousel(carousel);
                        }, 200);
                    }
                } else {
                    t.removeClass("active");
                    // hide the others
                    content && content.hide();
                }
            });
        }
        // Init the tab first. Once the user clicks on tab header or the image, we will active the tab and the matching content.
        for (let key in tabRef) {
            // Render the tabs in header
            const tab = $(`<li class="header-tab-0"><a href="javascript:void(0)">${key}</a></li>`);
            modalHeader.append(tab);
            // Handle user clicking on the tab header
            tab.on("click", function() {
                activeTab(tab);
            });
            tabs.push(tab);
            contents.push(null);
        }
        // Handle user clicking on the image
        $("#gallery span.a-img").on("click", function () {
            // Have to show the modal
            modalImages.modal();

            // 
            const index = parseInt($(this).data("index"));
            activeTab(tabs[index]);
            return false;
        });
    }

    App.Feature.setCookie('listingTypeId', 2);
    // Update cookie when the user changes tab
    $(".cttab-v1.bl-apartment-project .item").on("click", function() {
        const listingType = $(this).data("type") == '1' ? 1 : 2;
        App.Feature.setCookie('listingTypeId', listingType);
    });

};



function insideViewport(e) {
    $("*[active-key=\"" + $(e).attr("on-active") + "\"]").addClass("active");
}

function outsideViewport(e) {
    $("*[active-key=\"" + $(e).attr("on-active") + "\"]").removeClass("active")
}

// bind like listing
var bindCartAjax  = function (element) {

    var listingId = parseInt($(element).attr("listingid"));
    var removeCart = Cart.removeFavListing(listingId,element);
    if(!removeCart) {
        !isLogin ? addcart(element) : Mycollection.addCollection(listingId);
    }
    return element;
};
$(".btnGallery").click(function (e) {
    e.preventDefault();
    $(`${e.target.hash} .tab-content`).css("display", "block");
});

function downloadDocuments(element) {
    var link = $(element).attr("data-link-download");

    fetch(link)
    .then(res => res.blob())
    .then(blob => {
        const url = window.URL.createObjectURL(blob);
        const a = document.createElement('a');
        a.style.display = 'none';
        a.href = url;
        // the filename you want
        var nameFile = link.substring(link.lastIndexOf("/") + 1, link.length);

        a.download = nameFile;
        document.body.appendChild(a);
        a.click();
        window.URL.revokeObjectURL(url);
    })
    .catch(() => App.UI.Error("Đã có lỗi xảy ra"));
   
}

// slide
$('.bl-zoom').click(function (e) {
	$.fancybox.open(propertyImages, {}, $('.syn-slider-2 .owl-item').index($('.syn-slider-2 .owl-item.current')));
});

$('.syn-slider-1 .item').click(function (e) {
	$.fancybox.open(propertyImages, {}, $('.syn-slider-2 .owl-item').index($('.syn-slider-2 .owl-item.current')));
});