<%@ Page Language="C#" AutoEventWireup="true" CodeFile="contact.aspx.cs" Inherits="contact" %>
<%@ Register Src="Resources/MBox.ascx" TagName="MBox" TagPrefix="uc1" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Finzapp</title>
<!--styles-->
<link rel="stylesheet" type="text/css" href="site-assets/css/core.css" />
<link rel="stylesheet" type="text/css" href="site-assets/css/grid.css" />
<link rel="stylesheet" type="text/css" href="site-assets/css/owl.css" />
<link rel="stylesheet"  type="text/css" href="site-assets/css/materialize.css">
<!--slider-->
<link rel="stylesheet" type="text/css" href="site-assets/rs-plugin/css/extralayers.css" media="screen" />
<link rel="stylesheet" type="text/css" href="site-assets/rs-plugin/css/settings.css" media="screen" />
<!--Google Fonts-->
<link href="https://fonts.googleapis.com/css?family=Oswald:200,300,400,500,600,700|Poppins:100,100i,200,200i,300,300i,400,400i,500,500i,600,600i,700,700i,800,800i,900,900i|Raleway:100,100i,200,300,400,500,600,700,800,900" rel="stylesheet">
</head>
<body>
    <form id="form1" runat="server">
       <header class="clearDiv">
  <div class="container">
    <div class="headerContent">
      <div class="col-3 padding-left0">
        <div class="logo header-logo before after"> <a href="index.html"> <img class="logoImg"
              src="site-assets/images/logo/Finzapp-Logo.png"> </a> </div>
      </div>
      <div class="col-9">
        <div class="navContent">
          <!--<nav>
          <ul class="navMenu li hvr-push">
            <li> <a href="javascript:void(0);">Home</a> </li>
            <li> <a href="javascript:void(0);">FAQ's</a> </li>
            <li> <a href="javascript:void(0);">Contact</a> </li>
            <li> <a href="javascript:void(0);">Login</a> </li>
          </ul>
        </nav>-->
          <div class="clearfix"></div>
          <!--<div class="mainMenu"><ul class="menu li hvr-underline-from-center"><li><a href="javascript:void(0);">About</a></li><li><a href="javascript:void(0);">Loans</a><span class="downArrow"><i class="fa fa-angle-down" aria-hidden="true"></i></span></li><li><a href="javascript:void(0);">Credit Cards</a></li><li><a href="javascript:void(0);">Insurance</a><span class="downArrow"><i class="fa fa-angle-down" aria-hidden="true"></i></span></li><li><a href="javascript:void(0);">Refer & Earn </a></li><li><a href="javascript:void(0);">How it Works</a></li><li><a href="javascript:void(0);">More</a><span class="downArrow"><i class="fa fa-angle-down" aria-hidden="true"></i></span></li></ul></div>-->
          <div class="nav-wrap">
          
            <!-- //mobile menu button -->
            <div id="mainnav" class="mainnav">
              <div class="res_menu">&#9776;</div>
              <ul class="menu  hvr-underline-from-center">
                  <li><a href="index.html"><i class="fa fa-home" class="homeIcon"></i></a></li>
                <li><a href="about.html">ABOUT </a></li>
                <li class="has-menu-mega" style="position: relative;">
                  <a href="#" title=""> Loans </a> <span class="menuArrow"></span>
                  <div class="menu-mega overflow">
                    <div class="subLeft divAlgin">
                      <ul class="subList">
                        <li class="" data-tab="#submenu1">
                          <a href="http://www.finzapp.com/DirectLeadForm.aspx">Personal loan </a> </li>
                        <li data-tab="#submenu2" class=""> <a
                            href="http://www.finzapp.com/DirectLeadForm.aspx">Business loan </a> </li>
                        <li data-tab="#submenu2" class=""><a href="http://www.finzapp.com/DirectLeadForm.aspx">Home
                            loan </a> </li>
                        <li data-tab="#submenu2" class=""><a href="http://www.finzapp.com/DirectLeadForm.aspx">Loan
                            Against Property </a> </li>
                        <li data-tab="#submenu2" class=""> <a href="http://www.finzapp.com/DirectLeadForm.aspx">Car
                            loan </a> </li>
                        <li data-tab="#submenu2" class="active"><a
                            href="http://www.finzapp.com/DirectLeadForm.aspx">Used Car loan </a> </li>
                        <li data-tab="#submenu2"><a href="http://www.finzapp.com/DirectLeadForm.aspx">Car Refinance </a> </li>
                      </ul>
                    </div>
                    <div class="subCenter divAlgin">
                      <div class="menuTab" id="submenu1">

                      </div>

                    </div>
                  </div>
                  <!-- /.submenu menu-mega -->
                </li>
                <!-- <li><a href="refer-earn.html">Refer &amp; Earn</a></li> -->
                <!-- <li><a href="javascript:void(0);">FAQ</a></li> -->
                <li><a href="contact.aspx">Contact Us</a></li>

                <!-- <li><a href="javascript:void(0);">Tools</a></li> -->

              </ul>
              <!-- /.menu -->
            </div>
            <!-- /.mainnav -->
          </div>
        </div>
      </div>
    </div>
  </div>
