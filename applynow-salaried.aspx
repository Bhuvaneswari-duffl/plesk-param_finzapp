<%@ Page Language="C#" AutoEventWireup="true" CodeFile="applynow-salaried.aspx.cs" Inherits="applynow_salaried" %>
<%@ Register Src="~/Includes/Navbar.ascx" TagName="UH1" TagPrefix="UH1" %>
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
    <link rel="stylesheet" href="css-new/menu.css" />
    <link rel="stylesheet" href="css-new/mobile-menu.css">
    <link rel="stylesheet" href="css-new/newversion-formpage.css">

    <!-- Global site tag (gtag.js) - Google Analytics -->
 
    <!-- Google tag (gtag.js) -->
<script async src="https://www.googletagmanager.com/gtag/js?id=G-C2ETBPFG4R"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());

  gtag('config', 'G-C2ETBPFG4R');
</script>
</head>
<body>
    <form id="form1" runat="server">
        <UH1:UH1 ID="header" runat="server" />
        <!--==== FORM SECTION 
    ==============================-->
        <div class=" fbg-container pt-5  pb-5">

            <div class=" form-section basic_det" data-aos="fade-left" data-aos-duration="2000" data-aos-once="true">
                <div class="form-box">
                    <div class="form-box-inner">


                        <div class="title-sec">
                            <!-- <div class="circle-check animatable fadeInUp" style="animation-delay: .5s">
                    <img src="images-new/apply/tick.png">
                </div> -->
                            <div class="form_right-title animatable fadeInUp" style="animation-delay: .5s">
                                <h4>Thank you for your details!</h4>
                                <p>Few basic details please...</p>
                            </div>
                        </div>
                        <div class="floating-form">
                            <div class="col-lg-12 px-0 mb-30">
                                <div class="floating-label">
                                    <asp:TextBox ID="txtEmpCompanyName" runat="server" CssClass="floating-input input1  text-capitalize"
                                        autocomplete="off" placeholder=" " ClientIDMode="Static">
                                    </asp:TextBox>

                                    <label class="label1">Name of Company Employed</label>
                                </div>
                                <span class="error">
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
                                        ValidationGroup="val" Display="Dynamic" ControlToValidate="txtEmpCompanyName"
                                        ErrorMessage="Enter name of company employed">
                                    </asp:RequiredFieldValidator>
                                </span>
                                <!-- <span class="error">Enter name of company employed</span> -->
                            </div>
                            <div class="col-lg-12 px-0 mb-30">
                                <div class="floating-label">
                                    <asp:DropDownList ID="ddlcompanyType" runat="server" CssClass="floating-select input2" OnClick="this.setAttribute('value', this.value);" value="">
                                        <asp:ListItem Value=""></asp:ListItem>
                                        <asp:ListItem Value="Partnership">Partnership</asp:ListItem>
                                        <asp:ListItem Value="Pvt. Ltd.">Pvt. Ltd.</asp:ListItem>
                                        <asp:ListItem Value="Public Ltd.">Public Ltd.</asp:ListItem>
                                        <asp:ListItem Value="Others">Others</asp:ListItem>
                                    </asp:DropDownList>

                                    <label class="label2">Type of company</label>
                                </div>
                                <span class="error">
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
                                        ValidationGroup="val" Display="Dynamic" InitialValue=""
                                        ControlToValidate="ddlcompanyType" ErrorMessage="Select type of company">
                                    </asp:RequiredFieldValidator>
                                </span>
                                <!-- <span class="error">Select type of company</span> -->
                            </div>
                            <div class="col-lg-12 px-0 mb-30">
                                <div class="floating-label">
                                    <asp:TextBox ID="txtGrossSalary" runat="server" CssClass="floating-input input3"
                                        autocomplete="off" placeholder=" " MaxLength="10" ClientIDMode="Static">
                                    </asp:TextBox>

                                    <label class="label3">Gross Salary per month <span>(&#8377;)</span></label>
                                </div>
                                <span class="error">
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server"
                                        ValidationGroup="val" Display="Dynamic"
                                        ControlToValidate="txtGrossSalary" ErrorMessage="Enter gross salary per month">
                                    </asp:RequiredFieldValidator>
                                </span>
                                <!-- <span class="error">Enter gross salary per month</span>  -->
                            </div>
                            <div class="col-lg-12 px-0 mb-30">
                                <div class="floating-label">
                                    <asp:TextBox ID="txtNetSalary" MaxLength="10" runat="server" CssClass="floating-input input4"
                                        autocomplete="off" placeholder=" " ClientIDMode="Static">
                                    </asp:TextBox>

                                    <label class="label4">Net Salary per month <span>(&#8377;)</span></label>
                                </div>
                                <span class="error">
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server"
                                        ValidationGroup="val" Display="Dynamic"
                                        ControlToValidate="txtNetSalary" ErrorMessage="Enter net salary per month">
                                    </asp:RequiredFieldValidator>
                                </span>
                                <!-- <span class="error">Enter net salary per month</span>  -->
                            </div>
                            <div class="col-lg-12 px-0 mb-30">
                                <div class="floating-label">
                                    <asp:TextBox ID="txtNoOfYears" runat="server" CssClass="floating-input input5" MaxLength="3"
                                        autocomplete="off" placeholder=" " ClientIDMode="Static">
                                    </asp:TextBox>                             
                                    <label class="label5">No of years in the company</label>
                                </div>
                                <span class="error">
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server"
                                        ValidationGroup="val" Display="Dynamic"
                                        ControlToValidate="txtNoOfYears" ErrorMessage="Enter no. of years in the company">
                                    </asp:RequiredFieldValidator>
                                </span>
                                <!-- <span class="error">Enter no. of years in the company</span>   -->
                            </div>
                            <div class="col-lg-12 px-0 mb-30">
                                <div class="floating-label">
                                    <asp:TextBox ID="txtworkexperience" runat="server" CssClass="floating-input input6" MaxLength="3"
                                        autocomplete="off" placeholder=" " ClientIDMode="Static">
                                    </asp:TextBox>

                                    <label class="label6">Total work experience (in yrs)</label>
                                </div>
                                <span class="error">
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server"
                                        ValidationGroup="val" Display="Dynamic"
                                        ControlToValidate="txtworkexperience" ErrorMessage="Enter total work experience">
                                    </asp:RequiredFieldValidator>
                                </span>
                                <!-- <span class="error">Enter total work experience</span>   -->
                            </div>
                           <!-- <div class="col-lg-12 px-0 mb-30">
                                <div class="floating-label">
                                    <asp:TextBox ID="txtProduct" runat="server" CssClass="floating-input input7" 
                                        autocomplete="off" placeholder=" " ClientIDMode="Static">
                                    </asp:TextBox>


                                    <label class="label7">Product</label>
                                </div>

                            </div>  -->

                            <div class="col-lg-12 px-0 mb-30">
                                <div class="floating-label">
                                    <asp:DropDownList ID="ddlResidence" runat="server" CssClass="floating-select input9" OnClick="this.setAttribute('value', this.value);" value="">
                                        <asp:ListItem Value=""></asp:ListItem>
                                        <asp:ListItem Value="Own House">Own House</asp:ListItem>
                                        <asp:ListItem Value="Rented">Rented</asp:ListItem>

                                    </asp:DropDownList>

                                    <label class="label9">Residence</label>
                                </div>
                                <span class="error">
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server"
                                        ValidationGroup="val" Display="Dynamic" InitialValue=""
                                        ControlToValidate="ddlResidence" ErrorMessage="Select residence">
                                    </asp:RequiredFieldValidator>
                                </span>
                                <!-- <span class="error">Select residence</span> -->
                            </div>
                            <div class="col-lg-12 px-0 pb-3 d-flex justify-content-between">
                                <asp:Button ID="btnSubmit" Text="Submit" CssClass="submit-btn mr-2" runat="server" OnClick="btnSubmit_Click" OnClientClick=" if (validateEnqPage()) { this.value='Please wait..';this.style.display='none';getElementById('EnqbWait').style.display = '';return true; } else { return false;}" />
                                <input type="button" class="submit-btn mr-2" id="EnqbWait" value="Please wait ..." disabled="disabled" style="display: none; width: 150px" />
                                <asp:Button ID="btnSkip" Text="Skip" CssClass=" skip-btn" runat="server" OnClick="btnSkip_Click" />

                            </div>
                        </div>
                    </div>
                </div>
            </div>

        </div>
        <!--==== END: FORM SECTION 
    ==============================-->


    <footer>
        <div class="col-lg-11 row mx-auto">
            <div class="col-lg-4 col-sm-6 text-sm-left text-center">
                <span>©</span>
                <script type="text/javascript">
                    var today = new Date()
                    var year = today.getFullYear()
                    document.write(year)
                </script> Panobiz Business Technologies Pvt. Ltd.
            </div>
            <div class="col-lg-4 col-sm-3 text-center py-sm-0 py-1">
                <a href="#" class="text-decoration-none disclaimer-text" data-toggle="modal" data-target="#disclaimerModal">Disclaimer | Privacy</a>
            </div>
            <div class="col-lg-4 col-sm-3 text-sm-right text-center">
                <a href="http://duffldigital.com/" target="_blank" class="text-uppercase">Duffl
                    Digital</a>
            </div>
        </div>
    </footer>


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
                }

                function closeNav() {
                    document.getElementById("mySidenav").style.width = "0";
                }
                $(document).ready(function () {
                    $("#mySidenav a").click(function () {
                        $("#mySidenav").css("width", "0");
                    });
                });

        $(".turnOver-fst").click(function () {
            $(".blinking-cursor").css("display", "none");
        });
    </script>
    <script>
        $('.floating-label .input1').focus(function () {
            $('.label1').addClass('active');
        }).blur(function () {
            $('.label1').removeClass('active');
        });

        $('.floating-label .input2').focus(function () {
            $('.label2').addClass('active');
        }).blur(function () {
            $('.label2').removeClass('active');
        });

        $('.floating-label .input3').focus(function () {
            $('.label3').addClass('active');
        }).blur(function () {
            $('.label3').removeClass('active');
        });

        $('.floating-label .input4').focus(function () {
            $('.label4').addClass('active');
        }).blur(function () {
            $('.label4').removeClass('active');
        });

        $('.floating-label .input5').focus(function () {
            $('.label5').addClass('active');
        }).blur(function () {
            $('.label5').removeClass('active');
        });

        $('.floating-label .input6').focus(function () {
            $('.label6').addClass('active');
        }).blur(function () {
            $('.label6').removeClass('active');
        });

        $('.floating-label .input7').focus(function () {
            $('.label7').addClass('active');
        }).blur(function () {
            $('.label7').removeClass('active');
        });

        $('.floating-label .input8').focus(function () {
            $('.label8').addClass('active');
        }).blur(function () {
            $('.label8').removeClass('active');
        });

        $('.floating-label .input9').focus(function () {
            $('.label9').addClass('active');
        }).blur(function () {
            $('.label9').removeClass('active');
        });


    </script>
    <script>
        $(document).ready(function () {
            $(".btnNext1").click(function () {
                $(".turn_over").css("display", "block");
                $(".basic_det").css("display", "none");
            });
        });
    </script>
    <script>
        // Add the following code if you want the name of the file appear on select
        $(".custom-file-input").on("change", function () {
            var fileName = $(this).val().split("\\").pop();
            $(this).siblings(".custom-file-label").addClass("selected").html(fileName);
        });
        // $(".custom-file-label1.selected").click(function(){
        //     $("#customFile1").val(null);
        // });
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

        $(document).ready(function () {
            if (window.location.hash == "#loans") {
                $('html, body').animate({
                    scrollTop: $("#loans").offset().top
                }, 1000);
            }
        });



        function validateEnqPage() {
            var flag1 = window.Page_ClientValidate('val');
            return flag1;
        }
        function validateNumber1(event) {

            var key = window.event ? event.keyCode : event.which;

            if (event.keyCode == 8 || event.keyCode == 46
                || event.keyCode == 37 || event.keyCode == 39) {
                return true;
            }
            else if (key < 48 || key > 57) {
                return false;
            }
            else return true;
        };
        $(document).ready(function () {

            $('[id^=txtGrossSalary]').keypress(validateNumber1);
            $('[id^=txtNetSalary').keypress(validateNumber1);
            $('[id^=txtNoOfYears').keypress(validateNumber1);
            $('[id^=txtworkexperience]').keypress(validateNumber1);
            $('[id^=txtLoanAmtreq]').keypress(validateNumber1);
        });
    </script>

</body>
</html>
