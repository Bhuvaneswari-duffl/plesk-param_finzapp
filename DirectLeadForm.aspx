<%@ Page Language="C#" AutoEventWireup="true" CodeFile="DirectLeadForm.aspx.cs" Inherits="DirectLeadForm" %>
<%@ Register Src="Resources/MBox.ascx" TagName="MBox" TagPrefix="uc1" %>
<%@ Register Src="includes/UCHeader.ascx" TagName="UCHeader" TagPrefix="uc2" %>
<%@ Register Src="includes/UCFooter.ascx" TagName="UCFooter" TagPrefix="uc3" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Finzapp</title>
<!--styles-->
<link rel="stylesheet" type="text/css" href="site-assets/css/core.css" />
<link rel="stylesheet" type="text/css" href="site-assets/css/grid.css" />
<link rel="stylesheet"  type="text/css" href="site-assets/css/selectDrop.css">
<link rel="stylesheet"  type="text/css" href="site-assets/css/materialize.css">
<link rel="stylesheet"  type="text/css" href="site-assets/css/bootstrap.min.css">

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
      <span class="dwn-rgt"></span>
      <h2 class="bnk-name">DIRECT APPLY</h2>
    </div>
    <div class="col-6 titleRight">
    </div>
  </div>
</div>
<div class="clearfix"></div>
<div class="pageContainer bg divClear">
  <div class="container">
    <div class="contactInfo divClear">
      <div class="contactLeft divAlgin">
        <h4 class="contactTitle">Apply Loan</h4>
        <div class="formRow divAlgin">
          <div class="col-lg-12 col-xs-12 col-md-12 col-sm-12">
            <div class="input-field"  style="height: auto !important;">
                <asp:ScriptManager ID="sc1" runat="server"></asp:ScriptManager>
                <asp:DropDownList ID="ddlProduct" runat="server" CssClass="selectOption" AutoPostBack="true"
                    OnSelectedIndexChanged="ddlProduct_SelectedIndexChanged">
                      <asp:ListItem>Please select product</asp:ListItem>
                                        <asp:ListItem Value="Personal Loan">Personal Loan</asp:ListItem>
                                          <asp:ListItem Value="Business Loan">Business Loan</asp:ListItem>
                                           <asp:ListItem Value="Home Loan">Home Loan</asp:ListItem>
                                          <asp:ListItem Value="Loan Against Property">Loan Against Property</asp:ListItem>
                                          <asp:ListItem Value="New Car Loan">New Car Loan</asp:ListItem>
                                          <asp:ListItem Value="Used Car Loan">Used Car Loan</asp:ListItem>
                                       <asp:ListItem Value="Car Refinance">Car Refinance</asp:ListItem>

                </asp:DropDownList>
              <label for="ddlProduct">Product<span class="required" style="color:red">*</span> </label>
              <p class="error"><asp:RequiredFieldValidator ID="reqv" runat="server" 
                                            ControlToValidate="ddlProduct"
                                            ValidationGroup="UserValidationGroup1"
                                            InitialValue="Select Product"
                                            SetFocusOnError="true"
                                            ErrorMessage="Please select product" ForeColor="Red"
                                            Display="Dynamic"></asp:RequiredFieldValidator>
                                        </p>
            </div>
              <div style="padding-top:10px"></div>
              <div class="input-field" id="dvproperty1" style="display:none;padding-top:20px" runat="server">
               
