<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Thankyou.aspx.cs" Inherits="Thankyou" %>
<%@ Register Src="includes/UCHeader.ascx" TagName="UCHeader" TagPrefix="uc2" %>
<%@ Register Src="includes/UCFooter.ascx" TagName="UCFooter" TagPrefix="uc3" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta charset="utf-8">
<title>Finzapp</title>
<!--styles-->
<link rel="stylesheet" type="text/css" href="site-assets/css/core.css" />
<link rel="stylesheet" type="text/css" href="site-assets/css/grid.css" />
<link rel="stylesheet"  type="text/css" href="site-assets/css/selectDrop.css">
<link rel="stylesheet"  type="text/css" href="site-assets/css/materialize.css">

<!--Google Fonts-->
<link href="https://fonts.googleapis.com/css?family=Oswald:200,300,400,500,600,700|Poppins:100,100i,200,200i,300,300i,400,400i,500,500i,600,600i,700,700i,800,800i,900,900i|Raleway:100,100i,200,300,400,500,600,700,800,900" rel="stylesheet">

</head>
<body>
    <form id="form1" runat="server">
      <!--Header-->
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
                  <div class="btn-menu"> <span></span> </div>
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
<div class="innerTitle">
  <div class="container">
    <div class="col-6 titleLeft">
      <h4 class="white pageName"></h4>
      <span class="dwn-rgt"><i class="fa fa-angle-right"></i></span>
      <h2 class="bnk-name"></h2>
    </div>
    <div class="col-6 titleRight">
    </div>
  </div>
</div>
<div class="clearfix"></div>
<div class="pageContainer bg divClear">
  <div class="container">
    <div class="contactInfo divClear">
      <div class="contactLeft divAlgin" style="height:820px">
<%--        <h4 class="contactTitle">Direct Lead</h4>--%>
          <h2>Thanks for Applying in FinzApp</h2>
          <br />
          <br />
          <h4 class="contactTitle">Would you like to Fill Detailed Application form? </h4>
          <br />
          <div style="padding-left:370px">
          <asp:Button ID="btnSubmit" CssClass="btn waves-effect waves-light" runat="server"
                            ValidationGroup="UserValidationGroup1" Text="Yes" OnClick="btnSubmit_Click"  />
          
           <asp:Button ID="Button1" CssClass="btn waves-effect waves-light" runat="server" 
                           Text="No Thanks" OnClick="btnCancel_Click"  />
          
          </div>
           

      </div>
     
    </div>
  </div>
</div>

<!--Footer-->
 <uc3:UCFooter ID="Footer" runat="server"/>
       
    </form>
    <script src="site-assets/js/font-awesome.js"></script> 
</body>
</html>