</header>
<div class="clearfix"></div>
<!--about-->
<div class="innerTitle clscontact">
  <div class="container">
    <div class="col-12 titleLeft">
      <h4 class="white pageName">Contact</h4>
    <div class="addressfield">
        <div class="clsaddressflied">
          <div class="address-contentblk">
          <div class="address-icon">
              <i class="fa fa-map-marker" aria-hidden="true"></i>
          </div>
          <div class="addressinfo">
            <h5>
              Address:
            </h5>
            <p>
              Panobiz Business Technologies Pvt Ltd ( FINZAPP )
            </p>
            <p>
              Springfield Apartments ,
            </p>
            <p>
              Balaraman Street,
            </p>
            <p>
              Adyar – 600 020.
            </p>
          </div>
        </div>
        <div class="address-contentblk">
        <div class="address-icon">
            <i class="fa fa-envelope" aria-hidden="true"></i>
        </div>
          <div class="addressinfo">
              <h5>
                  Email:
                </h5>
            <a href="mailto:Info@finzapp.com">Info@finzapp.com</a>
          </div>
        </div>
        <div class="address-contentblk">
            <div class="address-icon">
                <i class="fa fa-phone" aria-hidden="true"></i>
            </div>
          <div class="addressinfo">
              <h5>
                  Contact:
                </h5>
            <a href="mailto:Info@finzapp.com">90430 33604</a>
          </div>
        </div>

        
      </div>

      <div class="contactfiled">
          <div class="contact-innerfield">
            <div class="enquiryHeading">
              Enquiry
            </div>
            <div class="contact-form"> 
                <uc1:MBox ID="MBox1" runat="server" OnBtnOkClicked="MBox1_BtnOkClicked" />
                <asp:TextBox ID="txtName" runat="server" 
                    CssClass="form-field" autocomplete="off" placeholder="Name"></asp:TextBox>
             <p class="error">
                   <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                                            ControlToValidate="txtName"
                                            ValidationGroup="UserValidationGroup1"
                                            SetFocusOnError="true"
                                            ErrorMessage="Please enter name" ForeColor="Red"
                                            Display="Dynamic"></asp:RequiredFieldValidator>
               </p>
             </div>
             <div class="contact-form"> 
                 <asp:TextBox ID="txtEmailId" runat="server" CssClass="form-field" autocomplete="off" placeholder="email"></asp:TextBox>
                <p class="error"> <asp:RequiredFieldValidator ID="rvEmailid" runat="server" ControlToValidate="txtEmailId" 
                   ValidationGroup="UserValidationGroup1"
                                            CssClass="failureNotification" ErrorMessage="Please enter Email Id"                                   
                                            Display="Dynamic" SetFocusOnError="true" ForeColor="Red"></asp:RequiredFieldValidator>
  <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" SetFocusOnError="true"
                                            ControlToValidate="txtEmailId" ValidationGroup="UserValidationGroup1"
                                            ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                        ErrorMessage="Enter Your valid email id" Display="Dynamic" ForeColor="Red"></asp:RegularExpressionValidator>
</p>
               </div>
             <div class="contact-form"> 
                  <asp:TextBox ID="txtMobile" runat="server" CssClass="form-field" autocomplete="off" placeholder="Phone"></asp:TextBox>
                <p class="error">
                   <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" 
                                            ControlToValidate="txtMobile"
                                            ValidationGroup="UserValidationGroup1"
                                            SetFocusOnError="true"
                                            ErrorMessage="Please enter mobile no" ForeColor="Red"
                                            Display="Dynamic"></asp:RequiredFieldValidator>
               </p>
                <p class="error">
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" SetFocusOnError="true"
                                            ControlToValidate="txtMobile" ValidationGroup="UserValidationGroup1"
                                            ValidationExpression="[0-9]{10,10}" ErrorMessage="Enter Your Vaild Mobile No" Display="Dynamic" ForeColor="Red"></asp:RegularExpressionValidator>  
                </p>
               </div>
               <div class="contact-form contact-textarea"> 
                   <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" CssClass="form-field" autocomplete="off" placeholder="Tell us more about what you are looking for"></asp:TextBox>
                  <p class="error">
                   <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                                            ControlToValidate="txtMessage"
                                            ValidationGroup="UserValidationGroup1"
                                            SetFocusOnError="true"
                                            ErrorMessage="Please enter message" ForeColor="Red"
                                            Display="Dynamic"></asp:RequiredFieldValidator>
               </p>
                 </div>
                 <%--<div class="contact-form"> 
                    <input class="form-field" type="text" placeholder="Enter the captcha">
                   </div>
                   <div class="contact-form">
                     <img class="captcha" src="site-assets/images/captcha.png">
                   </div>--%>
                   <div class="contact-form clsformsubmitbutton"> 
                        <asp:Button ID="btnSubmit" CssClass="clssubmitbtn" runat="server" 
                            ValidationGroup="UserValidationGroup1" Text="Submit" OnClick="btnSubmit_Click"  />
                     
                     </div>
                   <div class="contact-form">
                      <!-- <img id="imgid" src="https://crm.zoho.com/crm/CaptchaServlet?formId=dcbe8ecbdabe526a6fd3a62f6017982271970641bfe2396521a212240fdf383e&amp;grpid=3cc500101abee16b424d67860b5473bb33cd8ab0fd31519fb0e76a930012c594&amp;d1568686459265"> -->
                   </div>
          </div>
        </div>

      
      
    </div>
    
  </div>