<asp:DropDownList ID="ddlPropertyDetails" ClientIDMode="Static" runat="server" CssClass="selectOption">
               </asp:DropDownList>     
         
                <label for="ddlPropertyDetails">Property Details<span class="required">*</span> </label>
               

           </div>
                
          </div>
                        
            <div class="col-lg-12 col-xs-12 col-md-12 col-sm-12 ">
                <div class="inputRadio" id="dvproperty2" style="display:none" runat="server" >
                     <label for="txtApproximateValue">Approximate Property Value<span class="required">*</span> </label>
                  <asp:TextBox ID="txtApproximateValue" runat="server" CssClass="validate" autocomplete="off" onkeyup="showApproxValue(this.value)"></asp:TextBox>
                  
             
                      <label id="wordApproxValue"></label>
            </div>
                
                
            <div class="input-field" style="padding-top:15px">
                 <asp:DropDownList ID="ddlState" runat="server" CssClass="selectOption" AutoPostBack="true" 
                     OnSelectedIndexChanged="ddlState_SelectedIndexChanged"
                     >
                     <asp:ListItem Value="0">Select State</asp:ListItem>
                    <asp:ListItem Value="Tamil Nadu">Tamil Nadu</asp:ListItem>
                   <%-- <asp:ListItem Value="Kerala">Kerala</asp:ListItem>--%>
               </asp:DropDownList>
              <%--<label for="ddlState">State<span class="required" style="color:red">*</span> </label>--%>
              <p class="error">
                  <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                                            ControlToValidate="ddlState"
                                            ValidationGroup="UserValidationGroup1"
                                            InitialValue="Select State"
                                            SetFocusOnError="true"
                                            ErrorMessage="Please select state" ForeColor="Red"
                                            Display="Dynamic"></asp:RequiredFieldValidator>
                               
              </p>

             

            </div>
            <div class="input-field" style="padding-top:15px">
               
                <asp:DropDownList ID="ddlDistrict" ClientIDMode="Static" runat="server" CssClass="selectOption">
                <asp:ListItem>Select District</asp:ListItem>
                               </asp:DropDownList>     
                         
                                <label for="ddlDistrict" style="left:0 !important">District<span class="required" style="color:red">*</span> </label>
                               <p class="error">
                                   <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" 
                                                            ControlToValidate="ddlDistrict"
                                                            ValidationGroup="UserValidationGroup1"
                                                           InitialValue="Select District"
                                                            SetFocusOnError="true"
                                                            ErrorMessage="Please select district" ForeColor="Red"
                                                            Display="Dynamic"></asp:RequiredFieldValidator>
                               </p>
                
                           </div>
                           <div class="input-field">
                              <asp:TextBox ID="txtCity" runat="server" CssClass="validate" autocomplete="off"></asp:TextBox>
                            <label for="txtCity">City<span class="required" style="color:red">*</span> </label>
                             <p class="error">
                                 <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                                                          ControlToValidate="txtCity"
                                                          ValidationGroup="UserValidationGroup1"
                                                          SetFocusOnError="true"
                                                          ErrorMessage="Please enter city" ForeColor="Red"
                                                          Display="Dynamic"></asp:RequiredFieldValidator>
              
                             </p>
              
                          </div>
          </div>
                
                        </div>
                  <div class="clearfix"></div>
        <div class="formRow divAlgin">
          <div class="col-lg-12 col-xs-12 col-md-12 col-sm-12 ">
              <div class="input-field" id="dvCarMake" style="display:none" runat="server">
                 <asp:DropDownList ID="ddlCarMake" runat="server" CssClass="selectOption"  AutoPostBack="true"  OnSelectedIndexChanged="ddlCarMake_SelectedIndexChanged">
               </asp:DropDownList>
              <label for="ddlCarMake">Car Make<span class="required" style="color:red">*</span> </label>
              <p class="error">
                  <asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server" 
                                            ControlToValidate="ddlCarMake"
                                            ValidationGroup="UserValidationGroup1"
                                            InitialValue="Select Car Make"
                                            SetFocusOnError="true"
                                            ErrorMessage="Please select car make" ForeColor="Red"
                                            Display="Dynamic"></asp:RequiredFieldValidator>
                                     
                               
              </p>

            </div>
               <div class="input-field" id="dvCarModel" style="display:none" runat="server">
                 <asp:DropDownList ID="ddlCarModel" runat="server" CssClass="selectOption">
               </asp:DropDownList>
              <label for="ddlCarModel">Car Model<span class="required" style="color:red">*</span> </label>
             <p class="error">
                  <asp:RequiredFieldValidator ID="RequiredFieldValidator11" runat="server" 
                                            ControlToValidate="ddlProduct"
                                            ValidationGroup="UserValidationGroup1"
                                            InitialValue="Select Car Model"
                                            SetFocusOnError="true"
                                            ErrorMessage="Please select Car Model" ForeColor="Red"
                                            Display="Dynamic"></asp:RequiredFieldValidator>
                                     
                               
              </p>

             

            </div>
              <div class="input-field" id="dvCarAge" style="display:none" runat="server">
                 <asp:DropDownList ID="ddlCarAge" runat="server" CssClass="selectOption" >
                      <asp:ListItem Value="Select">Select</asp:ListItem>
                    <asp:ListItem>1 Years</asp:ListItem>
                    <asp:ListItem>2 Years</asp:ListItem>
