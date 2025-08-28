<%@ Page Language="C#" AutoEventWireup="true" CodeFile="DirectLeadForm_SelfEmployed.aspx.cs" Inherits="DirectLeadForm_SelfEmployed" %>
<%@ Register Src="Resources/MBox.ascx" TagName="MBox" TagPrefix="uc1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <meta charset="utf-8">
<title>Finzapp</title>
<!--styles-->
<link rel="stylesheet" type="text/css" href="site-assets/css/core.css" />
<link rel="stylesheet" type="text/css" href="site-assets/css/grid.css" />
<link rel="stylesheet" type="text/css" href="site-assets/css/jquery-ui.css" />
<link rel="stylesheet" type="text/css" href="site-assets/css/materialize.css" />

<!--Google Fonts-->
<link href="https://fonts.googleapis.com/css?family=Oswald:200,300,400,500,600,700|Poppins:100,100i,200,200i,300,300i,400,400i,500,500i,600,600i,700,700i,800,800i,900,900i|Raleway:100,100i,200,300,400,500,600,700,800,900" rel="stylesheet">
</head>
<body>
    <form id="form1" runat="server">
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
              <li><a href="javascript:void(0);"><i class="fa fa-bell-o" aria-hidden="true"></i></a></li>
              <li> <a href="javascript:void(0);">Home</a> </li>
              <li> <a href="javascript:void(0);">FAQ's</a> </li>
              <li> <a href="javascript:void(0);">Contact</a> </li>
              <li> <a href="javascript:void(0);">Login</a> </li>
            </ul>
          </nav>
          <div class="clearfix"></div>
          <div class="nav-wrap">
            <div class="btn-menu"> <span></span> </div>
            <!-- //mobile menu button -->
            <div id="mainnav" class="mainnav">
              <ul class="menu  hvr-underline-from-center">
                <li><a href="javascript:void(0);">ABOUT </a></li>
                <li class="has-menu-mega"> <a href="#" title=""> Loans </a> <span class="menuArrow"></span>
                  <div class="menu-mega overflow">
                    <div class="subLeft divAlgin">
                      <ul class="subList">
                        <li class="active" data-tab="#submenu1">personal loan  1</li>
                        <li data-tab="#submenu2">personal loan  2</li>
                      </ul>
                    </div>
                    <div class="subRight divAlgin">
                      <div class="menuTab active"  id="submenu1">
                        <div class="colMenu">
                          <h4 class="menuTitle"><a href="">HDFC Bank</a></h4>
                          <ul class="menu-mega-child one-four">
                            <li> <a href="page-title.html" title="">HDFC Bank All Miles</a> </li>
                            <li> <a href="team-member.html" title="">HDFC Bank Diners Premium</a> </li>
                            <li> <a href="pricings.html" title="">HDFC Bank Diners Rewards</a> </li>
                            <li> <a href="testimonial.html" title="">HDFC Bank Doctors Superia</a> </li>
                            <li> <a href="icon-boxes.html" title="">HDFC Bank Moneyback</a> </li>
                            <li> <a href="progress-bar.html" title="">HDFC Bank Regalia</a> </li>
                            <li> <a href="page-title.html" title="">HDFC Bank Solitaire</a> </li>
                            <li> <a href="team-member.html" title="">Team Member</a> </li>
                            <li> <a href="pricings.html" title="">HDFC Bank Teachers Platinum</a> </li>
                            <li> <a href="page-title.html" title="">HDFC Bank All Miles</a> </li>
                            <li> <a href="team-member.html" title="">HDFC Bank Diners Premium</a> </li>
                            <li> <a href="pricings.html" title="">HDFC Bank Diners Rewards</a> </li>
                            <li> <a href="testimonial.html" title="">HDFC Bank Doctors Superia</a> </li>
                            <li> <a href="icon-boxes.html" title="">HDFC Bank Moneyback</a> </li>
                            <li> <a href="progress-bar.html" title="">HDFC Bank Regalia</a> </li>
                            <li> <a href="page-title.html" title="">HDFC Bank Solitaire</a> </li>
                          </ul>
                        </div>
                        <div class="colMenu">
                          <h4 class="menuTitle"><a href="">IndusInd Bank</a></h4>
                          <ul class="menu-mega-child one-four">
                            <li> <a href="page-title.html" title="">HDFC Bank All Miles</a> </li>
                            <li> <a href="team-member.html" title="">HDFC Bank Diners Premium</a> </li>
                            <li> <a href="pricings.html" title="">HDFC Bank Diners Rewards</a> </li>
                            <li> <a href="testimonial.html" title="">HDFC Bank Doctors Superia</a> </li>
                            <li> <a href="icon-boxes.html" title="">HDFC Bank Moneyback</a> </li>
                            <li> <a href="progress-bar.html" title="">HDFC Bank Regalia</a> </li>
                            <li> <a href="page-title.html" title="">HDFC Bank Solitaire</a> </li>
                            <li> <a href="pricings.html" title="">HDFC Bank Diners Rewards</a> </li>
                            <li> <a href="testimonial.html" title="">HDFC Bank Doctors Superia</a> </li>
                            <li> <a href="icon-boxes.html" title="">HDFC Bank Moneyback</a> </li>
                            <li> <a href="progress-bar.html" title="">HDFC Bank Regalia</a> </li>
                            <li> <a href="page-title.html" title="">HDFC Bank Solitaire</a> </li>
                          </ul>
                        </div>
                        <div class="colMenu">
                          <h4 class="menuTitle"><a href="">Axis Bank</a></h4>
                          <ul class="menu-mega-child one-four">
                            <li> <a href="page-title.html" title="">HDFC Bank All Miles</a> </li>
                            <li> <a href="team-member.html" title="">HDFC Bank Diners Premium</a> </li>
                            <li> <a href="pricings.html" title="">HDFC Bank Diners Rewards</a> </li>
                            <li> <a href="testimonial.html" title="">HDFC Bank Doctors Superia</a> </li>
                            <li> <a href="icon-boxes.html" title="">HDFC Bank Moneyback</a> </li>
                            <li> <a href="progress-bar.html" title="">HDFC Bank Regalia</a> </li>
                            <li> <a href="page-title.html" title="">HDFC Bank Solitaire</a> </li>
                            <li> <a href="team-member.html" title="">Team Member</a> </li>
                            <li> <a href="progress-bar.html" title="">HDFC Bank Regalia</a> </li>
                            <li> <a href="page-title.html" title="">HDFC Bank Solitaire</a> </li>
                          </ul>
                        </div>
                        <div class="colMenu">
                          <h4 class="menuTitle"><a href="">Indian Bank</a></h4>
                          <ul class="menu-mega-child one-four">
                            <li> <a href="page-title.html" title="">HDFC Bank All Miles</a> </li>
                            <li> <a href="team-member.html" title="">HDFC Bank Diners Premium</a> </li>
                            <li> <a href="pricings.html" title="">HDFC Bank Diners Rewards</a> </li>
                            <li> <a href="testimonial.html" title="">HDFC Bank Doctors Superia</a> </li>
                            <li> <a href="icon-boxes.html" title="">HDFC Bank Moneyback</a> </li>
                          </ul>
                        </div>
                      </div>
                      <div class="menuTab"  id="submenu2">
                        <div class="colMenu">
                          <h4 class="menuTitle"><a href="">State Bank</a></h4>
                          <ul class="menu-mega-child one-four">
                            <li> <a href="page-title.html" title="">HDFC Bank All Miles</a> </li>
                            <li> <a href="team-member.html" title="">HDFC Bank Diners Premium</a> </li>
                            <li> <a href="pricings.html" title="">HDFC Bank Diners Rewards</a> </li>
                            <li> <a href="testimonial.html" title="">HDFC Bank Doctors Superia</a> </li>
                            <li> <a href="icon-boxes.html" title="">HDFC Bank Moneyback</a> </li>
                            <li> <a href="progress-bar.html" title="">HDFC Bank Regalia</a> </li>
                            <li> <a href="page-title.html" title="">HDFC Bank Solitaire</a> </li>
                            <li> <a href="team-member.html" title="">Team Member</a> </li>
                            <li> <a href="pricings.html" title="">HDFC Bank Teachers Platinum</a> </li>
                            <li> <a href="page-title.html" title="">HDFC Bank All Miles</a> </li>
                            <li> <a href="team-member.html" title="">HDFC Bank Diners Premium</a> </li>
                            <li> <a href="pricings.html" title="">HDFC Bank Diners Rewards</a> </li>
                            <li> <a href="testimonial.html" title="">HDFC Bank Doctors Superia</a> </li>
                            <li> <a href="icon-boxes.html" title="">HDFC Bank Moneyback</a> </li>
                            <li> <a href="progress-bar.html" title="">HDFC Bank Regalia</a> </li>
                            <li> <a href="page-title.html" title="">HDFC Bank Solitaire</a> </li>
                          </ul>
                        </div>
                        <div class="colMenu">
                          <h4 class="menuTitle"><a href="">IndusInd Bank</a></h4>
                          <ul class="menu-mega-child one-four">
                            <li> <a href="page-title.html" title="">HDFC Bank All Miles</a> </li>
                            <li> <a href="team-member.html" title="">HDFC Bank Diners Premium</a> </li>
                            <li> <a href="pricings.html" title="">HDFC Bank Diners Rewards</a> </li>
                            <li> <a href="testimonial.html" title="">HDFC Bank Doctors Superia</a> </li>
                            <li> <a href="icon-boxes.html" title="">HDFC Bank Moneyback</a> </li>
                            <li> <a href="progress-bar.html" title="">HDFC Bank Regalia</a> </li>
                            <li> <a href="page-title.html" title="">HDFC Bank Solitaire</a> </li>
                            <li> <a href="team-member.html" title="">Team Member</a> </li>
                            <li> <a href="pricings.html" title="">HDFC Bank Teachers Platinum</a> </li>
                            <li> <a href="page-title.html" title="">HDFC Bank All Miles</a> </li>
                            <li> <a href="team-member.html" title="">HDFC Bank Diners Premium</a> </li>
                            <li> <a href="pricings.html" title="">HDFC Bank Diners Rewards</a> </li>
                            <li> <a href="testimonial.html" title="">HDFC Bank Doctors Superia</a> </li>
                            <li> <a href="icon-boxes.html" title="">HDFC Bank Moneyback</a> </li>
                            <li> <a href="progress-bar.html" title="">HDFC Bank Regalia</a> </li>
                            <li> <a href="page-title.html" title="">HDFC Bank Solitaire</a> </li>
                          </ul>
                        </div>
                        <div class="colMenu">
                          <h4 class="menuTitle"><a href="">Axis Bank</a></h4>
                          <ul class="menu-mega-child one-four">
                            <li> <a href="page-title.html" title="">HDFC Bank All Miles</a> </li>
                            <li> <a href="team-member.html" title="">HDFC Bank Diners Premium</a> </li>
                            <li> <a href="pricings.html" title="">HDFC Bank Diners Rewards</a> </li>
                            <li> <a href="testimonial.html" title="">HDFC Bank Doctors Superia</a> </li>
                            <li> <a href="icon-boxes.html" title="">HDFC Bank Moneyback</a> </li>
                            <li> <a href="progress-bar.html" title="">HDFC Bank Regalia</a> </li>
                            <li> <a href="page-title.html" title="">HDFC Bank Solitaire</a> </li>
                            <li> <a href="team-member.html" title="">Team Member</a> </li>
                            <li> <a href="pricings.html" title="">HDFC Bank Teachers Platinum</a> </li>
                            <li> <a href="page-title.html" title="">HDFC Bank All Miles</a> </li>
                            <li> <a href="team-member.html" title="">HDFC Bank Diners Premium</a> </li>
                            <li> <a href="pricings.html" title="">HDFC Bank Diners Rewards</a> </li>
                            <li> <a href="testimonial.html" title="">HDFC Bank Doctors Superia</a> </li>
                            <li> <a href="icon-boxes.html" title="">HDFC Bank Moneyback</a> </li>
                            <li> <a href="progress-bar.html" title="">HDFC Bank Regalia</a> </li>
                            <li> <a href="page-title.html" title="">HDFC Bank Solitaire</a> </li>
                          </ul>
                        </div>
                        <div class="colMenu">
                          <h4 class="menuTitle"><a href="">Indian Bank</a></h4>
                          <ul class="menu-mega-child one-four">
                            <li> <a href="page-title.html" title="">HDFC Bank All Miles</a> </li>
                            <li> <a href="team-member.html" title="">HDFC Bank Diners Premium</a> </li>
                            <li> <a href="pricings.html" title="">HDFC Bank Diners Rewards</a> </li>
                            <li> <a href="testimonial.html" title="">HDFC Bank Doctors Superia</a> </li>
                            <li> <a href="icon-boxes.html" title="">HDFC Bank Moneyback</a> </li>
                            <li> <a href="progress-bar.html" title="">HDFC Bank Regalia</a> </li>
                            <li> <a href="page-title.html" title="">HDFC Bank Solitaire</a> </li>
                            <li> <a href="team-member.html" title="">Team Member</a> </li>
                            <li> <a href="pricings.html" title="">HDFC Bank Teachers Platinum</a> </li>
                            <li> <a href="page-title.html" title="">HDFC Bank All Miles</a> </li>
                            <li> <a href="team-member.html" title="">HDFC Bank Diners Premium</a> </li>
                            <li> <a href="pricings.html" title="">HDFC Bank Diners Rewards</a> </li>
                            <li> <a href="testimonial.html" title="">HDFC Bank Doctors Superia</a> </li>
                            <li> <a href="icon-boxes.html" title="">HDFC Bank Moneyback</a> </li>
                            <li> <a href="progress-bar.html" title="">HDFC Bank Regalia</a> </li>
                            <li> <a href="page-title.html" title="">HDFC Bank Solitaire</a> </li>
                          </ul>
                        </div>
                      </div>
                    </div>
                  </div>
                  <!-- /.submenu menu-mega --> 
                </li>
                <li><a href="javascript:void(0);">CREDIT CARDS</a></li>
                <li><a href="javascript:void(0);">INSURANCE</a></li>
                <li><a href="javascript:void(0);">REFER & EARN</a></li>
                <li><a href="javascript:void(0);">HOW IT WORKS</a></li>
                <li><a href="javascript:void(0);">MORE</a></li>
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
      <h4 class="white pageName">personal Loan</h4>
    </div>
    <div class="col-6 titleRight">
      <h4 class="offer textRight"><a class="white offerLink" href=""><span class="offerIcon"><img src="site-assets/images/icon/offer.png "></span> Offers </a></h4>
    </div>
  </div>
