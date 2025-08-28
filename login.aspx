<%@ Page Language="C#" AutoEventWireup="true" CodeFile="login.aspx.cs" Inherits="login" %>
<%@ Register Src="Resources/MBox.ascx" TagName="MBox" TagPrefix="uc1" %>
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
        <uc2:UCHeader ID="Header" runat="server" />
<div class="clearfix"></div>
<div class="innerTitle">
  <div class="container">
    <div class="col-6 titleLeft">
      <h4 class="white pageName"></h4>
      
      <h2 class="bnk-name">LOGIN</h2>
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
        <h4 class="contactTitle" style="padding-right:170px">Login</h4>
        <div class="formRow divAlgin" style="padding-left:270px">
          <div class="col-6">
            <div class="input-field">
              <asp:TextBox ID="txtUsername" runat="server" CssClass="md-input" AutoCompleteType="None" autocomplete="off"></asp:TextBox>              
              <label for="first_name">Emal Id<span class="required">*</span> </label>
              <p class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Please enter your Email Id" ValidationGroup="val" ControlToValidate="txtUserName"></asp:RequiredFieldValidator></p>
            </div>
          </div>
          
        </div>
        <div class="clearfix"></div>
        <div class="formRow divAlgin" style="padding-left:270px">
          <div class="col-6">
            <div class="input-field">
              <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="md-input" AutoCompleteType="None" autocomplete="off"></asp:TextBox>
              <label for="first_name">Password<span class="required">*</span> </label>
                <p class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Please enter your Password" 
                    ValidationGroup="val" ControlToValidate="txtPassword"></asp:RequiredFieldValidator></p>
            </div>
          </div>
          
        </div>
        <div class="clearfix"></div>
        <div class="formRow divAlgin">
          
              
          <div class="col-6 ">
               <uc1:MBox ID="MBox1" runat="server" OnBtnOkClicked="MBox1_BtnOkClicked" />
                <asp:Button ID="btnSubmit" CssClass="btn waves-effect waves-light fRight sub" runat="server" 
                            ValidationGroup="val" Text="Submit" OnClick="btnSubmit_Click"  />
          </div>
        </div>
        
      </div>
      
    </div>
  </div>
</div>

<!--Footer-->
<uc3:UCFooter ID="Footer" runat="server"/>
    </form>
    <script src="site-assets/js/jquery.min.js"></script> 
<script src="site-assets/js/form.js"></script> 
<script src="site-assets/js/font-awesome.js"></script> 
<script src="site-assets/js/easing.min.js"></script> 
<script src="site-assets/js/SmoothScroll.js"></script> 
<script src="site-assets/js/materialize.js"></script> 
<!--slider--> 
<script src="site-assets/js/selectDrop.js"></script> 
<script>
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
        
	</script>
</body>
</html>