<asp:ListItem>3 Years</asp:ListItem>
<asp:ListItem>4 Years</asp:ListItem>
<asp:ListItem>5 Years</asp:ListItem>
<asp:ListItem>6 Years</asp:ListItem>
<asp:ListItem>7 Years</asp:ListItem>
<asp:ListItem>8 Years and Above</asp:ListItem>


               </asp:DropDownList>
              <label for="ddlCarAge">Car Age<span class="required" style="color:red">*</span> </label>
             <p class="error">
                  <asp:RequiredFieldValidator ID="RequiredFieldValidator12" runat="server" 
                                            ControlToValidate="ddlProduct"
                                            ValidationGroup="UserValidationGroup1"
                                            InitialValue="Select"
                                            SetFocusOnError="true"
                                            ErrorMessage="Please select car age" ForeColor="Red"
                                            Display="Dynamic"></asp:RequiredFieldValidator>
                                     
                               
              </p>
            </div>
              <div class="inputRadio">
              <label for="" class="labelTop">Loan Amount Required (₹)<span class="required" style="color:red">*</span></label>

<asp:TextBox ID="txtLoanAmtReq" runat="server" MaxLength="12" onkeyup="showNumber(this.value)"
                     autocomplete="off"></asp:TextBox>
                     <label id="word"></label>
                  <p class="error">
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                                            ControlToValidate="txtLoanAmtReq"
                                            ValidationGroup="UserValidationGroup1"
                                            SetFocusOnError="true"
                                            ErrorMessage="Please enter required loan amount" ForeColor="Red"
                                            Display="Dynamic"></asp:RequiredFieldValidator>
                   <asp:CustomValidator runat="server" Display="Dynamic"  ValidationGroup="UserValidationGroup1"
                              ControlToValidate="txtLoanAmtReq" 
            ForeColor="Red" ClientValidationFunction="LoanAmtValidation" ErrorMessage="Minimum Loan Amount Product we have is Rs.300000 (Rs.3Lakhs)"></asp:CustomValidator> 

               </p>
                 
            </div>
                
          </div>
              <%-- <asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true" >
      <ContentTemplate>
              --%> 
            <div class="col-lg-12 col-xs-12 col-md-12 col-sm-12 ">
                
         
                                  </div>

          <%-- </ContentTemplate>
                              <Triggers>
       
          <asp:AsyncPostBackTrigger ControlID="ddlState" EventName="SelectedIndexChanged" />
                    
      </Triggers>
                             </asp:UpdatePanel>--%>


        <div class="clearfix"></div>
            <br />
            
        <div class="formRow divAlgin">
          <div class="col-lg-12 col-xs-12 col-md-12 col-sm-12 ">
            <div class="input-field">
                <asp:TextBox ID="txtCustomerName" runat="server" CssClass="validate" autocomplete="off"></asp:TextBox>
              <label for="txtCustomerName">Your Name<span class="required" style="color:red">*</span> </label>
               <p class="error">
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                                            ControlToValidate="txtCustomerName"
                                            ValidationGroup="UserValidationGroup1"
                                            SetFocusOnError="true"
                                            ErrorMessage="Please enter customer name" ForeColor="Red"
                                            Display="Dynamic"></asp:RequiredFieldValidator>
                   <asp:RegularExpressionValidator ID="regName" runat="server" 
       ControlToValidate="txtCustomerName" Display="Dynamic" ValidationGroup="UserValidationGroup1"
       ValidationExpression="^[a-zA-Z'.\s]{1,50}"
       Text="Enter a valid name" />   
                 
               </p>

            </div>
          </div>
