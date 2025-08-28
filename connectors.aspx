<%@ Page Language="C#" AutoEventWireup="true" CodeFile="connectors.aspx.cs" Inherits="events" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Connectors -  Finzapp</title>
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
    <link rel="canonical" href="https://finzapp.com/connectors.aspx" />

    <!-- CSS FILES -->
    <link rel="stylesheet" href="css-new/font-awesome.min.css">
    <link rel="stylesheet" href="css-new/bootstrap-v5.min.css">
    <link rel="stylesheet" href="css-new/aos.css">
    <link rel="stylesheet" href="css-new/style.css">
    <link rel="stylesheet" href="css-new/animate.min.css">

    <link rel="stylesheet" href="css-new/new.css">
    <link rel="stylesheet" href="css-new/menu.css" />
    <link rel="stylesheet" href="css-new/mobile-menu.css">
    <link rel="stylesheet" href="css-new/connectors.css">

    <script src="https://www.google.com/recaptcha/api.js" async defer></script>
    <style>
        .g-recaptcha {
            transform: scale(0.65);
            -webkit-transform: scale(0.77);
            transform-origin: 0 0;
            -webkit-transform-origin: 0 0;
        }

        .btn-close:focus, .btn-close:hover {
            outline: 0;
            box-shadow: none;
        }
        .po-arrow-icon{
            color: #000;
        }
        .nopadbox .img-cont {width: 30px; 
    margin-right: 18px;
}
.nopadbox h4 { 
    font-size: 14px;}
