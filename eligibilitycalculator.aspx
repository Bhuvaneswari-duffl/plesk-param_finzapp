<%@ Page Language="C#" AutoEventWireup="true" CodeFile="emicalculator.aspx.cs" Inherits="emicalculator" %>

<%@ Register Src="~/Includes/Navbar.ascx" TagName="UH1" TagPrefix="UH1" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Eligibility Calculator - Finzapp</title>
    <link href="images/fav-icon.png" rel="shortcut icon">
    

    <link rel="stylesheet" href="css-new/bootstrap-v5.min.css">
    <link rel="stylesheet" href="css-new/style.css">
    <link rel="stylesheet" href="css-new/menu.css" />
    <link rel="stylesheet" href="css-new/mobile-menu.css">
    <link rel="stylesheet" href="css-new/emicalculator.css">
    <link rel="stylesheet" href="css-new/emi-pluginstyle.css">
    <style>
          .loan-type-section-list li.fourth-li:hover ~ .animation-triangle, .loan-type-section-list li.fourth-li.active ~ .animation-triangle {
    left: 73.5%;
}
.loan-type-section-list{
   max-width: 100%;
   
}
@media (min-width:768px){
.loan-type-section-list{
   max-width: 50%;
   
}

}
@media (max-width:767px){
.loan-type-section-list li{
    width: 45%;
    text-align: center;
    justify-content: center;
}
}
#le-tenure-inp {
    width: 39px;
}
.calculator.modal-close-btn:after{
    content: none;
}
.calculator.modal-close-btn{
   padding-right: 24px;
}
.modal-header .btn-close:focus{
    box-shadow: none;
}

    </style>
      <script async src="https://www.googletagmanager.com/gtag/js?id=G-C2ETBPFG4R"></script>
      <script>
          window.dataLayer = window.dataLayer || [];
          function gtag() { dataLayer.push(arguments); }
          gtag('js', new Date());
    
          gtag('config', 'G-C2ETBPFG4R');
      </script>
</head>
<body>
    <form id="form1" runat="server">
 <input type="hidden" id="page-name" value="housing loans:home loans"> <input type="hidden" id="page-category" value="Housing Loans"> <input type="hidden" id="page-subcategory" value="Home Loans"> <input type="hidden" id="lang-enabled" value="true">
<div class="backdrop bd-hidden" id="eligi-backdrop"></div>