</div>
<div class="clearfix"></div>
<div class="pageContainer">
  <div class="container">
    <div class="applyForm pTop30 pBottom30z">
      <h3 class=" applyTitle black pBottom30">Get custom deals and special discounts tailored just for you!</h3>
    </div>
    <div class="clearfix"></div>
    <div class="form pBottom30 divClear">
      <div class="col-8">
        <div class="row divClear pBottom30">
          <div class="col-3">
            <h6 class="heading">Your Designation in the firm <span class="required" style="color:red">*</span> </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
               <asp:DropDownList ID="ddlDesignation" runat="server" CssClass="selectOption">
                    <asp:ListItem>Select Designation</asp:ListItem>
                    <asp:ListItem Value="Partner">Partner</asp:ListItem>
                    <asp:ListItem Value="Director">Director</asp:ListItem>
                   <asp:ListItem Value="Proprietor">Proprietor</asp:ListItem>
                   <asp:ListItem Value="CEO">CEO</asp:ListItem>
                   <asp:ListItem Value="COO">COO</asp:ListItem>
                   <asp:ListItem Value="Finance Manager">Finance Manager</asp:ListItem>
                   <asp:ListItem Value="Others">Others</asp:ListItem>

                </asp:DropDownList>          
                <p class="error">
                   
                   <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ControlToValidate="ddlDesignation" 
                   ValidationGroup="UserValidationGroup1"
                      InitialValue="Select Designation"
                                            CssClass="failureNotification" ErrorMessage="Please select designtaion"                                   
                                            Display="Dynamic" SetFocusOnError="true" ForeColor="Red">

                   </asp:RequiredFieldValidator>
               </p>

            </div>
          </div>
        </div>
        <div class="row divClear pBottom30">
          <div class="col-3">
            <h6 class="heading">Nature of business <span class="required" style="color:red">*</span> </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                <asp:TextBox ID="txtNatureofBusiness" runat="server" CssClass="validate" autocomplete="off"></asp:TextBox>
