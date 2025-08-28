
<%@ Page Language="C#" AutoEventWireup="true" CodeFile="loanagainstproperty.aspx.cs" Inherits="loanagainstproperty" %>
<%@ Register Src="~/Includes/Navbar.ascx" TagName="UH1" TagPrefix="UH1" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Loan Against Property | Finzapp</title>
    <link href="images/fav-icon.png" rel="shortcut icon">

    <!-- CSS FILES -->
    <link rel="stylesheet" href="css-new/font-awesome.min.css">
    <link rel="stylesheet" href="css-new/bootstrap.min.css">
    <link rel="stylesheet" href="css-new/aos.css">
    <link rel="stylesheet" href="css-new/style.css">
    <link rel="stylesheet" href="css-new/animate.min.css">


    <link rel="stylesheet" href="css-new/vertical-scroll.css">
    <link rel="stylesheet" href="css-new/new.css">
      <link rel="stylesheet" href="css-new/menu.css" />
    <link rel="stylesheet" href="css-new/mobile-menu.css">
    <link rel="stylesheet" href="css-new/homeloan.css">





</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
        <UH1:UH1 ID="header" runat="server" />


<div class="homeloan-section" style="background-image: url('images-new/loanpropertybg.jpg');">
          <div class="homeloan-container container py-5 d-flex">
            <div class="row justify-content-center py-5">
                   <div class="col-lg-5 col-md-4 left-content align-self-center">
                        <h2 class="title">Loan Against Property</h2>
                   </div>
                   <div class="col-lg-5 col-md-8 right-content align-self-center">
                    <div class="right-content-box ">
                      <h3>Flexible and Affordable Solutions</h3>
                      <p>
                        Unlock the value of your property with our Loan Against Property services. Benefit from
low interest rates, high loan amounts, and flexible repayment options tailored to your needs.
Whether for business growth, education, or personal expenses, our loans ensure affordability
and financial freedom. With simple eligibility criteria, fast approvals, and expert support, we
help you maximize your property&#39;s potential without compromising ownership. Calculate
your eligibility today and take the first step toward achieving your goals with ease.
                      </p>
                     
                      <a href="loanagainstpropertyapplyform.aspx" class="aply-btn">Apply Now</a>
                       
                    </div>
                   </div>
            </div>
          </div>       
</div>




<footer>
  <div class="col-lg-11 row mx-auto">
      <div class="col-lg-4 col-sm-6 text-sm-left text-center">
          <span>&#169;</span>
          <script type="text/javascript">
              var today = new Date()
              var year = today.getFullYear()
              document.write(year)
          </script> Panobiz Business Technologies Pvt. Ltd.
      </div>
      <div class="col-lg-4 col-sm-3 text-center py-sm-0 py-1">
          <a href="#" class="text-decoration-none disclaimer-text" data-toggle="modal" data-target="#disclaimerModal">Disclaimer | Privacy</a>
      </div>
      <div class="col-lg-4 col-sm-3 text-sm-right text-center">
          <a href="http://duffldigital.com/" target="_blank" class="text-uppercase">Duffl
              Digital</a>
      </div>
  </div>
</footer>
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
            <p>All the information on this website - <a href="http://www.finzapp.com/">http://www.finzapp.com/</a> - is published in good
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
    <script src="js-new/jquery.min.js"></script>
    <script src="js-new/popper.min.js"></script>
    <script src="js-new/bootstrap.min.js"></script>
    <script src="js-new/aos.js"></script>
    <script src="js-new/jquery.js"></script>

    <script>
       
       function openNav() {
                document.getElementById("mySidenav").style.width = "260px";
            }

            function closeNav() {
                document.getElementById("mySidenav").style.width = "0";
            }
            $(document).ready(function () {
                $("#mySidenav a").click(function () {
                    $("#mySidenav").css("width", "0");
                });
            });
    </script>

    </body>
    </html>