<div class="col-lg-12 col-xs-12 col-md-12 col-sm-12">
        
          </div>
          
        </div>
        <div class="clearfix"></div>
        <div class="formRow divAlgin">
          <div class="col-lg-12 col-xs-12 col-md-12 col-sm-12 ">
            <div class="inputRadio" style="margin-bottom:20px">
              <label for="" class="labelTop">Gender <span class="required">*</span></label>
              <input class="with-gap" name="group1" type="radio" id="rbMale" runat="server"   />
              <label for="rbMale">Male</label>
              <input class="with-gap" name="group1" type="radio" id="rbFemale" runat="server"   />
              <label for="rbFemale">Female</label>
            </div>
            <div class="input-field" style="padding-top: 15px;">
                <asp:TextBox ID="txtAge" runat="server" CssClass="validate" autocomplete="off" MaxLength="2"></asp:TextBox>
              <label for="txtAge">Age<span class="required" style="color:red">*</span> </label>
               <p class="error">
                   <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" 
                                            ControlToValidate="txtAge"
                                            ValidationGroup="UserValidationGroup1"
                                            SetFocusOnError="true"
                                            ErrorMessage="Please enter age" ForeColor="Red"
                                            Display="Dynamic"></asp:RequiredFieldValidator>
               </p>
                <p class="error">
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator4" runat="server" SetFocusOnError="true"
                                            ControlToValidate="txtAge" ValidationGroup="UserValidationGroup1"
                                            ValidationExpression="[0-9]{1,3}" ErrorMessage="Enter valid age" Display="Dynamic" ForeColor="Red"></asp:RegularExpressionValidator>  
      
                    </p>
            </div>
          </div>
          <div class="col-lg-12 col-xs-12 col-md-12 col-sm-12 " style="padding-top:15px;">
            
            <asp:DropDownList ID="ddlOccupation" runat="server" CssClass="selectOption">
                    <asp:ListItem>Select Occupation</asp:ListItem>
                    <asp:ListItem Value="Salaried">Salaried</asp:ListItem>
                    <asp:ListItem Value="Self Employed">Self Employed or Business</asp:ListItem>
                </asp:DropDownList>
                <!-- <label for="ddlOccupation" class="">Occupation<span class="required" style="color:red">*</span> </label> -->
              <p class="error">
                   <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" 
                                            ControlToValidate="ddlOccupation"
                                            ValidationGroup="UserValidationGroup1"
                                            SetFocusOnError="true"
                                            InitialValue="Select Occupation"
                                            ErrorMessage="Please select occupation" ForeColor="Red"
                                            Display="Dynamic"></asp:RequiredFieldValidator>

              </p>

          </div>
        </div>
			<div class="clearfix"></div>
       <div class="formRow divAlgin">
        
           <div class="col-lg-12 col-xs-12 col-md-12 col-sm-12">
          
              <div class="inputRadio mt-25" id="dvSalaried" style="display:none" runat="server">
                  <label for="txtSalaried"> <asp:Label ID="lblSalariedOrSelfEmployed" runat="server"></asp:Label> <span class="required">*</span> </label>
              <asp:TextBox ID="txtSalaried" runat="server" CssClass="validate" autocomplete="off" onkeyup="showNumber2(this.value)"></asp:TextBox>
                      <label id="word2"></label>
                  <p class="error"><asp:Label ID="lblErrSalariedOrSelfEmployed" runat="server"></asp:Label></p>
                  <p class="error">
                         <asp:CustomValidator runat="server" Display="Dynamic"  ValidationGroup="UserValidationGroup1"
                              ControlToValidate="txtSalaried" 
            ForeColor="Red" ClientValidationFunction="SalaryValidation" ErrorMessage="Minimum Salary amount must be 35000"></asp:CustomValidator> 
                   <asp:RegularExpressionValidator ID="RegularExpressionValidator5" runat="server" SetFocusOnError="true"
                                            ControlToValidate="txtSalaried" ValidationGroup="UserValidationGroup1"
                                            ValidationExpression="[0-9]{1,10}" ErrorMessage="Enter valid salary" Display="Dynamic" ForeColor="Red"></asp:RegularExpressionValidator>    
                  </p>
                  
                   
</div>
               <div class="inputRadio mt-25" id="dvLoanTurn" style="display:none" runat="server">
              <label for="" class="labelTop">Last Fin Year Turnover (₹)<span class="required" style="color:red">*</span></label>
                  <asp:TextBox ID="txtSelfEmployed" runat="server" MaxLength="12" CssClass="validate" autocomplete="off" onkeyup="showNumber1(this.value)"></asp:TextBox>
                     <label id="word1"></label>
                  <p class="error">
                       <asp:RegularExpressionValidator ID="RegularExpressionValidator7" runat="server" SetFocusOnError="true"
                                            ControlToValidate="txtSelfEmployed" ValidationGroup="UserValidationGroup1"
                                            ValidationExpression="[0-9]{1,10}" ErrorMessage="Enter valid turnover amount" Display="Dynamic" ForeColor="Red"></asp:RegularExpressionValidator>  
                </p>
                               </div>    