<%--              <label for="txtEmployerName">Employer Name </label>--%>
               <p class="error">
                   
                   <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                                            ControlToValidate="txtNatureofBusiness"
                                            ValidationGroup="UserValidationGroup1"
                                            SetFocusOnError="true"
                                            ErrorMessage="Please enter the nature of business" ForeColor="Red"
                                            Display="Dynamic"></asp:RequiredFieldValidator>
               </p>

            </div>
          </div>
        </div>
        <div class="row divClear pBottom30">
          <div class="col-3">
            <h6 class="heading">Number of years in the same business  <span class="required" style="color:red">*</span>  </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                <asp:TextBox ID="txtNoOfYearsSameBusiness" runat="server" MaxLength="2" CssClass="validate" autocomplete="off"></asp:TextBox>
<%--              <label for="txtTotalWorkExp">Total work experience </label>--%>
               <p class="error">
                   
                   <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                                            ControlToValidate="txtNoOfYearsSameBusiness"
                                            ValidationGroup="UserValidationGroup1"
                                            SetFocusOnError="true"
                                            ErrorMessage="Please enter number of years in the same business" ForeColor="Red"
                                            Display="Dynamic"></asp:RequiredFieldValidator>
               </p>

            </div>
          </div>
        </div>
        <div class="row divClear pBottom30">
          <div class="col-3">
            <h6 class="heading">Total number of years in business <span class="required" style="color:red">*</span> </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                <asp:TextBox ID="txttotalnumber" MaxLength="2" runat="server" CssClass="validate" autocomplete="off"></asp:TextBox>
