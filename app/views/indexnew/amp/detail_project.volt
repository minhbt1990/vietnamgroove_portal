<!doctype html>
<html ⚡>
	<head>
		{% include 'indexnew/amp/include/head.volt' %}
		<script async custom-element="amp-image-lightbox" src="https://cdn.ampproject.org/v0/amp-image-lightbox-0.1.js"></script>
		<style amp-custom>
			@font-face {
				font-family: 'SF-UI-Display';
				src: url('/assets/amp/fonts/SF-UI-Display/SF-UI-Display-Regular.otf');
				font-weight: normal
			}
			@font-face {
				font-family: 'SF-UI-Display';
				src: url('/assets/amp/fonts/SF-UI-Display/SF-UI-Display-Medium.otf');
				font-weight: 500
			}
			@font-face {
				font-family: 'SF-UI-Display';
				src: url('/assets/amp/fonts/SF-UI-Display/SF-UI-Display-Semibold.otf');
				font-weight: 600
			}
			@font-face {
				font-family: 'SF-UI-Display';
				src: url('/assets/amp/fonts/SF-UI-Display/SF-UI-Display-Bold.otf');
				font-weight: 700
			}
			.font1 {
				font-family: "SF-UI-Display", sans-serif
			}
			.font2 {
				font-family: "DINRoundOT Light", sans-serif
			}
			.font3 {
				font-family: "DINRoundOT Medium", sans-serif
			}
			.font4 {
				font-family: "DINRoundOT Bold", sans-serif
			}
			@font-face {
				font-family: 'icomoon';
				src: url("/assets/amp/fonts/icomoon/fonts/icomoon.eot?u4goff");
				src: url("/assets/amp/fonts/icomoon/fonts/icomoon.eot?u4goff#iefix") format("embedded-opentype"), url("/assets/amp/fonts/icomoon/fonts/icomoon.ttf?u4goff") format("truetype"), url("/assets/amp/fonts/icomoon/fonts/icomoon.woff?u4goff") format("woff"), url("/assets/amp/fonts/icomoon/fonts/icomoon.svg?u4goff#icomoon") format("svg");
				font-weight: normal;
				font-style: normal
			}
			[class*=" icon-"],
			[class^=icon-] {
				font-family: 'icomoon';
				speak: none;
				font-style: normal;
				font-weight: normal;
				font-variant: normal;
				text-transform: none;
				line-height: inherit;
				-webkit-font-smoothing: antialiased;
				-moz-osx-font-smoothing: grayscale
			}
			.icon-bed:before {
				content: "\e92f"
			}
			.icon-compass:before {
				content: "\e930"
			}
			.icon-location:before {
				content: "\e931"
			}
			.icon-tub:before {
				content: "\e936"
			}
			.icon-like-3:before {
				content: "\e92e"
			}
			.icon-sort-2:before {
				content: "\e903"
			}
			.icon-mess:before {
				content: "\e900"
			}
			.icon-share2:before {
				content: "\e902"
			}
			.icon-like1:before {
				content: "\e95d"
			}
			.icon-user2:before {
				content: "\e968"
			}
			.icon-calculator:before {
				content: "\e95a"
			}
			.icon-calenda1:before {
				content: "\e95c"
			}
			.icon-copy:before {
				content: "\e95e"
			}
			.icon-dnda:before {
				content: "\e963"
			}
			.icon-download1:before {
				content: "\e964"
			}
			.icon-i360:before {
				content: "\e965"
			}
			.icon-instagram1:before {
				content: "\e967"
			}
			.icon-live-chat:before {
				content: "\e96b"
			}
			.icon-menu2:before {
				content: "\e96c"
			}
			.icon-news1:before {
				content: "\e96d"
			}
			.icon-pin1:before {
				content: "\e96f"
			}
			.icon-reply:before {
				content: "\e970"
			}
			.icon-success:before {
				content: "\e971"
			}
			.icon-menu1:before {
				content: "\e959"
			}
			.icon-news:before {
				content: "\e95b"
			}
			.icon-calenda:before {
				content: "\e954"
			}
			.icon-can-ho:before {
				content: "\e955"
			}
			.icon-chat:before {
				content: "\e956"
			}
			.icon-download:before {
				content: "\e957"
			}
			.icon-du-an:before {
				content: "\e958"
			}
			.icon-nha:before {
				content: "\e95f"
			}
			.icon-phone:before {
				content: "\e960"
			}
			.icon-pin:before {
				content: "\e961"
			}
			.icon-share1:before {
				content: "\e962"
			}
			.icon-zalo:before {
				content: "\e966"
			}
			.icon-clock:before {
				content: "\e90c"
			}
			.icon-view:before {
				content: "\e953"
			}
			.icon-sort:before {
				content: "\e90b"
			}
			.icon-arrow-6:before {
				content: "\e909"
			}
			.icon-like-1:before {
				content: "\e904"
			}
			.icon-like:before {
				content: "\e907"
			}
			.icon-folder:before {
				content: "\e952"
			}
			.icon-folder-3:before {
				content: "\e951"
			}
			.icon-folder-2:before {
				content: "\e950"
			}
			.icon-arrow-1:before {
				content: "\e901"
			}
			.icon-arrow-3:before {
				content: "\e905"
			}
			.icon-arrow-4:before {
				content: "\e906"
			}
			.icon-arrow-9:before {
				content: "\e908"
			}
			.icon-arrow-2:before {
				content: "\e90a"
			}
			.icon-arrow-5:before {
				content: "\e90d"
			}
			.icon-arrows:before {
				content: "\e90e"
			}
			.icon-close:before {
				content: "\e90f"
			}
			.icon-company:before {
				content: "\e910"
			}
			.icon-company-2:before {
				content: "\e911"
			}
			.icon-date:before {
				content: "\e912"
			}
			.icon-date-2:before {
				content: "\e913"
			}
			.icon-dropbox:before {
				content: "\e914"
			}
			.icon-edit:before {
				content: "\e915"
			}
			.icon-edit-2:before {
				content: "\e916"
			}
			.icon-edit-3:before {
				content: "\e917"
			}
			.icon-facebook:before {
				content: "\e918"
			}
			.icon-flickr:before {
				content: "\e919"
			}
			.icon-google:before {
				content: "\e91a"
			}
			.icon-google-plus:before {
				content: "\e91b"
			}
			.icon-google-plus-2:before {
				content: "\e91c"
			}
			.icon-heart:before {
				content: "\e91d"
			}
			.icon-home:before {
				content: "\e91e"
			}
			.icon-home2:before {
				content: "\e91f"
			}
			.icon-home3:before {
				content: "\e920"
			}
			.icon-image:before {
				content: "\e921"
			}
			.icon-instagram:before {
				content: "\e922"
			}
			.icon-language:before {
				content: "\e923"
			}
			.icon-linkedin:before {
				content: "\e924"
			}
			.icon-lock:before {
				content: "\e925"
			}
			.icon-mail-1:before {
				content: "\e926"
			}
			.icon-mail-2:before {
				content: "\e927"
			}
			.icon-mail-3:before {
				content: "\e928"
			}
			.icon-map:before {
				content: "\e929"
			}
			.icon-maps:before {
				content: "\e92a"
			}
			.icon-menu:before {
				content: "\e92b"
			}
			.icon-minus:before {
				content: "\e92c"
			}
			.icon-minus-2:before {
				content: "\e92d"
			}
			.icon-phone-1:before {
				content: "\e932"
			}
			.icon-phone-2:before {
				content: "\e933"
			}
			.icon-phone-3:before {
				content: "\e934"
			}
			.icon-phone-4:before {
				content: "\e935"
			}
			.icon-play:before {
				content: "\e938"
			}
			.icon-plus-2:before {
				content: "\e93a"
			}
			.icon-question:before {
				content: "\e93b"
			}
			.icon-quote:before {
				content: "\e93c"
			}
			.icon-search:before {
				content: "\e93d"
			}
			.icon-search-2:before {
				content: "\e93e"
			}
			.icon-share:before {
				content: "\e93f"
			}
			.icon-share-2:before {
				content: "\e940"
			}
			.icon-skype:before {
				content: "\e941"
			}
			.icon-smile:before {
				content: "\e942"
			}
			.icon-spin:before {
				content: "\e943"
			}
			.icon-star:before {
				content: "\e944"
			}
			.icon-tag:before {
				content: "\e945"
			}
			.icon-talk:before {
				content: "\e946"
			}
			.icon-tick:before {
				content: "\e947"
			}
			.icon-tumblr:before {
				content: "\e948"
			}
			.icon-twitter:before {
				content: "\e949"
			}
			.icon-vimeo:before {
				content: "\e94d"
			}
			.icon-youtube:before {
				content: "\e94e"
			}
			.icon-youtube-2:before {
				content: "\e94f"
			}
			* {
				margin: 0;
				padding: 0;
				outline: none;
				-webkit-box-sizing: border-box;
				-moz-box-sizing: border-box;
				box-sizing: border-box
			}
			html {
				height: 100%
			}
			body {
				font-family: "SF-UI-Display", sans-serif;
				min-height: 100%;
				color: #555555;
				font-size: 14px;
				line-height: 1.42857143;
				background-color: #F4F4F4;
				padding-bottom: 60px
			}
			.h1,
			.h2,
			.h3,
			.h4,
			.h5,
			.h6,
			h1,
			h2,
			h3,
			h4,
			h5,
			h6 {
				color: inherit;
				font-weight: 600;
				margin-bottom: 20px
			}
			.h1,
			h1 {
				font-size: 22px
			}
			.h2,
			h2 {
				font-size: 20px
			}
			.h3,
			h3 {
				font-size: 17px
			}
			.h4,
			h4 {
				font-size: 16px
			}
			.h5,
			h5 {
				font-size: 15px
			}
			.h6,
			h6 {
				font-size: 100%
			}
			a {
				color: inherit;
				text-decoration: none;
				-o-transition: all 0.3s ease-in-out;
				transition: all 0.3s ease-in-out;
				-webkit-transition: all 0.3s ease-in-out
			}
			#header #logo img,
			.acordion-default section>h4 .triangle i,
			.link-to-like,
			.list-layout-2 .witem,
			.tss {
				-o-transition: all 0.3s ease-in-out;
				transition: all 0.3s ease-in-out;
				-webkit-transition: all 0.3s ease-in-out
			}
			button,
			input,
			select,
			textarea {
				font-family: "SF-UI-Display", sans-serif;
				font-size: 14px
			}
			p {
				margin: 0 0 20px
			}
			img {
				max-width: 100%
			}
			.mg-0 {
				margin: 0
			}
			.mb-10 {
				margin-bottom: 10px
			}
			.mb-15 {
				margin-bottom: 15px
			}
			.mb-20 {
				margin-bottom: 20px
			}
			.mb-30 {
				margin-bottom: 30px
			}
			.mt-10 {
				margin-top: 10px
			}
			.mt-15 {
				margin-top: 15px
			}
			.mt-20 {
				margin-top: 20px
			}
			.mt-30 {
				margin-top: 30px
			}
			[class*=sec] {
				position: relative;
				background-repeat: no-repeat;
				background-position: center center;
				background-size: cover
			}
			.sec-t {
				padding-top: 30px
			}
			.sec-b {
				padding-bottom: 30px
			}
			.sec-tb {
				padding: 30px 0
			}
			.entry-content img {
				max-width: 100%;
				height: auto
			}
			.entry-content blockquote {
				border-left: 3px solid #EF7733;
				padding-left: 20px
			}
			.clearfix:after {
				content: "";
				display: table;
				clear: both
			}
			.btn {
				position: relative;
				vertical-align: middle;
				display: inline-block;
				text-align: center;
				cursor: pointer;
				-o-transition: all 0.2s ease-in-out;
				transition: all 0.2s ease-in-out;
				-webkit-transition: all 0.2s ease-in-out;
				overflow: hidden;
				font-weight: 500;
				font-size: 13px;
				color: #fff;
				background-color: #EF7733;
				border-radius: 5px;
				border: 1px solid #EF7733;
				line-height: 38px;
				height: 40px;
				padding: 0 15px
			}
			button.btn,
			input.btn {
				line-height: normal
			}
			.btn170 {
				width: 170px;
				margin: 15px auto;
				display: block
			}
			.container {
				padding: 0 15px;
				position: relative;
				margin: 0 auto;
				width: 100%
			}
			.container:after {
				content: " ";
				display: table;
				clear: both
			}
			.menu-btn {
				display: block;
				width: 42px;
				height: 42px;
				position: relative;
				cursor: pointer;
				text-align: center;
				overflow: hidden;
				line-height: 42px;
				font-size: 32px;
				cursor: pointer;
				display: block;
				color: #5F4B5B;
				background: none;
				border: none
			}
			.menu-btn i {
				display: block;
				line-height: normal
			}
			.menu-btn:hover {
				color: #EF7733
			}
			.menu-btn.show {
				display: block
			}
			.menu-btn.x span {
				position: absolute;
				height: 2px;
				background-color: #5F4B5B;
				left: 5px;
				right: 5px;
				top: calc(50% - 1px);
				-o-transition: all 0.2s ease-in-out;
				transition: all 0.2s ease-in-out;
				-webkit-transition: all 0.2s ease-in-out
			}
			.menu-btn.x:after,
			.menu-btn.x:before {
				position: absolute;
				height: 2px;
				background-color: #5F4B5B;
				left: 5px;
				right: 5px;
				content: "";
				-o-transition: all 0.2s ease-in-out;
				transition: all 0.2s ease-in-out;
				-webkit-transition: all 0.2s ease-in-out
			}
			.menu-btn.x:before {
				top: 8px
			}
			.menu-btn.x:after {
				top: calc(100% - 10px)
			}
			#header {
				background-color: #fff
			}
			#header .container {
				height: 54px
			}
			#header #logo {
				position: absolute;
				top: 0;
				display: -webkit-box;
				display: -ms-flexbox;
				display: flex;
				-webkit-box-pack: center;
				-ms-flex-pack: center;
				justify-content: center;
				-webkit-box-align: center;
				-ms-flex-align: center;
				align-items: center;
				height: 100%
			}
			#header #logo.l {
				left: 15px
			}
			#header #logo.r {
				right: 15px
			}
			#header #logo.c {
				position: absolute;
				left: 50%;
				-ms-transform: translateX(-50%);
				transform: translateX(-50%);
				-webkit-transform: translateX(-50%)
			}
			#header #logo img {
				display: block
			}
			#header #logo img {
				height: auto
			}
			#header .group-header {
				position: absolute;
				right: 15px;
				height: 100%;
				display: table;
				top: 0
			}
			#header .group-header > .item {
				padding-left: 15px;
				display: table-cell;
				vertical-align: middle;
				position: relative
			}
			#header .group-header .isearch {
				font-size: 20px;
				color: #EF7733
			}
			#header .group-header .btn {
				line-height: 33px;
				height: 35px
			}
			.page-title {
				text-align: center;
				color: #EF7733;
				margin-bottom: 50px
			}
			.pt-15 {
				padding-top: 15px
			}
			.pb-15 {
				padding-bottom: 15px
			}
			amp-lightbox {
				background: rgba(0, 0, 0, 0.8);
				overflow-y: scroll;
				-webkit-overflow-scrolling: touch;
				padding: 15px
			}
			#search-lightbox {
				padding: 0
			}
			.lightbox {
				min-height: 100%;
				display: -webkit-box;
				display: -ms-flexbox;
				display: flex;
				-webkit-box-align: center;
				-ms-flex-align: center;
				align-items: center;
				-webkit-box-pack: center;
				-ms-flex-pack: center;
				justify-content: center
			}
			.lightbox-content {
				padding: 15px;
				width: 100%;
				position: relative;
				background-color: #fff;
				border-radius: 6px;
				-webkit-box-shadow: 5px 5px 10px rgba(0, 0, 0, 0.5);
				box-shadow: 5px 5px 10px rgba(0, 0, 0, 0.5)
			}
			.lightbox .btn-close {
				position: absolute;
				top: 15px;
				right: 15px;
				border: 1px solid #9B9B9B;
				color: #9B9B9B;
				width: 20px;
				height: 20px;
				text-align: center;
				line-height: 19px;
				font-size: 8px;
				z-index: 100;
				border-radius: 100%;
				cursor: pointer
			}
			.rowlabel {
				display: block
			}
			.rowlabel .item {
				overflow: hidden;
				display: block
			}
			.rowlabel .item .title {
				float: left;
				margin-right: 10px;
				position: relative;
				min-height: 1px
			}
			.rowlabel .item .text {
				overflow: hidden;
				display: block
			}
			.rowlabel .item > p {
				margin: 0
			}
			.rowlabel:not(.row) .item+.item {
				margin-top: 10px
			}
			.rowlabel.itemline .item+.item {
				border-top: 1px solid #CCCCCC;
				padding-top: 10px;
				margin-top: 10px
			}
			.rowlabel.label-line .item {
				border-bottom: 1px solid #CFCFCF;
				padding-bottom: 10px
			}
			.rowlabel.label-line .item+.item {
				margin-top: 10px
			}
			.label-100 > .item > .title {
				width: 100px
			}
			.input,
			select.select {
				font-size: 12px;
				background-color: #fff;
				border-radius: 5px;
				border: 1px solid #D3D3D3;
				height: 35px;
				width: 100%
			}
			.input {
				position: relative;
				vertical-align: middle;
				display: inline-block;
				-o-transition: all 0.2s ease-in-out;
				transition: all 0.2s ease-in-out;
				-webkit-transition: all 0.2s ease-in-out;
				padding: 0 15px
			}
			select.select {
				-webkit-appearance: inherit;
				-moz-appearance: inherit;
				appearance: inherit;
				padding: 0 25px 0 15px;
				background: #fff url('/assets/amp/images/select.svg') no-repeat right center;
				background-size: 30px;
			}
			.input-group {
				display: inline-table;
				vertical-align: middle;
				width: 100%
			}
			.input-group > input {
				display: table-cell;
				width: 100%
			}
			.input-group>input:not(:first-child):not(:last-child) {
				border-radius: 0
			}
			.input-group>input:first-child {
				border-top-right-radius: 0;
				border-bottom-right-radius: 0
			}
			.input-group>input:last-child {
				border-top-left-radius: 0;
				border-bottom-left-radius: 0
			}
			.input-group .input-group-addon {
				white-space: nowrap;
				vertical-align: middle;
				width: 30px;
				line-height: 1;
				display: table-cell;
				padding: 0 12px;
				background-color: #eee;
				border: 1px solid #D3D3D3;
				border-radius: 5px;
				height: 100%
			}
			.input-group .input-group-addon:first-child {
				border-right: 0;
				border-top-right-radius: 0;
				border-bottom-right-radius: 0
			}
			.input-group .input-group-addon:last-child {
				border-left: 0;
				border-top-left-radius: 0;
				border-bottom-left-radius: 0
			}
			.input-group .input-group-addon.none {
				border: none;
				background-color: transparent
			}
			.input-group .input-group-addon.none:first-child {
				padding-left: 0
			}
			.input-group .input-group-addon.none:last-child {
				padding-right: 0
			}
			.input-group .input-group-addon.top {
				vertical-align: text-top
			}
			.searchform .input-group .input-group-addon {
				padding: 0
			}
			.searchform .input-group .input-group-addon button {
				background-color: transparent;
				border: none;
				padding: 0 15px
			}
			amp-selector.tabs-with-flex {
				display: -webkit-box;
				display: -ms-flexbox;
				display: flex;
				-ms-flex-wrap: wrap;
				flex-wrap: wrap
			}
			amp-selector.tabs-with-flex [role=tab] {
				-webkit-box-flex: 1;
				-ms-flex-positive: 1;
				flex-grow: 1;
				text-align: center
			}
			amp-selector.tabs-with-flex [role=tab][selected] {
				outline: none;
				color: #EF7733
			}
			amp-selector.tabs-with-flex [role=tab][selected]+[role=tabpanel] {
				display: block
			}
			amp-selector.tabs-with-flex [role=tabpanel] {
				display: none;
				width: 100%;
				-webkit-box-ordinal-group: 2;
				-ms-flex-order: 1;
				order: 1
			}
			amp-accordion section[expanded] .show-more {
				display: none
			}
			amp-accordion section:not([expanded]) .show-less {
				display: none
			}
			[class*=" icon-"]:before,
			[class^=icon-]:before {
				display: inline-block
			}
			[class*=" icon-"].ix:before,
			[class*=" icon-"].iy:before,
			[class^=icon-].ix:before,
			[class^=icon-].iy:before {
				-webkit-transform: rotate(180deg);
				-ms-transform: rotate(180deg);
				transform: rotate(180deg)
			}
			[class*=" icon-"].it:before,
			[class^=icon-].it:before {
				-webkit-transform: rotate(-90deg);
				-ms-transform: rotate(-90deg);
				transform: rotate(-90deg)
			}
			[class*=" icon-"].ib:before,
			[class^=icon-].ib:before {
				-webkit-transform: rotate(90deg);
				-ms-transform: rotate(90deg);
				transform: rotate(90deg)
			}
			.cols-2 {
				-webkit-column-count: 2;
				column-count: 2;
				-webkit-column-gap: 10px;
				column-gap: 10px
			}
			.cols-3 {
				-webkit-column-count: 3;
				column-count: 3;
				-webkit-column-gap: 10px;
				column-gap: 10px
			}
			.entry-content ol,
			.entry-content ul {
				margin: 0 0 20px 25px
			}
			.pull-right {
				float: right
			}
			.pull-left {
				float: left
			}
			.bg-white {
				background-color: #fff
			}
			label.radio {
				position: relative;
				display: block;
				padding-left: 30px;
				font-weight: normal;
				margin: 0 0 5px;
				line-height: 25px
			}
			label.radio input {
				display: none
			}
			label.radio > span {
				position: absolute;
				cursor: pointer;
				top: 2px;
				left: 0;
				width: 20px;
				height: 20px;
				border: 2px solid #E3E3E3;
				border-radius: 100%;
				background-color: #fff
			}
			label.radio>span:before {
				content: "";
				width: 10px;
				height: 10px;
				border-radius: 100%;
				background-color: #EF7733;
				top: 50%;
				left: 50%;
				position: absolute;
				opacity: 0;
				position: absolute;
				top: 50%;
				left: 50%;
				-ms-transform: translate(-50%, -50%);
				transform: translate(-50%, -50%);
				-webkit-transform: translate(-50%, -50%);
				-o-transition: all 0.2s ease-in-out;
				transition: all 0.2s ease-in-out;
				-webkit-transition: all 0.2s ease-in-out
			}
			label.radio input:checked+span {
				border-color: n
			}
			label.radio input:checked+span:before {
				opacity: 1
			}
			label.radio input:disabled+span {
				opacity: 0.2
			}
			label.radio:hover > span {
				border-color: n
			}
			label.block.radio {
				padding: 30px 0 0;
				text-align: center;
				display: block
			}
			label.block.radio > span {
				position: absolute;
				left: 50%;
				-ms-transform: translateX(-50%);
				transform: translateX(-50%);
				-webkit-transform: translateX(-50%);
				top: 0
			}
			label.checkbox {
				position: relative;
				display: inline-block;
				padding-left: 30px;
				font-weight: normal;
				margin: 0 0 5px
			}
			label.checkbox input {
				display: none
			}
			label.checkbox > span {
				position: absolute;
				cursor: pointer;
				top: 2px;
				left: 0;
				width: 20px;
				height: 20px;
				border: 2px solid #E3E3E3;
				border-radius: 3px;
				background-color: #fff
			}
			label.checkbox>span:before {
				content: "";
				width: 5px;
				height: 10px;
				border-right: 2px solid #EF7733;
				border-bottom: 2px solid #EF7733;
				border-radius: 3px;
				margin-top: -2px;
				position: absolute;
				opacity: 0;
				top: 50%;
				left: 50%;
				-webkit-transform: translate(-50%, -50%) rotate(45deg);
				-ms-transform: translate(-50%, -50%) rotate(45deg);
				transform: translate(-50%, -50%) rotate(45deg)
			}
			label.checkbox input:checked+span {
				border-color: n
			}
			label.checkbox input:checked+span:before {
				opacity: 1
			}
			label.checkbox input:disabled+span {
				opacity: 0.2
			}
			label.checkbox:hover > span {
				border-color: n
			}
			.form-thongbao {
				position: relative
			}
			.form-thongbao .input,
			.form-thongbao .select {
				width: 100%;
				margin-bottom: 15px
			}
			.form-thongbao .row {
				margin-bottom: 15px
			}
			.form-thongbao .row .select {
				margin-bottom: 0
			}
			.list-layout-1 .item+.item {
				margin-top: 5px
			}
			.list-layout-1 .item.is-feature .title {
				padding-right: 50px
			}
			.list-layout-1 .inner {
				display: block
			}
			.list-layout-1 .group {
				font-size: 12px;
				display: block;
				border-top: 1px solid #E1E1E1;
				padding-top: 10px;
				margin-top: 15px
			}
			.list-layout-1 .title {
				font-weight: 500;
				display: block;
				margin-bottom: 10px;
				color: #1E1E1E;
				font-size: 15px
			}
			.list-layout-1 .img {
				margin-right: 15px;
				float: left;
				width: 95px;
				position: relative
			}
			.list-layout-1 .img .count {
				font-size: 10px;
				font-weight: 600;
				color: #fff;
				background-color: rgba(0, 0, 0, 0.5);
				position: absolute;
				left: 0;
				bottom: 0;
				right: 0;
				z-index: 3;
				text-align: center;
				padding: 5px 0
			}
			.list-layout-1 .wcontent {
				overflow: hidden;
				padding: 8px 0 0;
				position: relative
			}
			.list-layout-1 .divtext {
				overflow: hidden;
				position: relative
			}
			.list-layout-1 .btnlike {
				font-size: 25px;
				position: absolute;
				top: 50%;
				-ms-transform: translateY(-50%);
				transform: translateY(-50%);
				-webkit-transform: translateY(-50%);
				right: 0
			}
			.list-layout-1 .btn {
				width: 170px;
				margin: 15px auto;
				display: block
			}
			.end.row,
			.reverse.row {
				-webkit-box-orient: horizontal;
				-webkit-box-direction: reverse;
				-ms-flex-direction: row-reverse;
				flex-direction: row-reverse
			}
			.row {
				display: -webkit-box;
				display: -ms-flexbox;
				display: flex;
				-ms-flex-wrap: wrap;
				flex-wrap: wrap;
				margin-right: -5px;
				margin-left: -5px
			}
			.row.center {
				-webkit-box-align: center;
				-ms-flex-align: center;
				align-items: center
			}
			.row.top {
				-webkit-box-align: start;
				-ms-flex-align: start;
				align-items: flex-start
			}
			.row.bottom {
				-webkit-box-align: end;
				-ms-flex-align: end;
				align-items: flex-end
			}
			.row.list-item > [class*=col-] {
				margin-bottom: 30px
			}
			[class*=col-] {
				position: relative;
				width: 100%;
				padding-right: 5px;
				padding-left: 5px
			}
			.col-1 {
				-webkit-box-flex: 0;
				-ms-flex: 0 0 8.33333%;
				flex: 0 0 8.33333%;
				max-width: 8.33333%
			}
			.col-2 {
				-webkit-box-flex: 0;
				-ms-flex: 0 0 16.66667%;
				flex: 0 0 16.66667%;
				max-width: 16.66667%
			}
			.col-3 {
				-webkit-box-flex: 0;
				-ms-flex: 0 0 25%;
				flex: 0 0 25%;
				max-width: 25%
			}
			.col-4 {
				-webkit-box-flex: 0;
				-ms-flex: 0 0 33.33333%;
				flex: 0 0 33.33333%;
				max-width: 33.33333%
			}
			.col-5 {
				-webkit-box-flex: 0;
				-ms-flex: 0 0 41.66667%;
				flex: 0 0 41.66667%;
				max-width: 41.66667%
			}
			.col-6 {
				-webkit-box-flex: 0;
				-ms-flex: 0 0 50%;
				flex: 0 0 50%;
				max-width: 50%
			}
			.col-7 {
				-webkit-box-flex: 0;
				-ms-flex: 0 0 58.33333%;
				flex: 0 0 58.33333%;
				max-width: 58.33333%
			}
			.col-8 {
				-webkit-box-flex: 0;
				-ms-flex: 0 0 66.66667%;
				flex: 0 0 66.66667%;
				max-width: 66.66667%
			}
			.col-9 {
				-webkit-box-flex: 0;
				-ms-flex: 0 0 75%;
				flex: 0 0 75%;
				max-width: 75%
			}
			.col-12 {
				-webkit-box-flex: 0;
				-ms-flex: 0 0 100%;
				flex: 0 0 100%;
				max-width: 100%
			}
			amp-sidebar {
				background: #fff;
				width: 350px
			}
			amp-sidebar .submenu {
				background: #fff;
				bottom: 0;
				-webkit-box-shadow: 0 3px 20px 0 rgba(0, 0, 0, 0.075);
				box-shadow: 0 3px 20px 0 rgba(0, 0, 0, 0.075);
				left: 0;
				position: fixed;
				right: 0;
				top: 0;
				-webkit-transform: translateX(100%);
				-ms-transform: translateX(100%);
				transform: translateX(100%);
				-webkit-transition: -webkit-transform 233ms cubic-bezier(0, 0, 0.21, 1);
				transition: -webkit-transform 233ms cubic-bezier(0, 0, 0.21, 1);
				-o-transition: transform 233ms cubic-bezier(0, 0, 0.21, 1);
				transition: transform 233ms cubic-bezier(0, 0, 0.21, 1);
				transition: transform 233ms cubic-bezier(0, 0, 0.21, 1), -webkit-transform 233ms cubic-bezier(0, 0, 0.21, 1)
			}
			amp-sidebar input:checked+.submenu {
				-webkit-transform: translateX(0);
				-ms-transform: translateX(0);
				transform: translateX(0)
			}
			amp-sidebar input[type=checkbox] {
				position: absolute;
				visibility: hidden
			}
			amp-sidebar .menu-item {
				border-top: solid 1px #d8d8d8;
				font-size: 15px;
				line-height: 18px;
				color: #222222;
				display: block;
				padding: 14px 0 14px 20px;
				position: relative;
				background-color: #fff;
				text-decoration: none
			}
			amp-sidebar .menu-item.active {
				color: #0f6a9d
			}
			amp-sidebar .menu-layer .items {
				left: 0;
				overflow-x: hidden;
				overflow-y: scroll;
				position: absolute;
				right: 0
			}
			amp-sidebar .menu-layer.primary {
				height: 100%;
				position: relative
			}
			amp-sidebar .menu-layer.primary .items {
				bottom: 5px;
				top: 50px
			}
			amp-sidebar .menu-layer.secondary {
				z-index: 2
			}
			amp-sidebar .menu-layer.tertiary {
				z-index: 3
			}
			amp-sidebar .has-sub-level:after {
				color: #EF7733;
				position: absolute;
				right: 15px;
				font-family: 'icomoon';
				content: "\e901"
			}
			amp-sidebar .close-button {
				z-index:5;
				font-size: 24px;
				text-align: center;
				border: 0;
				height: 50px;
				position: absolute;
				right: 0;
				top: 0;
				width: 50px;
				background: none;
				border: none;
				color: #bcbec0
			}
			amp-sidebar .close-button:before {
				font-family: 'icomoon';
				content: "\e90f";
				text-align: center;
				line-height: 50px;
				display: inline-block
			}
			amp-sidebar .return-button {
				color: #222;
				line-height: 50px;
				font-weight: 300;
				left: 15px;
				position: absolute;
				top: 0;
				font-size: 12px
			}
			amp-sidebar .return-button:before {
				margin-right: 5px;
				font-family: 'icomoon';
				content: "\e901";
				display: inline-block;
				position: relative;
				-webkit-transform: rotate(180deg);
				-ms-transform: rotate(180deg);
				transform: rotate(180deg)
			}
			.sec-thongbao {
				display: block;
				background-color: #0f6a9d;
				position: relative;
				padding-top: 10px;
				padding-bottom: 10px;
				color: #fff
			}
			.list-social {
				line-height: 32px;
				list-style: none
			}
			.list-social li {
				display: inline-block
			}
			.list-social a {
				display: block;
				border: 1px solid #555555;
				border-radius: 100%;
				line-height: 25px;
				text-align: center;
				width: 27px;
				height: 27px
			}
			#footer {
				background-color: #EF7733;
				color: #fff;
				position: fixed;
				bottom: 0;
				left: 0;
				right: 0;
				height: 60px;
				text-align: center;
				z-index: 999
			}
			#footer .col-3 {
				-webkit-box-flex: 0;
				-ms-flex: 0 0 20%;
				flex: 0 0 20%;
				max-width: 20%
			}
			#footer .item {
				display: inline-block
			}
			#footer .item i {
				display: inline-block;
				font-size: 28px
			}
			#footer .item .img {
				display: inline-block;
				position: relative;
				line-height: normal;
				margin-top: 2px
			}
			#footer .item .name {
				display: block;
				font-size: 12px
			}
			#footer .item-like .count {
				position: absolute;
				top: 50%;
				left: 50%;
				-ms-transform: translate(-50%, -50%);
				transform: translate(-50%, -50%);
				-webkit-transform: translate(-50%, -50%);
				-o-transition: all 0.2s ease-in-out;
				transition: all 0.2s ease-in-out;
				-webkit-transition: all 0.2s ease-in-out;
				font-size: 11px;
				font-weight: 500
			}
			.sec-download {
				display: block;
				background-color: #fff;
				position: relative;
				padding: 15px
			}
			.sec-download img {
				display: block
			}
			.sec-download .btn {
				position: absolute;
				top: 50%;
				-ms-transform: translateY(-50%);
				transform: translateY(-50%);
				-webkit-transform: translateY(-50%);
				right: 15px;
				height: 28px;
				line-height: 28px;
				padding: 0 10px
			}
			#before-footer {
				padding: 15px
			}
			#before-footer .wlogo {
				border-bottom: 1px solid #E4E4E4;
				padding-bottom: 5px;
				margin-bottom: 15px;
				overflow: hidden
			}
			#before-footer .wlogo .logo {
				float: left
			}
			#before-footer .wlogo .logo img {
				display: block;
				height: 32px
			}
			#before-footer .list-social {
				float: right
			}
			#before-footer amp-carousel {
				margin: 0 10px 10px
			}
			#before-footer amp-carousel .owl-nav {
				left: -25px;
				right: -25px;
				top: -7px
			}
			#before-footer amp-carousel .owl-nav > * {
				-ms-transform: translate(0, 0);
				transform: translate(0, 0);
				-webkit-transform: translate(0, 0)
			}
			#before-footer amp-carousel .tinh {
				font-weight: 600;
				color: #1E1E1E;
				border-bottom: 1px solid #E4E4E4;
				padding-bottom: 10px;
				margin-bottom: 15px
			}
			#before-footer amp-carousel ul {
				list-style: none;
				font-size: 13px;
				margin: 0;
				padding: 0
			}
			#before-footer amp-carousel li {
				display: block;
				margin-bottom: 8px
			}
			#before-footer amp-carousel a {
				display: block
			}
			#before-footer .wmenu {
				padding: 15px 0;
				border-top: 1px solid #E4E4E4;
				border-bottom: 1px solid #E4E4E4
			}
			#before-footer .wmenu a {
				display: inline-block;
				line-height: 28px
			}
			#before-footer .wform {
				padding: 15px 0 0
			}
			#before-footer .btn {
				height: 28px;
				line-height: 28px;
				padding: 0 10px
			}
			.wmenu-ft {
				background-color: #555555;
				color: #fff;
				padding: 5px 15px
			}
			.link-to-like {
				background-color: rgba(0, 0, 0, 0.5);
				padding: 10px 15px;
				text-align: center;
				position: fixed;
				left: 0;
				bottom: 60px;
				right: 0;
				z-index: 999;
				-ms-transform: translateY(100%);
				transform: translateY(100%);
				-webkit-transform: translateY(100%)
			}
			.link-to-like a {
				display: inline-block;
				min-width: 270px;
				background-color: #0f6a9d;
				color: #fff;
				border-radius: 50px;
				line-height: 38px;
				text-align: center
			}
			.link-to-like a img {
				vertical-align: middle
			}
			.link-to-like a i {
				font-size: 22px;
				position: absolute
			}
			body.showlike .link-to-like {
				-ms-transform: translateY(0);
				transform: translateY(0);
				-webkit-transform: translateY(0)
			}
			.cl1 {
				color: #EF7733
			}
			.cl2 {
				color: #0f6a9d
			}
			.cl3 {
				color: #5E5E5E
			}
			.cl4 {
				color: #555555
			}
			.cl5 {
				color: #1E1E1E
			}
			.cl6 {
				color: #5497f4
			}
			.bg1 {
				background-color: #EF7733
			}
			.bg2 {
				background-color: #0f6a9d
			}
			.bg3 {
				background-color: #5E5E5E
			}
			.bg4 {
				background-color: #555555
			}
			.bg5 {
				background-color: #1E1E1E
			}
			.bg6 {
				background-color: #5497f4
			}
			.bd1 {
				border-color: #EF7733
			}
			.bd2 {
				border-color: #0f6a9d
			}
			.bd3 {
				border-color: #5E5E5E
			}
			.bd4 {
				border-color: #555555
			}
			.bd5 {
				border-color: #1E1E1E
			}
			.bd6 {
				border-color: #5497f4
			}
			.b {
				font-weight: 700
			}
			.w1 {
				font-weight: 100
			}
			.w3 {
				font-weight: 300
			}
			.w4 {
				font-weight: 400
			}
			.w5 {
				font-weight: 500
			}
			.w6 {
				font-weight: 600
			}
			.w7 {
				font-weight: 700
			}
			.w9 {
				font-weight: 900
			}
			.min40 {
				min-width: 40px
			}
			.min60 {
				min-width: 60px
			}
			.min80 {
				min-width: 80px
			}
			.min100 {
				min-width: 100px
			}
			.min120 {
				min-width: 120px
			}
			.min140 {
				min-width: 140px
			}
			.min160 {
				min-width: 160px
			}
			.min180 {
				min-width: 180px
			}
			.row-space-5 > *+* {
				margin: 5px 0 0
			}
			.row-space-10 > *+* {
				margin: 10px 0 0
			}
			.row-space-15 > *+* {
				margin: 15px 0 0
			}
			.row-space-20 > *+* {
				margin: 20px 0 0
			}
			.row-space-25 > *+* {
				margin: 25px 0 0
			}
			.mg-0 {
				margin: 0
			}
			.pd-0 {
				padding: 0
			}
			.pt-0 {
				padding-top: 0
			}
			.pb-0 {
				padding-bottom: 0
			}
			.mb-10 {
				margin-bottom: 10px
			}
			.mb-15 {
				margin-bottom: 15px
			}
			.mb-20 {
				margin-bottom: 20px
			}
			.mb-30 {
				margin-bottom: 30px
			}
			.mb-40 {
				margin-bottom: 40px
			}
			.grid-space-0 {
				margin-left: 0;
				margin-right: 0
			}
			.grid-space-0 > [class*=col-] {
				padding-left: 0;
				padding-right: 0
			}
			.grid-space-2 {
				margin-left: -1px;
				margin-right: -1px
			}
			.grid-space-2 > [class*=col-] {
				padding-left: 1px;
				padding-right: 1px
			}
			.grid-space-4 {
				margin-left: -2px;
				margin-right: -2px
			}
			.grid-space-4 > [class*=col-] {
				padding-left: 2px;
				padding-right: 2px
			}
			label.checkbox {
				line-height: 24px
			}
			.btn-2,
			.btn-2:hover {
				background-color: #fff;
				border-color: #C8C8C8;
				color: #EF7733
			}
			.btn-3,
			.btn-3:hover {
				background-color: #0f6a9d;
				border-color: #0f6a9d;
				color: #fff
			}
			.btn-4,
			.btn-4:hover {
				background-color: #fff;
				border-color: #fff;
				color: #0f6a9d
			}
			.sec-breadcrumbs {
				background-color: #EBEBEB;
				padding: 0 15px
			}
			.sec-breadcrumbs .container {
				padding: 0;
				overflow: scroll
			}
			.breadcrumbs {
				margin: 0;
				overflow: hidden;
				display: table
			}
			.breadcrumbs > .item {
				position: relative;
				display: table-cell;
				white-space: nowrap;
				padding: 10px 0
			}
			.breadcrumbs>.item:not(:last-child):after {
				content: "\e901";
				display: inline-block;
				padding: 0 5px;
				color: #A6A6A6;
				font-family: 'icomoon';
				font-size: 10px
			}
			.breadcrumbs a:hover {
				color: #0f6a9d
			}
			.banner-home {
				padding: 50px 0
			}
			.banner-home .container {
				max-width: 260px
			}
			.banner-home .wmenu {
				text-align: center;
				margin-bottom: 15px
			}
			.banner-home .wmenu>div:first-child {
				text-align: left
			}
			.banner-home .wmenu>div:last-child {
				text-align: right
			}
			.banner-home .wmenu a {
				display: inline-block;
				position: relative;
				padding-bottom: 5px;
				color: #fff
			}
			.banner-home .wmenu a:after {
				content: "";
				position: absolute;
				height: 2px;
				bottom: 0;
				left: 0;
				right: 0
			}
			.banner-home .wmenu a.active:after {
				background-color: #EF7733
			}
			.banner-home .btn-search {
				border: none;
				width: 100%;
				position: relative;
				line-height: 35px;
				font-size: 12px;
				background-color: #fff;
				border-radius: 5px;
				padding: 0 15px
			}
			.banner-home .btn-search i {
				position: absolute;
				top: 50%;
				-ms-transform: translateY(-50%);
				transform: translateY(-50%);
				-webkit-transform: translateY(-50%);
				right: 10px
			}
			.banner-home-list {
				padding: 8px 0 3px;
				background-color: #868686
			}
			.banner-home-list .wmenu {
				margin: 0
			}
			.heading-filter {
				padding-right: 50px;
				min-height: 43px;
				position: relative
			}
			.heading-filter .btnModal {
				color: #A6A6A6;
				font-weight: normal;
				font-size: 11px;
				position: absolute;
				right: 0;
				top: 0;
				text-align: center
			}
			.heading-filter .btnModal i {
				font-size: 20px
			}
			.heading-filter .btnModal span {
				display: block
			}
			.secw {
				padding: 15px;
				background-color: #fff;
				border-top: 1px solid #F0F0F0;
				border-bottom: 1px solid #F0F0F0;
				display: block;
				position: relative
			}
			.secw.pb-0 {
				padding-bottom: 0;
				border-bottom: none
			}
			.btnlike {
				color: #E1E1E1
			}
			.btnlike.active {
				color: #EF7733
			}
			.special {
				width: 60px;
				height: 60px;
				overflow: hidden;
				position: absolute;
				top: 0;
				right: 0;
				font-size: 10px;
				font-weight: 600;
				text-align: center
			}
			.special > span {
				display: block;
				-webkit-transform: rotate(45deg);
				-ms-transform: rotate(45deg);
				transform: rotate(45deg);
				-webkit-transform-origin: top;
				-ms-transform-origin: top;
				transform-origin: top;
				background: #EF7733;
				color: #fff;
				width: 120px;
				padding-top: 20px;
				padding-bottom: 2px
			}
			.i360 {
				width: 30px;
				height: 30px;
				z-index: 5;
				color: #fff;
				font-size: 30px;
				position: absolute;
				left: 5px;
				top: 0
			}
			.i360 img {
				width: 100%;
				height: 100%
			}
			[class*=imeta] {
				display: block;
				vertical-align: bottom;
				margin-bottom: 5px
			}
			[class*=imeta] > span {
				display: inline-block;
				position: relative
			}
			[class*=imeta]>span:not(:first-child) {
				padding-left: 16px
			}
			[class*=imeta]>span:not(:first-child):before {
				content: "";
				width: 1px;
				height: 12px;
				left: 7px;
				position: absolute;
				top: 50%;
				-ms-transform: translateY(-50%);
				transform: translateY(-50%);
				-webkit-transform: translateY(-50%);
				background-color: #A6A6A6
			}
			[class*=imeta] strong {
				font-weight: 500
			}
			.imeta-1 {
				font-size: 11px;
				color: #A6A6A6
			}
			.imeta-2 {
				font-size: 15px;
				color: #D0021B;
				font-weight: 600
			}
			.imeta-2>span:before {
				background-color: #D0021B
			}
			[class*=label-] {
				line-height: 18px;
				padding: 0 15px;
				font-size: 10px;
				font-weight: 500;
				display: inline-block;
				border-radius: 4px
			}
			.label-1 {
				background-color: #FFEBE0;
				color: #EF7733
			}
			.label-2 {
				background-color: #2866B0;
				color: #fff
			}
			.label-3 {
				background-color: #A6A6A6;
				color: #fff
			}
			.modal-heading {
				text-align: center;
				font-size: 17px;
				color: #1E1E1E;
				font-weight: 500;
				margin-bottom: 20px
			}
			input.style-0,
			select.style-0 {
				background-color: transparent;
				border: none;
				border-radius: 0;
				border-bottom: 1px solid #EDEDED;
				padding-left: 0
			}
			.modalSearch {
				-webkit-box-align: inherit;
				-ms-flex-align: inherit;
				align-items: inherit;
				padding: 0;
				background: #f9f9f9
			}
			.modalSearch .lightbox-content {
				border-radius: 0;
				background: #f9f9f9;
				padding: 0
			}
			.modalSearch .inner {
				height: calc(100vh);
				overflow: auto;
				-webkit-overflow-scrolling: touch
			}
			.modalSearch .heading {
				background-color: #fff;
				padding: 40px 0 50px;
				background-color: #fff;
				font-size: 16px;
				color: #1E1E1E;
				text-align: center;
				border-bottom: 1px solid #F0F0F0
			}
			.modalSearch amp-selector.tabs-with-flex {
				margin-top: -30px
			}
			.modalSearch amp-selector.tabs-with-flex [role=tab] {
				padding: 0 10px
			}
			.modalSearch amp-selector.tabs-with-flex [role=tab] span {
				display: block;
				position: relative;
				line-height: 30px;
				text-align: center;
				padding: 0 15px;
				border-radius: 5px 5px 0 0;
				border: 1px solid transparent;
				border-bottom: none
			}
			.modalSearch amp-selector.tabs-with-flex [role=tab][selected] span {
				background-color: #f9f9f9;
				color: #EF7733;
				border-color: #F0F0F0
			}
			.modalSearch .select {
				width: 100%
			}
			.modalSearch .row > * {
				margin-bottom: 15px
			}
			.modalSearch .f-s-1 {
				position: relative
			}
			.modalSearch .f-s-1 i {
				position: absolute;
				top: 50%;
				-ms-transform: translateY(-50%);
				transform: translateY(-50%);
				-webkit-transform: translateY(-50%);
				right: 10px
			}
			.modalSearch .f-s-2 {
				width: 100%
			}
			.modalSearch .f-s-2 .input-group-addon {
				background-color: transparent;
				border: none;
				padding-left: 0
			}
			.modalSearch .f-s-2 .select {
				padding-left: 20px
			}
			.modalSearch .input {
				width: 100%
			}
			.modalSearch .btn {
				width: 100%
			}
			.acordion-search {
				margin-bottom: 20px;
				background-color: #fff;
				border-top: 1px solid #F0F0F0;
				border-bottom: 1px solid #F0F0F0
			}
			.acordion-search section > h4 {
				font-size: 14px;
				font-weight: 600;
				padding: 20px 0;
				color: #4A90E2;
				text-transform: uppercase;
				position: relative;
				border: none;
				background: none
			}
			.acordion-search section > h4 .triangle {
				position: absolute;
				top: 50%;
				-ms-transform: translateY(-50%);
				transform: translateY(-50%);
				-webkit-transform: translateY(-50%);
				right: 10px;
				text-align: center;
				font-size: 20px
			}
			.acordion-search section[expanded]>h4 .triangle i:before {
				content: "\e92d"
			}
			.acordion-search .rowlabel {
				font-size: 12px;
				padding: 0;
				display: block;
				line-height: 20px
			}
			.acordion-search .rowlabel .item {
				border-top: 1px solid #EDEDED;
				margin: 0;
				padding: 15px 0
			}
			.acordion-search .rowlabel .item .title {
				line-height: 30px
			}
			.acordion-search .group-tienich .checkbox {
				background-color: #F4F4F4;
				border-radius: 4px;
				margin-bottom: 10px;
				display: block;
				padding: 5px 30px 5px 10px
			}
			.acordion-search .group-tienich .checkbox > span {
				position: absolute;
				top: 50%;
				-ms-transform: translateY(-50%);
				transform: translateY(-50%);
				-webkit-transform: translateY(-50%);
				right: 10px;
				border: none;
				left: auto
			}
			.wtitle {
				font-size: 17px;
				color: #1E1E1E;
				background-color: #fff;
				border-bottom: 1px solid #EDEDED;
				padding: 15px;
				font-weight: 600;
				margin: 0
			}
			.img2 amp-img img,
			.img amp-img img {
				-o-object-fit: cover;
				object-fit: cover
			}
			.price2 {
				font-size: 12px;
				color: #BABABA;
				position: absolute;
				right: 0;
				top: 3px
			}
			.sec-dieuhuong {
				background-color: #0f6a9d;
				color: #fff;
				padding-top: 7px;
				padding-bottom: 7px
			}
			.sec-dieuhuong .container {
				overflow: hidden
			}
			.sec-dieuhuong a {
				line-height: 22px;
				overflow: hidden
			}
			.sec-dieuhuong a i {
				display: inline-block;
				width: 22px;
				height: 22px;
				border-radius: 100%;
				text-align: center;
				background-color: #fff;
				color: #0f6a9d;
				font-size: 9px;
				line-height: 23px
			}
			.sec-dieuhuong a i.ix {
				line-height: 21px
			}
			.sec-dieuhuong .prev {
				float: left
			}
			.sec-dieuhuong .prev i {
				float: left;
				margin-right: 10px
			}
			.sec-dieuhuong .next {
				float: right
			}
			.sec-dieuhuong .next i {
				float: right;
				margin-left: 10px
			}
			.project-detail-feature {
				position: relative
			}
			.project-detail-feature .special {
				z-index: 2
			}
			.project-detail-feature .zoom {
				position: absolute;
				width: 25px;
				height: 25px;
				left: 0;
				top: 0;
				z-index: 2;
				background-color: rgba(0, 0, 0, 0.3);
				color: #fff
			}
			.project-detail-feature .zoom svg path {
				fill: currentColor;
				stroke-width: 0
			}
			.project-detail-feature .i360 {
				position: absolute;
				top: 50%;
				left: 50%;
				-ms-transform: translate(-50%, -50%);
				transform: translate(-50%, -50%);
				-webkit-transform: translate(-50%, -50%);
				-o-transition: all 0.2s ease-in-out;
				transition: all 0.2s ease-in-out;
				-webkit-transition: all 0.2s ease-in-out;
				width: 40px;
				height: 40px;
				font-size: 40px
			}
			.p-project-detail {
				background-color: #fff;
				overflow: hidden;
				margin-bottom: 10px
			}
			.p-project-detail .t-detail {
				padding: 15px 0;
				position: relative;
				z-index: 10
			}
			.p-project-detail .t-detail .group {
				color: #EF7733;
				margin-bottom: 10px;
				font-size: 12px;
				font-weight: 500
			}
			.p-project-detail .t-detail h1 {
				font-size: 15px;
				color: #1E1E1E;
				margin-bottom: 0;
				text-transform: uppercase;
				margin-bottom: 10px
			}
			.p-project-detail .t-detail .imeta-1 {
				margin-bottom: 10px
			}
			.p-project-detail .t-detail .price {
				color: #D0021B;
				font-size: 18px;
				font-weight: 600
			}
			.p-project-detail .t-detail .map {
				position: absolute;
				bottom: 15px;
				right: 15px;
				color: #EF7733
			}
			.p-project-detail .t-detail .btnlike {
				border: 1px solid #C8C8C8;
				border-radius: 6px;
				line-height: 26px;
				color: #C8C8C8;
				padding: 0 10px;
				position: absolute;
				right: 15px;
				bottom: 60px
			}
			.p-project-detail .t-detail .btnlike i {
				position: relative;
				top: 1px
			}
			.p-project-detail .t-detail .btnlike.active {
				border-color: #EF7733;
				color: #EF7733
			}
			.p-project-detail .t-detail .btnlike.active i:before {
				content: "\e904"
			}
			.p-project-detail.du-an {
				background: transparent
			}
			.p-project-detail.du-an .t-detail {
				padding-bottom: 0
			}
			.p-project-detail.du-an .t-detail .wtitle {
				padding: 0
			}
			.acordion-share {
				position: absolute;
				right: 15px;
				top: calc(100% - 45px)
			}
			.acordion-share .toggle {
				border: none;
				background-color: transparent;
				padding: 0;
				font-weight: normal
			}
			.acordion-share .toggle .btninner {
				float: right;
				border-radius: 6px;
				line-height: 26px;
				color: #fff;
				padding: 0 10px;
				background-color: rgba(239, 119, 51, 0.5)
			}
			.acordion-share .tab-content {
				background-color: #fff;
				border-radius: 4px;
				-webkit-box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
				box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
				padding: 20px;
				min-width: 150px;
				position: absolute;
				right: 0;
				display: none;
				margin-top: 3px;
				z-index: 1000;
			}
			.acordion-share .tab-content ul {
				list-style: none
			}
			.acordion-share .tab-content li {
				display: block
			}
			.acordion-share .tab-content li+li {
				margin-top: 5px
			}
			.acordion-share .tab-content a {
				display: block;
				line-height: 30px;
				overflow: hidden
			}
			.acordion-share .tab-content i {
				border: 1px solid #EF7733;
				line-height: 28px;
				text-align: center;
				width: 30px;
				color: #EF7733;
				height: 30px;
				font-size: 20px;
				float: left;
				border-radius: 100%;
				font-size: 14px;
				margin-right: 10px
			}
			.acordion-share .tab-content:before {
				position: absolute;
				-ms-transform: translateY(-100%);
				transform: translateY(-100%);
				-webkit-transform: translateY(-100%);
				right: 30px;
				top: 0
			}
			.acordion-share section[expanded] .toggle .btninner {
				background-color: #EF7733;
				color: #fff
			}
			.d-r-4 a {
				display: block;
				text-align: center;
				line-height: 40px;
				color: #fff
			}
			.d-r-4 a.phone {
				background-color: #E65300
			}
			.d-r-4 a.calenda {
				background-color: #2866B0
			}
			.d-r-4 a.chat {
				background-color: #193F68
			}
			.d-r-4.style-2 a {
				color: #1E1E1E;
				font-size: 12px;
				border-bottom: 2px solid transparent;
				line-height: 30px;
				display: inline-block;
				text-align: left
			}
			.d-r-4.style-2 a.active {
				border-bottom-color: #EF7733
			}
			.acordion-default {
				margin-bottom: 20px
			}
			.acordion-default section {
				border-bottom: 1px solid #EDEDED
			}
			.acordion-default section > h4 {
				font-size: 15px;
				font-weight: 600;
				padding: 10px 0;
				color: #1E1E1E;
				background: none;
				border: none
			}
			.acordion-default section > h4 .triangle {
				position: absolute;
				top: 50%;
				-ms-transform: translateY(-50%);
				transform: translateY(-50%);
				-webkit-transform: translateY(-50%);
				right: 10px;
				text-align: center;
				font-size: 15px
			}
			.acordion-default section > h4 .triangle i {
				display: inline-block
			}
			.acordion-default section > .tab-content {
				padding: 15px 0;
				border-top: 1px solid #EDEDED
			}
			.acordion-default section[expanded] > h4 .triangle i {
				-webkit-transform: rotateX(180deg);
				-ms-transform: rotateX(180deg);
				-o-transform: rotateX(180deg);
				transform: rotateX(180deg)
			}
			.p-project-detail {
				background-color: #fff
			}
			.p-project-detail label.checkbox input:disabled+span {
				opacity: 1
			}
			.form-vayvon .input,
			.form-vayvon .select {
				width: 100%;
				margin-bottom: 15px
			}
			.form-vayvon .title {
				color: #1E1E1E;
				font-weight: 500;
				display: block;
				margin-bottom: 5px
			}
			.list-style-none {
				list-style: none
			}
			.entry-content .list-style-none {
				margin-left: 0
			}
			.list-style-none span {
				color: #898989;
				min-width: 136px;
				display: inline-block
			}
			.list-style-none li {
				display: -webkit-box;
				display: -ms-flexbox;
				display: flex
			}
			.list-layout-2 .witem {
				display: block;
				position: relative;
				overflow: hidden;
				background-color: #fff;
				padding: 15px
			}
			.list-layout-2 .img {
				margin-bottom: 10px
			}
			.list-layout-2 .title {
				font-weight: 500;
				color: #1E1E1E;
				margin-bottom: 10px;
				display: block
			}
			.list-layout-2 .item,
			.list-layout-2 .item2 {
				margin-bottom: 15px;
				padding-bottom: 15px;
				border-bottom: 1px solid #EDEDED;
				overflow: hidden
			}
			.list-layout-2 .item .title {
				font-size: 15px;
				font-size: 16px;
				line-height: 1.5;
				display: -webkit-box;
				-webkit-line-clamp: 2;
				-webkit-box-orient: vertical;
				overflow: hidden;
				-o-text-overflow: ellipsis;
				text-overflow: ellipsis
			}
			.list-layout-2 .item2 .imeta-1 {
				margin: 0
			}
			.list-layout-2 .item2 .title {
				font-size: 14px;
				height: 42px;
				font-size: 14px;
				line-height: 1.5;
				display: -webkit-box;
				-webkit-line-clamp: 2;
				-webkit-box-orient: vertical;
				overflow: hidden;
				-o-text-overflow: ellipsis;
				text-overflow: ellipsis
			}
			.list-layout-2 .img2 {
				float: left;
				margin-right: 15px;
				width: 80px
			}
			.list-layout-2 .divtext2 {
				overflow: hidden;
				position: relative
			}
			.list-layout-2 .divtext2 .price2 {
				top: auto;
				bottom: 0
			}
			.list-layout-2 .btn {
				width: 170px;
				margin: 15px auto 0;
				display: block
			}
			.list-layout-2.pdf .img2 {
				width: 48px
			}
			.list-layout-2.pdf a.title {
				position: relative;
				padding-right: 50px
			}
			.list-layout-2.pdf i.icon {
				color: #EF7733;
				font-size: 19px;
				position: absolute;
				right: 15px;
				top: 50%;
				-webkit-transform: translateX(-50%);
				-ms-transform: translateX(-50%);
				transform: translateX(-50%)
			}
			.list-layout-2.related {
				background-color: #fff
			}
			.list-layout-2.related .item2 .title {
				height: auto;
				color: #1E1E1E;
				font-size: 15px;
				font-weight: 500
			}
			.list-layout-2.related .img2 {
				width: 96px
			}
			.list-layout-2.related .meta strong {
				color: #EF7733
			}
			#vendor {
				overflow: hidden
			}
			.list-layout-1-4 .sharing-right {
				position: absolute;
				right: 15px;
				color: #EF7733
			}
			#gallery amp-selector.tabs-with-flex [role=tab] span {
				background-color: #fff;
				border-radius: 5px;
				line-height: 30px;
				border: 1px solid #C8C8C8;
				display: block;
				margin: 0 5px
			}
			#gallery amp-selector.tabs-with-flex [role=tab][selected] span {
				border-color: #EF7733;
				background-color: #EF7733;
				color: #fff
			}
			#gallery amp-selector.tabs-with-flex [role=tabpanel] {
				padding-top: 20px
			}
			#gallery .item {
				margin-bottom: 10px
			}
			.widget-tienich ul li {
				color: #0f6a9d;
				margin-bottom: 10px;
			}
			.widget-tienich ul li span {
				display: inline-block;
				color: #333;
			}
			#main .t-detail h1 {
				margin-top: 0;
			}
			.item.item-transparent .bg {
				width: 90%;
				height: 85%;
				position: absolute;
				top: 0;
				bottom: 0;
				background: black;
				opacity: 0.4;
				display: block;
				z-index: 4;
			}
			.item.item-transparent .text {
				z-index: 5;
				position: absolute;
				left: 50%;
				top: 50%;
				transform: translate(-50%, -50%);
				color: #fff;
			}
			.item.item-transparent a {
				position: relative;
			}
			.list-social .active {
				color: #337ab7;
			}
			.custom-gallery .item:first-child {
				padding-bottom: 15px;
			}
			.list-layout-2.pdf .title {
				position: relative;
				padding-right: 50px;
			}
			.hidden {
				display: none;
			}
            {# navigation #}
            .menufull {
                padding-left: 0;
                -webkit-transition: all 0.5s ease;
                -moz-transition: all 0.5s ease;
                -o-transition: all 0.5s ease;
                transition: all 0.5s ease;
            }

            .menufull.toggle {
                padding-left: 0;
            }

            #sidebar-wrapper {
                z-index: 1000;
                top: 0;
                /* position: fixed; */
                left: -100%;
                width: 100%;
                height: 100%;
                /*margin-left: -270px;*/
                overflow-y: auto;
                /*background: #f3f3f3;*/
                background: #fff;
                -webkit-transition: all 0.5s ease;
                -moz-transition: all 0.5s ease;
                -o-transition: all 0.5s ease;
                transition: all 0.5s ease;
                /*  padding-bottom: 50px;*/
            }

            #sidebar-wrapper .sidebar-devider {
                border-bottom: solid 5px #f3f3f3;
                width: 100%;
            }

            #sidebar-wrapper .a-close {
                display: inline-block;
                width: 40px;
                height: 40px;
                position: absolute;
                right: 3px;
                top: 6px;
                cursor: pointer;
            }
            #sidebar-wrapper .a-close:before {
                content: '';
                display: inline-block;
                width: 20px;
                height: 20px;
                position: absolute;
                top: 0;
                right: 0;
                background: url('/assets/images/svg-icons.svg?v=03.06.2019') no-repeat -185px -11px transparent;
            }

            .menufull.toggle #sidebar-wrapper {
                /*width: 100%;*/
                left: 0;
            }

            /* Sidebar Styles */

            .sidebar-nav {
                width: 100%;
                margin: 0;
                padding: 20px 0 0;
                list-style: none;
                background-color: #fff;
            }

            .sidebar-nav li {
                margin: 7px 0;

            }

            .sidebar-nav li a {
                display: block;
                text-decoration: none;
                color: #474747;
                font-size: 14px;
                font-family: 'Open Sans', sans-serif;
                padding: 7px 20px 6px 45px;
                font-weight: 400;
                position: relative;
            }
            .sidebar-nav li a:before {
                content: '';
                display: inline-block;
                width: 30px;
                height: 30px;
                background-repeat: no-repeat;
                background-image: url('/assets/images/svg-icons.svg?v=03.06.2019');
                position: absolute;
                left: 5px;
                top: 0;
            }
            .sidebar-nav li.li-1 a:before {
                background-position: -12px -812px;
            }
            .sidebar-nav li.li-2 a:before {
                background-position: -62px -812px;
            }
            .sidebar-nav li.li-3 a:before {
                background-position: -111px -812px;
            }
            .sidebar-nav li.li-4 a:before {
                background-position: -163px -812px;
            }
            .sidebar-nav li.li-5 a:before {
                background-position: -215px -812px;
            }
            .sidebar-nav li.li-6 a:before {
                background-position: -267px -811px;
            }
            .sidebar-nav li.li-7 a:before {
                background-position: -318px -812px;
            }
            .sidebar-nav li.li-8 a:before {
                background-position: -369px -812px;
            }
            .sidebar-nav li.li-9 a:before {
                background-position: -579px -813px;
			}
			.sidebar-nav li.li-10 a:before {
                background-position: -665px -974px;
            }
            .sidebar-nav li.li-12 a:before {
                background-position: -543px -1231px;
            }
            .sidebar-nav li a:active,
            .sidebar-nav li a:focus {
                text-decoration: none;
            }
            .sidebar-nav li.active a,
            .sidebar-nav li a:hover {
                text-decoration: none;
                color: #474747;
                background: #f4f4f4;
                border-radius: 3px;
            }

            .sidebar-nav li a:active,
            .sidebar-nav li a:focus {
                text-decoration: none;
            }

            .bl-hotline {
                background-color: #fff;
                padding: 15px 10px 12px 45px;
                color: #474747;
                font-size: 14px;
                font-family: 'Open Sans', sans-serif;
                font-weight: bold;
                position: relative;
            }
            .bl-hotline p {
                margin-bottom: 0;
                margin-right: 2px;
            }
            .bl-hotline p:before {
                content: '';
                display: inline-block;
                width: 30px;
                height: 30px;
                background: url('/assets/images/svg-icons.svg?v=03.06.2019') no-repeat -474px -818px;
                position: absolute;
                left: 14px;
                top: 15px;
            }
            .bl-hotline .phone {
                color: #f17423;
                margin-left: 10px;
            }
            .bl-app {
                padding: 15px 0 15px 45px;
                color: #474747;
                font-size: 14px;
                font-family: 'Open Sans', sans-serif;
                font-weight: bold;
                background-color: #fff;
                margin-top: 0;
                position: relative;
            }
            .bl-app a {
                position: relative;
            }
            .bl-app .p-app {
                border-radius: 4px;
                height: 45px;
                display: inline-block;
                width: 52%;
                background-color: #eee;
                position: relative;
                margin-left: -29px;
            }
            .bl-app .title-app {
                margin-bottom: 10px;
            }
            .bl-app .title-app:before {
                content: '';
                display: inline-block;
                width: 30px;
                height: 30px;
                background: url('/assets/images/svg-icons.svg?v=03.06.2019') no-repeat -528px -818px;
                position: absolute;
                left: 14px;
                top: 15px;
            }
            .bl-app .p-app.app-store-android {
                float: right;
                margin-right: 10px;
            }
            .bl-app .p-app:before {
                content: '';
                display: inline-block;
                background-image: url('/assets/images/svg-icons.svg?v=03.06.2019');
                background-repeat: no-repeat;
                background-color: transparent;
                position: absolute;
                width: 120px;
                height: 45px;
                left: 50%;
                margin-left: -60px;
            }
            .bl-app .p-app.app-store:before {
                background-position: -429px -416px;
            }
            .bl-app .p-app.app-store-android:before {
                background-position: -17px -496px;
            }

            .slider-scroll::-webkit-scrollbar-track {
                border-radius: 10px;
                background: url('/assets/images/version-4/bg-shadow.png') repeat-x top left #fff;
            }

            .slider-scroll::-webkit-scrollbar {
                width: 5px;
                background-color: rgb(216, 216, 216);
            }
            .slider-scroll::-webkit-scrollbar-thumb {
                border-radius: 10px;
                background-color: rgb(216, 216, 216);

            }
            .bl-aboutus {
                background-color: #fff;
                position: relative;
            }
            .bl-aboutus #dropdown-about {
                color: #616161;
                padding: 15px 20px 15px 45px;
                display: inline-block;
                width: 100%;
                font-size: 14px;
                font-weight: 400;
                position: relative;
            }
            .bl-aboutus #dropdown-about:before {
                content: '';
                display: inline-block;
                width: 30px;
                height: 30px;
                background: url('/assets/images/svg-icons.svg?v=03.06.2019') no-repeat -420px -812px;
                position: absolute;
                left: 7px;
                top: 6px;
            }
            .bl-aboutus .dropdown-menu {
                width: 100%;
			}
			.bl-inline {
				display: inline-block;
				float: left;
			}
            .bl-aboutus .dropdown-menu a {
                padding: 10px;
            }
            .bl-aboutus .dropdown-menu li.active a,
            .bl-aboutus .dropdown-menu li a:hover {
                text-decoration: none;
                color: #f17423;
                background: #f4f4f4;
            }

            #sidebar-wrapper .bl-select-search .btnsearch {
                height: 50px;
                color: transparent;
                border: 0;
                position: absolute;
                right: 0;
                top: 0;
                width: 60px;
                background-color: transparent;
            }
            #sidebar-wrapper .search-keyword-container {
                margin: 5px 10px 10px;
            }
            #sidebar-wrapper .search-keyword-container .btnsearch:after {
                content: "";
                position: absolute;
                top: 15px;
                right: 17px;
                width: 25px;
                height: 25px;
                background: url('/assets/images/svg-icons.svg?v=03.06.2019') no-repeat -212px -11px transparent;
            }
            #sidebar-wrapper .search-keyword-container .btnsearch:before {
                content: '';
                display: inline-block;
                border-left: 1px solid #e3e3e3;
                position: absolute;
                left: 0;
                top: 7px;
                bottom: 0;
                height: 35px;
                width: 50px;
                background: transparent;
            }
            #sidebar-wrapper input[name="search_text_home"] {
                font-size: 14px;
                font-family: 'Open Sans', sans-serif;
                font-weight: 400;
                color: #999;
                border: 1px solid #e1e1e1;
                border-radius: 4px;
            }
            #sidebar-wrapper .toogle-dropdown-seach:after {
                right: 70px;
                top: 14px;
                font-size: 22px;
            }
            .sidebar-nav li.bl-select-search a:before,
            .sidebar-nav .dropdown-menu li a:before {
                display: none;
            }
            #sidebar-wrapper .dropdown-seach {
                width: 100%;
                box-shadow: rgb(0, 0, 0) 0 2px 10px -4px;
                border-radius: 5px;
                overflow: hidden;
                overflow-y: scroll;
                max-height: 254px;
                bottom: inherit;
                z-index: 10;
            }
            #sidebar-wrapper .sidebar-nav li .dropdown-seach a {
                padding: 10px;
                border-bottom: 1px solid #eee;
            }
            #sidebar-wrapper .bl-select-search .not-found,
            #sidebar-wrapper .bl-select-search.loadding-search {
                padding: 10px;
            }
            #sidebar-wrapper .sidebar-nav li .dropdown-seach a.search-more {
                border: 2px solid #515151;
                text-align: center;
            }
            .sidebar-nav .span-hot-recruitment {
                font-size: 8px;
                color: #fff;
                background-color: #d00000;
                font-family: 'Roboto', sans-serif;
                font-weight: 600;
                border-radius: 30px;
                padding: 0 7px;
                position: absolute;
                top: -3px;
                left: 108px;
                line-height: 13px;
            }
            .sidebar-nav li.li-11 a:before {
                background-position: 4px 7px;
                content: '';
                display: inline-block;
                width: 30px;
                height: 30px;
                background-repeat: no-repeat;
                background-image: url('/assets/images/tap.svg?v=18.10.2019');
                position: absolute;
                left: 5px;
                top: 0;
            }
		</style>
		<style amp-boilerplate>
			body {
				-webkit-animation: -amp-start 8s steps(1, end) 0s 1 normal both;
				-moz-animation: -amp-start 8s steps(1, end) 0s 1 normal both;
				-ms-animation: -amp-start 8s steps(1, end) 0s 1 normal both;
				animation: -amp-start 8s steps(1, end) 0s 1 normal both
			}
			@-webkit-keyframes -amp-start {
				from {
					visibility: hidden
				}
				to {
					visibility: visible
				}
			}
			@-moz-keyframes -amp-start {
				from {
					visibility: hidden
				}
				to {
					visibility: visible
				}
			}
			@-ms-keyframes -amp-start {
				from {
					visibility: hidden
				}
				to {
					visibility: visible
				}
			}
			@-o-keyframes -amp-start {
				from {
					visibility: hidden
				}
				to {
					visibility: visible
				}
			}
			@keyframes -amp-start {
				from {
					visibility: hidden
				}
				to {
					visibility: visible
				}
			}
		</style>
		<noscript>
			<style amp-boilerplate>
				body {
					-webkit-animation: none;
					-moz-animation: none;
					-ms-animation: none;
					animation: none
				}
			</style>
		</noscript>

	</head>
	<body class="page-detail-bds">
		{% include 'indexnew/amp/include/header.volt' %}

		<div class="sec-breadcrumbs">
            <div class="container">
				<div class="breadcrumbs">
					<span class="item">Dự án</span> 
					<a class="item" href="/du-an/hcm">HCM</a>
					<a class="item" href="/du-an/hcm/{{ slug(project.districtName) }}">{{ project.districtShortName }}</a>
					<span class="item">{{ project.projectName }}</span> 
				</div>
			</div>
		</div>
		<div class="project-detail-feature">
			{% if (listing.stampType == 5) %}
				<div class="special">
					<span>Đặc biệt</span>
				</div>
			{% endif %}
			<amp-carousel
				width="375" height="225" layout="responsive" autoplay type="slides">
				<!-- loop -->
				{% for index,photo in project.photos %}
					<div class="item">
						<div class="img">
							<amp-img on="tap:lightbox1" role="button" tabindex="0" src="{{ photo.link }}" alt="" title="" layout="responsive" width="375" height="225"></amp-img>
						</div>
					</div>
				{% endfor %}

			</amp-carousel>
			
		</div>
		<main id="main" class="p-project-detail du-an">
			<div class="container bg-white mb-10">
				<div class="t-detail">
					<h1>{{ project.projectName }}</h1>
					<div class="imeta-1">
						<span>{{ project.address }}</span>
					</div>
					<div class="row grid-space-0 d-r-4 style-2 wtitle bg-white">
						<div class="col-3">
							<a class="active " href="#info">Thông tin</a>
						</div>
						<div class="col-3">
							<a class="" href="#gallery">Hình ảnh</a>
						</div>
						<div class="col-3">
							<a class="" href="#rental">BĐS THUÊ({{ project.numberOfListingForRent }})</a>
						</div>
						<div class="col-3">
							<a class="" href="#vendor">BĐS BÁN({{ project.numberOfListingForSale }})</a>
						</div>
					</div>
				</div>
			</div>
			<div id="info" class="container bg-white">
				<amp-accordion class="acordion-default ">
					<section expanded>
						<h4>Tổng Quan
							<span class="triangle">
								<i class="icon-arrow-2 ib"></i>
							</span>
						</h4>
						<div class="tab-content entry-content">
							<ul class="cols-1 list-style-none">
								<li>
									<span class="title">Tên dự án:</span>
									{{ project.projectName }}</li>
								{% if project.address is not empty %}
									<li>
										<span>Vị trí:
										</span>
										{{ project.address }}</li>
								{% endif %}
								{% if project.investorName is not empty %}
									<li>
										<span>Chủ đầu tư:
										</span>
										{{ project.investorName }}</li>
								{% endif %}
								{% if project.numberOfBlocks is not empty %}
									<li>
										<span>Số block:</span>
										{{ project.numberOfBlocks }}</li>
								{% endif %}
								{% if project.numberOfFloors is not empty %}
									<li>
										<span>Số tầng:</span>
										{{ project.numberOfFloors }}
										tầng</li>
								{% endif %}
								{% if project.numberOfUnits is not empty %}
									<li>
										<span>Số căn hộ:</span>
										{{ project.numberOfUnits }}
										căn</li>
								{% endif %}
								{% if project.minSizeUnit is not empty %}
									<li>
										<span>Diện tích căn hộ:</span>
										{{ project.minSizeUnit }}m²-
										{{ project.maxSizeUnit }}m²</li>
								{% endif %}
								{% if project.lotSize is not empty %}
									<li>
										<span>Tổng diện tích:</span>
										{{ project.lotSize }}
										ha</li>
								{% endif %}
								{% if project.buildingDensity is not empty %}
									<li>
										<span>Mật độ xây dựng:</span>
										{{ project.buildingDensity }}</li>
								{% endif %}
								{% if project.yearBuilt is not empty %}
									<li>
										<span>Năm xây dựng:</span>
										{{ project.yearBuilt }}</li>
								{% endif %}
							</ul>
						</div>
					</section>
					{% if project.infrastructure is not empty %}
						<section>
							<h4>Vị trí hạ tầng
								<span class="triangle">
									<i class="icon-arrow-2 ib"></i>
								</span>
							</h4>
							<div class="tab-content entry-content">
								{% set infrastructure = str_replace("img", "amp-img width='375' height='225' layout='responsive'", project.infrastructure) %}
								{% set infrastructure = preg_replace('/style=\"height:[0-9]+px\;\s+\width\:[0-9]+px\"/', '', infrastructure) %}
								{{ infrastructure }}
							</div>
						</section>
					{% endif %}
					{% if project.groundDesign is not empty %}
						<section>
							<h4>Thiết kế - mặt bằng
								<span class="triangle">
									<i class="icon-arrow-2 ib"></i>
								</span>
							</h4>
							<div class="tab-content entry-content">
								{% set groundDesign = str_replace("img", "amp-img width='375' height='225' layout='responsive'", project.groundDesign) %}
								{% set groundDesign = preg_replace('/style=\"height:[0-9]+px\;\s+\width\:[0-9]+px\"/', '', groundDesign) %}
								{{ groundDesign }}
							</div>
						</section>
					{% endif %}
					{% if project.contractors is not empty %}
						<section>
							<h4>Chủ đầu tư
								<span class="triangle">
									<i class="icon-arrow-2 ib"></i>
								</span>
							</h4>
							<div class="tab-content entry-content">
								{% set contractors = str_replace("img", "amp-img width='375' height='225' layout='responsive'", project.contractors) %}
								{% set contractors = preg_replace('/style=\"height:[0-9]+px\;\s+\width\:[0-9]+px\"/', '', contractors) %}
								{{ contractors }}
							</div>
						</section>
					{% endif %}
					{% if project.amenities is not empty %}
						<section>
							<h4>Tiện ích
								<span class="triangle">
									<i class="icon-arrow-2 ib"></i>
								</span>
							</h4>
							<div class="tab-content entry-content widget-tienich">
								<ul>
									{% for item in project.amenities %}
										<li>
											<span>{{ item.amenityName }}</span>
										</li>
									{% endfor %}
								</ul>
							</div>
						</section>
					{% endif %}

					{% if project.documents is not empty %}
						<section>
							<h4>Tài liệu
								<span class="triangle">
									<i class="icon-arrow-2 ib"></i>
								</span>
							</h4>
							<div class="tab-content entry-content">
								<div
									class="list-layout-2 pdf mb-10">
									<!-- loop -->
									{% for item in project.documents %}
										{% include 'indexnew/amp/_module/detail-project-document.volt' %}
									{% endfor %}

								</div>
							</div>
						</section>
					{% endif %}
					<?php 
					$imagesForAll = array_merge($project->photos, $project->photoInHouses, $project->photoModels);
					$imagesHiddenForAll = array_slice($imagesForAll, 8);
					$numHiddenForAll = count($imagesHiddenForAll);

					$imagesHiddenForBuilding = array_slice($project->photos, 8);
					$numHiddenForBuildings = count($imagesHiddenForBuilding);

					$imagesHiddenForInHouses = array_slice($project->photoInHouses, 8);
					$numHiddenForHouses = count($imagesHiddenForInHouses);

					$imagesHiddenForModels = array_slice($project->photoModels, 8);
					$numHiddenForModels = count($imagesHiddenForModels);
				?>
				</amp-accordion>
			</div>
		</main>
		<div id="gallery" class="sec-gallery">
			<h2 class="wtitle">Hình ảnh</h2>
			<amp-selector class="tabs-with-flex secw" role="tablist">
				<div id="tab1" role="tab" aria-controls="tabpanel1" option selected>
					<span>Tất cả</span>
				</div>
				<div id="tabpanel1" role="tabpanel" aria-labelledby="tab1">
					<div class="row grid-space-10">
						{% if imagesHiddenForAll is not empty %}
							{% for index,photo in imagesForAll %}
								{% if index < 8 %}
									{% if index === 7 %}
										<div class="col-3">
											<div class="item item-transparent">
												<div class="bg"></div>
												<span class="text">+{{ numHiddenForAll }}</span>
												<amp-img on="tap:lightbox1" class="lazy-hidden" data-lazy-type="image" role="button" tabindex="0" src="{{photo.link}}" alt="" title="" layout="responsive" width="100" height="70"></amp-img>
											</div>
										</div>
									{% else %}
										<div class="col-3">
											<div class="item">
												<amp-img on="tap:lightbox1" class="lazy-hidden" data-lazy-type="image" role="button" tabindex="0" src="{{photo.link}}" alt="" title="" layout="responsive" width="100" height="70"></amp-img>
											</div>
										</div>
									{% endif %}
								{% else %}
									<div class="col-3 hidden">
										<div class="item">
											<amp-img on="tap:lightbox1" class="lazy-hidden" data-lazy-type="image" role="button" tabindex="0" src="{{photo.link}}" alt="" title="" layout="responsive" width="100" height="70"></amp-img>
										</div>
									</div>
								{% endif %}
							{% endfor %}
						{% else %}
							{% for index,photo in imagesForAll %}
								<div class="col-3">
									<div class="item">
										<amp-img on="tap:lightbox1" class="lazy-hidden" data-lazy-type="image" role="button" tabindex="0" src="{{photo.link}}" alt="" title="" layout="responsive" width="100" height="70"></amp-img>
									</div>
								</div>
							{% endfor %}
						{% endif %}

					</div>
				</div>

				{% if project.photos is not empty %}
					<div id="tab2" role="tab" aria-controls="tabpanel2" option>
						<span>Toà nhà</span>
					</div>
					<div id="tabpanel2" role="tabpanel" aria-labelledby="tab2">
						<div class="row grid-space-10">
							{% if imagesHiddenForBuilding is not empty %}
								{% for index,photo in project.photos %}
									{% if index < 8 %}
										{% if index === 7 %}
											<div class="col-3">
												<div class="item item-transparent">
													<div class="bg"></div>
													<span class="text">+{{ numHiddenForBuildings }}</span>
													<amp-img on="tap:lightbox1" class="lazy-hidden" data-lazy-type="image" role="button" tabindex="0" src="{{photo.link}}" alt="" title="" layout="responsive" width="100" height="70"></amp-img>
												</div>
											</div>
										{% else %}
											<div class="col-3">
												<div class="item">
													<amp-img on="tap:lightbox1" class="lazy-hidden" role="button" data-lazy-type="image" tabindex="0" src="{{photo.link}}" alt="" title="" layout="responsive" width="100" height="70"></amp-img>
												</div>
											</div>
										{% endif %}
									{% else %}
										<div class="col-3 hidden">
											<div class="item">
												<amp-img on="tap:lightbox1" class="lazy-hidden" role="button" data-lazy-type="image" tabindex="0" src="{{photo.link}}" alt="" title="" layout="responsive" width="100" height="70"></amp-img>
											</div>
										</div>
									{% endif %}
								{% endfor %}
							{% else %}
								{% for index,photo in project.photos %}
									<div class="col-3">
										<div class="item">
											<amp-img on="tap:lightbox1" class="lazy-hidden" role="button" data-lazy-type="image" tabindex="0" src="{{photo.link}}" alt="" title="" layout="responsive" width="100" height="70"></amp-img>
										</div>
									</div>
								{% endfor %}
							{% endif %}
						</div>
					</div>
				{% endif %}

				{% if project.photoInHouses is not empty %}
					<div id="tab3" role="tab" aria-controls="tabpanel3" option>
						<span>Trong nhà</span>
					</div>
					<div id="tabpanel3" role="tabpanel" aria-labelledby="tab3">
						<div class="row grid-space-10">
							{% if imagesHiddenForInHouses is not empty %}
								{% for index,photo in project.photoInHouses %}
									{% if index < 8 %}
										{% if index === 7 %}
											<div class="col-3">
												<div class="item item-transparent">
													<div class="bg"></div>
													<span class="text">+{{ numHiddenForHouses }}</span>
													<amp-img on="tap:lightbox1" class="lazy-hidden" data-lazy-type="image" role="button" tabindex="0" src="{{photo.link}}" alt="" title="" layout="responsive" width="100" height="70"></amp-img>
												</div>
											</div>
										{% else %}
											<div class="col-3">
												<div class="item">
													<amp-img on="tap:lightbox1" class="lazy-hidden" role="button" data-lazy-type="image" tabindex="0" src="{{photo.link}}" alt="" title="" layout="responsive" width="100" height="70"></amp-img>
												</div>
											</div>
										{% endif %}
									{% else %}
										<div class="col-3 hidden">
											<div class="item">
												<amp-img on="tap:lightbox1" class="lazy-hidden" role="button" data-lazy-type="image" tabindex="0" src="{{photo.link}}" alt="" title="" layout="responsive" width="100" height="70"></amp-img>
											</div>
										</div>
									{% endif %}
								{% endfor %}
							{% else %}
								{% for index,photo in project.photoInHouses %}
									<div class="col-3">
										<div class="item">
											<amp-img on="tap:lightbox1" class="lazy-hidden" role="button" data-lazy-type="image" tabindex="0" src="{{photo.link}}" alt="" title="" layout="responsive" width="100" height="70"></amp-img>
										</div>
									</div>
								{% endfor %}
							{% endif %}
						</div>
					</div>
				{% endif %}

				{% if project.photoModels is not empty %}
					<div id="tab4" role="tab" aria-controls="tabpanel4" option>
						<span>Phòng mẫu</span>
					</div>
					<div id="tabpanel4" role="tabpanel" aria-labelledby="tab4">
						<div class="row grid-space-10">
							{% if imagesHiddenForModels is not empty %}
								{% for index,photo in project.photoModels %}
									{% if index < 8 %}
										{% if index === 7 %}
											<div class="col-3">
												<div class="item item-transparent">
													<div class="bg"></div>
													<span class="text">+{{ numHiddenForModels }}</span>
													<amp-img on="tap:lightbox1" class="lazy-hidden" data-lazy-type="image" role="button" tabindex="0" src="{{photo.link}}" alt="" title="" layout="responsive" width="100" height="70"></amp-img>
												</div>
											</div>
										{% else %}
											<div class="col-3">
												<div class="item">
													<amp-img on="tap:lightbox1" class="lazy-hidden" role="button" data-lazy-type="image" tabindex="0" src="{{photo.link}}" alt="" title="" layout="responsive" width="100" height="70"></amp-img>
												</div>
											</div>
										{% endif %}
									{% else %}
										<div class="col-3 hidden">
											<div class="item">
												<amp-img on="tap:lightbox1" class="lazy-hidden" role="button" data-lazy-type="image" tabindex="0" src="{{photo.link}}" alt="" title="" layout="responsive" width="100" height="70"></amp-img>
											</div>
										</div>
									{% endif %}
								{% endfor %}
							{% else %}
								{% for index,photo in project.photoModels %}
									<div class="col-3">
										<div class="item">
											<amp-img on="tap:lightbox1" class="lazy-hidden" role="button" data-lazy-type="image" tabindex="0" src="{{photo.link}}" alt="" title="" layout="responsive" width="100" height="70"></amp-img>
										</div>
									</div>
								{% endfor %}
							{% endif %}
						</div>
					</div>
				{% endif %}
			</amp-selector>
		</div>
		{% if detail_rent|length > 0 %}
			<div id="rental" class="list-layout-1 list-layout-1-4 no-border mb-10">
				<h2 class="wtitle">BĐS cho Thuê
					<a href="#" class="sharing-right">
						<i class="icon icon-share"></i>
					</a>
				</h2>
				{% for index, buy_rent in detail_rent %}
					{% include 'indexnew/amp/_module/property-buy.volt' %}
				{% endfor %}
				<a class="btn viewall" href="{{ renderLinkProject(project) }}/thue">Xem tất cả</a>
			</div>
		{% endif %}

		{% if detail_buy|length > 0 %}
			<div id="vendor" class="list-layout-1 list-layout-1-4 no-border  mb-10">
				<h2 class="wtitle">BĐS Bán
					<a href="#" class="sharing-right">
						<i class="icon icon-share"></i>
					</a>
				</h2>
				{% for index, buy_rent in detail_buy %}
					{% include 'indexnew/amp/_module/property-buy.volt' %}
				{% endfor %}
				<p>
					<a class="btn viewall" href="{{ renderLinkProject(project) }}/ban">Xem tất cả</a>
				</p>
			</div>
		{% endif %}

		{% if near_detail_project|length > 0 %}
			<div id="nearby" class="list-layout-2 mb-10 related">
				<h2 class="wtitle">Dự Án Lân Cận</h2>
				<div class="witem">
					{% for index, near in near_detail_project %}
						<div class="item2">
							<a href="{{ renderLinkProject(near) }}" class="img2">
								<amp-img src="{{ near.photo.link }}" width="100" height="100" layout="responsive" alt=""></amp-img>
							</a>
							<div class="divtext2 ">
								<h4 class="title">
									<a href="{{ renderLinkProject(near) }}">{{ near.projectName }}
									</a>
								</h4>
								<div>
									<span class="meta">
										Quy mô:
										{{near.numberOfBlocks}}
										Tòa tháp cao
										{{newar.numberOfUnits}}
										tầng</span>
								</div>
								<div>
									<span class="meta">
										Năm xây dựng:
										{{near.yearBuilt}}</span>
								</div>
								<div>
									<span class="meta">
										Giá từ:
										<strong>{{near.formatPrice}}</strong>
									</span>
								</div>
							</div>
						</div>
					{% endfor %}
					<a href="/du-an/hcm" class="btn viewall">Xem thêm</a>
				</div>
			</div>
		{% endif %}
		<amp-image-lightbox id="lightbox1" layout="nodisplay"></amp-image-lightbox>

		{% include 'indexnew/amp/include/footer.volt' %}
	</body>
</html>
