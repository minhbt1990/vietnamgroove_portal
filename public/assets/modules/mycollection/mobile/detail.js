var startApp = function () {
    $(document).ready(function () {
        var modalAction = $("#popup-create-collection");
        var modalShowList = $("#popup-select-collection");

        $(".div-upload").click(function(){
            $("input[name='file']").trigger('click');
        });
        $("input[name='file']").change(function (e) {
            $("#add-collection").prop("disabled", true);
            App.Feature.uploadImage($("input[name='file']"),e,function (response) {
                $(".text-img").addClass("hidden");
                $("#photo").val(response.link);
                $("#add-collection").prop("disabled", false);
            },'/api/upload?type=basket');
        });

        $(".update-collection").click(function(){
            modalAction.modal("show");
            modalAction.on('hidden.bs.modal',function () {
                modalAction.find(".h4-title").text("Tạo bộ sưu tập mới");
                modalAction.find("#add-collection").text("Tạo mới");
                modalAction.find("input[name='id']").val(0);
            });
            modalAction.find(".h4-title").text("Chỉnh sửa bộ sưu tập");
            modalAction.find("#add-collection").text("Chỉnh sửa");
            var collection = currentCollection;
            console.log(collection);
            modalAction.find("input[name='id']").val(collection.id);
            modalAction.find("input[name='dealId']").val(collection.dealId);
            modalAction.find("input[name='leadId']").val(collection.leadId);
            modalAction.find("input[name='social_uid']").val(collection.social_uid);
            modalAction.find("input[name='name']").val(collection.basketName);
            modalAction.find("input[name='description']").val(collection.description);
            modalAction.find("input[name='photo']").val(collection.photo);
            if(collection.photo){
                $("#show-photo").attr('src',collection.photo);
                if(!$(".text-img").hasClass('hidden')){
                    $(".text-img").addClass('hidden');
                }
            }
        });
        $(".delete-collection").click(function(){
            var dataSend = {
                "listId":[currentIdCollection]
            };
            App.Feature.Post('/api/delete-collection',dataSend,function (response) {
                console.log(response);
                if(response.result){
                    location.href="/bo-suu-tap";
                }else{
                    App.UI.Error(response.message);
                }
            },true);
        });
        
        $(".listings .remove_collection_listing").click(function () {
            var rlistingId = $(this).attr("listingid");
            var dataSend = {
                "rlistingIds":[rlistingId]
            };
            App.Feature.Post('/api/delete-listing-in-collection/'+currentIdCollection,dataSend,function (repsonse) {
                if(repsonse.result && repsonse.code==200)
                    location.reload();
                else
                    App.UI.Error(repsonse.message);
            },true);
        });

        $("#add-collection").click(function(){
            var checkValidate = App.UI.checkValidRules($(this).closest("#form-collection"),{
                name: {
                    validators: {
                        notEmpty: {
                            message: 'Vui lòng nhập tên bộ sưu tập'
                        }
                    }
                }, photo: {
                    validators: {
                        notEmpty: {
                            message: 'Hình ảnh chưa được chọn'
                        },
                        uri: {
                            message: 'Đã có lỗi hình ảnh'
                        }
                    }
                }
            });
            if(checkValidate){
                if(parseInt(checkValidate.id)==0){
                    let dataSend = {
                        "basketName": checkValidate.name,
                        "description": checkValidate.description,
                        "photo": checkValidate.photo
                    };
                    App.Feature.Post('/api/add-collection',dataSend,function (response) {
                        location.reload();
                    },true);
                } else {
                    let dataSend = {
                        "id": checkValidate.id,
                        "dealId": checkValidate.dealId ? checkValidate.dealId:null,
                        "leadId": checkValidate.leadId ? checkValidate.leadId:null,
                        "social_uid": checkValidate.social_uid,
                        "basketName": checkValidate.name,
                        "description": checkValidate.description,
                        "photo": checkValidate.photo
                    };
                    App.Feature.Post('/api/update-collection',dataSend,function (response) {
                        console.log(response);
                        if(response.result && response.code==200)
                            location.reload();
                        else
                            App.UI.Error(response.message);
                    },true);
                }
            } else{
                console.log("Có lỗi sảy ra");
            }
        });
        App.UI.inputAllowNumber("#phone-collection");
        App.UI.removeCheckSuccess("#schedule-collection", ['email']);
        //
        $('.ic-back').click(function(){
            location.href = '/bo-suu-tap';
        });
        // delete collection
        $(".del-collection").click(function(){
            $('#modal-confirm-delete').modal();
            var collection = $(this).parents(".media").first().data("item");
            $('#delete-collection').val(collection.basketId);
        });
        $('#btn-del-collection').click(function(){
            var dataSend = {
                "listId":[$('#delete-collection').val()]
            };
            App.Feature.Post('/api/delete-collection',dataSend,function (response) {
                console.log(response);
                if(response.result){
                    location.href="/bo-suu-tap";
                }else{
                    $('#modal-confirm-delete').modal('hide');
                    App.UI.Error(response.message);
                }
            },true);
        });
        //
        $(document).on('click','.listings .btn-edit',function () {
            var listing = $(this).parents('.media').data('item');
            Mycollection.addCollection(listing.rlistingId);
        });
        $(".listings .btn-delete-fav").click(function () {
            var listing = $(this).parents('.media').data('item');
            Cart.removeFavListing(parseInt(listing.rlistingId));
            location.reload();
        });
        // đlx cả bst
        $('.btn-popup-booking').click(function(){
            $('#list-ids').data('id', $(this).data('ids'));
            $('#list-ids').data('items', $(this).data('items')); // đlx cả 1 bst
            $('#list-ids').data('type', 1); // đlx cả 1 bst
            $("#register-collection").modal();
        });
        // init date time
        $("#request-date").datepicker({
            locale: 'vi',
            format: 'dd/mm/yyyy',
            todayHighlight: true,
            autoclose: true,
            startDate: new Date(),
            endDate: new Date(new Date().getTime() + (13*86460*1000))
        }).on('hide', function(e) {
            e.stopPropagation();
        }).on('focus',function(){
            $(this).trigger('blur');
        });

        if($("#request-time").attr('type') == 'text'){
            $("#request-time").timepicker({
                minuteStep: 1,
                showSeconds: false,
                showMeridian: false,
                showInputs : false,
                defaultTime : new Date(moment() + (30 * 60 * 1000)),
            }).on('focus',function(){
                $(this).trigger('blur');
            });
        }
        // CTA
        $('#btn-more-advisor').click(function(){
            $("#register-collection").modal("hide");
            $('#popup-more-advisor').modal();
        });
        $('#btn-callback').click(function(){
            $("#register-collection").modal("hide");
            $('#popup-call-back').modal();
        });
        var checkValidFormCTA = function (form) {
            form.removeData('bootstrapValidator');
            form.bootstrapValidator({
                message: "Giá trị chưa đúng", excluded: [":hidden"], feedbackIcons: {
                    valid: "glyphicon glyphicon-ok",
                    invalid: "glyphicon glyphicon-remove",
                    validating: "glyphicon glyphicon-refresh"
                },
                fields: {
                    advisor_name: {
                        validators: {
                            notEmpty: {
                                message: 'Vui lòng nhập Họ và tên'
                            }
                        }
                    },
                    advisor_phone: {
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
                    advisor_email: {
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
            return bootstrapValidator.isValid();
        };
        var checkValidForm = function (form) {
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
            return bootstrapValidator.isValid();
        };
        // tư vấn thêm
        $('#submit-advisor').click(function(){
            var curForm = $(this).closest(".form-info-advisor");
            if (!checkValidFormCTA(curForm)) {
                return false;
            }
            let dataPostCTA = {};
            dataPostCTA.name = $('#advisor-name').val();
            dataPostCTA.phone = $('#advisor-phone').val();
            dataPostCTA.email = $('#advisor-email').val();
            dataPostCTA.url = location.href;
            App.Feature.Post('/api/phone-subscribe', dataPostCTA, function(response){
                $('#popup-more-advisor').modal('hide');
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
        // gọi lại cho tôi
        $('#submit-callback').click(function(){
            var curForm = $(this).closest(".form-info-callback");
            if (!checkValidFormCTA(curForm)) {
                return false;
            }
            let dataPostCTA = {};
            dataPostCTA.name = $('#callback-name').val();
            dataPostCTA.phone = $('#callback-phone').val();
            dataPostCTA.url = location.href;
            App.Feature.Post('/api/phone-subscribe', dataPostCTA, function(response){
                $('#popup-call-back').modal('hide');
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
        // type view : list / grid
        $('.type-view').click(function(){
            $('.type-view').removeClass('active');
            $(this).addClass('active');
            if($(this).data('show') == 1){
                // show grid view (as default)
                $('#view-as-grid').show();
                $('#view-as-list').hide();
                App.Feature.setCookie('control_collection', 'grid');
            } else{
                // show list view
                $('#view-as-list').show();
                $('#view-as-grid').hide();
                App.Feature.setCookie('control_collection', 'list');
            }
        });
        // đlx ds yêu thích
        $('.btn-register-g').click(function(){
            $('#list-ids').data('type', 2); // đlx 1 listing trong list like
            $('#list-ids').data('id',$(this).data('id'));
            $('#list-ids').data('link',$(this).data('link'));
            $('#list-ids').data('price',$(this).data('price'));
            $('#list-ids').data('district',$(this).data('district'));
            $('#list-ids').data('listingtype',$(this).data('listingtype'));
            $('#list-ids').data('property_type',$(this).data('property_type'));
            $('#list-ids').data('bathroom',$(this).data('bathroom'));
            $('#list-ids').data('bedroom',$(this).data('bedroom'));
            $('#list-ids').data('bedroom',$(this).data('bedroom'));
            $('#list-ids').data('stamptype',$(this).data('stamptype'));
            $("#register-collection").modal();
        });
        
        // event đặt lịch xem
        $("#btnSendInfo").click(function () {
            var links = [], ids = [], rlistingIds = [];
            if($('#list-ids').data('type') == 2){ // đlx 1 listing trong ds like
                // fb tracking event
                var contentId = [$('#list-ids').data('id')];
                var availability = '';
                var stamType = $('#list-ids').data("stamptype");
                if(stamType == 1){
                    availability = 'recently_sold';
                } else if((stamType == 6 || stamType == 5) && $('#list-ids').data("listingtype") == 1){
                    availability = 'for_sale';
                } else if((stamType == 6 || stamType == 5) && $('#list-ids').data("listingtype") == 2){
                    availability = 'for_rent';
                } else if(stamType == 7){
                    availability = 'available_soon';
                }
                fbq('track', 'Purchase', {
                    content_type: ["home_listing", "product"],
                    content_ids: contentId,
                    value : $('#list-ids').data('price'),
                    neighborhood : $('#list-ids').data('district'),
                    availability : availability,
                    preferred_baths_range : [$('#list-ids').data('bathroom'), $('#list-ids').data('bathroom')],
                    preferred_beds_range : [$('#list-ids').data('bedroom'), $('#list-ids').data('bedroom')],
                    property_type : $('#list-ids').data('property_type')
                });
            } else { // đlx cả bst
                if($('#list-ids').data('items') > 1){ // bst có nhìu hơn 1 listing
                    ids = $('#list-ids').data('id').split(',');
                    $(ids).each(function (key, val) {
                        rlistingIds.push(parseInt(val.trim()));
                    });
                } else {
                    rlistingIds.push(parseInt($('#list-ids').data('id')));
                }
            }
            //
            var curForm = $(this).closest("#form-info");
            if (!checkValidForm(curForm)) {
                return false;
            }
            App.UI.showLoadding();
            //
            var postData = {
                message: "Đặt lịch xem từ trang bộ sưu tập",
                links: [location.protocol + "//" + location.host + $('#list-ids').data('link')],
                rlistingIds: $('#list-ids').data('type') == 1 ? rlistingIds : [parseInt($('#list-ids').data('id'))],
                requestTypeIds: [],
                date : null
            };
            
            if ($("#request-date").val().trim()) {
                postData.date = moment($("#request-date").val().trim(), "DD/MM/YYYY HH:mm").unix() * 1000;
            }
            //3(Đặt lịch xem)
            postData.requestTypeIds = [3];
            if (App.UI.isMobile()) {
                postData.form_type = 12;
            } else {
                postData.form_type = 11;
            }
            postData.sourceId = 2;
            
            if($('#customer-name').length > 0 && $('#customer-name').val() !== ''){
                postData.customerName = $('#customer-name').val().trim();
            }
            if($('#customer-phone').length > 0 && $('#customer-phone').val() !== ''){
                postData.customerPhone = $('#customer-phone').val().trim();
            }
            if($('#customer-email').length > 0 && $('#customer-email').val() !== ''){
                postData.email = $('#customer-email').val().trim();
            }
            let visitedList = TrackUserRoute.getVisitedList();
            if(visitedList){
                postData.visitList = visitedList;
            }
            
            let gaSource = App.Feature.getCookie("gaSource");
            if(gaSource){
                postData.gaSource = gaSource;
            }
            let gaMedium = App.Feature.getCookie("gaMedium");
            if(gaMedium){
                postData.gaMedium = gaMedium;
            }
            let gaCampaign = App.Feature.getCookie("gaCampaign");
            if(gaCampaign){
                postData.gaCampaign = gaCampaign;
            }
            let gaId = App.Feature.getCookie("gaId");
            if(gaId){
                postData.gaId = gaId;
            }
            let gaReferrer = App.Feature.getCookie("gaReferrer");
            if(gaReferrer){
                postData.gaReferrer = decodeURIComponent(gaReferrer);
            }
            // source : direct if not exist source + ref
            if(gaSource == '' && gaReferrer == ''){
                postData.gaSource = 'direct';
            }
            
            // AT
            let campaignName = App.Feature.getCookie("_aff_network");
            let clickId = App.Feature.getCookie("_aff_sid");
            if(campaignName && clickId){
                postData.campaignName = campaignName;
                postData.campaign = {
                    "campaignId": 1106,
                    "clickId": clickId
                };
            }
            console.log(postData);
            var params = {
                postData: postData,
                curForm: curForm
            };
            if (isLogin) {
                confirmedBookingOTPResult(params);
            } else {
                $('#register-collection').modal('hide');
                showConfirmPhoneOTPModal(postData.customerPhone, confirmedBookingOTPResult, params);
            }
        });
        // add like vào bst
        $('.add-to-collection').click(function(e){
            e.preventDefault();
            if(isLogin){
                var listingId = parseInt($(this).data("listingid"));
                modalShowList.find(".item").map(function (key,item) {
                    if(parseInt(currentIdCollection) == parseInt($(item).data('id'))){
                        $(item).hide();
                    }else{
                        $(item).show();
                    }
                });
                Mycollection.addCollection(listingId);
            } else {
                App.UI.ShowFormMessage('#popup-login', 'Bạn vui lòng đăng nhập để sử dụng tính năng này', App.UI.notiTypeError);
                $("#popup-login").modal("show");
            }
        });
        // delete like
        $(".remove-like").click(function(){
            $('#modal-confirm-delete-like').modal();
            $('#delete-like').val($(this).data('id'));
        });
        $('#btn-del-like').click(function(){
            var dataSend = {
                "rlistingIds":[$('#delete-like').val()]
            };
            App.Feature.Post('/api/delete-listing-in-collection/'+currentIdCollection,dataSend,function (repsonse) {
                if(repsonse.result && repsonse.code==200){
                    location.reload();
                } else {
                    $('#modal-confirm-delete-like').modal();
                    App.UI.Error(repsonse.message);
                }
            },true);
        });
        // lưu vào bst với no login/another account
        $('.btn-save-collection').click(function(){
            if(isLogin){
                // popup tạo bst mới cho another account
                $('#modal-save-collection-newaccount').modal();
            } else {
                App.UI.ShowFormMessage('#popup-login', 'Bạn vui lòng đăng nhập để sử dụng tính năng này', App.UI.notiTypeError);
                $("#popup-login").modal("show");
            }
        });
        $('#btn-create-new-collection').click(function(){
            var valName = $('.name-collection').val().trim();
            if(valName.length!=0){
                let dataSend = {
                    basketId : currentIdCollection,
                    basketName: valName
                };
                App.Feature.Post('/api/clone-collection-another-account',dataSend,function (response) {
                    if(response.result){
                        location.href = '/bo-suu-tap/chi-tiet/'+response.data.id;
                    } else{
						App.UI.Error(response.message);
                    }
                },true);
            }else{
                App.UI.ShowFormMessage('#modal-save-collection-newaccount', messages.home_thembdsvaobst_taobst_name_empty, App.UI.notiTypeError);
            }
        });
        // xem thêm
        var pageIndexMore = 1;
        $('.btn-readmore-listing').click(function(){
            var dataSend = {};
            if (pageIndexMore < totalPagesFav) {
                pageIndexMore++;
                App.Feature.setCookie2('pageIndexMore', pageIndexMore);
                dataSend.page = pageIndexMore;
                dataSend.id = currentIdCollection;
                dataSend.limit = 8; // only load more 8 items
                if($(this).data('sort')){
                   dataSend.sortType = $(this).data('sort'); 
                }
                App.UI.showLoadding();
                $.ajax({
                    type: "POST",
                    url: '/api/render-more-listing-in-detail-collection',
                    data: JSON.stringify(dataSend)
                }).success(function (response) {
                    if (hasValue(response)) {
                        $(".add-more-listing").append(response);
                    }
                    App.UI.hideLoadding();
                }).fail(function (jqXHR, ajaxOptions, thrownError) {
                    pageIndexMore--;
                    App.UI.hideLoadding();
                });
                if(pageIndexMore == totalPagesFav){
                    if (prevPageIndex > 1) {
                        pageIndexMore = 0;
                    } else {
                        $('.btn-readmore-listing').hide();
                    }
                } else {
                    if (pageIndexMore === prevPageIndex) {
                        $('.btn-readmore-listing').hide();
                    }
                }
            }
        });
        $('.btn-call').click(function(){
            $('.bl-call').show();
            return false;
        });
        $('.bl-call .a-close').click(function(){
            $('.bl-call').hide();
            return false;
        });
        // share
        $(".navigator-share").click(function () {
            if (navigator.share === undefined) {
                console.log('Error: Unsupported feature: navigator.share()');
                return;
            }
            var url = $('#fb-message').data('url');
            if (navigator.share) {
                navigator.share({
                    title: '',
                    text: '',
                    url: url
                });
            }
        });
    });
};

// open Modal
function openModal(id, url, href) {
    $('#fb-message').data('url', url);
    $('#fb-share').data('href', href);
    $('#share-mail').attr('href', 'mailto:?subject=Chia sẻ BĐS vietnamgroove&body=https://vietnamgroove.vn'+href);
    $(id).modal();
}
function hasValue(value) {
    if (typeof value == "undefined") {
        return false;
    }
    if (typeof value == "number") {
        return true;
    }
    if (value == undefined || value == null || value == "") {
        return false;
    }
    if (typeof value == "string" && value.trim() == "") {
        return false;
    }
    if (typeof value == "object" && value.length == 0) {
        return false;
    }
    if (typeof value == "function") {
        return false;
    }
    return true;
}
function confirmedBookingOTPResult(params) {
	postData = params.postData;
	postData.verifyCode = params.verifyCode;
    App.Feature.Post("/api/dat-lich-xem", postData, function (response) {
        App.UI.hideLoadding();
        $('#register-collection').modal('hide');
        if(response.code == 410 ) {
            // là moi gioi can login
            App.UI.ShowFormMessage('#popup-login', 'Số điện thoại đã tồn tại trong hệ thống, bạn vui lòng đăng nhập', App.UI.notiTypeError);
            $("#popup-login").modal("show");
        } else {
            if (response.result) {
                window.location.href = '/thank-you?from=dlx';
            } else {
                if (response.code == 9999) {
                    $('#modal-confirm-otp .close').click();
                }
                $('.otp-item').val('');
                App.UI.Error(response.message);
            }
        }
    });
}