<%--              <label for="txtTotalWorkExp">Total work experience </label>--%>
               <p class="error">
                   
                   <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" 
                                            ControlToValidate="txttotalnumber"
                                            ValidationGroup="UserValidationGroup1"
                                            SetFocusOnError="true"
                                            ErrorMessage="Please enter total number of years in business" ForeColor="Red"
                                            Display="Dynamic"></asp:RequiredFieldValidator>
               </p>

            </div>
          </div>
        </div>
        <div class="row divClear pBottom30">
          <div class="col-3">
            <h6 class="heading">Office is own or rented </h6>
          </div>
          <div class="col-7">
            <ul class="divClear li chooseOption">
              <li class="selct">
                <input class="with-gap " name="group2" type="radio" id="rbOwn" runat="server" required  />
                <label class="addRadio" for="rbOwn">Own </label>
              </li>
              <li class="active selct">
                <input class="with-gap" name="group2" type="radio" id="rbRented" runat="server" required  />
                <label class="addRadio" for="rbRented">Rented </label>
              </li>
              
            </ul>
          </div>
          
        </div>
          <div class="row divClear pBottom30">
          <div class="col-3">
            <h6 class="heading">Have you filed IT returns for the last two years * </h6>
          </div>
          <div class="col-7">
            <ul class="divClear li chooseOption">
              <li class="selct">
                <input class="with-gap " name="group2" type="radio" id="rbYes" runat="server" required  />
                <label class="addRadio" for="rbYes">Yes </label>
              </li>
              <li class="active selct">
                <input class="with-gap" name="group2" type="radio" id="rbNo" runat="server" required  />
                <label class="addRadio" for="rbNo">No </label>
              </li>
              
            </ul>
          </div>
        </div>
          <div class="row divClear pBottom30">
          <div class="col-3">
            <h6 class="heading">Last year turnover (₹) <span class="required" style="color:red">*</span>  </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                <asp:TextBox ID="txtLastYearTurnOver" runat="server" CssClass="validate" autocomplete="off"></asp:TextBox>
<%--              <label for="txtTotalWorkExp">Number of years in the city </label>--%>
               <p class="error">
                   
                   <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                                            ControlToValidate="txtLastYearTurnOver"
                                            ValidationGroup="UserValidationGroup1"
                                            SetFocusOnError="true"
                                            ErrorMessage="Please enter last year turnover" ForeColor="Red"
                                            Display="Dynamic"></asp:RequiredFieldValidator>
               </p>

            </div>
          </div>
        </div>
          <div class="row divClear pBottom30">
          <div class="col-3">
            <h6 class="heading">Last year net profit (₹) <span class="required" style="color:red">*</span> </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                <asp:TextBox ID="txtLastYearProfit" runat="server" CssClass="validate" autocomplete="off"></asp:TextBox>
<%--              <label for="txtTotalWorkExp">Number of years in the city </label>--%>
               <p class="error">
                   
                   <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                                            ControlToValidate="txtLastYearProfit"
                                            ValidationGroup="UserValidationGroup1"
                                            SetFocusOnError="true"
                                            ErrorMessage="Please enter last year profit" ForeColor="Red"
                                            Display="Dynamic"></asp:RequiredFieldValidator>
               </p>

            </div>
          </div>
        </div>
          <div class="row divClear pBottom30">
          <div class="col-3">
            <h6 class="heading">Last year depreciation  (₹) </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                <asp:TextBox ID="txtLastYeardepreciation" runat="server" CssClass="validate" autocomplete="off"></asp:TextBox>
