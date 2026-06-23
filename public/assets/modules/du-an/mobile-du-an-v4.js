var startApp = function () {
    
    cttab();

    // scroll down block images
    $('a[href$="gallery"]').on('click', function() {
        $('#gallery').parents().addClass('show');
        $('#gallery').next().css('display', 'block');
    });

    // transparent more images
    $('.item-transparent .bg').delay(1500).fadeIn(400);
    $('.item-transparent .text').delay(1500).fadeIn(400);

	$('.navigator-share').click(function () {
		if (navigator.share === undefined) {
			console.log('Error: Unsupported feature: navigator.share()');
			return;
		}

		if (navigator.share) {
			navigator.share({
				title: 'vietnamgroove.vn',
				text: 'vietnamgroove',
				url: url
			});
		}
    });

    $('.btn-call').click(function(){
        location.href = 'tel:02873066099';
    });
    $('.bxslider').on('afterChange', function(event, slick, currentSlide, nextSlide){
      $(".current_photo_index").html(currentSlide+1);
    });
    $('.img-detail .owl-carousel .owl-dots').remove();

    $('.img-detail .owl-carousel').on('changed.owl.carousel', function (e) {
        if (!e.namespace || e.property.name !== 'position')
            return;
        $('#info-slide').text(e.relatedTarget.relative(e.item.index) + 1 + '/' + e.item.count);
    });
    //
    $('.read-more').click(function(){
        $('#popup-read-more .text-center').html($('.bl-project-detail .bl-name-project').html());
        $('#popup-read-more .content').html($('.bl-project-detail .bl-info-describe').html());
        $('#popup-read-more').modal();
    });
    $('.btn-rent').click(function(){
        $('#rlisting-ids').val($(this).data('rlisting-ids'));
        $('#district-id').val($(this).data('district-id'));
        $('#building-id').val($(this).data('building-id'));
        $('#project-id').val($(this).data('project-id'));
        $('#bed-room').val($(this).data('bed-room'));
        $('#min-price').val($(this).data('min-price'));
        $('#max-price').val($(this).data('max-price'));
        $('#price-text').val($(this).data('price-text'));
        $('#popup-schedule-project').modal();
    });
    App.UI.inputAllowNumber("#phone-project");
    App.UI.removeCheckSuccess("#schedule-project", ['email']);

    //
    $("#schedule-project, #schedule-project-rent").bootstrapValidator({
        message: "Giá trị chưa đúng", excluded: [":hidden"], feedbackIcons: {
            valid: "glyphicon glyphicon-ok",
            invalid: "glyphicon glyphicon-remove",
            validating: "glyphicon glyphicon-refresh"
        },
        fields: {
            name: {
                validators: {
                    notEmpty: {
                        message: "Vui lòng nhập Họ và tên"
                    }
                }
            },
            phone: {
                validators: {
                    notEmpty: {
                        message: "Vui lòng nhập số điện thoại"
                    }
                    , stringLength: {
                        message: "Vui lòng nhập số điện thoại hợp lệ", min: 10, max: 10
                    }
                }
            },
            email: {
                validators: {
                    emailAddress: {
                        message: "Vui lòng nhập địa chỉ email hợp lệ"
                    }
                }
            },
            building: {
                validators: {
                    notEmpty: {
                        message: "Vui lòng chọn tòa nhà"
                    }
                }
            },
            bedroom: {
                validators: {
                    notEmpty: {
                        message: "Vui lòng chọn số phòng ngủ"
                    }
                }
            }
        }
    });
    var checkValidForm = function (form) {
        var bootstrapValidator = form.data('bootstrapValidator');
        bootstrapValidator.validate();
        return bootstrapValidator.isValid();
    };
    //
    $('#form-infos-customer').click(function(event){
        event.stopPropagation();
    });
    $('.close-form-infos').click(function(){
        $(this).parent().parent().removeClass('open');
    });
    $('.btn-form-infos').click(function(){
        $(this).parent().parent().parent().removeClass('open');
    });
    //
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
    //
    $("#select-building").change(function () {
        var buildingId = $(this).val();
        setBedRoom(buildingId);
    });
    $("#select-bedroom").change(function () {
        $('#rlisting-ids-rent').val($(this).val());
        var selected = $(this).find('option:selected');
        $('#bed-room-rent').val(selected.data('bed-room'));
        $('#min-price-rent').val(selected.data('min-price'));
        $('#max-price-rent').val(selected.data('max-price'));
        $('#price-text-rent').val(selected.data('price-text'));
    });
    //
    $('.share-social').click(function(){
        $('.share-social').removeClass('active');
        $(this).addClass('active');
        //
        var arrayIds = [];
        $.each($('btn-share-id'), function(key, val){
            arrayIds.push($(val).attr('listingid'));
        });
        var dataPost = {
            "networkType" : $(this).data('network'),
            "basketId" : null,
            "behaviourType" : 1083,
            "shareIds" : arrayIds.toString(),
            "shareType": 1654
        };
        //console.log(dataPost);
        App.Feature.Post("/api/share-social", dataPost, function (response) {
            if(response.result){
                $('#link-share').val(location.origin + response.data.url);
            }
        });
    });
    //
    $('.copy-link').click(function(){
        var copyText = document.getElementById("link-share");
        copyText.select();
        copyText.setSelectionRange(0, 99999);
        document.execCommand('copy');
    });

    // Check element is in viewport or not.
    $.fn.isInViewport = function() {
        var elementTop = $(this).offset().top;
        var elementBottom = elementTop + $(this).outerHeight();

        var viewportTop = $(window).scrollTop() + 100;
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
    setTimeout(() => {
        toggleActive();
    }, 500);
    $("a.scrollspy").on("click", function () {
        const target = $(this).attr("href");
        $(`.acordion-detail ${target}`).addClass("show");
        $(`.acordion-detail ${target} .tab-content`).css({"display": "block"});
    });

    $("a.scrollspy.bds").on("click", function () {
        const target = $(this).data("type") == '2' ? 0 : 1;
        $(`.bl-same-project .tab-menu`).children().eq(target).click();
    });

    // Open request for more project's detail modal
    const requestInfoModal = $("#popup-request-project");
    $(".bl-button-bottom a.register").on("click", function () {
        requestInfoModal.modal("show");

        return false;
    });
    // Add check phone validator
    $.fn.bootstrapValidator.validators.checkPhone = {
        validate: function (validator, $field, options) {
            var phone = $field.val();
            if (phone && phone.length == 10 && $field.val().substr(0,1) != '0') {
                return false;
            }
            return true;
        }
    };
    // Validate data form and send if valid
    
    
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
                requestInfoModal.modal("hide");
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
        const modalHeaderTab = modalImages.find(".bl-nav ul");
        const modalBody = modalImages.find(".modal-body");
        const modalHeader = modalImages.find(".modal-header");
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

        function scroolTabToCenter(index) {
            const sumWidthOfPrevTabs = tabs.filter((e, i) => i < index).reduce((a, b) => a + b.outerWidth(), 0);
            const tabWidth = tabs[index].outerWidth();
            const screenWidth = window.screen.width;
            modalHeader.animate({ scrollLeft: sumWidthOfPrevTabs - (screenWidth - tabWidth) / 2});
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
                    setTimeout(() => {
                        scroolTabToCenter(index);
                    }, 200);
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
            modalHeaderTab.append(tab);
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
    $(".bl-same-project .cttab-v1 .item").on("click", function() {
        const listingType = $(this).data("type") == '1' ? 1 : 2;
        App.Feature.setCookie('listingTypeId', listingType);
    });
};

// slide
$('.project-detail-feature .zoom').click(function () {
    var self = $(this);
    $.fancybox.open(propertyImages, {}, parseInt(self.attr("index")));
    return false;
});

$(document).off('click', '.bl-img-slider .bx-prev').on('click','.bl-img-slider .bx-prev' ,function () {
    $('.bxslider').slick("slickPrev");
    return false;
});
$(document).off('click', '.bl-img-slider .bx-next').on('click','.bl-img-slider .bx-next' ,function () {
    $('.bxslider').slick("slickNext");
    return false;
});

function setBedRoom(buildingId) {
    $('#bed-room-rent').val('');
    $('#min-price-rent').val('');
    $('#max-price-rent').val('');
    $('#price-text-rent').val('');
    if (buildingId == "") {
        $('#building-id-rent').val('');
        $("#select-bedroom").attr("disabled", "disabled");
        $("#select-bedroom").html('<option value="">Chọn số phòng ngủ</option>');
        return;
    } else {
        $('#building-id-rent').val(buildingId);
        $("#select-bedroom").prop("disabled", false);
    }
    App.Feature.Get("/api/get-bedroom-by-buiding/" + buildingId, function (response) {
        //console.log(response);
        if(response.result){
            $('#district-id-rent').val(response.data.list[0].districtId);
            var html = '<option value="">Chọn số phòng ngủ</option>';
            $.each(response.data.list[0].rentCostList, function(key, val){
                html+= '<option value="'+ val.rlistingIds[0] +'" data-building-id="'+ response.data.list[0].buildingId +'" data-bed-room="'+ val.bedRoomNumber +'" data-min-price="'+ val.minPrice +'" data-max-price="'+ val.maxPrice +'" data-price-text="'+ val.formatPrice +'">';
                    html+= val.bedRoomFormat;
                html+= '</option>';
            });
            $("#select-bedroom").html(html);
        }
    });
    
};

var bindCartAjax  = function (element) {

    var listingId = parseInt($(element).attr("listingid"));
    var removeCart = Cart.removeFavListing(listingId,element);
    if(!removeCart) {
        !isLogin ? addcart(element) : Mycollection.addCollection(listingId);
    }
    return element;
}

// open Modal
function openModal(id, activedTab) {
    // switch active element
    if (activedTab) {
        changeModalContent('.popup-images-detail', activedTab)
    }

    $(id).modal();
}

function openModaShare(element){
    var id = $(element).data('modal');
    var pr = $(element).parents('.myModal');
    $('body').toggleClass('showModal');
    if(pr.length>0) {
        pr.removeClass('active');
    }else {
        $('div#'+id).toggleClass('active');
    }
    //
    var arrayIds = [];
    $.each($('.btnlike'), function(key, val){
        arrayIds.push($(val).attr('listingid'));
    });
    var dataPost = {
        "networkType" : 1079,
        "basketId" : null,
        "behaviourType" : 1083,
        "shareIds" : arrayIds.toString(),
        "shareType": 1654
    };
    //console.log(dataPost);
    App.Feature.Post("/api/share-social", dataPost, function (response) {
        if(response.result){
            $('#link-share').val(location.origin + response.data.url);
        }
    });
}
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
$('.bl-zoom').click(function () {
    $.fancybox.open(propertyImages, {}, $('.project-detail-feature .owl-dot').index($('.project-detail-feature .owl-dot.active')));
});

$('.project-detail-feature .owl-carousel .item').click(function () {
    $.fancybox.open(propertyImages, {}, $('.project-detail-feature .owl-dot').index($('.project-detail-feature .owl-dot.active')));
});


function insideViewport(e) {
    $("*[active-key=\"" + $(e).attr("on-active") + "\"]").addClass("active");
}

function outsideViewport(e) {
    $("*[active-key=\"" + $(e).attr("on-active") + "\"]").removeClass("active")
}
