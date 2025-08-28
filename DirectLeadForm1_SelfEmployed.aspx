<%@ Page Language="C#" AutoEventWireup="true" CodeFile="DirectLeadForm1_SelfEmployed.aspx.cs" Inherits="DirectLeadForm1_SelfEmployed" %>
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
<link rel="stylesheet" type="text/css" href="site-assets/css/jquery-ui.css" />
<link rel="stylesheet" type="text/css" href="site-assets/css/materialize.css" />

<link rel="stylesheet"  type="text/css" href="site-assets/css/bootstrap.min.css">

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
                              <li data-tab="#submenu2"><a href="http://www.finzapp.com/DirectLeadForm.aspx">Rental Income
                                  loan </a> </li>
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
    </div>
    <div class="col-6 titleRight">
      
    </div>
  </div>
</div>
<div class="clearfix"></div>
<div class="pageContainer">
  <div class="container">
    <div class="applyForm pTop30 pBottom30z">
      <h3 class=" applyTitle black pBottom30">Detail Info  - Form 1</h3>
    </div>
    <div class="clearfix"></div>
    <div class="form pBottom30 divClear">
      <div class="col-lg-8 col-xs-12 col-md-12 col-sm-12">
        <div class="row divClear pBottom30">
          <div class="col-5">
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
          <div class="col-5">
            <h6 class="heading">Industry Type <span class="required" style="color:red">*</span> </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                    <asp:DropDownList ID="ddlIndustryTpe" runat="server" CssClass="selectOption">
                      <asp:ListItem Value="Select Industry Type">Select Industry Type</asp:ListItem>
                    <asp:ListItem>AGRICULTURE</asp:ListItem>
                    <asp:ListItem>AUTOMOBILES</asp:ListItem>
                      <asp:ListItem>AUTO COMPONENTS</asp:ListItem>
                      <asp:ListItem>AVIATION</asp:ListItem>
                       <asp:ListItem>BANKING</asp:ListItem>
                      <asp:ListItem>CEMENT</asp:ListItem>
                      <asp:ListItem>CONSUMER DURABLES</asp:ListItem>
                      <asp:ListItem>ECOMMERCE</asp:ListItem>
                      <asp:ListItem>EDUCATION AND TRAINING</asp:ListItem>
                      <asp:ListItem>ENGINEERING AND CAPITAL GOODS</asp:ListItem>
                     <asp:ListItem>FINANCIAL SERVICES</asp:ListItem>
                      <asp:ListItem>FMCG</asp:ListItem>
                     <asp:ListItem>GEMS AND JEWELLERY</asp:ListItem>
                     <asp:ListItem>HEALTHCARE</asp:ListItem>
                     <asp:ListItem>INFRASTRUCTURE</asp:ListItem>
                     <asp:ListItem>INSURANCE</asp:ListItem>
                     <asp:ListItem>IT & ITES</asp:ListItem>
                     <asp:ListItem>MANUFACTURING</asp:ListItem>
                     <asp:ListItem>MEDIA AND ENTERTAINMENT</asp:ListItem>
                     <asp:ListItem>METALS AND MINING</asp:ListItem>
                     <asp:ListItem>OIL AND GAS</asp:ListItem>
                     <asp:ListItem>PHARMACEUTICALS</asp:ListItem>
                     <asp:ListItem>PORTS</asp:ListItem>
                     <asp:ListItem>POWER</asp:ListItem>
                     <asp:ListItem>RAILWAYS</asp:ListItem>
                     <asp:ListItem>REAL ESTATE</asp:ListItem>
                     <asp:ListItem>RENEWABLE ENERGY</asp:ListItem>
                     <asp:ListItem>RETAIL</asp:ListItem>
                     <asp:ListItem>ROADS</asp:ListItem>
                     <asp:ListItem>SCIENCE AND TECHNOLOGY</asp:ListItem>
                     <asp:ListItem>SERVICES</asp:ListItem>
                     <asp:ListItem>STEEL</asp:ListItem>
                     <asp:ListItem>TELECOMMUNICATIONS</asp:ListItem>
                     <asp:ListItem>TEXTILESTOURISM AND HOSPITALITY</asp:ListItem>
                </asp:DropDownList>
               <p class="error">
                   <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                                            ControlToValidate="ddlIndustryTpe"
                                            ValidationGroup="UserValidationGroup1"
                                             InitialValue="Select Industry Type"
                                            SetFocusOnError="true"
                                            ErrorMessage="Please select industry type" ForeColor="Red"
                                            Display="Dynamic"></asp:RequiredFieldValidator>
                   
               </p>

            </div>
          </div>
        </div>
        <div class="row divClear pBottom30">
          <div class="col-5">
            <h6 class="heading">Number of years in the same business  <span class="required" style="color:red">*</span> </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                <asp:TextBox ID="txtNoOfYearsSameBusiness" runat="server" CssClass="validate" MaxLength="2" autocomplete="off"></asp:TextBox>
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
          <div class="col-5">
            <h6 class="heading">Total number of years in business <span class="required" style="color:red">*</span> </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                <asp:TextBox ID="txttotalnumber" runat="server" CssClass="validate" MaxLength="2" autocomplete="off"></asp:TextBox>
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
          <div class="col-5">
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
          <div class="col-5">
            <h6 class="heading">Have you filed IT returns for the last two years * </h6>
          </div>
          <div class="col-7">
            <ul class="divClear li chooseOption">
              <li class="selct">
                <input class="with-gap " name="group3" type="radio" id="rbYes" runat="server" required  />
                <label class="addRadio" for="rbYes">Yes </label>
              </li>
              <li class="active selct">
                <input class="with-gap" name="group3" type="radio" id="rbNo" runat="server" required  />
                <label class="addRadio" for="rbNo">No </label>
              </li>
              
            </ul>
          </div>
        </div>
          
          <div class="row divClear pBottom30">
          
              <div class="col-10 " style="padding-left:120px">
                              <uc1:MBox ID="MBox1" runat="server" OnBtnOkClicked="MBox1_BtnOkClicked" />

            <asp:Button ID="btnSubmit" CssClass="btn waves-effect waves-light fRight sub" runat="server"
                            ValidationGroup="UserValidationGroup1" Text="Save and Continue" OnClick="btnSubmit_Click"  />
          </div>
        </div>
      </div>

    </div>
    <div class="clearfix"></div>
    
  </div>
</div>
<!--Footer-->
         <uc3:UCFooter ID="Footer" runat="server"/>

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
                 $('[id^=txtNatureofBusiness]').keypress(validateChars);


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
            function validateChars(evt) {
                       evt = (evt) ? evt : event;
       var charCode = (evt.charCode) ? evt.charCode : ((evt.keyCode) ? evt.keyCode :
          ((evt.which) ? evt.which : 0));
                if (charCode > 31 && (charCode < 65 || charCode > 90) &&
                    (charCode < 97 || charCode > 122)) {
                    return false;
                }
       return true;

            };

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
     


    }
    else {
      $("#dvhowmanyloans").attr("style", "display:none;");
        $("#dvexistingemi").attr("style", "display:none;");
        $("#dvdelayrepayment").attr("style", "display:none;");
         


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

        </script>
    </form>
</body>
</html>
