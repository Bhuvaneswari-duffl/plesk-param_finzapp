<%@ Page Language="C#" AutoEventWireup="true" CodeFile="cp-loan-apply.aspx.cs" Inherits="apply_now" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <meta charset="utf-8" />
    <title>Finzapp | Apply Now</title>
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

    <link href="css-new/applynow.css" rel="stylesheet" type="text/css" />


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
<!-- Facebook Pixel Code -->
<script>
    !function(f,b,e,v,n,t,s)
    {if(f.fbq)return;n=f.fbq=function(){n.callMethod?
    n.callMethod.apply(n,arguments):n.queue.push(arguments)};
    if(!f._fbq)f._fbq=n;n.push=n;n.loaded=!0;n.version='2.0';
    n.queue=[];t=b.createElement(e);t.async=!0;
    t.src=v;s=b.getElementsByTagName(e)[0];
    s.parentNode.insertBefore(t,s)}(window,document,'script',
    'https://connect.facebook.net/en_US/fbevents.js');
     fbq('init', '573008710707502'); 
    fbq('track', 'PageView');
    </script>
    <noscript>
     <img height="1" width="1" 
    src="https://www.facebook.com/tr?id=573008710707502&ev=PageView
    &noscript=1"/>
    </noscript>
    <!-- End Facebook Pixel Code -->

<style>
.partner-form_right h5 {
    font-family: 'Lato-Bold';
    line-height: 29px;
    font-size: 19px;
    letter-spacing: 0.02em;
}
  @media (max-width: 600px){
header .logo img {
  width: 187px;
  margin: auto auto 5%;
  display: block;
}
.partner-form_right h5 {
  line-height: 26px;
  font-size: 17px;
}
  }
  @media screen and (min-width: 600px) and (max-width: 1199px) {
header .logo img {
  width: 200px;
}
}
</style>