<%--              <label for="txtTotalWorkExp">Number of years in the city </label>--%>
               

            </div>
          </div>
        </div>
          <div class="row divClear pBottom30" id="dvPartnerSalary">
          <div class="col-3">
            <h6 class="heading">Last year partner / director salary  (₹) </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                <asp:TextBox ID="txtLastYearPartnerSalary" runat="server" CssClass="validate" autocomplete="off"></asp:TextBox>
<%--              <label for="txtTotalWorkExp">Number of years in the city </label>--%>
               

            </div>
          </div>
        </div>
          <div class="row divClear pBottom30">
          <div class="col-3">
            <h6 class="heading">Previous year turnover (₹) <span class="required" style="color:red">*</span> </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                <asp:TextBox ID="txtPreviousYear" runat="server" CssClass="validate" autocomplete="off"></asp:TextBox>
<%--              <label for="txtTotalWorkExp">Number of years in the city </label>--%>
               <p class="error">
                   
                   <asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server" 
                                            ControlToValidate="txtPreviousYear"
                                            ValidationGroup="UserValidationGroup1"
                                            SetFocusOnError="true"
                                            ErrorMessage="Please enter previous year turnover" ForeColor="Red"
                                            Display="Dynamic"></asp:RequiredFieldValidator>
               </p>

            </div>
          </div>
        </div>
          <div class="row divClear pBottom30">
          <div class="col-3">
            <h6 class="heading">Previous year net profit (₹) <span class="required" style="color:red">*</span> </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                <asp:TextBox ID="txtPreviousYearNetProfit" runat="server" CssClass="validate" autocomplete="off"></asp:TextBox>
<%--              <label for="txtTotalWorkExp">Number of years in the city </label>--%>
               <p class="error">
                   
                   <asp:RequiredFieldValidator ID="RequiredFieldValidator11" runat="server" 
                                            ControlToValidate="txtPreviousYearNetProfit"
                                            ValidationGroup="UserValidationGroup1"
                                            SetFocusOnError="true"
                                            ErrorMessage="Please enter previous year profit" ForeColor="Red"
                                            Display="Dynamic"></asp:RequiredFieldValidator>
               </p>

            </div>
          </div>
        </div>
          <div class="row divClear pBottom30">
          <div class="col-3">
            <h6 class="heading">Previous year depreciation (₹) </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                <asp:TextBox ID="txtPreviousYearDepreciation" runat="server" CssClass="validate" autocomplete="off"></asp:TextBox>
<%--              <label for="txtTotalWorkExp">Number of years in the city </label>--%>
               

            </div>
          </div>
        </div>
          <div class="row divClear pBottom30" id="dvPartnerPreviousSalary">
          <div class="col-3">
            <h6 class="heading">Previous year partner / director salary (₹)</h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                <asp:TextBox ID="txtPreviousYearSalary" runat="server" CssClass="validate" autocomplete="off"></asp:TextBox>
<%--              <label for="txtTotalWorkExp">Number of years in the city </label>--%>
               

            </div>
          </div>
        </div>
        <div class="row divClear pBottom30">
          <div class="col-3">
            <h6 class="heading">Any existing Loans </h6>
          </div>
          <div class="col-7">
            <ul class="divClear li chooseOption">
              <li class="selct">
                <input class="with-gap " name="group4" type="radio" id="rbLoanYes" runat="server" required  />
                <label class="addRadio" for="rbLoanYes">Yes </label>
              </li>
              <li class="active selct">
                <input class="with-gap" name="group4" type="radio" id="rbLoanNo" runat="server" required  />
                <label class="addRadio" for="rbLoanNo">No </label>
              </li>
              
            </ul>
          </div>
          
        </div>
          <div class="row divClear pBottom30" id="dvhowmanyloans" style="display:none">
          <div class="col-3">
            <h6 class="heading">How many loans <span class="required" style="color:red">*</span> </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                <asp:TextBox ID="txthowManyLoans" runat="server" CssClass="validate" MaxLength="2" autocomplete="off"></asp:TextBox>
<%--              <label for="txthowManyLoans">How many loans</label>--%>
               <p class="error">
                   
                   <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" 
                                            ControlToValidate="txthowManyLoans"
                                            ValidationGroup="UserValidationGroup1"
                                            SetFocusOnError="true"
                                            ErrorMessage="Please enter how many loans" ForeColor="Red"
                                            Display="Dynamic"></asp:RequiredFieldValidator>
               </p>

            </div>
          </div>
        </div>
          <div class="row divClear pBottom30" id="dvexistingemi" style="display:none">
          <div class="col-3">
            <h6 class="heading">Total Monthly EMI Amount (₹) <span class="required" style="color:red">*</span> </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                <asp:TextBox ID="txtExistingEMItotal" runat="server" CssClass="validate" MaxLength="8" autocomplete="off"></asp:TextBox>