</div>
          </div>
          
        </div>
          <div class="clearfix"></div>
       <div class="formRow divAlgin">
          <div class="col-lg-12 col-xs-12 col-md-12 col-sm-12 " style="padding-top:15px;">
            <div class="input-field" style="height: auto !important;">
                <asp:TextBox ID="txtMobile" runat="server" CssClass="validate" autocomplete="off"></asp:TextBox>
              <label for="txtMobile">Mobile No<span class="required" style="color:red">*</span> </label>
               <p class="error">
                   <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" 
                                            ControlToValidate="txtMobile"
                                            ValidationGroup="UserValidationGroup1"
                                            SetFocusOnError="true"
                                            ErrorMessage="Please enter mobile no" ForeColor="Red"
                                            Display="Dynamic"></asp:RequiredFieldValidator>
                   <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" SetFocusOnError="true"
                                            ControlToValidate="txtMobile" ValidationGroup="UserValidationGroup1"
                                            ValidationExpression="[0-9]{10,10}" ErrorMessage="Enter Your Vaild Mobile No" Display="Dynamic" ForeColor="Red"></asp:RegularExpressionValidator>
               </p>
              
            </div>
          </div>
          
           <div class="col-lg-12 col-xs-12 col-md-12 col-sm-12 mt-25"  id="dvApplicantType" runat="server" style="display:none" >
              <asp:DropDownList ID="ddlApplicantType" runat="server" CssClass="selectOption">
                    <asp:ListItem>Select Applicant Type</asp:ListItem>
                    <asp:ListItem Value="Entity">As Business Entity</asp:ListItem>
                    <asp:ListItem Value="Individual">As Individual </asp:ListItem>
                </asp:DropDownList> 
                <label for="ddlApplicantType"> Applicant Type <span class="required" style="color:red">*</span> </label>
                 <%--<p class="error">
                   <asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server" 
                                            ControlToValidate="ddlApplicantType"
                                            ValidationGroup="UserValidationGroup1"
                                            SetFocusOnError="true"
                                            InitialValue="Select Applicant Type"
                                            ErrorMessage="Please select Applicant Type" ForeColor="Red"
                                            Display="Dynamic"></asp:RequiredFieldValidator>
              </p>--%>        
          </div>
           <div class="col-lg-12 col-xs-12 col-md-12 col-sm-12"  id="dvNatureEmployer" runat="server" style="display:none" >
                   <div class="input-field">
        
        <asp:TextBox ID="txtNatureEmployer" runat="server" CssClass="validate" autocomplete="off"></asp:TextBox>
     <label for="txtNatureEmployer"> Name of Employer  </label>
                       <p class="error">
                    
                   <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" 
       ControlToValidate="txtNatureEmployer" Display="Dynamic" ValidationGroup="UserValidationGroup1"
       ValidationExpression="^[a-zA-Z'.\s]{1,50}"
       Text="Enter a valid name" />   
                 
               </p>
                </div>        
          </div>
        </div>
           <div class="clearfix"></div>
       <div class="formRow divAlgin">
          <div class="col-lg-12 col-xs-12 col-md-12 col-sm-12" style="padding-top:15px;">
            <div class="input-field">
                <asp:TextBox ID="txtEmailId" runat="server" CssClass="validate" autocomplete="off"></asp:TextBox>
              <label for="txtEmailId">Email Id<span class="required" style="color:red">*</span> </label>
               <p class="error"> <asp:RequiredFieldValidator ID="rvEmailid" runat="server" ControlToValidate="txtEmailId" 
                   ValidationGroup="UserValidationGroup1"
                                            CssClass="failureNotification" ErrorMessage="Please enter Email Id"                                   
                                            Display="Dynamic" SetFocusOnError="true" ForeColor="Red"></asp:RequiredFieldValidator>
                                       <%-- <asp:RegularExpressionValidator ID="regEmailId" runat="server"
                                            ControlToValidate="txtEmailId" ValidationGroup="UserValidationGroup1"
                                            ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)$*"
                                            ForeColor="Red" SetFocusOnError="true"
                                            ErrorMessage="Enter Your Vaild Email Id" Display="Dynamic">
                                        </asp:RegularExpressionValidator>
                                           
           </p>--%>
</p>
                <p class="error">
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" SetFocusOnError="true"
                                            ControlToValidate="txtEmailId" ValidationGroup="UserValidationGroup1"
                                            ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                        ErrorMessage="Enter Your valid email id" Display="Dynamic" ForeColor="Red"></asp:RegularExpressionValidator>  
                </p>
            </div>
          </div>
           <div class="col-lg-12 col-xs-12 col-md-12 col-sm-12" id="dvEntity" runat="server" style="display:none">
           <asp:DropDownList ID="ddlEntityConstitution" runat="server" CssClass="selectOption">
                    <asp:ListItem>Please select entity</asp:ListItem>
                    <asp:ListItem>Sole proprietor</asp:ListItem>
                    <asp:ListItem>Partnership Firm</asp:ListItem>
                                   <asp:ListItem>Private Limited Co</asp:ListItem>
                    <asp:ListItem>Public Limited Co</asp:ListItem>
                    <asp:ListItem>Society / Trust</asp:ListItem>

                </asp:DropDownList>
               <label for="ddlEntityConstitution"> Entity Constitution <span class="required" style="color:red">*</span> </label>
              <p class="error">
                  <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" 
                      ControlToValidate="ddlEntityConstitution" 
                   ValidationGroup="UserValidationGroup1"
                      InitialValue="Please select entity"
                                            CssClass="failureNotification" ErrorMessage="Please select entity"                                   
                                            Display="Dynamic" SetFocusOnError="true" ForeColor="Red"></asp:RequiredFieldValidator>
                                 
              </p>
           <%--  <button class="btn waves-effect waves-light fRight sub" type="submit" name="action">Submit </button>--%>


          </div>
          <div class="col-lg-12 col-xs-12 col-md-12 col-sm-12" id="dvProfessionType" runat="server" style="display:none;">
            <asp:DropDownList ID="ddlProfessionType" runat="server" CssClass="selectOption">
                    <asp:ListItem>Select Nature of Business</asp:ListItem>
                    <asp:ListItem>Trader</asp:ListItem>
                    <asp:ListItem>Manufacturer</asp:ListItem>
