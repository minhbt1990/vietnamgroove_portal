var startApp = function () {
    $('.setting-noti').click(function(){
        App.UI.showLoadding();
        let dataPut = [
            {
                id : $(this).data('id'),
                active : $(this).is(':checked') ? true : false
            }
        ];
        console.log(dataPut);
        App.Feature.Post("/api/update-status-setting-noti", dataPut, function (response) {
            App.UI.hideLoadding();
            if (response.result == false) {
                App.UI.Error('Có lỗi xảy ra, vui lòng thử lại');
            }
        });
    });
};