</head>
<body>
    <form id="form1" runat="server">
      <header class="row mx-0 py-2">
        <div class="col-lg-2 col-sm-2 align-self-center">
            <div class="logo">
                <img src="images-new/logo.png">
            </div>
        </div>
        <div class="col-lg-10 col-sm-10 menu-list">
            <ul class="mr-auto">
                <div class="phone-number menu_list my-auto">
                    <a href="tel:9043033604">
                        <img src="images-new/phone.png">
                        <span>+91 90430 33604</span>
                    </a>
                </div>

            </ul>
        </div>
    </header>
    
    <!--==== BANNER SECTION 
    ==============================-->
    <div class="inner-banner" data-aos="fade-in" data-aos-duration="2000" data-aos-once="true">
        <img src="images-new/inner-banner.png">
        <div class="inner-banner-text">
            <h4>Apply Now With Us</h4>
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
            <h5>Avail Finance for your Business. </br> Loans from ₹ 2 Lakhs to ₹ 20 Crores.
            </h5>
            <div class="floating-form row mx-0">
                <div class="col-lg-12 px-0 mb-30">
                    <div class="floating-label">  
                        <asp:TextBox ID="txtName" runat="server" CssClass="floating-input text-capitalize"
                                                autocomplete="off" placeholder=" " ClientIDMode="Static"></asp:TextBox>
                      
                        <label>Name <span class="req">*</span></label>
                    </div>
                    <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ValidationGroup="val" Display="Dynamic" ControlToValidate="txtName"
                                                    ErrorMessage="Enter your name"></asp:RequiredFieldValidator>
                                        <asp:RegularExpressionValidator ID="regv" runat="server" ControlToValidate="txtName" ValidationGroup="val"
                                                    ValidationExpression="^[a-zA-Z'.\s]{3,54}" ErrorMessage="Enter your valid name" Display="Dynamic">
                                        </asp:RegularExpressionValidator>
                    </span>
                </div>
                <div class="col-lg-12 px-0 mb-30">
                    <div class="floating-label">      
                       <asp:TextBox ID="txtMobileNo" runat="server" CssClass="floating-input" maxlength="10"
                                                autocomplete="off" placeholder=" " ClientIDMode="Static"></asp:TextBox>
                        <label>Mobile Number <span class="req">*</span></label>
                    </div>  
                        <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server" ValidationGroup="val" Display="Dynamic"
                                ControlToValidate="txtMobileNo" ErrorMessage="Enter your mobile number">
                            </asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="txtMobileNo" ValidationGroup="val" 
                                ValidationExpression="^\d{10}$" ErrorMessage="Enter your valid Mobile No" Display="Dynamic">
                            </asp:RegularExpressionValidator>
                        </span>
                </div>
                <div class="col-lg-12 px-0 mb-30">
                    <div class="floating-label">
                        <asp:DropDownList ID="ddlLocation" runat="server" CssClass="floating-select"
                            OnClick="this.setAttribute('value', this.value);" value="">
                            <asp:ListItem Value=""></asp:ListItem>
                            <asp:ListItem Value="Chennai">Chennai</asp:ListItem>
          
                            <asp:ListItem Value="Bangalore">Bangalore</asp:ListItem>
                            <asp:ListItem Value="Others">Others</asp:ListItem>
                        </asp:DropDownList>

                        <label>Location <span class="req">*</span></label>
                    </div>
                    <span class="error">
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server"
                            ValidationGroup="val" Display="Dynamic" InitialValue=""
                            ControlToValidate="ddlLocation" ErrorMessage="Enter your location">
                        </asp:RequiredFieldValidator>
                    </span>
                    <!-- <span class="error">Enter your location</span> -->
                </div>
                <div class="col-lg-12 px-0 mb-30" id="other-location" style="display: none;">
                    <div class="floating-label">
                        <asp:TextBox ID="txtLocationType" runat="server"
                            CssClass="floating-input text-capitalize" autocomplete="off" placeholder=" "
                            ClientIDMode="Static"></asp:TextBox>

                        <label>Type Your Location <span class="req">*</span></label>
                    </div>
                    <span class="error">
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server"
                            ValidationGroup="val" Display="Dynamic" ControlToValidate="txtLocationType"
                            ErrorMessage="Enter your location">
                        </asp:RequiredFieldValidator>
                    </span>
                    <!-- <span class="error">Enter your location</span> -->
                </div>
                <div class="col-lg-12 px-0 mb-30">
                    <div class="floating-label">   
                  <asp:DropDownList ID="ddlProduct" runat="server" CssClass="floating-select" OnClick="this.setAttribute('value', this.value);" value="">
                            <asp:ListItem Value=""></asp:ListItem>
                            <asp:ListItem value="Business Loan">Business Loan</asp:ListItem>
                            <asp:ListItem value="Bank Overdraft / CC">Bank Overdraft / CC</asp:ListItem>
                            <asp:ListItem value="Term Loan">Term Loan</asp:ListItem>
                            <asp:ListItem value="Home Loan">Home Loan</asp:ListItem>
                            <asp:ListItem value="Loan Against Property">Loan Against Property</asp:ListItem>
  
                       </asp:DropDownList>
                        <label>Finance Product <span class="req">*</span></label>
                    </div>    
                    <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator31" runat="server" ValidationGroup="val" Display="Dynamic" 
                             ControlToValidate="ddlProduct" InitialValue="" ErrorMessage="Select your product"></asp:RequiredFieldValidator></span> 
                </div>
                <div class="col-lg-12 px-0 mb-30">
                    <div class="floating-label">   
                        <asp:TextBox ID="txtloanamt" runat="server" CssClass="floating-input"
                                                autocomplete="off" placeholder=" " ClientIDMode="Static" onkeyup="keyup(this.id,'lblamt')"></asp:TextBox>
                        <label>Loan Amount Required (Rs.)<span class="req">*</span></label>
                        <p class="f-letter"><asp:Label ID="lblamt" clientidmode="static" runat="server"></asp:Label></p>
                    </div>
                         <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator14" runat="server" ValidationGroup="val" Display="Dynamic" 
                         ControlToValidate="txtloanamt" ErrorMessage="Enter your loan amount required"></asp:RequiredFieldValidator></span> 
                </div>
                <div class="col-lg-12 px-0 mb-30">
                    <div class="floating-label">   
                        <%--<asp:TextBox ID="txtturnover" runat="server" CssClass="floating-input"
                                                autocomplete="off" placeholder=" " ClientIDMode="Static" onkeyup="keyup(this.id,'lblturnover')"></asp:TextBox>--%>
                        <asp:DropDownList ID="ddlTurnOver" runat="server" CssClass="floating-select"
                                OnClick="this.setAttribute('value', this.value);" value="">
                                    <asp:ListItem Value=""></asp:ListItem>
                                    <asp:ListItem Value="Upto 5 Lacs" >Upto 5 Lacs</asp:ListItem>
                                    <asp:ListItem Value="5 Lacs - 10 Lacs">5 Lacs - 10 Lacs</asp:ListItem>
                                    <asp:ListItem value="10 Lacs - 25 Lacs">10 Lacs - 25 Lacs</asp:ListItem>
                                    <asp:ListItem value="25 Lacs - 50 Lacs">25 Lacs - 50 Lacs</asp:ListItem>
                                    <asp:ListItem value="50 Lacs - 75 Lacs">50 Lacs - 75 Lacs</asp:ListItem>
                                    <asp:ListItem value="75 Lacs - 1 Cr" >75 Lacs - 1 Cr</asp:ListItem>
                                    <asp:ListItem value="1 Cr - 3 Cr" >1 Cr - 3 Cr</asp:ListItem>
                                    <asp:ListItem value="3 Cr - 5 Cr" >3 Cr - 5 Cr</asp:ListItem>
                                    <asp:ListItem value="5 Cr - 10Cr">5 Cr - 10Cr</asp:ListItem>
                                    <asp:ListItem value="10 Cr - 20Cr">10 Cr - 20Cr</asp:ListItem>
                                    <asp:ListItem value="20 Cr - 30Cr">20 Cr - 30Cr</asp:ListItem>
                                    <asp:ListItem value="30Cr+">30Cr+</asp:ListItem>
                         </asp:DropDownList>
                        <label>Annual Turnover for Last Year (Rs.)<span class="req">*</span></label>
                    </div>
                     <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator51" InitialValue=""  runat="server" ValidationGroup="val" Display="Dynamic" 
                         ControlToValidate="ddlTurnOver" ErrorMessage="Select your annual turnover for last year"></asp:RequiredFieldValidator></span> 
                </div>
                <div class="col-lg-12 px-0 mb-30">
                    <div class="floating-label">  
                         <asp:DropDownList ID="ddlnoyrs" runat="server" CssClass="floating-select" OnClick="this.setAttribute('value', this.value);" value="">
                            <asp:ListItem Value=""></asp:ListItem>
                            <asp:ListItem Value="1 - 2 years">1 - 2 years</asp:ListItem>
                            <asp:ListItem Value="3 - 5 years">3 - 5 years</asp:ListItem>
                            <asp:ListItem Value="6 - 8 years">6 - 8 years</asp:ListItem>
                            <asp:ListItem Value="8 years +">8 years +</asp:ListItem>
                        </asp:DropDownList>
                        <label>Number of Years in this Business<span class="req">*</span></label>
                    </div>
                    <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ValidationGroup="val" Display="Dynamic" 
            ControlToValidate="ddlnoyrs" InitialValue="" ErrorMessage="Select your no. of years in this business"></asp:RequiredFieldValidator></span> 
                </div>
                <div class="col-lg-12 px-0 mb-30">
                    <div class="floating-label"> 
                            <asp:DropDownList ID="ddlITR" runat="server" CssClass="floating-select" OnClick="this.setAttribute('value', this.value);" value="">
                            <asp:ListItem Value=""></asp:ListItem>
                            <asp:ListItem value="Yes">Yes</asp:ListItem>
                            <asp:ListItem value="No">No</asp:ListItem>
                        </asp:DropDownList>
                        <label>Is ITR Available for Last 2 Years<span class="req">*</span></label>
                    </div>
                    <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ValidationGroup="val" Display="Dynamic" 
                             ControlToValidate="ddlITR" InitialValue="" ErrorMessage="Is ITR available for last 2 years"></asp:RequiredFieldValidator></span> 
                </div>
              <%-- <div class="col-lg-12 px-0 mb-30">
                    <div class="floating-label">   
                         <asp:DropDownList ID="ddlGST" runat="server" CssClass="floating-select" OnClick="this.setAttribute('value', this.value);" value="">
                            <asp:ListItem Value=""></asp:ListItem>
                            <asp:ListItem value="Yes">Yes</asp:ListItem>
                            <asp:ListItem value="No">No</asp:ListItem>
                        </asp:DropDownList>
                        <label>Is GST Registration Done<span class="req">*</span></label>
                    </div>
                        <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ValidationGroup="val" Display="Dynamic" 
                             ControlToValidate="ddlGST" InitialValue="" ErrorMessage="Is GST Registration Done"></asp:RequiredFieldValidator></span> 
                </div>
               <div class="col-lg-12 px-0 mb-30">
                    <div class="floating-label"> 
                          <asp:DropDownList ID="ddlentity" runat="server" CssClass="floating-select" OnClick="this.setAttribute('value', this.value);" value="">
                            <asp:ListItem Value=""></asp:ListItem>
                            <asp:ListItem value="Proprietory">Proprietory</asp:ListItem>
                            <asp:ListItem value="Partnership">Partnership</asp:ListItem>
                            <asp:ListItem value="Private Limited Company">Private Limited Company</asp:ListItem>
                            <asp:ListItem value="Public Limited Company">Public Limited Company</asp:ListItem>
                         </asp:DropDownList>
                        <label>Type of Entity<span class="req">*</span></label>
                    </div>
                         <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator19" runat="server" ValidationGroup="val" Display="Dynamic" 
                             ControlToValidate="ddlentity" InitialValue="" ErrorMessage="Select type of entity"></asp:RequiredFieldValidator></span> 
                </div> --%>
                <div class="col-lg-12 px-0 mb-4">
                    <div class="floating-label">  
                         <asp:TextBox ID="txtRemerks" runat="server" CssClass="floating-input text-capitalize"
                                                autocomplete="off" placeholder=" " ClientIDMode="Static"></asp:TextBox>
                        <label>Remarks ( If Any )</label>
                    </div>    
                </div>
                
                <div class="col-lg-8 px-0 mb-30">
                    
                </div>
                <div class="col-lg-4 px-0 d-flex justify-content-end align-self-center">
                      <asp:Button ID="btnSubmit" Text="Submit" CssClass="submit-btn" runat="server" OnClick="btnSubmit_Click" ValidationGroup="val" OnClientClick=" if (validatePage()) { this.value='Please wait..';this.style.display='none';getElementById('EnqbWait').style.display = '';return true; } else { return false;}"   /> 
