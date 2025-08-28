<%@ Page Language="C#" AutoEventWireup="true" CodeFile="thankyou-new.aspx.cs" Inherits="thankyou_new" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
     <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title>Finzapp</title>
    <meta name="description" content="">
    <meta name="keywords" content="">

    <!-- SOCIAL MEDIA META -->
    <meta property="og:description" content="Finzapp">
    <meta property="og:image" content="">
    <meta property="og:site_name" content="Finzapp">
    <meta property="og:title" content="Finzapp">
    <meta property="og:type" content="website">
    <meta property="og:url" content="">

    <!-- TWITTER META -->
    <meta name="twitter:card" content="summary">
    <meta name="twitter:site" content="@Finzapp">
    <meta name="twitter:creator" content="@Finzapp">
    <meta name="twitter:title" content="Finzapp">
    <meta name="twitter:description" content="Finzapp">
    <meta name="twitter:image" content="">

    <!-- FAVICON FILES -->
    <link href="images/fav-icon.png" rel="shortcut icon">

    <!-- CSS FILES -->
    <link rel="stylesheet" href="css-new/font-awesome.min.css">
    <link rel="stylesheet" href="css-new/bootstrap.min.css">
    <link rel="stylesheet" href="css-new/aos.css">
    <link rel="stylesheet" href="css-new/style.css">
    <link rel="stylesheet" href="css-new/animate.min.css">

    <link rel="stylesheet" href="css-new/apply-now.css">

    <link rel="stylesheet" href="css-new//mobile-menu.css">

    <!-- Global site tag (gtag.js) - Google Analytics -->
<script async src="https://www.googletagmanager.com/gtag/js?id=G-98TVN3S4X2"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());

  gtag('config', 'G-98TVN3S4X2');