</div>
</div>
<!--about-->
<!--Slider--> 
<!--<section>
  <div class="sliderTemp"> <img src="site-assets/images/slider/1.jpg"> </div>
</section>--> 



<div class="clearfix"></div>
<!--Services-->

<div class="clearfix"></div>
<!--video-->


<div class="clearfix"></div>
<!--<section class="cilentContainer">
  <div class="container">
    <div class="client">
      <div class="owl-carousel" id="clientSlider">
        <div class="item">
          <div class="clientLogo text-center"> <a href="http://www.google.com/"><img src="site-assets/images/logo/clientLogo/1.png"></a> </div>
        </div>
        <div class="item">
          <div class="clientLogo text-center"> <a href="http://www.google.com/"><img src="site-assets/images/logo/clientLogo/2.png"></a> </div>
        </div>
        <div class="item">
          <div class="clientLogo text-center"> <a href="javascript:void(0);"><img src="site-assets/images/logo/clientLogo/3.png"></a> </div>
        </div>
        <div class="item">
          <div class="clientLogo text-center"> <a href="javascript:void(0);"><img src="site-assets/images/logo/clientLogo/4.png"></a> </div>
        </div>
        <div class="item">
          <div class="clientLogo text-center"> <a href="javascript:void(0);"><img src="site-assets/images/logo/clientLogo/5.png"></a> </div>
        </div>
        <div class="item">
          <div class="clientLogo text-center"> <img src="site-assets/images/logo/clientLogo/1.png"> </div>
        </div>
      </div>
    </div>
  </div>
</section>-->
<!--<section class="quickLink clearDiv">
  <div class="container">
    <div class="link">
      <div class="col-4 linkList"> <a class="goLink" href="javascript:void(0);">
        <h3 class="linkListtext">Knowledge <br >
          <span class="smallText left-1">Center</span></h3>
        </a> </div>
        <div class="col-4 linkList"> <a class="goLink" href="javascript:void(0);">
        <h3 class="linkListtext">FAQ <br >
          <span class="smallText left-1">Here</span></h3>
        </a> </div>
       <div class="col-4 linkList"> <a class="goLink" href="javascript:void(0);">
        <h3 class="linkListtext">News <br >
          <span class="smallText left-1">& Updates</span></h3>
        </a> </div>
      
    </div>
  </div>
</section>-->