<asp:ListItem>Services</asp:ListItem>
<asp:ListItem>Consultant</asp:ListItem>
<asp:ListItem>Doctor</asp:ListItem>
<asp:ListItem>Chartered Accountant</asp:ListItem>
<asp:ListItem>Architect </asp:ListItem>
<asp:ListItem>Teacher / Trainer</asp:ListItem>
<asp:ListItem>Writer / Author</asp:ListItem>
<asp:ListItem>Company Secretary</asp:ListItem>
<asp:ListItem>Commission Agent</asp:ListItem>
<asp:ListItem>Others</asp:ListItem>


                </asp:DropDownList> 
                
              <label for="ddlProfessionType" style="padding-top:20px"> Nature of Business <span class="required" style="color:red">*</span> </label>
              <p class="error">
                                </p>


          </div>
        </div>
          <div class="clearfix"></div>
       <div class="formRow divAlgin">
          <div class="col-lg-12 col-xs-12 col-md-12 col-sm-12">
            
          </div>
          
            <uc1:MBox ID="MBox1" runat="server" OnBtnOkClicked="MBox1_BtnOkClicked" />
           <div>
               <asp:CheckBox ID="chkAgree" runat="server" Text="I Accept Terms and Conditions" />
               <asp:CustomValidator ID="CustomValidator1" runat="server" ValidationGroup="UserValidationGroup1"
                 ErrorMessage="Please select Terms and Conditions" Display="Dynamic" SetFocusOnError="true" ForeColor="Red"
                 ClientValidationFunction = "ValidateCheckBox"></asp:CustomValidator>
           </div>
                        <asp:Button ID="btnSubmit" CssClass="btn waves-effect waves-light fRight sub" runat="server" 
                            ValidationGroup="UserValidationGroup1" Text="Submit" OnClick="btnSubmit_Click"  />
            <asp:Button ID="btnNext" CssClass="btn waves-effect waves-light fRight sub" runat="server" Visible="false"
                             Text="Next" OnClick="btnNext_Click"  />
             <asp:Label ID="lblpleasewait2"  runat="server" Style="display:none;" Text="Please wait..." CssClass="btn waves-effect waves-light fRight sub"></asp:Label>

        </div>
          
<div class="clearfix"></div>
       

        <!--<div class="formRow divAlgin">
        <div class="col-6">
          <div class="formGroup">
            <div class="input-effect">
              <input class="effect inputField" type="text" placeholder="" value="">
              <label class="label"><span class="inputTop">Full Name </span><span class="required">*</span></label>
              <span class="focus-border"> <i></i> </span> </div>
          </div>
        </div>
        <div class="col-6">
          <div class="formGroup">
            <div class="input-effect">
              <input class="effect inputField" type="text" placeholder="" value="">
              <label class="label"><span class="inputTop">Mobile Number </span><span class="required">*</span></label>
              <span class="focus-border"> <i></i> </span> </div>
          </div>
        </div>
      </div>-->
        <div class="clearfix"></div>
        
       
        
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
        <p><span>&copy; </span>2022 Panobiz Business Technologies Pvt Ltd.</p>
      </div>
    </div>
    <div class="col-5 footer-webblocksecond padding-right0">
      <div class="developer text-right"> <a href="http://parampriti.com/" class="developerLink">ParamPriti</a> </div>
    </div>
  </div>
</div>

        <script src="site-assets/js/jquery.min.js"></script>
        <script src="site-assets/js/form.js"></script> 
        <script src="site-assets/js/font-awesome.js"></script> 
        <script src="site-assets/js/SmoothScroll.js"></script> 
<script src="site-assets/js/materialize.js"></script> 
<!--slider--> 
        <script src="site-assets/js/selectDrop.js"></script>

