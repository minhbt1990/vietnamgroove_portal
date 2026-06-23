var ListingByLocationLoader = {
    loadBlockSamePrice: {
        forSamePriceContentUrl : "/block-same-price",
        forSamePriceContainer: null,
        platform: 'desktop',
        setPlatform: function(platform){
            this.platform = platform;
            return this;
        },
        hiddenPosition: {
            display: 'none'
        },
        shownPosition: {
            display: 'block'
        },
        hideOldContent: function(){
            if(this.platform == "desktop") {
                $(this.forSamePriceContainer).css(this.hiddenPosition);
            } else {
                $(this.forSamePriceContainer).css(this.shownPosition);
            }
        },
        showContent: function(){
            $(this.forSamePriceContentUrl).css(this.shownPosition);
        },
        loadContent : function(container, dataPost,callback){
            this.forSamePriceContainer = container;

            $.ajax({
                url: this.forSamePriceContentUrl,
                type: "post",
                data: JSON.stringify(dataPost)
            }).done(function(response){
                try{
                    $(this.forSamePriceContainer).html(response);

                    if(this.platform=="desktop"){
                        ResOwlSlider();
                    }
                }catch(ex){
                    console.log(ex);
                }
            }.bind(this)).always(function(){

                if ($(this.forSamePriceContainer + ' .item').length) {
                    $(this.forSamePriceContainer).fadeIn(300);  
                }

                callback();
                
                // next link
                var firstItem = $(this.forSamePriceContainer + ' .wcontent .img').first();
                var pathNameNextLink = $(firstItem[0]).attr('href');

                $('#next-listing').on('click', function(){
                    if (pathNameNextLink) {
                        window.location.href = window.location.origin + pathNameNextLink;
                    } else {
                        $(this).attr('href', 'javascript:void(0)');
                    }
                });
                if(App.UI.isMobile()){
                    $("#btn-all-same-price").attr("href", linkViewAllSamePrice);
                }
            });
        }
    },
    loadBlockSameProject: {
        forSameProjectContentUrl : "/block-same-project",
        forSameProjectContainer: null,
        platform: 'desktop',
        setPlatform: function(platform){
            this.platform = platform;
            return this;
        },
        loadContent : function(container, dataPost){
            this.forSameProjectContainer = container;
            
            $.ajax({
                url: this.forSameProjectContentUrl,
                type: "post",
                data: JSON.stringify(dataPost)
            }).done(function(response){
                try{
                    $(this.forSameProjectContainer).html(response);
                    
                    if(this.platform=="desktop"){
                        ResOwlSlider()
                    }
                }catch(ex){
                    console.log(ex);
                }
            }.bind(this)).always(function(){

                if ($(this.forSameProjectContainer + ' .item').length) {
                    $(this.forSameProjectContainer).fadeIn(300);  
                }                
            });
        }
    }
};