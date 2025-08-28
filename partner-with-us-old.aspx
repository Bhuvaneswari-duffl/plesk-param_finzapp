<%@ Page Language="C#" AutoEventWireup="true" CodeFile="partner-with-us.aspx.cs" Inherits="partner_with_us" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <meta charset="utf-8" />
    <title>Finzapp</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta content=" " name="description" />
    <meta content=" " name="author" />
    <!-- FAVICON FILES -->
    <link href="images/fav-icon.png" rel="shortcut icon">

    <!-- CSS FILES -->
    <link rel="stylesheet" href="css-new/font-awesome.min.css">
    <link rel="stylesheet" href="css-new/bootstrap.min.css">
    <link rel="stylesheet" href="css-new/aos.css">
    <link rel="stylesheet" href="css-new/style.css">
    <link rel="stylesheet" href="css-new/animate.min.css">

    <link href="css-new/partner.css" rel="stylesheet" type="text/css" />


    <link rel="stylesheet" href="css-new/menu.css" />
    <link rel="stylesheet" href="css-new/mobile-menu.css">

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
      <header class="row mx-0">
        <div class="col-lg-2 col-sm-2 col-6 align-self-center">
            <div class="logo">
                <a href="http://www.finzapp.com/"><img src="images-new/logo.png"></a>
            </div>
        </div>
        <div class="col-lg-10 col-sm-10 menu-list d-sm-block d-none">
            <ul class="mr-auto">
                <li><a href="http://www.finzapp.com/">Home</a></li>
                <li>
                    <a href="index.aspx#loans">Loans <img src="images-new/down-arrow.png"></a>
                    <div class="inner-sub">
                        <div class="d-single-sec row mx-0">
                            <div class="col-lg-4 col-sm-6 d-single-sec-list">
                                <div class="nopadbox">
                                    <div class="img-cont text-center">
                                         <img src="images-new/loan-icons/2.png">
                                    </div>
                                    <div class="text-cont">
                                        <h4>Home Loans</h4>
                                        <%-- <div class="bull-points">
                                            <span>Low Interest Rates from 7% onwards </span>
                                            <span>Home Loans from Banks & NBFCs basis your eligibility</span>
                                            <span>Loan Period upto 25 years</span>
                                            <span>Home loan, Home Renovation Loan, Approved Plot loan </span>
                                            <span>Zero Foreclosure Charges Options</span>
                                        </div> --%>
                                    </div>
                                </div>
                            </div>
                            <div class="col-lg-4 col-sm-6 d-single-sec-list">
                                <div class="nopadbox">
                                    <div class="img-cont text-center">
                                        <img src="images-new/loan-icons/3.png">
                                    </div>
                                    <div class="text-cont">
                                        <h4>Loan Against Property</h4>
                                        <%-- <div class="bull-points">
                                            <span>Interest rate from 8% P.A onwards </span>
                                            <span>Loan Tenure upto  15 years</span>
                                            <span>Diverse Collateral Accepted. Residential or Commercial property can be given as collateral </span>
                                            <span>Min Annual Turnover to be Rs 1 Crore minimum and 3 years of business stability</span>
                                        </div> --%>
                                    </div>
                                </div>
                            </div>
                            <div class="col-lg-4 col-sm-6 d-single-sec-list">
                                <div class="nopadbox">
                                    <div class="img-cont text-center">
                                        <img src="images-new/loan-icons/4.png">
                                    </div>
                                    <div class="text-cont">
                                        <h4>Bank Overdraft / Cash Credit</h4>
                                        <%-- <div class="bull-points">
                                            <span>Competitive Rate Of Interest </span>
                                            <span>Take over of existing facility with enhancement  </span>
                                            <span>Quick Processing & Personal Attention</span>
                                            <span>Collateral Free Limit Options </span>
                                            <span>Min Annual Turnover to be Rs 1 Crore minimum and 3 years of business stability </span>
                                        </div> --%>
                                    </div>
                                </div>
                            </div>
                            <div class="col-lg-4 col-sm-6 d-single-sec-list">
                                <div class="nopadbox">
                                    <div class="img-cont text-center">
                                        <img src="images-new/loan-icons/5.png">
                                    </div>
                                    <div class="text-cont">
                                        <h4>Term Loan</h4>
                                        <%-- <div class="bull-points">
                                            <span>For Working capital purpose or Fixed Assets Acquisition</span>
                                            <span>Loan Tenor upto 10 years </span>
                                            <span>Take over of existing facility with enhancement</span>
                                            <span>Quick Processing & Personal Attention </span>
                                            <span>Repayment Holiday Options  </span>
                                            <span>Min Annual Turnover to be Rs 1 Crore minimum and 3 years of business stability </span>
                                        </div> --%>
                                    </div>
                                </div>
                            </div>
                            <div class="col-lg-4 col-sm-6 d-single-sec-list">
                                <div class="nopadbox">
                                    <div class="img-cont text-center">
                                        <img src="images-new/loan-icons/1.png">
                                    </div>
                                    <div class="text-cont">
                                        <h4>Business Loan</h4>
                                        <%-- <div class="bull-points">
                                            <span>Unsecured Loan, No Collateral Required </span>
                                            <span>Loan tenor upto 4 years  </span>
                                            <span>Quick Processing & Doorstep Service  </span>
                                            <span>Loan upto Rs 75 Lakhs</span>
                                            <span>Min Annual Turnover to be Rs 1 Crore minimum and 3 years of business stability </span>
                                        </div> --%>
                                    </div>
                                </div>
                            </div>
                            <div class="col-lg-4 col-sm-6 d-single-sec-list align-self-center">
                                <a href="index.aspx#apply-now"><div class="apply-now-btn">
                                    Apply Now
                                </div></a>
                            </div>
                        </div>
                    </div>
                </li>
                <li><a href="partner-with-us.aspx">Partner With Us</a></li>
                <li><a href="jobs.aspx">Jobs</a></li>
                <li><a href="contact.aspx">Contact</a></li>

                <div class="phone-number menu_list">
                    <a href="tel:9043033604">
                        <img src="images-new/phone.png">
                        <span>+91 90430 33604</span>
                    </a>
                </div>

            </ul>
        </div>
        <div class="menu-bar-icon d-block d-sm-none" onclick="openNav()">
            <img src="images-new/menu.png">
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
    </header>
    
    <!--==== BANNER SECTION 
    ==============================-->
    <div class="inner-banner" data-aos="fade-in" data-aos-duration="2000" data-aos-once="true">
        <img src="images-new/inner-banner.png">
        <div class="inner-banner-text">
            <h4>Partner With Us</h4>
        </div>
    </div>
    <!--==== END: BANNER SECTION 
    ==============================-->

    <!--==== FORM SECTION 
    ==============================-->
    <div class="partner-form row mx-auto col-lg-10 col-sm-8">
        <div class="col-lg-6 partner-form_left px-0" data-aos="fade-right" data-aos-duration="2000" data-aos-once="true">
            <img src="images-new/partner-left.png">
        </div>
        <div class="col-lg-6 partner-form_right" data-aos="fade-left" data-aos-duration="2000" data-aos-once="true">
            <h5>To refer business or for other tie ups with us please submit the below and we will contact you </h5>
            <div class="floating-form row mx-0">
                <div class="col-lg-12 px-0 mb-30">
                    <div class="floating-label">  
                        <asp:TextBox ID="txtName" runat="server" CssClass="floating-input text-capitalize"
                                                autocomplete="off" placeholder=" " ClientIDMode="Static"></asp:TextBox>
                      
                        <label>Name <span class="req">*</span></label>
                    </div>
                    <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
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
                       <asp:TextBox ID="txtMobileNo" runat="server" CssClass="floating-input" maxlength="10"
                                                autocomplete="off" placeholder=" " ClientIDMode="Static"></asp:TextBox>
                        <label>Mobile Number <span class="req">*</span></label>
                    </div>  
                                         <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server"
                                                    ValidationGroup="val" Display="Dynamic"
                                                    ControlToValidate="txtMobileNo" ErrorMessage="Enter your mobile number">
                                                </asp:RequiredFieldValidator>
                                              <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server"
                                                    ControlToValidate="txtMobileNo" ValidationGroup="val"
                                                    ValidationExpression="^\d{10}$"
                                                    ErrorMessage="Enter your valid Mobile No" Display="Dynamic">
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
                     <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server"
                                                    ValidationGroup="val" Display="Dynamic" 
                                                    ControlToValidate="txtEmailId" ErrorMessage="Enter your Email Id">
                                                </asp:RequiredFieldValidator>
                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator2"
                                                    runat="server" ValidationGroup="val" Display="Dynamic" SetFocusOnError="true"
                                                    ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                                                    ControlToValidate="txtEmailId"
                                                    ErrorMessage="Please Enter Valid Email Id">
                                                </asp:RegularExpressionValidator></span>
                     <!-- <span class="error">Enter your email id</span> -->
                </div>
                <div class="col-lg-12 px-0 mb-30">
                    <div class="floating-label">      
                       <asp:TextBox ID="txtLocation" runat="server" CssClass="floating-input text-capitalize"
                                                autocomplete="off" placeholder=" " ClientIDMode="Static"></asp:TextBox>
                        
                        <label>Location <span class="req">*</span></label>
                    </div>    
                     <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
                                                    ValidationGroup="val" Display="Dynamic" ControlToValidate="txtLocation"
                                                    ErrorMessage="Enter your location"></asp:RequiredFieldValidator>
                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server"
                                                    ControlToValidate="txtLocation" ValidationGroup="val"
                                                    ValidationExpression="^[a-zA-Z'.\s]{3,154}"
                                                    ErrorMessage="Enter your valid location" Display="Dynamic">
                                                </asp:RegularExpressionValidator></span>
                    <!-- <span class="error">Enter your location</span> -->
                </div>
                <div class="col-lg-12 px-0 mb-30">
                    <div class="floating-label">  
                         <asp:TextBox ID="txtRemerks" runat="server" CssClass="floating-input text-capitalize"
                                                autocomplete="off" placeholder=" " ClientIDMode="Static"></asp:TextBox>
                       
                        <label>Remarks <span class="req">*</span></label>
                    </div>    
                     <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server"
                                                    ValidationGroup="val" Display="Dynamic" ControlToValidate="txtRemerks"
                                                    ErrorMessage="Enter your remarks"></asp:RequiredFieldValidator>
                                                </span>
                    <!-- <span class="error">Enter your remarks</span> -->
                </div>
                
                <div class="col-lg-8 px-0 mb-30">
                    <label class="col-lg-12 px-0 text-left f-14" style="position: unset; font-size: 12px; color: #1E539B;"> Please verify the captcha below <span class="req">*</span></label>
                    <div class="col-lg-12 d-flex justify-content-between pl-0">
                        <div class="col-md-12 text-left mb-3 d-flex px-0">
                            <span class="captcha-border align-self-end">
                                 <asp:Label ID="lblEnqQue1"  runat="server" class="mb-0" style="color:#1E1B1BD1;margin-right: 5px;"></asp:Label>
                                <span id="enquiry_Label1" style="color:#1E1B1BD1;margin-left: 5px;">+</span>
                                &nbsp;&nbsp;<asp:Label ID="lblEnqQue2" runat="server" class="mb-0" style="color:#1E1B1BD1;margin-right: 5px;"></asp:Label>
                            </span>
                           <asp:HiddenField ID="hdnEnqAns" ClientIDMode="Static" runat="server" />  <span class="my-auto" style="color:#1E1B1BD1;">= </span>
                            <asp:TextBox ID="txtEnqAnswer" runat="server" ClientIDMode="Static" maxlength="2"  class="form-control ml-3" 
                            style="width: 55px; text-align: center;border-bottom: 1px solid #1E1B1BD1; border-radius: 0px; color: #1E1B1BD1; border-top: none;border-left: none; box-shadow: none !important;border-right: none;padding: 0; margin-left: 5px; background: transparent;"></asp:TextBox>
                            <button type="button" style="background: none; border: none; outline: none;cursor: pointer;" id="btnReferesh">
                                <img src="images-new/refresh.png" style="width: 15px;filter: invert(100);
                                opacity: .6;">
                            </button>
                        </div>
                    </div>
                    <span class="error" style="display: block;"><asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ControlToValidate="txtEnqAnswer"
                                    ValidationGroup="val"
                                    ErrorMessage="Please enter verification answer" Display="Dynamic" SetFocusOnError="true"
                                    ForeColor="Red"></asp:RequiredFieldValidator></span>
                     <span id="enqfail" class="error" style="display:none">Wrong Verification Code</span>
                    <!-- <span class="error">Please verify the captcha</span> -->
                </div>
                <div class="col-lg-4 px-0 d-flex justify-content-end align-self-center">
                     <asp:Button ID="btnSubmit" Text="Submit" CssClass="submit-btn" runat="server" OnClick="btnSubmit_Click" OnClientClick=" if (validateEnqPage()) { this.value='Please wait..';this.style.display='none';getElementById('EnqbWait').style.display = '';return true; } else { return false;}"   />
                                     <input type="button" class="submit-btn"  id="EnqbWait"  value="Please wait ..." disabled="disabled" style="display:none;width:150px"  /> 
                    
                </div>
            </div>
        </div>
    </div>
    <!--==== END: FORM SECTION 
    ==============================-->