<%--                     <input type="button" name="btnSubmit" value="Submit" id="btnSubmit" class="submit-btn"  onclick="window.location.href='thank-you.aspx'">--%>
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
                <h3>Thank you for sharing details with us!</h3>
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
                <a href=" " class="text-decoration-none" data-toggle="modal" data-target="#disclaimerModal">Disclaimer | Privacy</a> 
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
            return (false);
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
 function validatePage() {
            var flag = window.Page_ClientValidate('val');
            return flag;
        } 

function validateNumber1(event)
{
    var key = window.event ? event.keyCode : event.which;

    if (event.keyCode == 8 || event.keyCode == 46
        || event.keyCode == 37 || event.keyCode == 39)
    {
        return true;
    }
    else if (key < 48 || key > 57)
    {
        return false;
    }
    else return true;
}
function validateName1(e) {
    var keyCode = e.keyCode || e.which;
    var emailReg = /^[a-zA-Z\s.]+$/;
    var isValid = emailReg.test(String.fromCharCode(keyCode));
    return isValid;
}

$("#ddlLocation").change(function () {
                if ($(this).val() == "Others") {
                    $('#other-location').show();
                    ValidatorEnable(document.getElementById("<%=RequiredFieldValidator5.ClientID %>"), true);
                } else {
                    $('#other-location').hide();
                    ValidatorEnable(document.getElementById("<%=RequiredFieldValidator5.ClientID %>"), false);
                }
            });
      
$(document).ready(function () {
    $('[id^=txtName').keypress(validateName1); 
    $('[id^=txtMobileNo]').keypress(validateNumber1);
    $('[id^=txtLocation').keypress(validateName1);    
    $('[id^=txtloanamt').keypress(validateNumber1);    
    //$('[id^=txtturnover').keypress(validateNumber1);    

    });

    function keyup(txtID,lblID)
        {
            var txtamt = $("#"+txtID).val();
             if (txtamt != '') {
                $.ajax({
                    type: "POST",
                    url: "Amtwordconversion.aspx/AmttowordConversion",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    data: '{stAmt: "' + txtamt + '" }',
                    success: function (data) {
                        $("#"+lblID).text(data.d);
                    },
                    error: (xhr) => {
                        var responseText = jQuery.parseJSON(xhr.responseText);
                        alert(responseText.Message);
                    }
                });
             }
            else {
                $("#"+lblID).text("");
            }
        }
</script>
</body>
</html>
