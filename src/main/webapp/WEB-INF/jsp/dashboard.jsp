


<!DOCTYPE html>
<html lang="en">
<head>
    <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1" />
    <meta charset="utf-8" />
    <title>Dashboard - e-Pension</title>

    <meta name="description" content="overview &amp; stats" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0" />

    <!-- bootstrap & fontawesome -->
    <link rel="stylesheet" href="assets/css/bootstrap.min.css" />
    <link rel="stylesheet" href="assets/font-awesome/4.5.0/css/font-awesome.min.css" />

    <!-- page specific plugin styles -->

    <!-- text fonts -->
    <link rel="stylesheet" href="assets/css/fonts.googleapis.com.css" />

    <!-- ace styles -->
    <link rel="stylesheet" href="assets/css/ace.min.css" class="ace-main-stylesheet" id="main-ace-style" />

    <!--[if lte IE 9]>
    <link rel="stylesheet" href="assets/css/ace-part2.min.css" class="ace-main-stylesheet" />
    <![endif]-->
    <link rel="stylesheet" href="assets/css/ace-skins.min.css" />
    <link rel="stylesheet" href="assets/css/ace-rtl.min.css" />

    <!--[if lte IE 9]>
    <link rel="stylesheet" href="assets/css/ace-ie.min.css" />
    <![endif]-->

    <!-- inline styles related to this page -->

    <!-- ace settings handler -->
    <script src="assets/js/ace-extra.min.js"></script>

    <!-- HTML5shiv and Respond.js for IE8 to support HTML5 elements and media queries -->

    <!--[if lte IE 8]>
    <script src="assets/js/html5shiv.min.js"></script>
    <script src="assets/js/respond.min.js"></script>
    <![endif]-->
</head>
<style>
    .my-carousel {
        height: 300px; /* 🔧 Set your desired height here */
        overflow: hidden;
        position: relative;
    }

    .my-slide {
        width: 100%;
        height: 100%;
        object-fit: cover; /* Options: contain, cover, fill */
        display: none;
    }

    .my-slide.active {
        display: block;
    }
</style>


<body class="no-skin">
<%@ include file="header.jsp" %>