<div id="thankyou" class="overlay-popup-bg" runat="server" style="display:none">
        <div class="popup">
            <a class="close" id="closethankyou">×</a>
            <div class="content font-weight-bold my-30">
                <img src="images-new/check-mark.png">
                <h3>Thank you for your details!</h3>
            </div>
        </div>
    </div>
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

    $(document).ready(function(){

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
    
    function validateEnqPage() {
        var flag1 = window.Page_ClientValidate('val');

        $("#enqfail").css("display", "none");
        if (flag1) {

            if ($("#txtEnqAnswer").val() != "" && $("#txtEnqAnswer").val() != $("#hdnEnqAns").val()) {
                $("#enqfail").css("display", "block");
                flag1 = false;
            }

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
        function Captcha() {

            var alpha = new Array('1', '2', '3', '4', '5', '6', '7', '8', '9');


            var i;

            var a = alpha[Math.floor(Math.random() * alpha.length)];

            var b = alpha[Math.floor(Math.random() * alpha.length)];


            var code = parseInt(a) + parseInt(b);

            document.getElementById("lblEnqQue1").innerHTML = a;

            document.getElementById("lblEnqQue2").innerHTML = b;

            document.getElementById("hdnEnqAns").value = code;
        }
        $(document).ready(function () {
                  Captcha();
            $("#btnReferesh").click(function () {

                Captcha();

            });
           $('[id^=txtEnqAnswer]').keypress(validateNumber1);
                  $('[id^=txtName').keypress(validateName1); 
                   $('[id^=txtLocation').keypress(validateName1);    
           $('[id^=txtMobileNo]').keypress(validateNumber1);
        });
</script>
</body>
</html>
