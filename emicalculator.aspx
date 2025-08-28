<%@ Page Language="C#" AutoEventWireup="true" CodeFile="emicalculator.aspx.cs" Inherits="emicalculator" %>

<%@ Register Src="~/Includes/Navbar.ascx" TagName="UH1" TagPrefix="UH1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EMI Calculator - Finzapp</title>
    <meta name="description" />
    <meta name="keywords" />

    <!-- SOCIAL MEDIA META -->
    <meta property="og:description" content="Finzapp" />
    <meta property="og:image" />
    <meta property="og:site_name" content="Finzapp" />
    <meta property="og:title" content="Finzapp" />
    <meta property="og:type" content="website" />
    <meta property="og:url" />

    <!-- TWITTER META -->
    <meta name="twitter:card" content="summary" />
    <meta name="twitter:site" content="@Finzapp" />
    <meta name="twitter:creator" content="@Finzapp" />
    <meta name="twitter:title" content="Finzapp" />
    <meta name="twitter:description" content="Finzapp" />
    <meta name="twitter:image" />

    <!-- FAVICON FILES -->
    <link href="images/fav-icon.png" rel="shortcut icon" />

    <!-- Canonical Tag -->
    <link rel="canonical" href="https://finzapp.com/emicalculator.aspx" />

    <!-- <script src="https://www.hdfc.com//etc.clientlibs/housingdevelopmentfinancecorp/clientlibs/clientlib-jquery.min.js"></script> -->
    <script src="js-new/highchart.min.js"></script>
    <link rel="stylesheet" href="css-new/emi-pluginstyle.css">

    <link rel="stylesheet" href="css-new/bootstrap-v5.min.css">
    <link rel="stylesheet" href="css-new/style.css">
    <link rel="stylesheet" href="css-new/menu.css" />
    <link rel="stylesheet" href="css-new/mobile-menu.css">
    <link rel="stylesheet" href="css-new/emicalculator.css">


    <style>
        .btn-close:focus, .btn-close:hover {
            outline: 0;
            box-shadow: none;}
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
@media (min-width:768px) and (max-width:992px){
    .animation-triangle{
        left: 76px;
    }
}
@media  (max-width:767px){
    .animation-triangle{
        left: 73px;
    }
}
.emi.calculator-result-div{
    background-color: #D1E0F5;
    overflow: hidden;
}
.result-wrapper-div{
    background: #fff;
}
    </style>


    <!-- Global site tag (gtag.js) - Google Analytics -->
    <script async src="https://www.googletagmanager.com/gtag/js?id=G-98TVN3S4X2"></script>
    <script>
        window.dataLayer = window.dataLayer || [];
        function gtag() { dataLayer.push(arguments); }
        gtag('js', new Date());

        gtag('config', 'G-98TVN3S4X2');
    </script>
    <!-- Google tag (gtag.js) -->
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
        <script>
            window.adobeDataLayer = window.adobeDataLayer || [];
            adobeDataLayer.push({
                page: JSON.parse("{\x22hl\u002Dmaster\u002Dstructure\u002D070de07be6\x22:{\x22@type\x22:\x22housingdevelopmentfinancecorp\/components\/structure\/hl\u002Dmaster\u002Dstructure\x22,\x22repo:modifyDate\x22:\x222024\u002D09\u002D05T10:00:37Z\x22,\x22dc:title\x22:\x22Home Loan EMI Calculator | EMI Calculator | Calculate EMI for Housing Loan\x22,\x22dc:description\x22:\x22Home Loan Calculator\u002D Our easy to understand Home Loan EMI Calculator helps you calculate the EMI required to pay for your dream home. To use HDFC Bank Ltd. EMI calculator, Visit Now\x22,\x22xdm:template\x22:\x22\/conf\/housingdevelopmentfinancecorp\/settings\/wcm\/templates\/calculator\u002Dtemplate\x22,\x22xdm:language\x22:\x22en\x22,\x22xdm:tags\x22:[],\x22repo:path\x22:\x22\/content\/housingdevelopmentfinancecorp\/in\/en\/home\u002Dloan\u002Demi\u002Dcalculator.html\x22}}"),
                event: 'cmp:show',
                eventInfo: {
                    path: 'page.hl\u002Dmaster\u002Dstructure\u002D070de07be6'
                }
            });
      </script>
        <input type="hidden" id="page-name" value="Home Loan EMI Calculator">
        <input type="hidden" id="page-category" value="Calculators">
        <input type="hidden" id="page-subcategory" value="Home Loan EMI Calculator">

        <UH1:UH1 ID="header" runat="server" />



        <div class="banner-section">
            <img src="images-new/emicalcultor-banner.jpg" class="w-100 img-fluid">
            <div class="banner-heading">
                <div class="container">
                    <h2>EMI Calculator</h2>
                </div>
            </div>
        </div>
        <div class="container mt-4">
            <div class="row">
                <div class="col-xl-8 col-lg-8 left-side-part">
                 <!-- <p class="loan-type-title"><img src="images-new/calclender.svg"><span>EMI Calculator</span></p> -->
           
                 <div >
                    <ul class="loan-type-section-list">
                        <li class="active" data-tab="loan-1" >
                            EMI Calculator
                        </li>
                        <div class="line"></div>
                        <li class="fourth-li " data-tab="loan-2" onclick="location.href='eligibilitycalculator.aspx'">
                            Eligibility Calculator
                        </li>
                     
                        <div class="animation-triangle"></div>
                       </ul>
                </div>
                </div>
                <div class="col-xl-12 col-lg-12 ">
                    <div>
                        <br>
                        <p class="loan-type-title">
                            Calculate your EMI and make your own repayment capacity estimation.
                        </p>
                        <div class="home-loan pt-2 pb-5">
                            <div class="calculator-div calc-with-chart ">
                                <div class="calculator-range-inputs-div mt-4">
                                    <div class="calculator-inp-wrap">
                                        <span>
                                            <label for="loan-amt-range" class="calculator-inp-label">Loan Amount</label>
                                            <div class="num-inp-wrap">
                                                <span class="input-prefix" style="color: #ffa600;">₹</span>
                                                <input type="text" class="calculator-num-inp" id="loan-amt-inp" value="2500000" maxlength="12">
                                            </div>
                                        </span>
                                        <input type="range" class="range-input" id="loan-amt-range" min="100000" max="100000000" step="1" value="2500000">
                                        <div class="min-max-wrap">
                                            <span class="min-inp-amt">(-)</span> <span class="max-inp-amt">(+)</span>
                                        </div>
                                    </div>

                                    <div class="calculator-inp-wrap">
                                        <span>
                                            <label for="rate-range" class="calculator-inp-label">Interest Rates</label>
                                            <div class="num-inp-wrap">
                                                <input type="text" class="calculator-num-inp" id="rate-inp" value="8.75" maxlength="6">
                                                <span class="input-suffix" style="color: #ffa600;">%</span>
                                            </div>
                                        </span>
                                        <input type="range" class="range-input" id="rate-range" min="0.5" max="15" step="0.01" value="8.75">
                                        <div class="min-max-wrap">
                                            <span class="min-inp-amt">(-)</span> <span class="max-inp-amt">(+)</span>
                                        </div>
                                    </div>
                                    <div class="calculator-inp-wrap">
                                        <span>
                                            <div class="d-flex">
                                                <label for="tenure-range" class="calculator-inp-label pe-4" style="width: auto;">Loan Tenure(Yearly)</label>
                                                <div class="">
                                                    <ul class="Period-type d-none">
                                                        <li>Monthly</li>
                                                        <li class="active">Yearly</li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="num-inp-wrap">
                                                <input type="text" class="calculator-num-inp" id="tenure-inp" value="30" maxlength="2">
                                            </div>
                                        </span>
                                        <input type="range" class="range-input" id="tenure-range" min="1" max="30" step="1" value="30">
                                        <div class="min-max-wrap">
                                            <span class="min-inp-amt">(-)</span> <span class="max-inp-amt">(+)</span>
                                        </div>
                                    </div>
                                </div>
                                <div class="result-div">
                                    <div class="emi calculator-result-div row">
                                        <div class="calcultor-left-div order-md-first order-last col">
                                            <div class="chart-label pb-4">
                                                <div class="chart-label-list chart-label-1">
                                                    <span class="label-box"></span>
                                                    <span class="chart-label-text">Total Interest</span>

                                                </div>
                                                <div class="chart-label-list chart-label-2">
                                                    <span class="label-box"></span>
                                                    <span class="chart-label-text">Principal Loan Amount</span>
                                                </div>
                                            </div>
                                            <div class="calculator-chart-div" id="emi-chart-calculator">
                                                <div class="overlay-round"></div>
                                            </div>
                                        </div>
                                        <div class="result-wrapper-div order-md-last order-first col">
                                            <div class="result-wrap">
                                                <label class="result-label">Monthly Loan EMI </label>
                                                <span>
                                                    <span class="result-output main-output" id="monthly-emi"><span class="ps-1">₹</span>198341
                             </span>

                                                </span>
                                            </div>

                                            <div class="result-wrap ">
                                                <label class="result-label">
                                                    Principal Loan Amount 
                             
                                                    <div class="pie-arrow pa"></div>
                                                </label>
                                                <span>
                                                    <span class="result-output" id="principal-amt"><span class="ps-1">₹</span>198341
                              </span></span>
                                            </div>
                                            <div class="result-wrap">
                                                <label class="result-label">
                                                    Total Interest  
                             
                                                    <div class="pie-arrow ia"></div>
                                                </label>
                                                <span>
                                                    <span class="result-output" id="interest-amt"><span class="ps-1">₹</span>198341
                              </span></span>
                                            </div>
                                            <div class="result-wrap">
                                                <label class="result-label">Total Payment</label>
                                                <small class="sub-text">(Principal + Interest)</small>
                                                <span>
                                                    <span class="result-output" id="total-amt"><span class="ps-1">₹</span>198341
                              </span></span>
                                            </div>


                                        </div>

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
            </script>
                    Panobiz Business Technologies Pvt. Ltd.
       
                </div>
                <div class="col-lg-4 col-sm-3 text-center py-sm-0 py-1">
                    <a href="#" class="text-decoration-none disclaimer-text" data-bs-toggle="modal" data-bs-target="#disclaimerModal">Disclaimer | Privacy</a>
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
                        style="margin: auto !important; height: 1px; width: 50px;"></span>
                    <div class="modal-body text-center mb-3">
                        <p>
                            All the information on this website - <a href="http://www.finzapp.com/"> http://www.finzapp.com/</a> - is published in good
                faith and for general information purpose only. Finzapp does not make any warranties
                about the completeness, reliability and accuracy of this information. Any action you
                take upon the information you find on this website (Finzapp), is strictly at your own
                risk. Finzapp will not be liable for any losses and/or damages in connection with the
                use of our website.
                        </p>

                        <p>By using our website, you hereby consent to our disclaimer and agree to its terms.</p>


                        <p>
                            Should we update, amend or make any changes to this document, those changes will be
                prominently posted here.
                        </p>
                    </div>
                </div>
            </div>
        </div>

        <script src="js-new/bootstrap-v5.min.js"></script>
        <script src="js-new/jquery-3.2.1.min.js"></script>
        <script src="js-new/emical.js"></script>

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

    </form>
</body>
</html>
