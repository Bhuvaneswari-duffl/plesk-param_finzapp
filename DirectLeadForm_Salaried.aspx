<%@ Page Language="C#" AutoEventWireup="true" CodeFile="DirectLeadForm_Salaried.aspx.cs" Inherits="DirectLeadForm_Salaried" %>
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
      <h4 class="white pageName"></h4>
    </div>
    <div class="col-6 titleRight">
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
            <h6 class="heading">Name of Employer <span class="required" style="color:red">*</span> </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                <asp:TextBox ID="txtEmployerName" runat="server" CssClass="validate" autocomplete="off"></asp:TextBox>
<%--              <label for="txtEmployerName">Employer Name </label>--%>
               <p class="error">
                   
                   <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" 
                                            ControlToValidate="txtEmployerName"
                                            ValidationGroup="UserValidationGroup1"
                                            SetFocusOnError="true"
                                            ErrorMessage="Please enter employer name" ForeColor="Red"
                                            Display="Dynamic"></asp:RequiredFieldValidator>
               </p>

            </div>
          </div>
        </div>
        <div class="row divClear pBottom30">
          <div class="col-3">
            <h6 class="heading">Number of years in this company <span class="required" style="color:red">*</span> </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                <asp:TextBox ID="txtNoOfCompanyYears" runat="server" CssClass="validate" autocomplete="off"></asp:TextBox>
<%--              <label for="txtEmployerName">Employer Name </label>--%>
               <p class="error">
                   
                   <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                                            ControlToValidate="txtNoOfCompanyYears"
                                            ValidationGroup="UserValidationGroup1"
                                            SetFocusOnError="true"
                                            ErrorMessage="Please enter no of years in company" ForeColor="Red"
                                            Display="Dynamic"></asp:RequiredFieldValidator>
               </p>

            </div>
          </div>
        </div>
        <div class="row divClear pBottom30">
          <div class="col-3">
            <h6 class="heading">Total years of work experience </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                <asp:TextBox ID="txtTotalWorkExp" runat="server" CssClass="validate" autocomplete="off"></asp:TextBox>
<%--              <label for="txtTotalWorkExp">Total work experience </label>--%>
               <p class="error">
                   
                   <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                                            ControlToValidate="txtTotalWorkExp"
                                            ValidationGroup="UserValidationGroup1"
                                            SetFocusOnError="true"
                                            ErrorMessage="Please enter total work experience" ForeColor="Red"
                                            Display="Dynamic"></asp:RequiredFieldValidator>
               </p>

            </div>
          </div>
        </div>
        <div class="row divClear pBottom30">
          <div class="col-3">
            <h6 class="heading">Martial Status</h6>
          </div>
          <div class="col-7">
            <ul class="divClear li chooseOption">
              <li class="selct">
                <input class="with-gap " name="group1" type="radio" id="rbMarried" runat="server" required  />
                <label class="addRadio" for="rbMarried">Married </label>
              </li>
              <li class="active selct">
                <input class="with-gap" name="group1" type="radio" id="rbSingle" runat="server" required />
                <label class="addRadio" for="rbSingle">Single </label>
              </li>
              <li class="selct">
                <input class="with-gap" name="group1" type="radio" id="rbSeparated" runat="server" required />
                <label class="addRadio" for="rbSeparated">Separated</label>
              </li>
            </ul>
          </div>
        </div>
        <div class="row divClear pBottom30" id="dvSpouse" style="display:none">
          <div class="col-3">
            <h6 class="heading">Is spouse working </h6>
          </div>
          <div class="col-7">
            <ul class="divClear li chooseOption">
              <li class="selct">
                <input class="with-gap " name="group2" type="radio" id="rbYes" runat="server"  />
                <label class="addRadio" for="rbYes">Yes </label>
              </li>
              <li class="active selct">
                <input class="with-gap" name="group2" type="radio" id="rbNo" runat="server"  />
                <label class="addRadio" for="rbNo">No </label>
              </li>
              
            </ul>
          </div>
          
        </div>
          <div class="row divClear pBottom30">
          <div class="col-3">
            <h6 class="heading">Number of years in the same residence <span class="required" style="color:red">*</span> </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                <asp:TextBox ID="txtNoOfYearResidence" runat="server" CssClass="validate" autocomplete="off"></asp:TextBox>
<%--              <label for="txtNoOfYearResidence">Number of years in the same residence </label>--%>
               <p class="error">
                   
                   <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                                            ControlToValidate="txtNoOfYearResidence"
                                            ValidationGroup="UserValidationGroup1"
                                            SetFocusOnError="true"
                                            ErrorMessage="Please enter no of years in same residence" ForeColor="Red"
                                            Display="Dynamic"></asp:RequiredFieldValidator>
               </p>

            </div>
          </div>
        </div>
          <div class="row divClear pBottom30">
          <div class="col-3">
            <h6 class="heading">Number of years in the city <span class="required" style="color:red">*</span> </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                <asp:TextBox ID="txtNoOfYearsCity" runat="server" CssClass="validate" autocomplete="off"></asp:TextBox>
<%--              <label for="txtTotalWorkExp">Number of years in the city </label>--%>
               <p class="error">
                   
                   <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                                            ControlToValidate="txtNoOfYearsCity"
                                            ValidationGroup="UserValidationGroup1"
                                            SetFocusOnError="true"
                                            ErrorMessage="Please enter no of years in the city" ForeColor="Red"
                                            Display="Dynamic"></asp:RequiredFieldValidator>
               </p>

            </div>
          </div>
        </div>
          <div class="row divClear pBottom30">
          <div class="col-3">
            <h6 class="heading">Residence is own or rented </h6>
          </div>
          <div class="col-7">
            <ul class="divClear li chooseOption">
              <li class="selct">
                <input class="with-gap " name="group3" type="radio" id="rbOwn" runat="server" required  />
                <label class="addRadio" for="rbOwn">Own </label>
              </li>
              <li class="active selct">
                <input class="with-gap" name="group3" type="radio" id="rbRented" runat="server" required />
                <label class="addRadio" for="rbRented">Rented </label>
              </li>
             </ul>
          </div>
        </div>
        <div class="row divClear pBottom30">
          <div class="col-3">
            <h6 class="heading">Any existing Loans </h6>
          </div>
          <div class="col-7">
            <ul class="divClear li chooseOption">
              <li class="selct">
                <input class="with-gap " name="group4" type="radio" id="rbLoanYes" runat="server" required />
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
                <asp:TextBox ID="txthowManyLoans" runat="server" CssClass="validate" autocomplete="off"></asp:TextBox>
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
            <h6 class="heading">Upload last 6 months bank statement in PDF FORMAT <span class="required" style="color:red">*</span> </h6>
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
          <li><a href="javascript:void(0);">Loan Against Property </a></li>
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
        <script>
$("input[name='group1']").change(function(){
    // Do something interesting here
    var valur = $("input[name='group1']:checked").val();
    if (valur == "rbMarried") {
        $("#dvSpouse").attr("style", "display:block;");

    }
    else {
        $("#dvSpouse").attr("style", "display:none;");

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

        </script>
    </form>
</body>
</html>
