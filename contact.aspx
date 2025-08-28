<%@ Page Language="C#" AutoEventWireup="true" CodeFile="contact.aspx.cs" Inherits="contact" %>
<%@ Register Src="~/Includes/Navbar.ascx" TagName="UH1" TagPrefix="UH1" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact - Finzapp</title>
    <meta name="description" />
    <meta name="keywords" />

    <!-- SOCIAL MEDIA META -->
    <meta property="og:description" content="Finzapp" />
    <meta property="og:image" />
    <meta property="og:site_name" content="Finzapp" />
    <meta property="og:title" content="Finzapp" />
    <meta property="og:type" content="website" />
    <meta property="og:url" />

    <!-- TWITTER META -->
    <meta name="twitter:card" content="summary" />
    <meta name="twitter:site" content="@Finzapp" />
    <meta name="twitter:creator" content="@Finzapp" />
    <meta name="twitter:title" content="Finzapp" />
    <meta name="twitter:description" content="Finzapp" />
    <meta name="twitter:image" />

    <!-- FAVICON FILES -->
    <link href="images/fav-icon.png" rel="shortcut icon" />

    <!-- Canonical Tag -->
    <link rel="canonical" href="https://finzapp.com/contact.aspx" />

    <!-- CSS FILES -->
    <link rel="stylesheet" href="css-new/font-awesome.min.css">
    <link rel="stylesheet" href="css-new/bootstrap.min.css">
    <link rel="stylesheet" href="css-new/aos.css">
    <link rel="stylesheet" href="css-new/style.css">
   
    <link rel="stylesheet" href="css-new/animate.min.css">

    <link href="css-new/contact.css" rel="stylesheet" type="text/css" />


    <link rel="stylesheet" href="css-new/menu.css" />

    <link rel="stylesheet" href="css-new/mobile-menu.css">
    <script src="https://www.google.com/recaptcha/api.js" async defer></script>
    <style>
        .g-recaptcha {
            transform: scale(0.77);
            -webkit-transform: scale(0.77);
            transform-origin: 0 0;
            -webkit-transform-origin: 0 0;
        }

        .nopadbox .img-cont {
            width: 30px;
            margin-right: 18px;
        }

        .nopadbox h4 {
            font-size: 14px;
        }

        .nopadbox .img-cont img {
            width: 30px;
        }
    </style>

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

         <asp:ScriptManager runat="server"></asp:ScriptManager>
         <UH1:UH1 ID="header" runat="server" />

        <!--==== BANNER SECTION 
    ==============================-->
        <div class="inner-banner" data-aos="fade-in" data-aos-duration="2000" data-aos-once="true">
            <img src="images-new/ContactBanner.jpg">
            <div class="inner-banner-text">
                <h4>Contact</h4>
            </div>
        </div>
        <!--==== END: BANNER SECTION 
    ==============================-->

        <!--==== CONTACT SECTION 
    ==============================-->
        <div class="contact-section row mx-auto col-lg-10 col-sm-8">
            <div class="col-lg-7 contact-section_left" data-aos="fade-right" data-aos-duration="2000" data-aos-once="true">
                <h4>Reach out to us</h4>
                <h5>Feel free to ask for details</h5>
                <div class="floating-form row mx-0">
                    <div class="col-lg-12 px-0 mb-30">
                        <div class="floating-label">
                            <asp:TextBox ID="txtName" runat="server" CssClass="floating-input text-capitalize"
                                autocomplete="off" placeholder=" " ClientIDMode="Static"></asp:TextBox>
                            <label>Name <span class="req">*</span></label>
                        </div>
                        <span class="error">
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
                                ValidationGroup="val" Display="Dynamic" ControlToValidate="txtName"
                                ErrorMessage="Enter your name"></asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="regv" runat="server"
                                ControlToValidate="txtName" ValidationGroup="val"
                                ValidationExpression="^[a-zA-Z'.\s]{3,54}"
                                ErrorMessage="Enter your valid name" Display="Dynamic">
                            </asp:RegularExpressionValidator></span>
                        <!-- <span class="error">Enter your name</span> -->
                    </div>
                    <div class="col-lg-12 px-0 mb-30">
                        <div class="floating-label">
                            <asp:TextBox ID="txtMobileNo" runat="server" CssClass="floating-input" MaxLength="10"
                                autocomplete="off" placeholder=" " ClientIDMode="Static"></asp:TextBox>
                            <label>Mobile Number <span class="req">*</span></label>
                        </div>
                        <span class="error">
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server"
                                ValidationGroup="val" Display="Dynamic"
                                ControlToValidate="txtMobileNo" ErrorMessage="Enter your mobile number">
                            </asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="RegularExpressionValidator4" runat="server"
                                ControlToValidate="txtMobileNo" ValidationGroup="val"
                                ValidationExpression="^(?![0-5])\d{10}$"
                                ErrorMessage="Enter your valid mobile no" Display="Dynamic">
                            </asp:RegularExpressionValidator>
                        </span>
                        <!-- <span class="error">Enter your mobile number</span> -->
                    </div>
                    <div class="col-lg-12 px-0 mb-30">
                        <div class="floating-label">
                            <asp:TextBox ID="txtEmailId" runat="server" CssClass="floating-input"
                                autocomplete="off" placeholder=" " ClientIDMode="Static"></asp:TextBox>
                            <label>Email Id <span class="req">*</span></label>
                        </div>
                        <span class="error">
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server"
                                ValidationGroup="val" Display="Dynamic"
                                ControlToValidate="txtEmailId" ErrorMessage="Enter your email id">
                            </asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="RegularExpressionValidator2"
                                runat="server" ValidationGroup="val" Display="Dynamic" SetFocusOnError="true"
                                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                                ControlToValidate="txtEmailId"
                                ErrorMessage="Enter valid email id">
                            </asp:RegularExpressionValidator></span>
                        <!-- <span class="error">Enter your email id</span> -->
                    </div>

                    <div class="col-md-6 px-0 pr-md-2 mb-30">
                        <div class="floating-label">
                            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                <ContentTemplate>
                                    <asp:DropDownList ID="ddlstate" OnSelectedIndexChanged="ddlstate_SelectedIndexChanged" AutoPostBack="true" runat="server"
                                        CssClass="floating-input">
                                        <asp:ListItem Value="">Select State</asp:ListItem>
                                    </asp:DropDownList>
                                </ContentTemplate>
                                <Triggers>
                                    <asp:AsyncPostBackTrigger ControlID="ddlstate" EventName="SelectedIndexChanged" />
                                </Triggers>

                            </asp:UpdatePanel>
                            <label style="top:-18px;">State <span class="req">*</span></label>
                        </div>
                        <span class="error err-msg small">
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator11"
                                SetFocusOnError="true" runat="server"
                                CssClass="error err-msg small" ErrorMessage="Select state"
                                Display="Dynamic" InitialValue="" ControlToValidate="ddlstate"
                                ValidationGroup="val">
                            </asp:RequiredFieldValidator>
                        </span>
                    </div>
                    <div class="col-md-6 px-0 pl-md-2 mb-30">
                        <div class="floating-label">
                            <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                <ContentTemplate>
                                    <asp:DropDownList ID="ddlCity" runat="server"
                                        CssClass="floating-input">
                                        <asp:ListItem Value="">Select City</asp:ListItem>
                                    </asp:DropDownList>
                                </ContentTemplate>
                                <Triggers>
                                    <asp:AsyncPostBackTrigger ControlID="ddlCity" EventName="SelectedIndexChanged" />
                                    <asp:AsyncPostBackTrigger ControlID="ddlstate" EventName="SelectedIndexChanged" />
                                </Triggers>
                            </asp:UpdatePanel>
                            <label style="top:-18px;">City<sup class="req">*</sup></label>
                        </div>


                        <span class="error err-msg small">
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator8"
                                SetFocusOnError="true" runat="server"
                                CssClass="error err-msg small" ErrorMessage="Select city"
                                Display="Dynamic" InitialValue="" ControlToValidate="ddlCity"
                                ValidationGroup="val">
                            </asp:RequiredFieldValidator>
                        </span>
                    </div>


                    <div class="col-lg-12 px-0 mb-30">
                        <div class="floating-label">
                            <asp:TextBox ID="txtMessage" runat="server" CssClass="floating-input text-capitalize"
                                autocomplete="off" placeholder=" " ClientIDMode="Static"></asp:TextBox>
                            <label>Message</label>
                        </div>
                    </div>

                    <div class="col-lg-8 px-0 mb-30">
                        <label class="col-lg-12 px-0 text-left f-14" style="position: unset; font-size: 12px; color: #1E1B1BD1;">Verify the captcha below <span class="req">*</span></label>
                        <div class="col-lg-12 d-flex justify-content-between pl-0">
                            <div class="g-recaptcha" data-sitekey='6LfiUWcqAAAAABtK8HkbkY5bm2NAGuyMoml9mPCp' data-callback="recaptchaVerified"></div>

                        </div>
                        <span class="Error-msg error" id="captchaError" style="display: none; margin-top: -11px;">Verify captcha</span>
                        <!-- <span class="error">Please verify the captcha</span> -->
                    </div>
                    <div class="col-lg-4 px-0 d-flex justify-content-end align-self-center">
                        <asp:Button ID="btnSubmit" Text="Submit" CssClass="submit-btn" runat="server" OnClick="btnSubmit_Click" OnClientClick=" if (validateEnqPage()) { this.value='Please wait..';this.style.display='none';getElementById('EnqbWait').style.display = '';return true; } else { return false;}" />
                        <input type="button" class="submit-btn" id="EnqbWait" value="Please wait ..." disabled="disabled" style="display: none; width: 150px" />
                    </div>
                </div>
            </div>
            <div class="col-lg-5 contact-section_right">
                <h4 data-aos="fade-left" data-aos-duration="2000" data-aos-once="true"><span>Get in</span> Touch</h4>
                <p data-aos="fade-left" data-aos-duration="2000" data-aos-once="true">
                    You are welcome with more ways to connect and get in touch - Check it out!
                </p>
                <ul data-aos="fade-left" data-aos-duration="3000" data-aos-once="true">
                    <li>
                        <div class="icons-circle"><i class="fa fa-map-marker"></i></div>
                        <p>
                            Panobiz Business Technologies Pvt Ltd </br>
                        Springfield Apartments, Balaraman Street,</br>
                        Adyar, Chennai, Tamil Nadu – 600 020.
                        </p>
                    </li>
                    <li>
                        <div class="icons-circle"><i class="fa fa-phone"></i></div>
                        <div class="ph-no">
                            <a href="tel:9043033604">+91 90430 33604</a>
                            &nbsp;|&nbsp; <a href="tel:9043033603">90430 33603</a>
                        </div>
                    </li>
                    <li>
                        <div class="icons-circle"><i class="fa fa-envelope"></i></div>
                        <div class="ph-no">
                            <a href="mailto:finzapp@panobiz.in">finzapp@panobiz.in</a>
                        </div>
                    </li>
                </ul>
            </div>
        </div>
        <!--==== END: CONTACT SECTION 
    ==============================-->
        <div id="thankyou" class="overlay-popup-bg" runat="server">
            <div class="popup">
                <a class="close" id="closethankyou">×</a>
                <div class="content font-weight-bold my-30">
                    <img src="images-new/check-mark.png">
                    <h3>Enquiry submitted successfully.</h3>
                </div>
            </div>
        </div>

        <footer>
            <div class="col-lg-11 row mx-auto">
                <div class="col-lg-4 col-sm-6 text-sm-left text-center">
                    <span>©</span>
                    <script type="text/javascript">
                        var today = new Date()
                        var year = today.getFullYear()
                        document.write(year)
                    </script>
                    Panobiz Business Technologies Pvt. Ltd.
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
                            style="position: absolute; right: 15px; outline: none;">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <span class="aboutUsHead-line ml-0"
                        style="margin: auto !important; height: 1px; width: 50px;"></span>
                    <div class="modal-body text-center mb-3">
                        <p>
                            All the information on this website - http://www.finzapp.com/ - is published in good
                    faith and for general information purpose only. Finzapp does not make any warranties
                    about the completeness, reliability and accuracy of this information. Any action you
                    take upon the information you find on this website (Finzapp), is strictly at your own
                    risk. Finzapp will not be liable for any losses and/or damages in connection with the
                    use of our website.
                        </p>

                        <p>By using our website, you hereby consent to our disclaimer and agree to its terms.</p>


                        <p>
                            Should we update, amend or make any changes to this document, those changes will be
                    prominently posted here.
                        </p>
                    </div>
                </div>
            </div>
        </div>


    </form>
    <!-- JS FILES -->

    <script src="js-new/jquery.min.js"></script>
    <script src="js-new/popper.min.js"></script>
    <script src="js-new/bootstrap.min.js"></script>
    <script src="js-new/aos.js"></script>
    <script src="js-new/jquery.js"></script>

    <script src="https://code.jquery.com/jquery-1.12.4.js"></script>
    <script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>

    <script>  AOS.init();</script>

    <script>
        $(document).ready(function () {
            $(".successPopup").click(function () {
                $("#thankyou").css("display", "block");
            });
            $("#closethankyou").click(function () {
                $("#thankyou").css("display", "none");
            });
        });

        $(document).ready(function ()
        {

            if (window.location.hash == "#apply-now") {

                $('html, body').animate({

                    scrollTop: $("#apply-now").offset().top

                }, 1000);

            }

        });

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
    </script>
    <script>
        function recaptchaVerified() {
            var errorMessage = document.getElementById('captchaError');
            errorMessage.style.display = 'none';  // Hide the error message
        }
        function validateEnqPage() {
            var flag1 = window.Page_ClientValidate('val');

            var response = grecaptcha.getResponse();
            var errorMessage = document.getElementById('captchaError');

            if (response.length === 0) {
                // alert('length ok');
                // reCAPTCHA not verified, show error message
                flag1 = false;
                errorMessage.style.display = 'block';  // Show the error message

            } else {
                // reCAPTCHA verified, hide error message if it's showing
                errorMessage.style.display = 'none';
            }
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
        function validateName1(e) {
            var keyCode = e.keyCode || e.which;
            var emailReg = /^[a-zA-Z\s.]+$/;
            var isValid = emailReg.test(String.fromCharCode(keyCode));
            return isValid;
        }
    
        $(document).ready(function () {
            
            $('[id^=txtEnqAnswer]').keypress(validateNumber1);
            $('[id^=txtName').keypress(validateName1);
            $('[id^=txtMobileNo]').keypress(validateNumber1);
        });
    </script>
</body>
</html>