.nopadbox .img-cont img{width: 30px; }
.menu-list{
    position: relative;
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

<body style="overflow-x: hidden;">

    <header class="row mx-0">
        <div class="col-xl-2 col-sm-5 col-6 align-self-center">
            <div class="logo">
                <a href="http://www.finzapp.com/">
                    <img src="images-new/logo.png"></a>
            </div>
        </div>
        <div class="col-lg-10 col-sm-10 menu-list ">
            <ul class="mr-auto">
                <li class="https://finzapp.com/"><a href="http://www.finzapp.com/">Home</a></li>
                <li>
                    <a href="index.aspx#loans">Loans
                        <img src="images-new/down-arrow.png"></a>
                    <div class="inner-sub">
                        <div class="d-single-sec row mx-0">
                            <div class="col-lg-4 col-sm-6 d-single-sec-list">
                                <a class="nopadbox" href="http://www.finzapp.com/#apply-now">
                                    <div class="img-cont text-center">
                                        <img src="images-new/loan-icons/2.png">
                                    </div>
                                    <div class="text-cont">
                                        <h4>Home Loan</h4>

                                    </div>
                                </a>
                            </div>
                            <div class="col-lg-4 col-sm-6 d-single-sec-list">
                                <a class="nopadbox" href="http://www.finzapp.com/#apply-now">
                                    <div class="img-cont text-center">
                                        <img src="images-new/loan-icons/3.png">
                                    </div>
                                    <div class="text-cont">
                                        <h4>Loan Against Property</h4>

                                    </div>
                                </a>
                            </div>
                            <div class="col-lg-4 col-sm-6 d-single-sec-list">
                                <a class="nopadbox" href="http://www.finzapp.com/#apply-now">
                                    <div class="img-cont text-center">
                                        <img src="images-new/loan-icons/4.png">
                                    </div>
                                    <div class="text-cont">
                                        <h4>Bank Overdraft / Cash Credit</h4>

                                    </div>
                                </a>
                            </div>
                            <div class="col-lg-4 col-sm-6 d-single-sec-list">
                                <a class="nopadbox" href="http://www.finzapp.com/#apply-now">
                                    <div class="img-cont text-center">
                                        <img src="images-new/loan-icons/5.png">
                                    </div>
                                    <div class="text-cont">
                                        <h4>Term Loan</h4>

                                    </div>
                                </a>
                            </div>
                            <div class="col-lg-4 col-sm-6 d-single-sec-list d-none">
                                <a class="nopadbox" href="http://www.finzapp.com/#apply-now">
                                    <div class="img-cont text-center">
                                        <img src="images-new/loan-icons/1.png">
                                    </div>
                                    <div class="text-cont">
                                        <h4>Business Loan</h4>

                                    </div>
                                </a>
                            </div>
                            <div class="col-lg-4 col-sm-6 d-single-sec-list align-self-center">
                                <a href="http://www.finzapp.com/#apply-now">
                                    <div class="apply-now-btn">
                                        Apply Now
                                    </div>
                                </a>
                            </div>
                        </div>
                    </div>
                </li>
                <!-- <li><a href="partner-with-us.aspx">Partner With Us</a></li> -->
                <li><a href="connectors.aspx" class="active">connectors</a></li>
                <li><a href="jobs.aspx">Jobs</a></li>
                <li><a href="emicalculator.html">EMI Calculator</a></li>
                <!-- <li><a href="faq.html">FAQ</a></li> -->
                <li><a href="contact.aspx">Contact</a></li>
                <div class="d-flex align-items-center">
                    <a href="#" class="">
                        <img src="images-new/index/binstagram.svg"></a>
                    <a href="#" class="mx-3">
                        <img src="images-new/index/bfacebook.svg"></a>
                    <a href="#">
                        <img src="images-new/index/blinkedin.svg"></a>
                </div>

                <!-- <div class="phone-number menu_list">
            <a href="tel:9043033604">
                <img src="images-new/phone.png">
                <span>+91 90430 33604</span>
            </a>
        </div> -->

            </ul>
        </div>
        <div class="menu-bar-icon col  " onclick="openNav()">
            <img src="images-new/menu.png" class="ml-auto">
        </div>
        <div id="mySidenav" class="sidenav">
            <a href="javascript:void(0)" class="closebtn" onclick="closeNav()">&times;</a>
            <ul class="navbar-nav mx-auto headerMenu cl-effect-21">
                <li class="nav-item  px-2">
                    <a class="nav-link px-3 py-1 " href="http://www.finzapp.com/">Home</a>
                </li>
                <li class="nav-item  px-2">
                    <a class="nav-link px-3 py-1  " href="http://www.finzapp.com/#apply-now">Loans</a>
                </li>
                <!-- <li class="nav-item  px-2">
                    <a class="nav-link px-3 py-1 " href="partner-with-us.aspx">Partner With Us</a>
                </li> -->
                <li class="nav-item  px-2">
                    <a class="nav-link px-3 py-1 active" href="connectors.aspx">Connectors</a>
                </li>

                <li class="nav-item  px-2">
                    <a class="nav-link px-3 py-1 " href="jobs.aspx">Jobs</a>
                </li>
                <li class="nav-item  px-2">
                    <a class="nav-link px-3 py-1 " href="emicalculator.html">EMI Calculator</a>
                </li>
                <!-- <li class="nav-item  px-2">
                    <a class="nav-link px-3 py-1 " href="faq.html">FAQ</a>
                </li> -->
                <li class="nav-item  px-2">
                    <a class="nav-link px-3 py-1 " href="contact.aspx">Contact</a>
                </li>

            </ul>
        </div>
    </header>


    <div class="content-section">
        <div class="content-group">


            <div class="left-middle-content main-middle-content padding-lr-even">

                <div class="row position-relative py-lg-5 py-0">
                    <div class="col-lg-7 pt-5 align-self-center">

                        <div class="connectors-section">
                            <h2 class="main-h2-title text-lg-start text-center ">Connectors</h2>
                            <h5 class="text-lg-start text-center">Enrol Now as our Connector / Associate </h5>
                            <p class="pt-2 pe-md-5 pe-0 text-lg-start text-center">
                                Our sales team will work on the lead you pass on and facilitate the loan from our lending partners for all deserving cases that are in line with the policies of our lending partners . Once you give us the lead you can be rest assured that our team will work on that lead and keep you constantly updated on the progress . Post disbursement the connector payout will be released to you promptly within 30 days of the disbursement and in many cases even within 15 days.


                            </p>

                        </div>

                    </div>



                    <div class="col-lg-5 align-self-center pt-5">
                        <div class="form-section frm-left-s connectors-sec ">
                            <div class="form-title pb-lg-0 pb-2">
                                <h4 class="frm-title-h4 mb-0">Register As Our Connectors</h4>
                                <form id="form1" runat="server">
                                    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

                                    <div class="form-blog">

                                        <div class="pt-4">
                                            <label>Name<sup class="text-ylw">*</sup></label>
                                            <asp:TextBox ID="txtName" ClientIDMode="Static"
                                                CssClass="form-control b-b-only" runat="server"
                                                Style="text-transform: capitalize;" autocomplete="off"
                                                MaxLength="50">
                                            </asp:TextBox>
                                            <span class="error err-msg small">
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator3"
                                                    SetFocusOnError="true" runat="server"
                                                    CssClass="error err-msg small" ErrorMessage="Enter name"
                                                    Display="Dynamic" ControlToValidate="txtName"
                                                    ValidationGroup="val">
                                                </asp:RequiredFieldValidator>
                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator4"
                                                    Display="Dynamic" runat="server" ValidationGroup="val"
                                                    SetFocusOnError="true" ControlToValidate="txtName"
                                                    ErrorMessage="Enter valid name" CssClass="error err-msg small"
                                                    ValidationExpression="^[a-zA-Z.\s]{3,50}">
                                                </asp:RegularExpressionValidator>
                                            </span>
                                        </div>
                                        <div class="pt-4 position-relative">
                                            <label>Gender<sup class="text-ylw">*</sup></label>
                                            <i class="fa fa-angle-down po-arrow-icon" aria-hidden="true"></i>
                                            <asp:DropDownList ID="ddlGender" runat="server"
                                                CssClass="form-select b-b-only">
                                                <asp:ListItem CssClass="text-black" Value=""></asp:ListItem>
                                                <asp:ListItem CssClass="text-black" Value="Male">Male</asp:ListItem>
                                                <asp:ListItem CssClass="text-black" Value="Female">Female
                                                </asp:ListItem>

                                            </asp:DropDownList>
                                            <span class="error err-msg small">
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator10"
                                                    SetFocusOnError="true" runat="server"
                                                    CssClass="error err-msg small" ErrorMessage="Select gender"
                                                    Display="Dynamic" InitialValue="" ControlToValidate="ddlGender"
                                                    ValidationGroup="val">
                                                </asp:RequiredFieldValidator>
                                            </span>
                                        </div>
                                        <div class="pt-4">
                                            <label>Mobile Number<sup class="text-ylw">*</sup></label>
                                            <asp:TextBox ID="txtMobileNo" MaxLength="10" ClientIDMode="Static"
                                                CssClass="form-control b-b-only" runat="server"
                                                Style="text-transform: capitalize;" autocomplete="off">
                                            </asp:TextBox>
                                            <span class="error err-msg small">
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator6"
                                                    SetFocusOnError="true" runat="server"
                                                    CssClass="error err-msg small"
                                                    ErrorMessage="Enter mobile number" Display="Dynamic"
                                                    ControlToValidate="txtMobileNo" ValidationGroup="val">
                                                </asp:RequiredFieldValidator>
                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator7"
                                                    Display="Dynamic" runat="server" ValidationGroup="val"
                                                    SetFocusOnError="true" ControlToValidate="txtMobileNo"
                                                    ErrorMessage="Enter valid mobile number"
                                                    CssClass="error err-msg small"
                                                    ValidationExpression="^(?![0-5])\d{10}$">
                                                </asp:RegularExpressionValidator>
                                            </span>
                                        </div>
                                        <div class="pt-4">
                                            <label>Your Email ID<sup class="text-ylw">*</sup></label>
                                            <asp:TextBox ID="txtemailid" ClientIDMode="Static"
                                                CssClass="form-control b-b-only" runat="server" autocomplete="off">
                                            </asp:TextBox>
                                            <span class="error err-msg small">
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator4"
                                                    SetFocusOnError="true" runat="server"
                                                    CssClass="error err-msg small" ErrorMessage="Enter email id"
                                                    Display="Dynamic" ControlToValidate="txtemailid"
                                                    ValidationGroup="val">
                                                </asp:RequiredFieldValidator>
                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator3"
                                                    Display="Dynamic" runat="server" ValidationGroup="val"
                                                    SetFocusOnError="true" ControlToValidate="txtemailid"
                                                    ErrorMessage="Enter valid email id"
                                                    CssClass="error err-msg small"
                                                    ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*">
                                                </asp:RegularExpressionValidator>
                                            </span>
                                        </div>
                                        <div class="pt-4 position-relative">
                                            <label>State<sup class="text-ylw">*</sup></label>
                                            <i class="fa fa-angle-down po-arrow-icon" aria-hidden="true"></i>
                                            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                                <ContentTemplate>
                                                    <asp:DropDownList ID="ddlstate" OnSelectedIndexChanged="ddlstate_SelectedIndexChanged" AutoPostBack="true" runat="server"
                                                        CssClass="form-select b-b-only">
                                                        <asp:ListItem Value="">Select State</asp:ListItem>
                                                    </asp:DropDownList>
                                                </ContentTemplate>
                                                <Triggers>
                                                    <asp:AsyncPostBackTrigger ControlID="ddlstate" EventName="SelectedIndexChanged" />
                                                </Triggers>

                                            </asp:UpdatePanel>
                                            <span class="error err-msg small">
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator11"
                                                    SetFocusOnError="true" runat="server"
                                                    CssClass="error err-msg small" ErrorMessage="Select state"
                                                    Display="Dynamic" InitialValue="" ControlToValidate="ddlstate"
                                                    ValidationGroup="val">
                                                </asp:RequiredFieldValidator>
                                            </span>
                                        </div>

                                        <div class="pt-4 position-relative">
                                            <label>City<sup class="text-ylw">*</sup></label>
                                            <i class="fa fa-angle-down po-arrow-icon" aria-hidden="true"></i>
                                            <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                                <ContentTemplate>
                                                    <asp:DropDownList ID="ddlCity" runat="server"
                                                        CssClass="form-select b-b-only">
                                                        <asp:ListItem Value="">Select City</asp:ListItem>

                                                    </asp:DropDownList>

                                                </ContentTemplate>
                                                <Triggers>
                                                    <asp:AsyncPostBackTrigger ControlID="ddlCity" EventName="SelectedIndexChanged" />
                                                    <asp:AsyncPostBackTrigger ControlID="ddlstate" EventName="SelectedIndexChanged" />
                                                </Triggers>
                                            </asp:UpdatePanel>
                                            <span class="error err-msg small">
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator8"
                                                    SetFocusOnError="true" runat="server"
                                                    CssClass="error err-msg small" ErrorMessage="Select city"
                                                    Display="Dynamic" InitialValue="" ControlToValidate="ddlCity"
                                                    ValidationGroup="val">
                                                </asp:RequiredFieldValidator>
                                            </span>
                                        </div>
                                        <asp:UpdatePanel ID="UpdatePanel3" runat="server">
                                            <ContentTemplate>
                                                <div class="pt-4" id="divcity" style="display: none">
                                                    <label>City name<sup class="text-ylw">*</sup></label>
                                                    <asp:TextBox ID="txtcity" ClientIDMode="Static"
                                                        CssClass="form-control b-b-only" runat="server"
                                                        Style="text-transform: capitalize;" autocomplete="off"
                                                        MaxLength="50">
                                                    </asp:TextBox>
                                                    <span class="error err-msg small">
                                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2"
                                                            SetFocusOnError="true" runat="server"
                                                            CssClass="error err-msg small" ErrorMessage="Enter city name"
                                                            Display="Dynamic" ControlToValidate="txtcity"
                                                            ValidationGroup="val">
                                                        </asp:RequiredFieldValidator>
                                                        <asp:RegularExpressionValidator ID="RegularExpressionValidator1"
                                                            Display="Dynamic" runat="server" ValidationGroup="val"
                                                            SetFocusOnError="true" ControlToValidate="txtcity"
                                                            ErrorMessage="Enter valid city name"
                                                            CssClass="error err-msg small"
                                                            ValidationExpression="^[a-zA-Z\s]{3,50}$">
                                                        </asp:RegularExpressionValidator>
                                                    </span>
                                                </div>
                                            </ContentTemplate>
                                            <Triggers>
                                                <asp:AsyncPostBackTrigger ControlID="ddlCity" EventName="SelectedIndexChanged" />
                                            </Triggers>
                                        </asp:UpdatePanel>

                                        <div class="pt-4">
                                            <div>
                                                <div class="g-recaptcha" data-sitekey='6LfiUWcqAAAAABtK8HkbkY5bm2NAGuyMoml9mPCp' data-callback="recaptchaVerified"></div>
                                                <span class="Error-msg error" id="captchaError" style="display: none; margin-top: -11px;">Verify captcha</span>
                                            </div>

                                        </div>
                                        <div class="pt-4 mt-2 ">
                                            <asp:Button ID="btnSubmit" Text="Submit"
                                                CssClass="btn btn-dark submitbtn rounded rounded-0" runat="server"
                                                OnClick="btnSubmit_Click"
                                                OnClientClick=" if (validatePage()) { this.value='Please wait..';this.style.display='none';getElementById('bWait1').style.display = ''; return true; } else { return false; } " />
                                            <input type="button"
                                                class="submitbtn successPopup btn btn-dark rounded rounded-0"
                                                id="bWait1" value="Please wait ..." disabled="disabled"
                                                style="display: none; opacity: 0.8;" />
                                            <asp:Label ID="lblmsg" runat="server" ForeColor="Red" Font-Size="Small"
                                                CssClass="error"></asp:Label>
                                        </div>

                                        <div class="terms-txt pt-4">*Terms & Conditions Apply</div>
                                        <div class="terms-txt pb-1">*On Loans Disbursed Through Us</div>

                                    </div>
                                </form>

                            </div>
                        </div>


                    </div>
                </div>
            </div>

        </div>
    </div>


    <div style="display: none" id="submitpopup" class="overlay-popup-bg" runat="server">
        <div class="popup1 col-lg-4 co-md-5 col-11">

            <div class="col-12 text-center">
                <!-- <h2 class="text-success">Submission Successfully!</h2> -->
                <p class="text-dark">Thank you for sharing your details. We will contact you shortly. </p>
            </div>
            <div class="col-12 text-center">
                <button id="submitpopupclose" class="btn btn-dark" style="line-height: 19px;">Ok</button>
            </div>
        </div>
    </div>

    <footer>
        <div class="col-lg-11 row mx-auto">
            <div class="col-lg-4 col-md-6 text-md-start text-center">
                <span>&copy;</span>
                <script type="text/javascript">
                    var today = new Date()
                    var year = today.getFullYear()
                    document.write(year)
                </script>
                Panobiz Business Technologies Pvt. Ltd.
            </div>
            <div class="col-lg-4 col-md-3 text-center py-sm-0 py-1">
                <a href="#" class="text-decoration-none disclaimer-text" data-bs-toggle="modal" data-bs-target="#disclaimerModal">Disclaimer | Privacy</a>
            </div>
            <div class="col-lg-4 col-md-3 text-md-end text-center">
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
                    <button type="button" class="btn-close btn-sm small p-0" data-bs-dismiss="modal"></button>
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

    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="js-new/jquery.min.js"></script>
    <script src="js-new/popper.min.js"></script>
    <script src="js-new/bootstrap-v5.min.js"></script>
    <script src="js-new/jquery.js"></script>
    <script src="js-new/aos.js"></script>
    <script src="https://finzapp.com/new-version/js/bootstrap.min.js"></script>

    <script>  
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

        AOS.init({
            once: true,
        });

        $(document).ready(function () {

            $('#submitpopupclose').click(function () {
                $("#submitpopup").css('display', 'none')
            });
        })

        $(document).ready(function () {
           /* Captcha();*/

        });
        $('[id^=txtName').keypress(validateName);
        $('[id^=txtcity').keypress(validateName);
        $('[id^=txtMobileNo]').keypress(validateNumber);
        $('[id^=txtAnswer]').keypress(validateNumber);


        function validatePage() {
            /*  document.getElementById("fail").innerHTML = "";*/
            var flag = window.Page_ClientValidate('val');


            var response = grecaptcha.getResponse();
            var errorMessage = document.getElementById('captchaError');

            if (response.length === 0) {

                flag = false;
                errorMessage.style.display = 'block';

            } else {

                errorMessage.style.display = 'none';
            }



           



            //$("#ddlCity").change(function ()
            //{
            var list2 = $("#ddlCity option:selected").val();
            if (list2 == "Other") {
                $('#divcity').show();

                ValidatorEnable(document.getElementById("<%=RequiredFieldValidator2.ClientID %>"), true);
                    ValidatorEnable(document.getElementById("<%=RegularExpressionValidator1.ClientID %>"), true);

                } else {
                    $('#divcity').hide();

                    ValidatorEnable(document.getElementById("<%=RequiredFieldValidator2.ClientID %>"), false);
                    ValidatorEnable(document.getElementById("<%=RegularExpressionValidator1.ClientID %>"), false);
            }

            //});




            return flag;
        }





        function validateNumber(event) {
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

        function validateAmount(event) {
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

        function validateName(e) {
            var keyCode = e.keyCode || e.which;
            var emailReg = /^[a-zA-Z\s.]+$/;
            var isValid = emailReg.test(String.fromCharCode(keyCode));
            return isValid;
        }
    </script>


   <script>
    function bindDropdownChange() {
        
        $("#ddlCity").change(function () {
            var selectedValue = $("#ddlCity option:selected").val();
            
            if (selectedValue === "Other") {
                $('#divcity').show();
              
            } else {
                $('#divcity').hide();
            }
        });
    }

    // Ensure the function runs on initial load and after every partial postback
    $(document).ready(function () {
        bindDropdownChange();
        
        // Re-bind after every UpdatePanel refresh
        Sys.WebForms.PageRequestManager.getInstance().add_endRequest(function () {
            bindDropdownChange();
        });
    });
</script>



</body>

</html>