<!--Footer-->
<footer class="clearDiv">
  <div class="container">
    <div class="col-6 mb15">
      <div class="footerLink">
        <h6><span class="fooderIcon"><img src="site-assets/images/icon/services/Retail.png"></span> Retail  / Individual</h6>
        <ul class="linkListFooter li clearDiv hvr-wobble-horizontal">
            <li><a href="http://www.finzapp.com/DirectLeadForm.aspx">Personal Loan</a></li>
            <li><a href="http://www.finzapp.com/DirectLeadForm.aspx">Home Loan</a></li>
            <li><a href="http://www.finzapp.com/DirectLeadForm.aspx">Car Loan</a></li>
            <li><a href="http://www.finzapp.com/DirectLeadForm.aspx">Used Car Loan</a></li>
            <li><a href="http://www.finzapp.com/DirectLeadForm.aspx">Loan Against Property</a></li>
            <li><a href="http://www.finzapp.com/DirectLeadForm.aspx">Car Refinance</a></li>
          </ul>
        <!--<ul class="linkListFooter li clearDiv hvr-wobble-horizontal">
          <li><a href="javascript:void(0);">Two Wheeler Loans</a></li>
          <li><a href="javascript:void(0);">Educational Loans</a></li>
          <li><a href="javascript:void(0);">Home Equity Loans</a></li>
          <li><a href="javascript:void(0);">Loan Against Property </a></li>
        </ul>-->
      </div>
    </div>
    <div class="col-6 mb15">
      <div class="footerLink">
        <h6><span class="fooderIcon"><img src="site-assets/images/icon/services/SME.png"></span>Sme / Business </h6>
        <ul class="linkListFooter li clearDiv hvr-wobble-horizontal">
            <li><a href="http://www.finzapp.com/DirectLeadForm.aspx">Business Loans</a></li>
            <li><a href="http://www.finzapp.com/DirectLeadForm.aspx">Car Loans</a></li>
            <li><a href="http://www.finzapp.com/DirectLeadForm.aspx">Used Car Loans</a></li>
            <li><a href="http://www.finzapp.com/DirectLeadForm.aspx">Loan Against Property</a></li>
            <li><a href="http://www.finzapp.com/DirectLeadForm.aspx">Car Refinance</a></li>
          </ul>
        <!--<ul class="linkListFooter li clearDiv hvr-wobble-horizontal">
          <li><a href="javascript:void(0);">Two Wheeler Loans</a></li>
          <li><a href="javascript:void(0);">Educational Loans</a></li>
          <li><a href="javascript:void(0);">Home Equity Loans</a></li>
          <li><a href="javascript:void(0);">Loan Against Property </a></li>
        </ul>-->
      </div>
    </div>
    <!--<div class="col-6 ">
      <div class="footerLink">
        <h6><span class="fooderIcon"><img src="site-assets/images/icon/services/credit.png"></span>Credit Cards</h6>
      </div>
    </div>
    <div class="col-6">
      <div class="footerLink">
        <h6><span class="fooderIcon"><img src="site-assets/images/icon/services/insurance.png"></span>Insurance</h6>
      </div>
    </div>-->
    <div  class="col-12">
      <div class="clearfix"></div>
      <div class="footerLine clearDiv"></div>
      <div class="clearfix"></div>
      <div class="footerBottom">
        <div class="col-6 padding-left0">
          <ul class="footerInfo li">
            <li><span class="footerCall"><i class="fa fa-phone-square" aria-hidden="true"></i></span><a href="javascript:void(0);">+91 90430 33604</a></li>
            <li><span class="footerMail"><i class="fa fa-envelope" aria-hidden="true"></i></span><a href="javascript:void(0);">info@finzapp.com</a></li>
			<li><span class="footerMail"><i class="fa fa-users" aria-hidden="true"></i></span><a href="policy.html">Referer Partner Policy</a></li>
          </ul>
        </div>
        <div class="col-6 padding-right0"> 
          <!--  <div class="col-3 padding-right0">
            <h5 class="footerText text-right">Available on</h5>
          </div>-->
          <div class="col-12  padding-right0">
            <!-- <div class="playStore divAlgin"> <a href="https://play.google.com/store/apps/details?id=com.panobiz.finzapp&hl=en" class="hvr-bounce-to-right"><img src="site-assets/images/icon/google-app.png" class="appleIcon"></a> </div> -->
            <!--<div class="apple divAlgin"> <a href="javascript:void(0);" class="hvr-bounce-to-right"><img src="site-assets/images/icon/apple-app.png" class="appleIcon"></a> </div>
            --><div class="fRight mt10"> <a href="javascript:void(0);"> <i> <img src="site-assets/images/icon/ssl-icn.png" alt="ssl-icn" align="top"> </i> <span class="ssl">SSL Protect</span> </a> </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</footer>
<div class="footerbottom clearDiv">
  <div class="container">
    <div class="col-7 footer-webblockfirst padding-left0">
      <div class="copyRights">
        <p><span>&copy; </span>2021 Panobiz Business Technologies Pvt Ltd.</p>
      </div>
    </div>
    <div class="col-5 footer-webblocksecond padding-right0">
      <div class="developer text-right"> <a href="" class="developerLink"><a href="http://parampriti.com/" target="blank">ParamPriti</a> </div>
    </div>
  </div>
</div>


  
<script src="site-assets/js/jquery.min.js"></script> 
<script src="site-assets/js/owl.js"></script> 
<script src="site-assets/js/script.js"></script> 
<script src="site-assets/js/font-awesome.js"></script> 
<script src="site-assets/js/easing.min.js"></script> 
<script src="site-assets/js/SmoothScroll.js"></script> 
<!--slider--> 
<script type="text/javascript" src="site-assets/rs-plugin/js/jquery.themepunch.tools.min.js"></script> 
<script type="text/javascript" src="site-assets/rs-plugin/js/jquery.themepunch.revolution.min.js"></script>
<script type="text/javascript">
  $(document).ready(function() {
    $('.res_menu').click (function () {
      $('.menu').slideToggle(500);
    });
  });
</script>
    </form>
</body>
</html>