<div class="main-container ace-save-state" id="main-container">
    <script type="text/javascript">
        try{ace.settings.loadState('main-container')}catch(e){}
    </script>
    <%@ include file="navBar.jsp" %>


    <div class="main-content">
        <div class="main-content-inner">
            <div class="page-content"><!-- /.ace-settings-container -->
                <div class="row">
                    <div class="col-xs-12">
                        <div class=" breadcrumbs ace-save-state" id="breadcrumbs" >
                            <ul class="breadcrumb">
                                <li>
                                    <i class="ace-icon fa fa-home home-icon"></i>
                                    <a>Home</a>
                                </li>
                            </ul><!-- /.breadcrumb -->

                            <div class="nav-search" id="nav-search">
                                <form class="form-search">
								<span class="input-icon">
									<input type="text" placeholder="Search ..." class="nav-search-input" id="nav-search-input" autocomplete="off" />
									<i class="ace-icon fa fa-search nav-search-icon"></i>
								</span>
                                </form>
                            </div><!-- /.nav-search -->
                        </div>

                        <!-- PAGE CONTENT BEGINS -->
                        <div class="row">
                            <div class="space-6"></div>
                          <div id="imageCarousel" class="carousel slide carousel-fade" data-bs-ride="carousel" data-bs-interval="3000">
                              <div id="customCarousel" class="my-carousel">
                                <div class="d-flex justify-content-center">
                                <img src=" /PENSION/IMAGES/mygov_1749031585122933441.png" class="my-slide active" alt="Slide 1">
                                <img src="/PENSION/IMAGES/scroll5.png" class="my-slide" alt="Slide 2">
                                <img src="/PENSION/IMAGES/gettyimages-1368872054-612x612.jpg" class="my-slide" alt="Slide 3">
                               </div>
                              </div>
                          </div>
                        </div>




                        <div class="hr hr32 hr-dotted"></div>


                        <div class="col-sm-12 infobox-container">
                        <div class="infobox infobox-green infobox-small infobox-dark">
                            <div class="infobox-progress">
                                <div class="easy-pie-chart percentage" data-percent="61" data-size="39">
                                    <span class="percent">61</span>%
                                </div>
                            </div>

                            <div class="infobox-data">
                                <div class="infobox-content">TOTAL PENSION</div>
                                <div class="infobox-content"></div>
                            </div>
                        </div>

                        <div class="infobox infobox-blue infobox-small infobox-dark">
                            <div class="infobox-chart">
                                <span class="sparkline" data-values="3,4,2,3,4,4,2,2"></span>
                            </div>

                            <div class="infobox-data">
                                <div class="infobox-content">PENDING</div>
                                <div class="infobox-content"></div>
                            </div>
                        </div>

                        <div class="infobox infobox-grey infobox-small infobox-dark">
                            <div class="infobox-icon">
                                <i class="ace-icon fa fa-download"></i>
                            </div>

                            <div class="infobox-data">
                                <div class="infobox-content">SANCTIONED</div>
                                <div class="infobox-content">1,205</div>
                            </div>
                        </div>
                            <div class="infobox infobox-green infobox-small infobox-dark">
                                <div class="infobox-progress">
                                    <div class="easy-pie-chart percentage" data-percent="61" data-size="39">
                                        <span class="percent">61</span>%
                                    </div>
                                </div>

                                <div class="infobox-data">
                                    <div class="infobox-content">UPCOMMINg</div>
                                    <div class="infobox-content">Completion</div>
                                </div>
                            </div>
                            <div class="infobox infobox-green infobox-small infobox-dark">
                                <div class="infobox-progress">
                                    <div class="easy-pie-chart percentage" data-percent="61" data-size="39">
                                        <span class="percent">61</span>%
                                    </div>
                                </div>

                                <div class="infobox-data">
                                    <div class="infobox-content">Task</div>
                                    <div class="infobox-content">Completion</div>
                                </div>
                            </div>
                        </div>
                        <div class="space"></div>

                        <div class="hr hr32 hr-dotted"></div>

                        <!-- Include Animate.css in your <head> -->
                        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>

                        <div class="container my-5">
                            <div class="row g-4">
                                <!-- Section 1 -->
                                <div class="col-md-6 col-lg-3">
                                    <div class="card rounded-2 bg-primary text-white border-0 shadow h-100  p-2 animate__animated animate__fadeInLeft">
                                        <div class="card-body p-4">
                                            <h5 class="card-title"><i class="ace-icon fa fa-product-hunt me-2"></i>About Pension</h5>
                                            <p class="card-text">Everything you need to know about the pension scheme in brief.</p>
                                            <a href="#" class="btn btn-light btn-sm rounded-pill">Learn More</a>
                                        </div>
                                    </div>
                                </div>

                                <!-- Section 2 -->
                                <div class="col-md-6 col-lg-3">
                                    <div class="card bg-success text-white border-0 shadow h-100 rounded-4 p-2 animate__animated animate__fadeInUp">
                                        <div class="card-body p-4">
                                            <h5 class="card-title"><i class="ace-icon fa fa-sticky-note me-2"></i>Notifications</h5>
                                            <p class="card-text">Check the latest pension updates and government notifications.</p>
                                            <a href="#" class="btn btn-light btn-sm rounded-pill">View Alerts</a>
                                        </div>
                                    </div>
                                </div>

                                <!-- Section 3 -->
                                <div class="col-md-6 col-lg-3">
                                    <div class="card bg-warning text-dark border-0 shadow h-100 rounded-4 p-2 animate__animated animate__fadeInDown">
                                        <div class="card-body p-4">
                                            <h5 class="card-title"><i class="ace-icon fa fa-pencil me-2"></i>Apply Online</h5>
                                            <p class="card-text">Submit your pension application quickly with guided steps.</p>
                                            <a href="#" class="btn btn-dark btn-sm rounded-pill">Apply Now</a>
                                        </div>
                                    </div>
                                </div>

                                <!-- Section 4 -->
                                <div class="col-md-6 col-lg-3">
                                    <div class="card img-rounded-4 bg-danger text-white border-0 shadow h-100 rounded-4 p-2 animate__animated animate__fadeInRight">
                                        <div class="card-body p-4">
                                            <h5 class="card-title"><i class="ace-icon fa fa-comments me-2"></i></h5>
                                            <p class="card-text">Need help? Connect with our pension support team here.</p>
                                            <a href="#" class="btn btn-light btn-sm rounded-pill">Get Help</a>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <!-- PAGE CONTENT ENDS -->
                    </div><!-- /.col -->
                </div><!-- /.row -->
            </div><!-- /.page-content -->
        </div>
    </div><!-- /.main-content -->

    <footer style="background-color: #0b013c; color: white; padding: 40px 20px; font-family: Arial, sans-serif; font-size: 14px;">
        <div style="display: flex; flex-wrap: wrap; justify-content: space-between; align-items: flex-start;">

            <!-- Social + Buttons -->
            <div style="flex: 1; min-width: 220px; text-align: center; margin-bottom: 30px;">
                <!-- Social Icons -->
                <div style="margin-bottom: 20px;">
                    <a href="#" style="display: inline-block; width: 35px; height: 35px; border: 1px solid white; border-radius: 50%; text-align: center; line-height: 35px; margin: 0 5px; color: white; text-decoration: none;"> <i class="ace-icon fa fa-facebook"></i></a>
                    <a href="#" style="display: inline-block; width: 35px; height: 35px; border: 1px solid white; border-radius: 50%; text-align: center; line-height: 35px; margin: 0 5px; color: white; text-decoration: none;"> <i class="ace-icon fa fa-youtube"></i></a>
                    <a href="#" style="display: inline-block; width: 35px; height: 35px; border: 1px solid white; border-radius: 50%; text-align: center; line-height: 35px; margin: 0 5px; color: white; text-decoration: none;"> <i class="ace-icon fa fa-twitter"></i></a>
                </div>

                <!-- Buttons -->
                <div style="margin-bottom: 10px;">
                    <a href="#" style="display: inline-block; padding: 8px 20px; border: 1px solid white; border-radius: 25px; color: white; text-decoration: none;">Recruitment</a>
                </div>
                <div>
                    <a href="#" style="display: inline-block; padding: 8px 20px; border: 1px solid white; border-radius: 25px; color: white; text-decoration: none;">Tenders</a>
                </div>

                <!-- Last Updated -->
                <p style="margin-top: 20px; font-size: 12px;">Last updated: 13-06-25</p>
            </div>

            <!-- Footer Columns -->
            <div style="flex: 4; display: flex; justify-content: space-around; flex-wrap: wrap;">
                <div style="min-width: 120px; margin-bottom: 20px;">
                    <p style="font-weight: bold;">Heading 1</p>
                    <p>Item</p><p>Item</p><p>Item</p><p>Item</p>
                </div>
                <div style="min-width: 120px; margin-bottom: 20px;">
                    <p style="font-weight: bold;">Heading 2</p>
                    <p>Item</p><p>Item</p><p>Item</p><p>Item
                </div>
                <div style="min-width: 120px; margin-bottom: 20px;">
                    <p style="font-weight: bold;">Heading 3</p>
                    <p>Item</p><p>Item</p><p>Item</p><p>Item</p>
                </div>
                <div style="min-width: 120px; margin-bottom: 20px;">
                    <p style="font-weight: bold;">Heading 4</p>
                    <p>Item</p><p>Item</p><p>Item</p><p>Item</p>
                </div>
            </div>
        </div>

        <!-- Bottom Row -->
        <div style="border-top: 1px solid #ffffff33; margin-top: 30px; padding-top: 10px; text-align: center; font-size: 13px;">
            <a href="#" style="color: white; text-decoration: none; margin: 0 10px;">Terms & Conditions</a>
            <a href="#" style="color: white; text-decoration: none; margin: 0 10px;">Privacy Policy</a>
            <a href="#" style="color: white; text-decoration: none; margin: 0 10px;">Contact Us</a>
        </div>
    </footer>

