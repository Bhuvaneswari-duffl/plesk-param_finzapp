<%@ Page Language="C#" AutoEventWireup="true" CodeFile="DirectLeadForm2_SelfEmployed.aspx.cs" Inherits="DirectLeadForm_SelfEmployed" %>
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
      
    </div>
    <div class="col-6 titleRight">
     
    </div>
  </div>
</div>
<div class="clearfix"></div>
<div class="pageContainer">
  <div class="container">
    <div class="applyForm pTop30 pBottom30z">
      <h3 class=" applyTitle black pBottom30">Detail Info  - Form 2</h3>
    </div>
    <div class="clearfix"></div>
    <div class="form pBottom30 divClear">
      <div class="col-lg-8 col-sm-12 col-xs-12 col-md-12">
        
          <div class="row divClear pBottom30">
          <div class="col-5">
            <h6 class="heading">Last year turnover (₹) <span class="required" style="color:red">*</span> </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                <asp:TextBox ID="txtLastYearTurnOver" runat="server" CssClass="validate" autocomplete="off" onkeyup="showLastYearTurnOver(this.value)"></asp:TextBox>
<%--              <label for="txtTotalWorkExp">Number of years in the city </label>--%>
               <label id="wordLastYearTurnOver"></label>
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
          <div class="col-5">
            <h6 class="heading">Last year net profit (₹) <span class="required" style="color:red">*</span> </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                <asp:TextBox ID="txtLastYearProfit" runat="server" CssClass="validate" autocomplete="off" onkeyup="showLastYearProfit(this.value)"></asp:TextBox>
<%--              <label for="txtTotalWorkExp">Number of years in the city </label>--%>
                <label id="wordLastYearProfit"></label>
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
          <div class="col-5">
            <h6 class="heading">Last year depreciation  (₹) <span class="required" style="color:red">*</span> </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                <asp:TextBox ID="txtLastYeardepreciation" runat="server" CssClass="validate" autocomplete="off" onkeyup="showLastYearDepreciation(this.value)"></asp:TextBox>
<%--              <label for="txtTotalWorkExp">Number of years in the city </label>--%>
               <label id="wordLastYearDepreciation"></label>

            </div>
          </div>
        </div>
          <div class="row divClear pBottom30" id="dvPartnerSalary">
          <div class="col-5">
            <h6 class="heading">Last year partner / owner / director salary (₹) <span class="required" style="color:red">*</span>  </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                <asp:TextBox ID="txtLastYearPartnerSalary" runat="server" CssClass="validate" autocomplete="off" onkeyup="showLastYearPartnerSalary(this.value)"></asp:TextBox>
<%--              <label for="txtTotalWorkExp">Number of years in the city </label>--%>
                <label id="wordLastYearPartnerSalary"></label>

            </div>
          </div>
        </div>
          <div class="row divClear pBottom30">
          <div class="col-5">
            <h6 class="heading">Previous year turnover (₹) <span class="required" style="color:red">*</span> </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                <asp:TextBox ID="txtPreviousYear" runat="server" CssClass="validate" autocomplete="off" onkeyup="showPreviousYear(this.value)"></asp:TextBox>
<%--              <label for="txtTotalWorkExp">Number of years in the city </label>--%>
                 <label id="wordPreviousYear"></label>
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
          <div class="col-5">
            <h6 class="heading">Previous year net profit (₹) <span class="required" style="color:red">*</span> </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                <asp:TextBox ID="txtPreviousYearNetProfit" runat="server" CssClass="validate" autocomplete="off" onkeyup="showPreviousYearNetProfit(this.value)"></asp:TextBox>
<%--              <label for="txtTotalWorkExp">Number of years in the city </label>--%>
                 <label id="wordPreviousYearNetProfit"></label>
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
          <div class="col-5">
            <h6 class="heading">Previous year depreciation (₹) </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                <asp:TextBox ID="txtPreviousYearDepreciation" runat="server" CssClass="validate" autocomplete="off" onkeyup="showPreviousYearDepreciation(this.value)"></asp:TextBox>
<%--              <label for="txtTotalWorkExp">Number of years in the city </label>--%>
               <label id="wordPreviousYearDepreciation"></label>

            </div>
          </div>
        </div>
          <div class="row divClear pBottom30" id="dvPartnerPreviousSalary">
          <div class="col-5">
            <h6 class="heading">Previous year partner / owner / director salary (₹)  </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                <asp:TextBox ID="txtPreviousYearSalary" runat="server" CssClass="validate" autocomplete="off" onkeyup="showPreviousYearSalary(this.value)"></asp:TextBox>
<%--              <label for="txtTotalWorkExp">Number of years in the city </label>--%>
               <label id="wordPreviousYearSalary"></label>

            </div>
          </div>
        </div>
        <div class="row divClear pBottom30">
          <div class="col-5">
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
          <div class="row divClear pBottom30" id="dvhowmanyloans" runat="server"  style="display:none">
          <div class="col-5">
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
          <div class="row divClear pBottom30" id="dvexistingemi" runat="server"  style="display:none">
          <div class="col-5">
            <h6 class="heading">Total Monthly EMI Amount (₹) <span class="required" style="color:red">*</span> </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
                <asp:TextBox ID="txtExistingEMItotal" runat="server" MaxLength="8" CssClass="validate" autocomplete="off" onkeyup="showExistingEMItotal(this.value)"></asp:TextBox>