</script>
</head>
<body>
    <form id="form1" runat="server">
          <!--==== FORM SECTION 
    ==============================-->
    <div class="row mx-0 col-lg-12 px-0 mb-5">
        <div class="col-lg-6 form_left px-0" data-aos="fade-right" data-aos-duration="2000" data-aos-once="true">
            <img src="images-new/apply/form-left.png">
            <div class="menu-section">
                <div class="menu-logo animatable fadeInLeft" style="animation-delay: .5s">
                    <a href="http://www.finzapp.com/"><img src="images-new/logo.png"></a>
                </div>
                <!-- <ul class="breadcrumbs">
                    <li><a href="index-new.aspx"><i class="fa fa-home"></i> Home</a></li> <li>Apply Now</li>
                </ul> -->
            </div>
            <div class="banner-cont animatable fadeIn" style="animation-delay: .5s">
                <h4>Financial Support For Your <span>Business Growth</span></h4>
            </div>
            <div class="menu-bar-icon" onclick="openNav()">
                <img src="images-new/menu.png" class=" animatable fadeIn" style="animation-delay: .5s">
            </div>
            <div id="mySidenav" class="sidenav">
                <a href="javascript:void(0)" class="closebtn" onclick="closeNav()">&times;</a>
                <ul class="navbar-nav mx-auto headerMenu cl-effect-21">
                    <li class="nav-item  px-2">
                        <a class="nav-link px-3 py-1 " href="http://www.finzapp.com/">Home</a>
                    </li>
                    <li class="nav-item  px-2">
                        <a class="nav-link px-3 py-1  " href="index.aspx#loans">Loans</a>
                    </li>
                    <li class="nav-item  px-2">
                        <a class="nav-link px-3 py-1 " href="partner-with-us.aspx">Partner With Us</a>
                    </li>
                    <li class="nav-item  px-2">
                        <a class="nav-link px-3 py-1 " href="jobs.aspx">Jobs</a>
                    </li>
                    <li class="nav-item  px-2">
                        <a class="nav-link px-3 py-1 " href="contact.aspx">Contact</a>
                    </li>
                 
                </ul>
            </div>
        </div>
        <div class="col-lg-6 form_right px-0" data-aos="fade-left" data-aos-duration="2000" data-aos-once="true">
            <div class="title-sec animatable fadeInUp" style="animation-delay: .5s">
                <div class="circle-check">
                    <img src="images-new/apply/tick.png">
                </div>
                <div class="form_right-title">
                    <h4>Thank you for your details!</h4>
                    <p>We will contact you shortly</p>
                </div>
            </div>
            <div class="thankyou-content animatable fadeInUp" style="animation-delay: .5s">
                <h4>At Finzapp, we are focussed on meeting customer needs for all deserving customers.</h4>
                <hr>
                <h4>
                    For any queries, please write to us at
                    <a href="mailto:finzapp@panobiz.in">finzapp@panobiz.in</a>
                </h4>
                <hr>
                <h5>Stay Connected </h5>
                <ul>
                    <li><a href="#" target="_blank"><img src="images-new/apply/facebook.png"></a></li>
                    <li><a href="#" target="_blank"><img src="images-new/apply/instagram.png"></a></li>
                    <li><a href="#" target="_blank"><img src="images-new/apply/linkedin.png"></a></li>
                </ul>
            </div>
        </div>

    </div>
    <!--==== END: FORM SECTION 
    ==============================-->
    



    <!--==== FOOTER SECTION 
    ==============================-->
    <footer>
        <div class="col-lg-12 row mx-0">
            <div class="col-lg-4 col-sm-6 text-sm-left text-center">
                <span>©</span>
                <script type="text/javascript">
                    var today = new Date()
                    var year = today.getFullYear()
                    document.write(year)
                </script> | Panobiz Business Technologies Pvt. Ltd.
            </div>
            <div class="col-lg-4 col-sm-3 text-center py-sm-0 py-1">
                <a href="#" class="text-decoration-none" data-toggle="modal" data-target="#disclaimerModal">Disclaimer | Privacy</a> 
            </div>
            <div class="col-lg-4 col-sm-3 text-sm-right text-center">
                <a href="http://duffldigital.com/" target="_blank" style="letter-spacing: 1.5px;">Duffl Digital</a>
            </div>
        </div>
    </footer>
    <!--==== END: FOOTER SECTION 
    ==============================-->

    <!-- Modal -->
    <div class="modal fade" id="disclaimerModal" tabindex="-1" aria-labelledby="disclaimerModalLabel"
        aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header border-0 pb-0">
                    <h5 class="modal-title w-100 text-center" id="disclaimerModalLabel">Disclaimer</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"
                        style="position: absolute;right: 15px; outline: none;">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <span class="aboutUsHead-line ml-0"
                    style="margin: auto !important;height: 1px;width: 50px;"></span>
                <div class="modal-body text-center mb-3">
                    <p>All the information on this website - http://www.finzapp.com/ - is published in good
                        faith and for general information purpose only. Finzapp does not make any warranties
                        about the completeness, reliability and accuracy of this information. Any action you
                        take upon the information you find on this website (Finzapp), is strictly at your own
                        risk. Finzapp will not be liable for any losses and/or damages in connection with the
                        use of our website.</p>



                    <p>By using our website, you hereby consent to our disclaimer and agree to its terms.</p>


                    <p>Should we update, amend or make any changes to this document, those changes will be
                        prominently posted here.</p>
                </div>
            </div>
        </div>
    </div>
    <!-- JS FILES -->
    </form>
    
    <script src="js-new/jquery.min.js"></script>
    <script src="js-new/popper.min.js"></script>
    <script src="js-new/bootstrap.min.js"></script>
    <script src="js-new/aos.js"></script>
    <script src="js-new/jquery.js"></script>
    <script src="https://code.jquery.com/jquery-1.11.3.js"></script>
    <script>  AOS.init();</script>
    <script>
        //sidemenu bar
        function openNav() {
            document.getElementById("mySidenav").style.width = "260px";
            $(".form_right").css("z-index", "-1");
        }

        function closeNav() {
            document.getElementById("mySidenav").style.width = "0";
            $(".form_right").css("z-index", "1");
        }
        $(document).ready(function () {
            $("#mySidenav a").click(function () {
                $("#mySidenav").css("width", "0");
            });
            $(".menu-bar-icon img").hover(function () {
                $("#mySidenav").css("width", "260px");
            });
        });
    </script>
   <script>
    jQuery(function ($) {
        // Function which adds the 'animated' class to any '.animatable' in view
        var doAnimations = function () {
            // Calc current offset and get all animatables
            var offset = $(window).scrollTop() + $(window).height(),
                $animatables = $('.animatable');
            // Unbind scroll handler if we have no animatables
            if ($animatables.length == 0) {
                $(window).off('scroll', doAnimations);
            }
            // Check all animatables and animate them if necessary
            $animatables.each(function (i) {
                var $animatable = $(this);
                if (($animatable.offset().top + $animatable.height() - 20) < offset) {
                    $animatable.removeClass('animatable').addClass('animated');
                }
            });
        };
        // Hook doAnimations on scroll, and trigger a scroll
        $(window).on('scroll', doAnimations);
        $(window).trigger('scroll');
    });

    $(document).ready(function(){
            if (window.location.hash == "#loans") {
            $('html, body').animate({
                scrollTop: $("#loans").offset().top
            }, 1000);
            }
        });
</script>
</body>
</html>