<%--<script src="site-assets/js/jquery.min.js"></script> 
<script src="site-assets/js/form.js"></script> 
<script src="site-assets/js/font-awesome.js"></script> 
<script src="site-assets/js/easing.min.js"></script> 
<script src="site-assets/js/SmoothScroll.js"></script> 
<script src="site-assets/js/materialize.js"></script> 
<!--slider--> 
        <script src="site-assets/js/selectDrop.js"></script>--%>

<script>
     $(document).ready(function () {

         $('[id^=txtLoanAmtReq]').keypress(validateNumber);
          $('[id^=txtSalaried]').keypress(validateNumber);
         $('[id^=txtAge]').keypress(validateNumber);
         $('[id^=txtSelfEmployed]').keypress(validateNumber);
         $('[id^=txtMobile]').keypress(validateNumber);
         });   
	var $disabledResults = $(".js-example-disabled-results");
$disabledResults.select2();
	$('select').material_select();
	 $('.datepicker').pickadate({
    selectMonths: true, // Creates a dropdown to control month
    selectYears: 15, // Creates a dropdown of 15 years to control year,
    today: 'Today',
    clear: 'Clear',
    close: 'Ok',
    closeOnSelect: false // Close upon selecting a date,
    });
        $('#ddlOccupation').change(function () {
               
             var occ = $('#ddlOccupation').val();
             if (occ == "Salaried") {
                  $("#lblSalariedOrSelfEmployed").text(" ");
                  $("#lblSalariedOrSelfEmployed").text("Net monthly salary (Min (₹).35000)");
                 $("#dvProfessionType").attr("style", "display:none;");
                  $("#dvApplicantType").attr("style", "display:none;");
                 
                 $("#dvSalaried").attr("style", "display:block;");
                 $("#dvLoanTurn").attr("style", "display:none;");

                   $("#dvNatureEmployer").attr("style", "display:block;");

             }
             else {
                 $("#lblSalariedOrSelfEmployed").text(" ");
                 $("#lblSalariedOrSelfEmployed").text("Last Fin Year Turnover");
                 $("#dvProfessionType").attr("style", "display:block;padding-top:20px");
                 $("#dvApplicantType").attr("style", "display:block;");
                 $("#dvSalaried").attr("style", "display:none;");
                 $("#dvLoanTurn").attr("style", "display:block;");
                $("#dvNatureEmployer").attr("style", "display:none;");

             }
            });

      $('#ddlApplicantType').change(function () {
               
          var app = $('#ddlApplicantType').val();
          if (app == "Entity") {
              $("#dvEntity").attr("style", "display:block;");
<%--              document.getElementById("<%=RequiredFieldValidator9.ClientID%>").enabled = true;--%>
                          ValidatorEnable(document.getElementById("<%=RequiredFieldValidator9.ClientID %>"), true);


          }
          else {
              $("#dvEntity").attr("style", "display:none;");
<%--              document.getElementById("<%=RequiredFieldValidator9.ClientID%>").enabled = false;--%>
                          ValidatorEnable(document.getElementById("<%=RequiredFieldValidator9.ClientID %>"), false);


          }
            });

    function SalaryValidation(sender, args) {
       
        if (args.Value != "") {
            if (args.Value >= 35000) {
                args.IsValid = true;
            }
            else {
                args.IsValid = false;
            }
        }
    }
     function LoanAmtValidation(sender, args) {
       
        if (args.Value != "") {
            if (args.Value >= 300000) {
                args.IsValid = true;
            }
            else {
                args.IsValid = false;
            }
        }
    }
    function ValidateCheckBox(sender, args) {
            if (document.getElementById("<%=chkAgree.ClientID %>").checked == true) {
                args.IsValid = true;
            } else {
                args.IsValid = false;
            }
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

    function showNumber(parameters) {
        if (parameters != "") {
            var convert = get_rupees_in_words(parameters, 0);
            $("#word").text(convert);
        }
    }
    function showNumber1(parameters) {
        if (parameters != "") {
            var convert = get_rupees_in_words(parameters, 0);
            $("#word1").text(convert);
        }
    }
    function showNumber2(parameters) {
        if (parameters != "") {
            var convert = get_rupees_in_words(parameters, 0);
            $("#word2").text(convert);
        }
    }
    function showApproxValue(parameters) {
        if (parameters != "") {
            var convert = get_rupees_in_words(parameters, 0);
            $("#wordApproxValue").text(convert);
        }
    }
    function convertNumberToWords(amount) {
        var words = new Array();
        words[0] = '';
        words[1] = 'One';
        words[2] = 'Two';
        words[3] = 'Three';
        words[4] = 'Four';
        words[5] = 'Five';
        words[6] = 'Six';
        words[7] = 'Seven';
        words[8] = 'Eight';
        words[9] = 'Nine';
        words[10] = 'Ten';
        words[11] = 'Eleven';
        words[12] = 'Twelve';
        words[13] = 'Thirteen';
        words[14] = 'Fourteen';
        words[15] = 'Fifteen';
        words[16] = 'Sixteen';
        words[17] = 'Seventeen';
        words[18] = 'Eighteen';
        words[19] = 'Nineteen';
        words[20] = 'Twenty';
        words[30] = 'Thirty';
        words[40] = 'Forty';
        words[50] = 'Fifty';
        words[60] = 'Sixty';
        words[70] = 'Seventy';
        words[80] = 'Eighty';
        words[90] = 'Ninety';
         words[100] = 'Hundred';
        amount = amount.toString();
        var atemp = amount.split(".");
        var number = atemp[0].split(",").join("");
        var n_length = number.length;
        var words_string = "";
        if (n_length <= 9) {
            var n_array = new Array(0, 0, 0, 0, 0, 0, 0, 0, 0);
            var received_n_array = new Array();
            for (var i = 0; i < n_length; i++) {
                received_n_array[i] = number.substr(i, 1);
            }
            for (var i = 9 - n_length, j = 0; i < 9; i++, j++) {
                n_array[i] = received_n_array[j];
            }
            for (var i = 0, j = 1; i < 9; i++, j++) {
                if (i == 0 || i == 2 || i == 4 || i == 7) {
                    if (n_array[i] == 1) {
                        n_array[j] = 10 + parseInt(n_array[j]);
                        n_array[i] = 0;
                    }
                }
            }
            value = "";
            for (var i = 0; i < 9; i++) {
                if (i == 0 || i == 2 || i == 4 || i == 7) {
                    value = n_array[i] * 10;
                } else {
                    value = n_array[i];
                }
                if (value != 0) {
                    words_string += words[value] + " ";
                }
                if ((i == 1 && value != 0) || (i == 0 && value != 0 && n_array[i + 1] == 0)) {
                    words_string += "Crores ";
                }
                if ((i == 3 && value != 0) || (i == 2 && value != 0 && n_array[i + 1] == 0)) {
                    words_string += "Lakhs ";
                }
                if ((i == 5 && value != 0) || (i == 4 && value != 0 && n_array[i + 1] == 0)) {
                    words_string += "Thousand ";
                }
                if (i == 6 && value != 0 && (n_array[i + 1] != 0 && n_array[i + 2] != 0)) {
                    words_string += "Hundred and ";
                } else if (i == 6 && value != 0) {
                    words_string += "Hundred ";
                }
            }
            words_string = words_string.split("  ").join(" ");
        }
        return words_string;
    }
    function convert_to_word(num, ignore_ten_plus_check) {

	var ones = [];
	var tens = [];
	var ten_plus = [];
	ones["1"] = "one";
	ones["2"] = "two";
	ones["3"] = "three";
	ones["4"] = "four";
	ones["5"] = "five";
	ones["6"] = "six";
	ones["7"] = "seven";
	ones["8"] = "eight";
	ones["9"] = "nine";

	ten_plus["10"] = "ten";
	ten_plus["11"] = "eleven";
	ten_plus["12"] = "twelve";
	ten_plus["13"] = "thirteen";
	ten_plus["14"] = "fourteen";
	ten_plus["15"] = "fifteen";
	ten_plus["16"] = "sixteen";
	ten_plus["17"] = "seventeen";
	ten_plus["18"] = "eighteen";
	ten_plus["19"] = "nineteen";

	tens["1"] = "ten";
	tens["2"] = "twenty";
	tens["3"] = "thirty";
	tens["4"] = "fourty";
	tens["5"] = "fifty";
	tens["6"] = "sixty";
	tens["7"] = "seventy";
	tens["8"] = "eighty";
	tens["9"] = "ninety";	

	var len = num.length;
    
	if(ignore_ten_plus_check != true && len >= 2) {
    	var ten_pos = num.slice(len - 2, len - 1);
		if(ten_pos == "1") {
			return ten_plus[num.slice(len - 2, len)];
		} else if(ten_pos != 0) {
			var one_ = ones[num.slice(len - 1, len)];
            	var ten_ = tens[num.slice(len - 2, len - 1)]
                return  (ten_ != undefined ? ten_ : "") + " " + (one_ != undefined ? one_ : "");
        }
	}
	
    return ones[num.slice(len - 1, len)];
    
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