</div><!-- /.main-container -->

<!-- basic scripts -->

<!--[if !IE]> -->
<script src="assets/js/jquery-2.1.4.min.js"></script>

<!-- <![endif]-->

<!--[if IE]>
<script src="assets/js/jquery-1.11.3.min.js"></script>
<![endif]-->
<script type="text/javascript">
    if('ontouchstart' in document.documentElement) document.write("<script src='assets/js/jquery.mobile.custom.min.js'>"+"<"+"/script>");
</script>
<script src="assets/js/bootstrap.min.js"></script>

<!-- page specific plugin scripts -->

<!--[if lte IE 8]>
<script src="assets/js/excanvas.min.js"></script>
<![endif]-->
<script src="assets/js/jquery-ui.custom.min.js"></script>
<script src="assets/js/jquery.ui.touch-punch.min.js"></script>
<script src="assets/js/jquery.easypiechart.min.js"></script>
<script src="assets/js/jquery.sparkline.index.min.js"></script>
<script src="assets/js/jquery.flot.min.js"></script>
<script src="assets/js/jquery.flot.pie.min.js"></script>
<script src="assets/js/jquery.flot.resize.min.js"></script>

<!-- ace scripts -->
<script src="assets/js/ace-elements.min.js"></script>
<script src="assets/js/ace.min.js"></script>