<%--              <label for="txtExistingEMItotal">Existing EMIs total </label>--%>
               <p class="error">
                   
                   <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" 
                                            ControlToValidate="txtExistingEMItotal"
                                            ValidationGroup="UserValidationGroup1"
                                            SetFocusOnError="true"
                                            ErrorMessage="Please enter EMI Total" ForeColor="Red"
                                            Display="Dynamic"></asp:RequiredFieldValidator>
               </p>

            </div>
          </div>
        </div>
          <div class="row divClear pBottom30" id="dvdelayrepayment" style="display:none">
          <div class="col-3">
            <h6 class="heading">Any delay in repayment in any EMIs in the last 6 months   </h6>
          </div>
          <div class="col-7">
            <ul class="divClear li chooseOption">
              <li class="selct">
                <input class="with-gap " name="group10" type="radio" id="rbDelayYes" runat="server"  />
                <label class="addRadio" for="rbDelayYes">Yes </label>
              </li>
              <li class="active selct">
                <input class="with-gap" name="group10" type="radio" id="rbDelayNo" runat="server"  />
                <label class="addRadio" for="rbDelayNo">No </label>
              </li>
              
            </ul>
          </div>
        </div>
          <div class="row divClear pBottom30">
          <div class="col-3">
            <h6 class="heading">Primary Bank Name </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                <asp:TextBox ID="txtPrimaryBankName" runat="server" CssClass="validate" autocomplete="off"></asp:TextBox>
<%--              <label for="txtPrimaryBankName">Primary Bank Name  </label>--%>
               

            </div>
          </div>
        </div>
          <div class="row divClear pBottom30">
          <div class="col-3">
            <h6 class="heading">Last one year bank statement <span class="required" style="color:red">*</span>  </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
<asp:FileUpload ID="flBankStmt" runat="server" />
<asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" 
    ErrorMessage="Please upload bank statement" Display="Dynamic" ControlToValidate="flBankStmt" 
    ForeColor="red" 
    ValidationGroup="UserValidationGroup1"></asp:RequiredFieldValidator>                    
                         <asp:RegularExpressionValidator id="RegularExpressionValidator1" runat="server" 
                             ErrorMessage="upload document must be of type pdf"
                             ForeColor="red"
                             Display="Dynamic" ValidationExpression="([a-zA-Z0-9\s_\\.\-:])+(.pdf|.PDF)$" 
                             ValidationGroup="val" ControlToValidate="flBankStmt" />
                              
            </div>
          </div>
              
        </div>
          <div class="row divClear pBottom30">
          <div class="col-3">
            <h6 class="heading">Latest IT returns <span class="required" style="color:red">*</span> </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
<asp:FileUpload ID="flITReturns" runat="server" />
<asp:RequiredFieldValidator ID="RequiredFieldValidator12" runat="server" 
    ErrorMessage="Please upload IT Returns statement" Display="Dynamic" ControlToValidate="flBankStmt" 
    ForeColor="red" 
    ValidationGroup="UserValidationGroup1"></asp:RequiredFieldValidator>                    
                         <asp:RegularExpressionValidator id="RegularExpressionValidator2" runat="server" 
                             ErrorMessage="upload document must be of type pdf"
                             ForeColor="red"
                             Display="Dynamic" ValidationExpression="([a-zA-Z0-9\s_\\.\-:])+(.pdf|.PDF)$" 
                             ValidationGroup="val" ControlToValidate="flITReturns" />
                              
            </div>
          </div>
              <div class="col-2 ">
                              <uc1:MBox ID="MBox1" runat="server" OnBtnOkClicked="MBox1_BtnOkClicked" />

            <asp:Button ID="btnSubmit" CssClass="btn waves-effect waves-light fRight sub" runat="server"
                            ValidationGroup="UserValidationGroup1" Text="Submit" OnClick="btnSubmit_Click"  />
          </div>
        </div>
      </div>
      <div class="col-4 text-right padding-right0 mt30"> <img class="dreamImg" src="site-assets/images/inner-page/details.jpg"> </div>
    </div>
    <div class="clearfix"></div>
    <div class="bankContainer divClear">
      <div class="bank">
        <div class="bankHeader divClear">
          <div class="section s1"><i class="fa fa-compress" aria-hidden="true"></i></div>
          <div class="section s2">
            <h4>Bank Name <span class="selectArrow"><i class="fa fa-angle-down" aria-hidden="true"></i></span></h4>
          </div>
          <div class="section s3">
            <h4>Interest <span class="selectArrow"><i class="fa fa-angle-down" aria-hidden="true"></i></span></h4>
          </div>
          <div class="section s4">
            <h4>Processing Fees</h4>
          </div>
          <div class="section s5">
            <h4>Tenure</h4>
          </div>
          <div class="section s6">
            <h4>Action</h4>
          </div>
        </div>
      </div>
      <div class="bankList divClear hvr-shadow">
        <div class="section b1">
          <ul class="divClear text-center vMiddle">
            <li>
              <input type="checkbox" class="filled-in" id="filled-in-box"  />
              <label class="check" for="filled-in-box"></label>
            </li>
          </ul>
        </div>
        <div class="section b2"> <span> <img src="site-assets/images/bankLogo/hdfc.png"></span> </div>
        <div class="section b3">
          <p>14.75% onwards</p>
        </div>
        <div class="section b4">
          <p>1.00% + ST</p>
        </div>
        <div class="section b5">
          <p>11-55 Years</p>
        </div>
        <div class="section b6">
          <div class="popular"><span class="popularTxt"><i class="fa fa-star-o" aria-hidden="true"></i> popular</span></div>
          <div class="applybtn divClear"><a class="applyNow" href="">Apply</a></div>
          <div class="clearfix"></div>
          <div class="details"> <a class="detailsLink" href="">Details</a> </div>
        </div>
      </div>
      <div class="bankList divClear hvr-shadow">
        <div class="section b1">
          <ul class="divClear text-center vMiddle">
            <li>
              <input type="checkbox" class="filled-in" id="filled-in-box"  checked="checked"  />
              <label class="check" for="filled-in-box"></label>
            </li>
          </ul>
        </div>
        <div class="section b2"> <span> <img src="site-assets/images/bankLogo/hdfc.png"></span> </div>
        <div class="section b3">
          <p>14.75% onwards</p>
        </div>
        <div class="section b4">
          <p>1.00% + ST</p>
        </div>
        <div class="section b5">
          <p>11-55 Years</p>
        </div>
        <div class="section b6">
          <div class="popular"><span class="popularTxt"><i class="fa fa-star-o" aria-hidden="true"></i> popular</span></div>
          <div class="applybtn divClear"><a class="applyNow" href="">Apply</a></div>
          <div class="clearfix"></div>
          <div class="details"> <a class="detailsLink" href="">Details</a> </div>
        </div>
      </div>
      <div class="bankList divClear hvr-shadow">
        <div class="section b1">
          <ul class="divClear text-center vMiddle">
            <li>
              <input type="checkbox" class="filled-in" id="filled-in-box"  />
              <label class="check" for="filled-in-box"></label>
            </li>
          </ul>
        </div>
        <div class="section b2"> <span> <img src="site-assets/images/bankLogo/hdfc.png"></span> </div>
        <div class="section b3">
          <p>14.75% onwards</p>
        </div>
        <div class="section b4">
          <p>1.00% + ST</p>
        </div>
        <div class="section b5">
          <p>11-55 Years</p>
        </div>
        <div class="section b6">
          <div class="popular"><span class="popularTxt"><i class="fa fa-star-o" aria-hidden="true"></i> popular</span></div>
          <div class="applybtn divClear"><a class="applyNow" href="">Apply</a></div>
          <div class="clearfix"></div>
          <div class="details"> <a class="detailsLink" href="">Details</a> </div>
        </div>
      </div>
      <div class="bankList divClear hvr-shadow">
        <div class="section b1">
          <ul class="divClear text-center vMiddle">
            <li>
              <input type="checkbox" class="filled-in" id="filled-in-box"  checked="checked"  />
              <label class="check" for="filled-in-box"></label>
            </li>
          </ul>
        </div>
        <div class="section b2"> <span> <img src="site-assets/images/bankLogo/hdfc.png"></span> </div>
        <div class="section b3">
          <p>14.75% onwards</p>
        </div>
        <div class="section b4">
          <p>1.00% + ST</p>
        </div>
        <div class="section b5">
          <p>11-55 Years</p>
        </div>
        <div class="section b6">
          <div class="popular"><span class="popularTxt"><i class="fa fa-star-o" aria-hidden="true"></i> popular</span></div>
          <div class="applybtn divClear"><a class="applyNow" href="">Apply</a></div>
          <div class="clearfix"></div>
          <div class="details"> <a class="detailsLink" href="">Details</a> </div>
        </div>
      </div>
    </div>
  </div>