<dialog class="calculator error-modal " id="eligi-modal" style="display: block;">
    <div class="calculator modal-content-div">
     <p>We are unable to show you any offers currently as your current EMIs amount is very high. You can go back and modify your inputs if you wish to recalculate your eligibility.</p>
    </div>
    <div class="calculator modal-btn-div"><button class="calculator modal-close-btn" id="eligi-close">Close</button>
    </div> 
   </dialog>

   <UH1:UH1 ID="header" runat="server" />

  <div class="banner-section">
    <img src="images-new/emicalcultor-banner.jpg" class="w-100 img-fluid">
    <div class="banner-heading">
        <div class="container">
       <h2>Eligibility <br> Calculator</h2>
    </div>
    </div>
  </div>

       <div class="container mt-4">
        <div class="row">
            <div class="col-xl-8 col-lg-8 left-side-part">
                <!-- <p class="loan-type-title"><img src="images-new/calclender.svg"><span>EMI Calculator</span></p> -->
               
                <div >
                   <ul class="loan-type-section-list">
                    <li class="" data-tab="loan-1" onclick="location.href='emicalculator.aspx'">
                        EMI Calculator
                    </li>
                    <div class="line"></div>
                    <li class="fourth-li active" data-tab="loan-2">
                        Eligibility Calculator
                    </li>
                  
                    <div class="animation-triangle"></div>
                   </ul>
                </div>
            </div>
            <div class="col-xl-12 col-lg-12 ">
                <div class="tabs-content">
                    <br>
                    <p class="loan-type-title">
                        Calculate your EMI and make your own repayment capacity estimation.
                    </p>
                    <div class="home-loan pt-2 pb-5" id="loan-1">
                      <div class="calculator-div calc-with-chart">
                        <div class="calculator-range-inputs-div">
                         <div class="calculator-inp-wrap"><span> <label for="gross-income-range" class="calculator-inp-label">Gross Income (Monthly)</label>
                           <div class="num-inp-wrap"><span class="input-prefix">&#8377;</span> <input type="text" class="calculator-num-inp" id="gross-income-inp" value="25000" maxlength="11">
                           </div> </span> <input type="range" class="range-input" id="gross-income-range" min="10000" max="10000000" step="1" value="25000" data-value="0.15015015015015015" style="background: linear-gradient(to right, rgb(0, 75, 142) 0%, rgb(0, 75, 142) 0.15015%, rgb(242, 242, 240) 0.15015%, rgb(242, 242, 240) 100%);">
                          <div class="min-max-wrap"><span class="min-inp-amt">&#8377; 10 K</span> <span class="max-inp-amt">&#8377; 1 Cr</span>
                          </div>
                         </div>
                         <div class="calculator-inp-wrap"><span> <label for="le-tenure-range" class="calculator-inp-label">Tenure (Years)</label>
                           <div class="num-inp-wrap"><input type="text" class="calculator-num-inp" id="le-tenure-inp" value="10" maxlength="2">
                           </div> </span> <input type="range" class="range-input" id="le-tenure-range" min="1" max="30" step="1" value="5" data-value="100" style="background: linear-gradient(to right, rgb(0, 75, 142) 0%, rgb(0, 75, 142) 100%, rgb(242, 242, 240) 100%, rgb(242, 242, 240) 100%);">
                          <div class="min-max-wrap"><span class="min-inp-amt">1</span> <span class="max-inp-amt">30</span>
                          </div>
                         </div>
                         <div class="calculator-inp-wrap"><span> <label for="le-rate-range" class="calculator-inp-label">Interest Rate (% P.A.)</label>
                           <div class="num-inp-wrap"><input type="text" class="calculator-num-inp" id="le-rate-inp" value="8.75" maxlength="6"> <span class="input-suffix">%</span>
                           </div> </span> <input type="range" class="range-input" id="le-rate-range" min="0.5" max="15" step="0.01" value="6.75" data-value="56.896551724137936" style="background: linear-gradient(to right, rgb(0, 75, 142) 0%, rgb(0, 75, 142) 56.8966%, rgb(242, 242, 240) 56.8966%, rgb(242, 242, 240) 100%);">
                          <div class="min-max-wrap"><span class="min-inp-amt">0.5 %</span> <span class="max-inp-amt">15%</span>
                          </div>
                         </div>
                         <div class="calculator-inp-wrap"><span> <label for="le-emi-range" class="calculator-inp-label">Other EMIs (Monthly)</label>
                           <div class="num-inp-wrap"><span class="input-prefix">&#8377;</span> <input type="text" class="calculator-num-inp" id="le-emi-inp" value="0" maxlength="11">
                           </div> </span> <input type="range" class="range-input" id="le-emi-range" min="0" max="10000000" step="1" value="2000" data-value="2000" style="background: linear-gradient(to right, rgb(0, 75, 142) 0%, rgb(0, 75, 142) 0%, rgb(242, 242, 240) 0%, rgb(242, 242, 240) 100%);">
                          <div class="min-max-wrap"><span class="min-inp-amt">&#8377; 0</span> <span class="max-inp-amt">&#8377; 1 Cr</span>
                          </div>
                         </div>
                        </div>
                        <div class="result-div">
                         <div class="calculator-result-div col-lg-8 col-md-6 mx-auto ">
                          <div class="result-wrap"><label class="result-label">Your Home Loan Eligibility </label> <span>
                            <div class="result-output main-output" id="eligibility-result"><span class="text-super">&#8377;</span>12,71,132</div> </span>
                          </div>
                          <div class="result-wrap border-0"><label class="result-label">Your Home Loan EMI will be </label> <span>
                            <div class="result-output" id="hl-emi-result"><span class="text-super">&#8377;</span>10,000<span class="text-sub">/monthly</span></div> </span>
                          </div>
                         </div>
                         <!-- <div class="result-redirections align-items-center mt-4 justify-content-center"><a href="#" title="Apply Online" class="calc-apply-online" target="_blank">Apply Online</a> -->
                         </div>
                        </div>
                       </div>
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
                <a  class="text-decoration-none disclaimer-text" data-bs-toggle="modal" data-bs-target="#disclaimerModal" style="cursor: pointer;">Disclaimer | Privacy</a>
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
            <h5 class="modal-title w-100 text-center" id="disclaimerModalLabel">Disclaimer & Privacy policy</h5>
            <button type="button" class="btn-close btn-sm small p-0" data-bs-dismiss="modal"></button>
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
       <input type="hidden" name="calFormName">
       <input type="hidden" name="calFormId">
       </form>

       <script defer src="js-new/jquery-minv.js"></script>
       <script src="js-new/bootstrap-v5.min.js"></script>
       <script defer src="js-new/rangeslider.js"></script>
       <script defer src="js-new/common.js"></script>
       <script defer src="js-new/basecommon.js"></script>
       <script defer src="js-new/productrevamp.js"></script>
      
       <div class="black-backdrop backdrop-hidden"></div>
       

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
                