<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UCHeader.ascx.cs" Inherits="includes_UCHeader" %>
<header class="clearDiv">
  <div class="container">
    <div class="headerContent">
      <div class="col-3 padding-left0">
        <div class="logo before after"> <a href="javascript:void(0)"> <img class="logoImg" src="site-assets/images/logo/Finzapp-Logo.png"> </a> </div>
      </div>
      <div class="col-9">
        <div class="navContent">
          <nav>
            <ul class="navMenu li hvr-push">
              <li> <a href="index.aspx">Home</a> </li>
              <li> <a href="contactus.aspx">Contact</a> </li>
              <li runat="server" id="liLogin"> <a href="Login.aspx">Login</a> </li>
              <li runat="server" id="liLogin1"><asp:Label ID="lblLoginUserName" runat="server" ForeColor="Black"></asp:Label> |  <asp:LinkButton ID="lnkSignOut"  runat="server" onclick="lnkSignOut_Click" ForeColor="Black">Log Out</asp:LinkButton></li>
            </ul>
          </nav>
          <div class="clearfix"></div>
          <!--<div class="mainMenu"><ul class="menu li hvr-underline-from-center"><li><a href="javascript:void(0);">About</a></li><li><a href="javascript:void(0);">Loans</a><span class="downArrow"><i class="fa fa-angle-down" aria-hidden="true"></i></span></li><li><a href="javascript:void(0);">Credit Cards</a></li><li><a href="javascript:void(0);">Insurance</a><span class="downArrow"><i class="fa fa-angle-down" aria-hidden="true"></i></span></li><li><a href="javascript:void(0);">Refer & Earn </a></li><li><a href="javascript:void(0);">How it Works</a></li><li><a href="javascript:void(0);">More</a><span class="downArrow"><i class="fa fa-angle-down" aria-hidden="true"></i></span></li></ul></div>-->
          <div class="nav-wrap">
            <div class="btn-menu"> <span></span> </div>
            <!-- //mobile menu button -->
            <div id="mainnav" class="mainnav">
              <ul class="menu  hvr-underline-from-center">
              <li><a href="aboutus.aspx">ABOUT </a></li>
               <li><a href="DirectLeadForm.aspx">DIRECT APPLY</a></li>
              <!-- <li><a href="ReferAndEarn.aspx">REFER & EARN</a></li> -->
             
           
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