</div>
<!--Footer-->
<footer class="clearDiv">
  <div class="container">
    <div class="col-6 mb15">
      <div class="footerLink">
        <h6><span class="fooderIcon"><img src="site-assets/images/icon/services/Retail.png"></span> Retail  / Individual</h6>
        <ul class="linkListFooter li clearDiv hvr-wobble-horizontal">
          <li><a href="javascript:void(0);">Personal Loans</a></li>
          <li><a href="javascript:void(0);">Home Loans</a></li>
          <li><a href="javascript:void(0);">Car Loans</a></li>
          <li><a href="javascript:void(0);">Used Car Loans</a></li>
          <li><a href="javascript:void(0);">Loan Against Property</a></li>
        </ul>
        
      </div>
    </div>
    <div class="col-6 mb15">
      <div class="footerLink">
        <h6><span class="fooderIcon"><img src="site-assets/images/icon/services/SME.png"></span>Sme / Business </h6>
        <ul class="linkListFooter li clearDiv hvr-wobble-horizontal">
          <li><a href="javascript:void(0);">Business Loans</a></li>          
          <li><a href="javascript:void(0);">Car Loans</a></li>
          <li><a href="javascript:void(0);">Used Car Loans</a></li>
          <li><a href="javascript:void(0);">Vehicle Refinance</a></li>
        </ul>
        
      </div>
    </div>
    
    <div  class="col-12">
      <div class="clearfix"></div>
      <div class="footerLine clearDiv"></div>
      <div class="clearfix"></div>
      <div class="footerBottom">
        <div class="col-6 padding-left0">
          <ul class="footerInfo li">
            <li><span class="footerCall"><i class="fa fa-phone-square" aria-hidden="true"></i></span><a href="javascript:void(0);">+91 90430 33604</a></li>
            <li><span class="footerMail"><i class="fa fa-envelope" aria-hidden="true"></i></span><a href="javascript:void(0);">info@finzapp.com</a></li>
              <li><span class="footerMail"><i class="fa fa-envelope" aria-hidden="true"></i></span><a href="policy.html">Referer Partner Policy</a></li>
          </ul>
        </div>
        <div class="col-6 padding-right0"> 
          <!--  <div class="col-3 padding-right0">
            <h5 class="footerText text-right">Available on</h5>
          </div>-->
          <div class="col-12  padding-right0">
            <!-- <div class="playStore divAlgin"> <a href="javascript:void(0);" class="hvr-bounce-to-right"><img src="site-assets/images/icon/google-app.png" class="appleIcon"></a> </div>
            <div class="apple divAlgin"> <a href="javascript:void(0);" class="hvr-bounce-to-right"><img src="site-assets/images/icon/apple-app.png" class="appleIcon"></a> </div> -->
            <div class="fRight mt10"> <a href="javascript:void(0);"> <i> <img src="site-assets/images/icon/ssl-icn.png" alt="ssl-icn" align="top"> </i> <span class="ssl">SSL Protect</span> </a> </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</footer>
