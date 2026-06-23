<!--NHU CẦU-->
<ol class="p-path">
    <li itemprop="itemListElement" itemscope itemtype="http://schema.org/ListItem">
        <a itemprop="item" href="/">
            <span itemprop="name">Trang chủ</span>
        </a>
        <meta itemprop="position" content="1" />
    </li>
    <li itemprop="itemListElement" itemscope itemtype="http://schema.org/ListItem">
        <span itemprop="item"><strong itemprop="name">{{ dataMain.title }}</strong></span>
        <meta itemprop="position" content="2" />
    </li>
</ol>
<div class="bl-content">
    {% if pageInfo.expired %}
        <div class="overlay"></div>
        <div class="error-landing-page">
            {% if pageInfo.expired === 1 %}
            <img src="/assets/images/landing-page/expired_1.png" alt="Alternate Text">
            {% elseif pageInfo.expired === 2 %}
            <img src="/assets/images/landing-page/expired_2.png" alt="Alternate Text">
            {% endif %}
            <a class='link-image' href='https://vietnamgroove.vn'></a>
        </div>
    {% endif %}
    <div class="content-landingpage">
        <div class="main" {{ device == 'page-mobile' ? "style ='width: 100%; margin-top: 50px;'" :  '' }}>
            <div class='data-object'>
                {% for index, dataObject in dataObjects %}
                {% set backgroundColor = dataObject.backgroundColor %}
                        {% if(dataObject.device == 'desktop') %}
                            <div class="data-desktop">
                                {% for key, dataObjectRow in dataObject.data %}
                                    <div class='row'>
                                        {% for key, rowdata in dataObjectRow.rowData %}
                                            <div class='col-sm-{{ rowdata.size }}'>
                                                {% if(rowdata.type == 'textModule') %}
                                                    <div class='text'>
                                                        <p>{{ rowdata.data.text }}</p>
                                                    </div>
                                                {% elseif (rowdata.type == 'BTextbox') %}
                                                    <div class="btextbox box-dang-ky" style="background: url('{{ rowdata.data.bg_image }}') no-repeat center 0">
                                                        <div class="col-textbox">
                                                            {% for textbox in rowdata.data.data_form %}
                                                                <div class="form-group form-content">
                                                                    {% if(textbox.require == 1) %}
                                                                        {% set required = 'required' %}
                                                                        {% set text = '(*)' %}
                                                                    {% else %}
                                                                        {% set required = '' %}
                                                                        {% set text = '' %}
                                                                    {% endif %}
                                                                    {% if(textbox.type == 'textarea') %}
                                                                        <textarea name='{{ name(textbox.placeholder) }}' {{ required }} type="textarea" rows="4" class="form-control textarea-contact" placeholder="{{ textbox.placeholder }}{{ text }}" onblur="this.placeholder = '{{ textbox.placeholder }}{{ text }}';" onfocus="this.placeholder = '';"></textarea>
                                                                    {% elseif (textbox.type == 'text') %}
                                                                        <input name='{{ name(textbox.placeholder) }}' {{ required }} type="text" class="form-control" placeholder="{{ textbox.placeholder }}{{ text }}" onblur="this.placeholder = '{{ textbox.placeholder }}{{ text }}';" onfocus="this.placeholder = '';">
                                                                    {% endif %}
                                                                </div>
                                                            {% endfor %}
                                                            <input type="hidden" id="type-id" name="type_id" class="type-id" value="{{ rowdata.data.type_id }}" />
                                                            <div class="send-request">
                                                                <button type="button" class="btn btn-request" style="background-color: {{ rowdata.data.bg_button }};color: {{ rowdata.data.color_button }}">{{ rowdata.data.text_button }}</button>
                                                            </div>
                                                        </div>
                                                    </div>
                                                {% elseif (rowdata.type == 'BImage') %}
                                                    <div class='image'> 
                                                        <img alt='{{ rowdata.data.alt }}' class='img-item  img img-responsive' src='{{ rowdata.data.image }}' />
                                                        {% for data in rowdata.data.areas %}
                                                            <a target="_BLANK" class='link-image' href='{{ data.link }}' style="top: {{ (data.y/rowdata.data.image_info.height)*100 }}%; left: {{ (data.x/rowdata.data.image_info.width)*100 }}%;width:{{ (data.width/rowdata.data.image_info.width)*100 }}%;height:{{ (data.height/rowdata.data.image_info.height)*100 }}%"></a>
                                                        {% endfor %}
                                                    </div>
                                                {% elseif (rowdata.type == 'BSlider') %}
                                                    <div class='slider'>
                                                        <div class="row bxslider col" >
                                                            {% for slide in rowdata.data %}
                                                                <div class='content-slide'>
                                                                    <img alt='{{ slide.alt }}' class="slide-item" src='{{ slide.image }}' />
                                                                    {% for datalink in slide.areas %}
                                                                        <a target="_BLANK" class='link-image' href='{{ datalink.link }}' style="top: {{ (datalink.y/slide.image_info.height)*100 }}%; left: {{ (datalink.x/slide.image_info.width)*100 }}%;width:{{ (datalink.width/slide.image_info.width)*100 }}%;height:{{ (datalink.height/slide.image_info.height)*100 }}%"></a>
                                                                    {% endfor %}
                                                                </div>
                                                            {% endfor %}
                                                        </div>
                                                    </div>
                                                {% endif %}
                                            </div>
                                        {% endfor %}
                                    </div>
                                {% endfor %}
                            </div>
                        {% endif %}
                {% endfor %}
            </div>
        </div>
    </div>
    {% if(listings|length > 0) %}
        <div class="block-content-ids">
            <div class="bl-bds">
                <div class="container-fluid">
                    <div class="bl-tab">
                        <div class="bl-table-center">
                            <!-- Nav tabs -->
                            <ul class="nav nav-tabs" role="tablist">
                                {% for key,item in listings %}
                                    <li id="tab-{{ strid(key) }}" role="presentation"><a href="#{{ strid(key) }}" aria-controls="" role="tab" data-toggle="tab">{{ key }}</a></li>
                                {% endfor %}
                            </ul>
                        </div>
                        <!-- Tab panes -->
                        <div class="tab-content">
                            {% for key,listing in listings %}
                                <div role="tabpanel" class="tab-pane" id="{{ strid(key) }}">
                                    <div class="row block-listing">
                                        {% for item in listing %}
                                            <div class="col-lg-3 col-md-4 col-sm-6">
                                                <div class="bl-listing">
                                                    <a href="{{renderListingLink(item)}}">
                                                        <div class="blocks">
                                                            <div class="bxslider-listing">
                                                                <img class="item-listings lazy" src="{{ item.photo.link|default("/assets/images/listing-no-image.jpg") }}" data-src="{{ item.photo.link|default("/assets/images/listing-no-image.jpg") }}" alt="{{ item.title }}"  onerror="this.src='/assets/images/listing-no-image.jpg'" />
                                                            </div>
                                                        </div>
                                                        <div class="block-info">
                                                            <div class="bl-value">
                                                                <div class="bl-inline bl-price">
                                                                    <span class="span-price">{{ item.formatPrice }}</span>
                                                                    <span class="span-acreage">{{ item.formatSize|default("--") }}</span>
                                                                </div>
                                                                <div class="bl-inline pull-right bl-district">{{ item.districtName }}</div>
                                                            </div>
                                                            <p>{{ item.title|default("--") }}</p>
                                                            <div class="bl-info-listing">
                                                                <span class="elements bedroom">{{ item.bedRooms|default("--") }}</span>
                                                                <span class="elements bathroom">{{ item.bathRooms|default("--") }}</span>
                                                                {% if(item.directionName == 'Không xác định') %}
                                                                    <span class="elements incense">--</span>
                                                                {% else %}
                                                                    <span class="elements incense">{{ item.directionName|default("--") }}</span>
                                                                {% endif %}
                                                            </div>
                                                        </div>
                                                    </a>
                                                </div>
                                            </div>
                                        {% endfor %}
                                    </div>
                                </div>
                            {% endfor %}
                        </div>
                    </div>
                </div>
            </div>
        </div>
    {% endif %}
</div>
<style type="text/css">
    .bl-content{
        background-color: #{{ backgroundColor }};
    }
</style>