<%--              <label for="txtExistingEMItotal">Existing EMIs total </label>--%>
                 <label id="wordExistingEMItotal"></label>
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
          <div class="row divClear pBottom30" id="dvdelayrepayment" runat="server" style="display:none">
          <div class="col-5">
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
          <div class="col-5">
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
          <div class="col-5">
            <h6 class="heading">Last one year bank statement  <span class="required" style="color:red">*</span> </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
<asp:FileUpload ID="flBankStmt" runat="server" />
                <asp:HiddenField ID="hdn1" runat="server" />
                <asp:PlaceHolder ID="phview" runat="server"></asp:PlaceHolder>
<asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" 
    ErrorMessage="Please upload bank statement" Display="Dynamic" ControlToValidate="flBankStmt" 
    ForeColor="red" 
    ValidationGroup="UserValidationGroup1"></asp:RequiredFieldValidator>                    
                         <asp:RegularExpressionValidator id="RegularExpressionValidator1" runat="server" 
                             ErrorMessage="upload document must be of type pdf"
                             ForeColor="red"
                             Display="Dynamic" ValidationExpression="([a-zA-Z0-9\s_\\.\-:])+(.pdf|.PDF)$" 
                             ValidationGroup="UserValidationGroup1" ControlToValidate="flBankStmt" />
                              
            </div>
          </div>
              
        </div>
          <div class="row divClear pBottom30">
          <div class="col-5">
            <h6 class="heading">Latest IT returns <span class="required" style="color:red">*</span> </h6>
          </div>
          <div class="col-7">
            <div class="input-field">
               <asp:FileUpload ID="FileUpload1" runat="server" />
                 <asp:HiddenField ID="hdn2" runat="server" />
                <asp:PlaceHolder ID="phITreturns" runat="server"></asp:PlaceHolder>
                
<asp:RequiredFieldValidator ID="RequiredFieldValidator12" runat="server" 
    ErrorMessage="Please upload IT Returns statement" Display="Dynamic" ControlToValidate="FileUpload1" 
    ForeColor="red" 
    ValidationGroup="UserValidationGroup1"></asp:RequiredFieldValidator>                    
                         <asp:RegularExpressionValidator id="RegularExpressionValidator2" runat="server" 
                             ErrorMessage="upload document must be of type pdf"
                             ForeColor="red"
                             Display="Dynamic" ValidationExpression="([a-zA-Z0-9\s_\\.\-:])+(.pdf|.PDF)$" 
                             ValidationGroup="UserValidationGroup1" ControlToValidate="FileUpload1" />
                              
            </div>
          </div>
              <div class="col-10 ">
                              <uc1:MBox ID="MBox1" runat="server" OnBtnOkClicked="MBox1_BtnOkClicked" />

            <asp:Button ID="btnSubmit" CssClass="btn waves-effect waves-light fRight sub" runat="server"
                            ValidationGroup="UserValidationGroup1" Text="Submit" OnClick="btnSubmit_Click"  />
          </div>
        </div>
      </div>
     
    </div>
    <div class="clearfix"></div>
   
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
 function showLastYearTurnOver(parameters) {
        if (parameters != "") {
            var convert = get_rupees_in_words(parameters, 0);
            $("#wordLastYearTurnOver").text(convert);
        }
            }
   function showLastYearProfit(parameters) {
        if (parameters != "") {
            var convert = get_rupees_in_words(parameters, 0);
            $("#wordLastYearProfit").text(convert);
        }
            }
  function showLastYearDepreciation(parameters) {
        if (parameters != "") {
            var convert = get_rupees_in_words(parameters, 0);
            $("#wordLastYearDepreciation").text(convert);
        }
            }
 function showLastYearPartnerSalary(parameters) {
        if (parameters != "") {
            var convert = get_rupees_in_words(parameters, 0);
            $("#wordLastYearPartnerSalary").text(convert);
        }
            }

function showPreviousYear(parameters) {
        if (parameters != "") {
            var convert = get_rupees_in_words(parameters, 0);
            $("#wordPreviousYear").text(convert);
        }
            }
function showPreviousYearNetProfit(parameters) {
        if (parameters != "") {
            var convert = get_rupees_in_words(parameters, 0);
            $("#wordPreviousYearNetProfit").text(convert);
        }
            }
  function showPreviousYearDepreciation(parameters) {
        if (parameters != "") {
            var convert = get_rupees_in_words(parameters, 0);
            $("#wordPreviousYearDepreciation").text(convert);
        }
            }
function showPreviousYearSalary(parameters) {
        if (parameters != "") {
            var convert = get_rupees_in_words(parameters, 0);
            $("#wordPreviousYearSalary").text(convert);
        }
            }
function showExistingEMItotal(parameters) {
        if (parameters != "") {
            var convert = get_rupees_in_words(parameters, 0);
            $("#wordExistingEMItotal").text(convert);
        }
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