<div class="footerbottom clearDiv">
  <div class="container">
    <div class="col-5 padding-left0">
      <div class="copyRights">
        <p><span>&copy; </span>2022 Panobiz Business Technologies Pvt Ld.</p>
      </div>
    </div>
    
    <div class="col-2 padding-right0">
      <div class="developer text-right"> <a href="" class="developerLink">ParamPriti</a> </div>
    </div>
  </div>
</div>
<script src="site-assets/js/jquery.min.js"></script> 
<script src="site-assets/js/script.js"></script> 
<script src="site-assets/js/font-awesome.js"></script> 
<script src="site-assets/js/easing.min.js"></script> 
<script src="site-assets/js/SmoothScroll.js"></script> 
<!--slider--> 
<script src="site-assets/js/materialize.js"></script>
                <script src="site-assets/js/selectDrop.js"></script>

        <script>
             $(document).ready(function () {

         $('[id^=txtNoOfYearsSameBusiness]').keypress(validateNumber);

         $('[id^=txttotalnumber]').keypress(validateNumber);

         $('[id^=txthowManyLoans]').keypress(validateNumber);

                 $('[id^=txtExistingEMItotal]').keypress(validateNumber);
                 $('[id^=txtLastYearTurnOver]').keypress(validateNumber);
                 $('[id^=txtLastYearProfit]').keypress(validateNumber);
                 $('[id^=txtLastYeardepreciation]').keypress(validateNumber);
                 $('[id^=txtLastYearPartnerSalary]').keypress(validateNumber);
                 $('[id^=txtPreviousYear]').keypress(validateNumber);
                 $('[id^=txtPreviousYearNetProfit]').keypress(validateNumber);
                 $('[id^=txtPreviousYearDepreciation]').keypress(validateNumber);
                 $('[id^=txtPreviousYearSalary]').keypress(validateNumber);
         });  

            	var $disabledResults = $(".js-example-disabled-results");
$disabledResults.select2();
	$('select').material_select();

                    $('#ddlDesignation').change(function () {
               
             var occ = $('#ddlDesignation').val();
             if (occ == "Partner" || occ == "Proprietor") {
                 $("#dvPartnerSalary").attr("style", "display:block;");
                 $("#dvPartnerPreviousSalary").attr("style", "display:block;");


             }
             else {
                 $("#dvPartnerSalary").attr("style", "display:none;");
                 $("#dvPartnerPreviousSalary").attr("style", "display:none;");

                 
             }
            });

$("input[name='group4']").change(function(){
    // Do something interesting here
    var valur = $("input[name='group4']:checked").val();
    if (valur == "rbLoanYes") {
        $("#dvhowmanyloans").attr("style", "display:block;");
        $("#dvexistingemi").attr("style", "display:block;");
        $("#dvdelayrepayment").attr("style", "display:block;");
        ValidatorEnable(document.getElementById("<%=RequiredFieldValidator5.ClientID %>"), true);
        ValidatorEnable(document.getElementById("<%=RequiredFieldValidator6.ClientID %>"), true);


    }
    else {
      $("#dvhowmanyloans").attr("style", "display:none;");
        $("#dvexistingemi").attr("style", "display:none;");
        $("#dvdelayrepayment").attr("style", "display:none;");
          ValidatorEnable(document.getElementById("<%=RequiredFieldValidator5.ClientID %>"), false);
        ValidatorEnable(document.getElementById("<%=RequiredFieldValidator6.ClientID %>"), false);


    }

});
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
  function showTurnoverNumber(parameters) {
        if (parameters != "") {
            var convert = get_rupees_in_words(parameters, 0);
            $("#wordTurnover").text(convert);
        }
    }
 function get_rupees_in_words(str, recursive_call_count) {
  if(recursive_call_count > 1) {
    	return "conversion is not feasible";
    }
	var len = str.length;
	var ten_plus = convert_to_word(str, false);
        var words = ten_plus != undefined ?  ten_plus : "";
        if ((len == 2 || len == 1)  && ten_plus != undefined) {
            if (recursive_call_count == 0) {
                words = words + " rupees";
            }
            return words;
        }
        if (recursive_call_count == 0) {
        	if(ten_plus != undefined) {
            	words = " and " + words + " rupees";
            } else {
            	words = words + " rupees";
            }
        }
    
    var hundred = convert_to_word(str.slice(0, len-2), true);
  words = hundred != undefined ? hundred + " hundred " + words : words;
    if(len == 3) {
    	return words;
    }
    
    var thousand = convert_to_word(str.slice(0, len-3), false);
	words = thousand != undefined ? thousand  + " thousand " + words : words;
    if(len <= 5) {
    	return words;
    }
    
    var lakh = convert_to_word(str.slice(0, len-5), false);
    words =  lakh != undefined ? lakh + " lakh " + words : words;
    if(len <= 7) {
    	return words;
    }
    
    recursive_call_count = recursive_call_count + 1;
    return get_rupees_in_words(str.slice(0, len-7), recursive_call_count) + " crore " + words;
}

        </script>
    </form>
</body>
</html>