<!-- inline scripts related to this page -->
<script type="text/javascript">
    jQuery(function($) {
        $('.easy-pie-chart.percentage').each(function(){
            var $box = $(this).closest('.infobox');
            var barColor = $(this).data('color') || (!$box.hasClass('infobox-dark') ? $box.css('color') : 'rgba(255,255,255,0.95)');
            var trackColor = barColor == 'rgba(255,255,255,0.95)' ? 'rgba(255,255,255,0.25)' : '#E2E2E2';
            var size = parseInt($(this).data('size')) || 50;
            $(this).easyPieChart({
                barColor: barColor,
                trackColor: trackColor,
                scaleColor: false,
                lineCap: 'butt',
                lineWidth: parseInt(size/10),
                animate: ace.vars['old_ie'] ? false : 1000,
                size: size
            });
        })

        $('.sparkline').each(function(){
            var $box = $(this).closest('.infobox');
            var barColor = !$box.hasClass('infobox-dark') ? $box.css('color') : '#FFF';
            $(this).sparkline('html',
                {
                    tagValuesAttribute:'data-values',
                    type: 'bar',
                    barColor: barColor ,
                    chartRangeMin:$(this).data('min') || 0
                });
        });


        //flot chart resize plugin, somehow manipulates default browser resize event to optimize it!
        //but sometimes it brings up errors with normal resize event handlers
        $.resize.throttleWindow = false;

        var placeholder = $('#piechart-placeholder').css({'width':'90%' , 'min-height':'150px'});
        var data = [
            { label: "social networks",  data: 38.7, color: "#68BC31"},
            { label: "search engines",  data: 24.5, color: "#2091CF"},
            { label: "ad campaigns",  data: 8.2, color: "#AF4E96"},
            { label: "direct traffic",  data: 18.6, color: "#DA5430"},
            { label: "other",  data: 10, color: "#FEE074"}
        ]
        function drawPieChart(placeholder, data, position) {
            $.plot(placeholder, data, {
                series: {
                    pie: {
                        show: true,
                        tilt:0.8,
                        highlight: {
                            opacity: 0.25
                        },
                        stroke: {
                            color: '#fff',
                            width: 2
                        },
                        startAngle: 2
                    }
                },
                legend: {
                    show: true,
                    position: position || "ne",
                    labelBoxBorderColor: null,
                    margin:[-30,15]
                }
                ,
                grid: {
                    hoverable: true,
                    clickable: true
                }
            })
        }
        drawPieChart(placeholder, data);

        /**
         we saved the drawing function and the data to redraw with different position later when switching to RTL mode dynamically
         so that's not needed actually.
         */
        placeholder.data('chart', data);
        placeholder.data('draw', drawPieChart);


        //pie chart tooltip example
        var $tooltip = $("<div class='tooltip top in'><div class='tooltip-inner'></div></div>").hide().appendTo('body');
        var previousPoint = null;

        placeholder.on('plothover', function (event, pos, item) {
            if(item) {
                if (previousPoint != item.seriesIndex) {
                    previousPoint = item.seriesIndex;
                    var tip = item.series['label'] + " : " + item.series['percent']+'%';
                    $tooltip.show().children(0).text(tip);
                }
                $tooltip.css({top:pos.pageY + 10, left:pos.pageX + 10});
            } else {
                $tooltip.hide();
                previousPoint = null;
            }

        });

        /////////////////////////////////////
        $(document).one('ajaxloadstart.page', function(e) {
            $tooltip.remove();
        });




        var d1 = [];
        for (var i = 0; i < Math.PI * 2; i += 0.5) {
            d1.push([i, Math.sin(i)]);
        }

        var d2 = [];
        for (var i = 0; i < Math.PI * 2; i += 0.5) {
            d2.push([i, Math.cos(i)]);
        }

        var d3 = [];
        for (var i = 0; i < Math.PI * 2; i += 0.2) {
            d3.push([i, Math.tan(i)]);
        }


        var sales_charts = $('#sales-charts').css({'width':'100%' , 'height':'220px'});
        $.plot("#sales-charts", [
            { label: "Domains", data: d1 },
            { label: "Hosting", data: d2 },
            { label: "Services", data: d3 }
        ], {
            hoverable: true,
            shadowSize: 0,
            series: {
                lines: { show: true },
                points: { show: true }
            },
            xaxis: {
                tickLength: 0
            },
            yaxis: {
                ticks: 10,
                min: -2,
                max: 2,
                tickDecimals: 3
            },
            grid: {
                backgroundColor: { colors: [ "#fff", "#fff" ] },
                borderWidth: 1,
                borderColor:'#555'
            }
        });


        $('#recent-box [data-rel="tooltip"]').tooltip({placement: tooltip_placement});
        function tooltip_placement(context, source) {
            var $source = $(source);
            var $parent = $source.closest('.tab-content')
            var off1 = $parent.offset();
            var w1 = $parent.width();

            var off2 = $source.offset();
            //var w2 = $source.width();

            if( parseInt(off2.left) < parseInt(off1.left) + parseInt(w1 / 2) ) return 'right';
            return 'left';
        }


        $('.dialogs,.comments').ace_scroll({
            size: 300
        });


        //Android's default browser somehow is confused when tapping on label which will lead to dragging the task
        //so disable dragging when clicking on label
        var agent = navigator.userAgent.toLowerCase();
        if(ace.vars['touch'] && ace.vars['android']) {
            $('#tasks').on('touchstart', function(e){
                var li = $(e.target).closest('#tasks li');
                if(li.length == 0)return;
                var label = li.find('label.inline').get(0);
                if(label == e.target || $.contains(label, e.target)) e.stopImmediatePropagation() ;
            });
        }

        $('#tasks').sortable({
                opacity:0.8,
                revert:true,
                forceHelperSize:true,
                placeholder: 'draggable-placeholder',
                forcePlaceholderSize:true,
                tolerance:'pointer',
                stop: function( event, ui ) {
                    //just for Chrome!!!! so that dropdowns on items don't appear below other items after being moved
                    $(ui.item).css('z-index', 'auto');
                }
            }
        );
        $('#tasks').disableSelection();
        $('#tasks input:checkbox').removeAttr('checked').on('click', function(){
            if(this.checked) $(this).closest('li').addClass('selected');
            else $(this).closest('li').removeClass('selected');
        });


        //show the dropdowns on top or bottom depending on window height and menu position
        $('#task-tab .dropdown-hover').on('mouseenter', function(e) {
            var offset = $(this).offset();

            var $w = $(window)
            if (offset.top > $w.scrollTop() + $w.innerHeight() - 100)
                $(this).addClass('dropup');
            else $(this).removeClass('dropup');
        });

    })
    let currentSlide = 0;
    const slides = document.querySelectorAll('.my-slide');

    function showSlide(index) {
        slides.forEach((slide, i) => {
            slide.classList.remove('active');
        });
        slides[index].classList.add('active');
    }

    function nextSlide() {
        currentSlide = (currentSlide + 1) % slides.length;
        showSlide(currentSlide);
    }

    setInterval(nextSlide, 3000); // Change slide every 3 seconds
</script>
</body>
</html>
