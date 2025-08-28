
<%@ Page Language="C#" AutoEventWireup="true" CodeFile="index.aspx.cs" Inherits="IndexV2" %>
<%@ Register Src="~/Includes/Navbar.ascx" TagName="UH1" TagPrefix="UH1" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Finzapp</title>
    <link href="images/fav-icon.png" rel="shortcut icon">
    
    <meta name="description" content="">
    <meta name="keywords" content="">

    <!-- SOCIAL MEDIA META -->
    <meta property="og:description" content="Finzapp">
    <meta property="og:image" content="https://finzapp.com/images-new/index/banner-img.jpg">
    <meta property="og:title" content="Finzapp">
    <meta property="og:url" content="">

    <!-- CSS FILES -->
    <link rel="stylesheet" href="css-new/font-awesome.min.css">
    <link rel="stylesheet" href="css-new/bootstrap.min.css">
    <link rel="stylesheet" href="css-new/aos.css">
    <link rel="stylesheet" href="css-new/style.css?v=28012025">
    <link rel="stylesheet" href="css-new/animate.min.css">
    <script src="js-new/h-highchart.min.js"></script>
    <link rel="stylesheet" href="css-new/hemi-pluginstyle.css">
    <link rel="stylesheet" href="css-new/vertical-scroll.css">
    <link rel="stylesheet" href="css-new/new.css">
    <link rel="stylesheet" href="css-new/menu.css" />
    <link rel="stylesheet" href="css-new/mobile-menu.css">
    <link rel="stylesheet" href="css-new/bannerslide.css">
    <link rel="stylesheet" href="css-new/swiper.min.css">
    <link rel="stylesheet " href="css-new/index-17-01-25.css">
   
   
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
</script> <input type="hidden" id="page-name" value="Home Loan EMI Calculator"> <input type="hidden" id="page-category" value="Calculators"> <input type="hidden" id="page-subcategory" value="Home Loan EMI Calculator">
    
<div class="backdrop bd-hidden" id="eligi-backdrop"></div>

   <dialog class="calculator error-modal " id="eligi-modal" style="display: none;">
    <div class="calculator modal-content-div">
     <p>We are unable to show you any offers currently as your current EMIs amount is very high. You can go back and modify your inputs if you wish to recalculate your eligibility.</p>
    </div>
    <div class="calculator modal-btn-div"><button class="calculator modal-close-btn" id="eligi-close">Close</button>
    </div> 
   </dialog>

   <UH1:UH1 ID="header" runat="server" />


    <div class="ba-tap-section">
        <ul class="b-tabs-list">
               <li class="active" data-tab="tab1">EMI Calculator</li>
               <li class="" data-tab="tab2">Eligibility calculator</li>
        </ul>
        <div class="b-container-section ">
            <div id="tab1" class="b-tab-content col-12 px-0" style="display: block;">
            <div class="row  m-0" >
            <div class="content-left-section col-lg-4 text-center ">
                <div class="px-lg-3 px-2 pt-4 pb-md-4 pb-3 slider-part-box">
                    <div class="swiper banner-content-slider">
                        <!-- Additional required wrapper -->
                        <div class="swiper-wrapper">
                          <!-- Slides -->
                          <div class="swiper-slide">
                            <h3 class="mb-3">Home Loan</h3>
                            <p>Get the Low interest rate home loan with flexible options, easy EMI calculations, and quick home loan eligibility checks to secure your dream home hassle- free!</p>
                               <a href="homeloan.aspx" class="aply-btn">Apply Now</a>
                          </div>
                          <div class="swiper-slide">
                            <h3 class="mb-3">loan against property</h3>
                            <p>Get a low interest rate loan against property with flexible repayment options, quick approvals, and
                                easy eligibility checks to unlock the value of your property hassle-free</p>
                               <a href="loanagainstpropertyapplyform.aspx" class="aply-btn">Apply Now</a>
                          </div>

                        
                        </div>
                        <!-- If we need pagination -->
                        <div class="swiper-pagination  banner-content-pagination"></div>
                      

                      

                      </div>
                      
             
              
            </div>
            </div>
            <div class="content-right-section col-lg-8 px-0 ">
                <div class="calculator-div calc-with-chart  row m-0">
                    <div class="calculator-range-inputs-div col-md-7 col-12">
                        <h2 class="title">EMI Calculator</h2>
                     <div class="calculator-inp-wrap"><span> <label for="loan-amt-range" class="calculator-inp-label">Loan Amount</label>
                       <div class="num-inp-wrap"><span class="input-prefix" style="color: #ffa600;">&#8377;</span> <input type="text" class="calculator-num-inp" id="loan-amt-inp" value="2500000" maxlength="12">
                       </div> </span> <input type="range" class="range-input" id="loan-amt-range" min="100000" max="100000000" step="1" value="2500000">
                      <div class="min-max-wrap"><span class="min-inp-amt">(-)</span> <span class="max-inp-amt">(+)</span>
                      </div>
                     </div>
                    
                     <div class="calculator-inp-wrap"><span> <label for="rate-range" class="calculator-inp-label">Interest Rates</label>
                       <div class="num-inp-wrap"><input type="text" class="calculator-num-inp" id="rate-inp" value="8.75" maxlength="6"> <span class="input-suffix" style="color: #ffa600;">%</span>
                       </div> </span> <input type="range" class="range-input" id="rate-range" min="0.5" max="15" step="0.01" value="8.75">
                      <div class="min-max-wrap"><span class="min-inp-amt">(-)</span> <span class="max-inp-amt">(+)</span>
                      </div>
                     </div>
                     <div class="calculator-inp-wrap">
                    <span> 
                        <div class="d-flex">
                        <label for="tenure-range" class="calculator-inp-label pe-4" style="width: auto;">Loan Tenure(Yearly)</label>
                        <div class="">
                            <ul class="Period-type d-none">
                                <li >Monthly</li>
                                <li class="active">Yearly</li>
                            </ul>
                        </div>
                    </div>
                        <div class="num-inp-wrap" >
                            <input type="text" class="calculator-num-inp" id="tenure-inp" value="30" maxlength="2">
                        </div> 
                    </span>
                     <input type="range" class="range-input" id="tenure-range" min="1" max="30" step="1" value="30">
                       <div class="min-max-wrap"><span class="min-inp-amt">(-)</span> <span class="max-inp-amt">(+)</span>
                       </div>
                      </div>
                    </div>
                    <div class="result-div col-md-5 col-12">
                     <div class="emi calculator-result-div row">
                        <div class="calcultor-left-div col-12">
                            <div class="chart-label pb-1">
                                  <div class="chart-label-list chart-label-1">
                                       <span class="label-box"></span>
                                       <span  class="chart-label-text">Total Interest</span>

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
                      <div class="result-wrapper-div col-12">
                        <div class="row">
                       <div class="result-wrap result-wrap1 col-6"><label class="result-label">Monthly Loan EMI </label>
                         <span>
                         <span class="result-output " id="monthly-emi"><span class="ps-1">&#8377;</span>198341
                         </span> 
                         
                         </span>
                       </div>
                    
                       
                        <div class="result-wrap  result-wrap2 col-6"><label class="result-label">Total Interest  
                          <div class="pie-arrow ia"></div> </label> <span>
                          <span class="result-output" id="interest-amt"><span class="ps-1">&#8377;</span>198341
                          </span> </span>
                        </div>
                        <div class="result-wrap  result-wrap3 col-6">
                            <label class="result-label mb-0">Total Payment</label> 
                            <small class="sub-text">(Principal + Interest)</small>
                            <span>
                          <span class="result-output" id="total-amt"><span class="ps-1">&#8377;</span>198341
                          </span> </span>
                        </div>
                        <div class="result-wrap col-6"><label class="result-label">Principal Loan Amount 
                            <div class="pie-arrow pa"></div> </label> <span>
                            <span class="result-output" id="principal-amt"><span class="ps-1">&#8377;</span>198341
                            </span> </span>
                          </div>
                    </div>
                       
                      </div>
                      
                     </div>
                     
                    </div>
                   </div> 
            </div>
            </div>
        </div>
           <div class="b-tab-content col-12 px-0" id="tab2">
            <div class="row m-0" >
                <div class="content-left-section col-lg-4 text-center ">
                    <div class="px-lg-3 px-2 py-4 slider-part-box">
                
                        <div class="swiper banner-content-slider">
                            <!-- Additional required wrapper -->
                            <div class="swiper-wrapper">
                              <!-- Slides -->
                              <div class="swiper-slide">
                                <h3 class="mb-3">Home Loan</h3>
                                <p>Get the Low interest rate home loan with flexible options, easy EMI calculations, and quick home loan eligibility checks to secure your dream home hassle- free!</p>
                                   <a href="homeloan.aspx" class="aply-btn">Apply Now</a>
                              </div>
                              <div class="swiper-slide">
                                <h3 class="mb-3">loan against property</h3>
                                <p>Get a low interest rate loan against property with flexible repayment options, quick approvals, and
                                    easy eligibility checks to unlock the value of your property hassle-free</p>
                                   <a href="loanagainstpropertyapplyform.aspx" class="aply-btn">Apply Now</a>
                              </div>
    
                            
                            </div>
                            <!-- If we need pagination -->
                            <div class="swiper-pagination  banner-content-pagination"></div>
                          
    
                          
    
                          </div>
                      
                  
                </div>
                </div>
                <div class="content-right-section col-lg-8 px-0">
                    <div class="calculator-div calc-with-chart row m-0">
                        <div class="calculator-range-inputs-div eligiblity-calculator-range-input col-md-7">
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
                        <div class="result-div col-md-5 d-flex">
                         <div class="calculator-result-div eligibility-output-div col-lg-8 col-md-6 mx-auto  align-self-center">
                          <div class="result-wrap"><label class="result-label">Your Home Loan Eligibility </label> <span>
                            <div class="result-output main-output " id="eligibility-result"><span class="text-super">&#8377;</span>12,71,132</div> </span>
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

    <div class="fz-info-section pt-5 pb-4">
        <div class="container col-11 mx-auto">
            <div class="row ">
                <div class="col-lg col-12 text-start">
                    <h3 class="mb-3">Why Choose Finzapp for <br> Your Home Loan Needs?</h3>
                    <p>
                        At Finzapp, we simplify the process of securing a home loan by offering competitive house loan interest rates tailored to your needs. Looking for the cheapest interest rate home loan? We'll guide you every step of the way to ensure you get the most value for your investment. Our easy tools help you calculate house loan amounts, making budgeting straightforward and stress-free. With access to the lowest housing loan interest rate, you can save more on your dream home.
                    </p>
                    <p>
                        Eligibility concerns? Don't worry! We'll assist you in understanding home loan eligibility and ensure you meet all criteria seamlessly. For added convenience, we also specialize in evaluating housing loan eligibility to match you with the perfect lender.
                    </p>
                    <p>
                        Trust Finzapp to connect you to loans with less interest rate for home loan options, helping you achieve your homeownership dreams affordably and effortlessly!
                    </p>
                </div>
                <div class="col-lg col-12 fz-infocenter">
                    <div class="icon-box d-lg-block d-flex align-items-center">
                    <div class="line1"></div>
                    <img src="images-new/index/knowledge.svg">
                    <div class="line2"></div>
                </div>
                </div>
                <div class="col-lg col-12 text-start">
                    <h3 class="mb-3">Why Choose Finzapp for <br> Your Loan Against Property Needs?</h3>
                    <p>
                        At Finzapp, we make securing a loan against property simple and hassle-free. Whether you
                        need funds for business expansion, education, or emergencies, we offer low interest rate
                        loan against property solutions tailored to your needs.
                    </p>
                    <p>
                        Looking for the best loan against property interest rates? We provide competitive rates to
                        help you maximize your property’s value while ensuring affordable EMIs. Our quick
                        processing ensures a fast loan against property approval, so you can access funds without
                        delays.
                    </p>
                    <p>
                        Worried about eligibility? Our experts guide you through the loan against property
                        eligibility process, ensuring you meet the criteria effortlessly. Plus, we offer flexible
                        repayment options, making it easier to manage your finances.
                    </p>
                    <p>
                        Trust Finzapp to connect you with the lowest interest rate loan against property, helping
                        you unlock the true potential of your real estate while keeping costs low. Apply for a loan
                        against property today and secure your financial future!
                    </p>
                </div>
            </div>
     
        </div>

    </div>
    <div class="top-section container-fluid ">
       
        <div class="whocanaply-section pt-4">
            <div class="whocanaply-container pb-5">
                <div class="col-12 text-center pt-1">
                    <img src="images-new/index/whoapply-icon.png" class="aply-icon-img pb-2">
                    <h2 class="whoaply-title">Who can  Apply for Home Loans?</h2>
                </div>
                <hr class="dots-line">
                <div class=" apply-list-group">
                        
                   
                        <div class="py-2 aply-listbox listbox1 col-md-5 col-12 text-center">
                            <p class="loang-title">Salaried Professional</p>
                            <div class="">
                                <p class="fabout-text"> If you're a salaried employee in both the private or public sector, you're eligible to apply for home loans with low <b>house loan interest rates. Home loan eligibility</b> is determined by factors such as income stability and repayment capacity. With the right qualifications, you can secure the <b>cheapest interest rate home loan</b> available.</p>
                            </div>
                        </div>
                        <div class="col-2 d-md-block d-none">
                        <div class="vline vline1 h-100 mx-auto "></div>
                    </div>
                        <div class="py-2 aply-listbox listbox2 col-md-5 col-12 text-center">
                            <p class="loang-title">Self Employed Professionals</p>
                            <p class="fabout-text">Professionals like architects, doctors, chartered accountants, tax consultants, engineering specialists, attorneys, and other self-employed professionals can also avail housing loans. With the right documentation and a <b>low-interest home loan</b>, you can enjoy <b>cheapest interest rate home loans</b> that fit your financial situation.</p>
                        </div>
                        <div class="vline vline2 d-none"></div>
                            <div class="py-2 aply-listbox listbox3 col-md-6 col-12 mx-auto text-center">
                            <p class="loang-title">Self Employed - Own Business</p>
                            <p class="fabout-text">Owners of businesses such as distributors, traders, wholesalers, manufacturers, service providers, and retailers are eligible for <b>loan against property in Chennai</b>. They can avail the <b>best home loan in Chennai</b> at competitive <b>home loan interest rates.</b></p>
                        </div>
                       
                      
                      
                            
                        </div>
                </div>
            </div>
        </div>
    </div>
    <div class="faq-section">
        <div class="container mb-3">
            <div class="row py-3">
                <div class="col-12 text-center py-4">
                    <p class="faq-title">FAQs</p>
                    <img src="images-new/index/faq-icon.png" class="faq-img">
                </div>
                <div class="col-12 row mx-0 px-0">
                    <div class="accordion  col-12  px-0 " id="accordionExample">
                        <div class="row mx-0">

                            <div class="col-md-6 col-12">

                                <div class=" accordion-item">
                                    <div class=" accordion-header" id="accordion1">
                                        <h2 class="mb-0">
                                            <button class=" accordion-button btn  btn-block text-left" type="button" data-toggle="collapse" data-target="#accordion-collapse1" aria-expanded="true" aria-controls="accordion-collapse1">
                                                What is the lowest interest rate for Home loan?
                                            </button>
                                        </h2>
                                    </div>

                                    <div id="accordion-collapse1" class="collapse show" aria-labelledby="accordion1" data-parent="#accordionExample">
                                        <div class="card-body accordion-body">
                                            <p class="mb-0">
                                                Interest rates for home loan starts from 8.35%. However your rate will depend on your Credit Score, Loan Amount, Tenor etc. and varies from lender to lender

                                            </p>
                                        </div>
                                    </div>
                                </div>
                                <div class=" accordion-item">
                                    <div class=" accordion-header" id="accordion2">
                                        <h2 class="mb-0">
                                            <button class=" accordion-button btn  btn-block text-left collapsed" type="button" data-toggle="collapse" data-target="#accordion-collapse2" aria-expanded="false" aria-controls="accordion-collapse2">
                                                What is the interest rate for a Loan against Property?

                                            </button>
                                        </h2>
                                    </div>
                                    <div id="accordion-collapse2" class="collapse" aria-labelledby="accordion2" data-parent="#accordionExample">
                                        <div class="card-body accordion-body">
                                            <p class="mb-0">
                                                Interest rates for Loan against Property starts from 9% and is dependent on many other factors like your Credit score, Loan Amount, Type of property, Tenor, End use of the loan, etc.


                                            </p>
                                        </div>
                                    </div>
                                </div>
                                <div class=" accordion-item">
                                    <div class=" accordion-header " id="accordion3">
                                        <h2 class="mb-0">
                                            <button class=" accordion-button btn  btn-block text-left collapsed" type="button" data-toggle="collapse" data-target="#accordion-collapse3" aria-expanded="false" aria-controls="accordion-collapse3">
                                                How do I verify my mobile number?
                                            </button>
                                        </h2>
                                    </div>
                                    <div id="accordion-collapse3" class="collapse" aria-labelledby="accordion3" data-parent="#accordionExample">
                                        <div class="card-body accordion-body">
                                            <p class="mb-0">
                                                After submitting the form, a 4-digit OTP will be sent to your mobile number. Enter the OTP on the verification page to complete the process.
                                            </p>
                                        </div>
                                    </div>
                                </div>
                                <div class=" accordion-item">
                                    <div class=" accordion-header " id="accordion4">
                                        <h2 class="mb-0">
                                            <button class=" accordion-button btn  btn-block text-left collapsed" type="button" data-toggle="collapse" data-target="#accordion-collapse4" aria-expanded="false" aria-controls="accordion-collapse4">
                                                How many days will it take to get my loan sanctioned?
                                            </button>
                                        </h2>
                                    </div>
                                    <div id="accordion-collapse4" class="collapse" aria-labelledby="accordion4" data-parent="#accordionExample">
                                        <div class="card-body accordion-body">
                                            <p class="mb-0">
                                                The initial financial approval will be done within one week of submitting all required papers. The final sanction is done after legal verification of property documents and a technical examination of the property. Thus the final sanction shall take around 3 to 4 weeks and varies from lender to lender.

                                            </p>
                                        </div>
                                    </div>
                                </div>
                                <div class=" accordion-item">
                                    <div class=" accordion-header " id="accordion5">
                                        <h2 class="mb-0">
                                            <button class=" accordion-button btn  btn-block text-left collapsed" type="button" data-toggle="collapse" data-target="#accordion-collapse5" aria-expanded="false" aria-controls="accordion-collapse5">
                                                What are the douments required for a Home loan or Loan against Property?
                                            </button>
                                        </h2>
                                    </div>
                                    <div id="accordion-collapse5" class="collapse" aria-labelledby="accordion5" data-parent="#accordionExample">
                                        <div class="card-body accordion-body">
                                            <p class="mb-0">
                                                <ul>
                                                    <li>KYC documents</li>
                                                    <li>Financial Documents</li>
                                                    <li>Property Documents</li>
                                                </ul>
                                            </p>
                                        </div>
                                    </div>
                                </div>

                            </div>
                            <div class="col-md-6 col-12">


                                <div class=" accordion-item">
                                    <div class=" accordion-header " id="accordion6">
                                        <h2 class="mb-0">
                                            <button class=" accordion-button btn  btn-block text-left collapsed" type="button" data-toggle="collapse" data-target="#accordion-collapse6" aria-expanded="false" aria-controls="accordion-collapse6">
                                                How is my eligibility for a loan calculated?
                                            </button>
                                        </h2>
                                    </div>
                                    <div id="accordion-collapse6" class="collapse" aria-labelledby="accordion6" data-parent="#accordionExample">
                                        <div class="card-body accordion-body">
                                            <p class="mb-0">
                                                Each lending bank or NBFC has its own own policies based primarily on your credit score , your monthly income , your current fixed financial obligations and other factors

                                            </p>
                                        </div>
                                    </div>
                                </div>

                                <div class=" accordion-item">
                                    <div class=" accordion-header " id="accordion7">
                                        <h2 class="mb-0">
                                            <button class=" accordion-button btn  btn-block text-left collapsed" type="button" data-toggle="collapse" data-target="#accordion-collapse7" aria-expanded="false" aria-controls="accordion-collapse7">
                                                What is FOIR?
                                            </button>
                                        </h2>
                                    </div>
                                    <div id="accordion-collapse7" class="collapse" aria-labelledby="accordion7" data-parent="#accordionExample">
                                        <div class="card-body accordion-body">
                                            <p class="mb-0">
                                                FOIR is abbreviation for Fixed Obligation To Income Ratio. Most lenders look at not only your income but also you current fixed financial obligations. This means the lender will also look at how many EMIs you are servicing now and the total amount you are currently paying as EMIs for existing loans. Each lender has FOIR ranging from 50% to 70%.


                                            </p>
                                        </div>
                                    </div>
                                </div>

                                <div class=" accordion-item">
                                    <div class=" accordion-header " id="accordion8">
                                        <h2 class="mb-0">
                                            <button class=" accordion-button btn  btn-block text-left collapsed" type="button" data-toggle="collapse" data-target="#accordion-collapse8" aria-expanded="false" aria-controls="accordion-collapse8">
                                                What is the minimum cibil score required for a home loan or loan against property ?
                                            </button>
                                        </h2>
                                    </div>
                                    <div id="accordion-collapse8" class="collapse" aria-labelledby="accordion8" data-parent="#accordionExample">
                                        <div class="card-body accordion-body">
                                            <p class="mb-0">
                                                While each lending institutions has its own norms a score of 700+ is preferred by most lenders. There are some lenders who lend even if the score is a bit lower.
                                            </p>
                                        </div>
                                    </div>
                                </div>

                                <div class=" accordion-item">
                                    <div class=" accordion-header " id="accordion9">
                                        <h2 class="mb-0">
                                            <button class=" accordion-button btn  btn-block text-left collapsed" type="button" data-toggle="collapse" data-target="#accordion-collapse9" aria-expanded="false" aria-controls="accordion-collapse9">
                                                What happens if my credit score does not meet the norms of a lending institution
                                            </button>
                                        </h2>
                                    </div>
                                    <div id="accordion-collapse9" class="collapse" aria-labelledby="accordion9" data-parent="#accordionExample">
                                        <div class="card-body accordion-body">
                                            <p class="mb-0">
                                                Each lender has its own norms basis which they do try to assess your repayment capacity & intention and will approve the loan on exception basis. They also look at reasons for your low credit scores and if there is a justifiable reason then exception approvals are done. Sometimes the lender may reduce the loan amount or tenor of the loan a bit to cover their risk when such exception approvals are done.                                       
                                            </p>
                                        </div>
                                    </div>
                                </div>

                                <div class=" accordion-item">
                                    <div class=" accordion-header " id="accordion10">
                                        <h2 class="mb-0">
                                            <button class=" accordion-button btn  btn-block text-left collapsed" type="button" data-toggle="collapse" data-target="#accordion-collapse10" aria-expanded="false" aria-controls="accordion-collapse10">
                                                How does finzapp get me the right loan?                                       
                                            </button>
                                        </h2>
                                    </div>
                                    <div id="accordion-collapse10" class="collapse" aria-labelledby="accordion10" data-parent="#accordionExample">
                                        <div class="card-body accordion-body">
                                            <p class="mb-0">
                                                The company is tied up with multiple lenders and matches your requirement and profile with the apt lender. Finzapp aims to get you the best deal on loan amount, interest rate & tenor of loan. The finzapp team is well experienced in assessing and arriving at the apt lender to your benefit. Your time and energy hunting around for the loan is saved as Finzapp offers doorstep service to meet your requirements.

                                            </p>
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
     <div>

     </div>
     <div class="whyaply-section">
        <div class="whyaply-group py-md-3 pb-3 flex-wrap">
            <div class="col-lg-3 pl-0 col-md-4 col-12">
                <h2 class="whyaply-title">Why To Apply</h2>
            </div>
            <div class="col-lg-9 col-md-8 col-12">
                <div class="d-flex justify-content-between features-groups">
                <div class="features-list p-3">
                    <div class="icon-box">
                    <img src="images-new/index/low-interest.svg">
                </div>
                    <p><a href="#" data-toggle="modal" data-target="#lowinterestpopup"><i class="fa fa-info-circle"></i>Interest Rates</a></p>
                </div>
                <div class="features-list p-3">
                    <div class="icon-box">
                    <img src="images-new/index/fast-processing.svg">
                </div>
                    <p><a href="#" data-toggle="modal" data-target="#fastprocesspopup"><i class="fa fa-info-circle"></i>Fast Processing</a></p>
                </div>
                <div class="features-list p-3">
                    <div class="icon-box">
                    <img src="images-new/index/doorstepservice.svg">
                </div>
                    <p><a href="#" data-toggle="modal" data-target="#doorstepservicespopup"><i class="fa fa-info-circle"></i>Doorstep Services</a></p>
                </div>
                <div class="features-list p-3">
                    <div class="icon-box">
                    <img src="images-new/index/paperwork.svg">
                </div>
                    <p><a href="#" data-toggle="modal" data-target="#minimalpaperpopup"><i class="fa fa-info-circle"></i>Minimal Paperwork</a></p>
                </div>
                <div class="features-list p-3">
                    <div class="icon-box">
                    <img src="images-new/index/fillter.svg">
                </div>
                    <p><a href="#" data-toggle="modal" data-target="#personalizedapproachpopup"><i class="fa fa-info-circle"></i>Personalized Approach</a></p>
                </div>
            </div>
            </div>
        </div>

     </div>
     <div class="fabout-section">
        <div class="fabout-container py-4">
            <div class="fabout-group pt-3 pb-3">
                <div class="fabout-content col-lg-7 col-12">
                    <p class="sub-title">Powered by decades of Expertise & Experience in Finance</p>
                  
                    <p class="fabout-title">About Finzapp </p>
                    <p class="fabout-text">Promoted by seasoned retail finance experts having worked at top management levels in leading private sector banks & NBFCs , the company aims at delivering loans to all deserving borrowers. As an authorised corporate associate of many Banks & NBFCs for reaching the loan products to prospective borrowers and to screen base level eligibility of the prospective borrower to enable them to avail the apt loan from the lending institution, your loan requirement is in safe and caring hands.</p>
                </div>
                <div class="fabout-right">
                    <div class="fabout-contact">
                        <div class="fabout-contact-inner">
                        <a href="tel:+91 90430 33604">+91 90430 33604 <img src="images-new/index/call-icon.svg"></a>
                        <a href="mailto:finzapp@panobiz.in">finzapp@panobiz.in<img src="images-new/index/mail-icon.svg"></a>
                       </div>
                       <div class="fcontact-linearbox"></div>
                        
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
                <h5 class="modal-title w-100 text-center" id="disclaimerModalLabel">Disclaimer & Privacy policy</h5>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close"
                    style="position: absolute;right: 15px; outline: none;">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <span class="aboutUsHead-line ml-0"
                style="margin: auto !important;height: 1px;width: 50px;"></span>
            <div class="modal-body text-center mb-3">
                <p>All the information on this website - <a href="http://www.finzapp.com/">http://www.finzapp.com/</a>  - is published in good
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




   <!-- low-interest popup -->
<div class="modal fade whyaply-popup" id="lowinterestpopup" tabindex="-1" aria-labelledby="lowinterestpopupLabel" aria-hidden="true">
    <div class="modal-dialog">
      <div class="modal-content">
        <div class="modal-header border-0">
          <h5 class="modal-title" id="lowinterestpopupLabel">Low Interest Rates</h5>
          <button type="button" class="close" data-dismiss="modal" aria-label="Close">
            <span aria-hidden="true">&times;</span>
          </button>
        </div>
        <div class="modal-body pt-0">
            Secure a home loan with the lowest mortgage interest rates available. We offer low-interest home loans that make your dream home affordable and save you money over the long term.
        </div>
       
      </div>
    </div>
  </div>

  <div class="modal fade whyaply-popup" id="fastprocesspopup" tabindex="-1" aria-labelledby="fastprocesspopupLabel" aria-hidden="true">
    <div class="modal-dialog">
      <div class="modal-content">
        <div class="modal-header border-0">
          <h5 class="modal-title" id="fastprocesspopupLabel">Fast Processing</h5>
          <button type="button" class="close" data-dismiss="modal" aria-label="Close">
            <span aria-hidden="true">&times;</span>
          </button>
        </div>
        <div class="modal-body pt-0">
            Our streamlined process ensures that your home loan is approved and disbursed quickly.
            With minimal paperwork, we make it easy for you to get the financing you need without
            delay.
        </div>
       
      </div>
    </div>
  </div>

  <div class="modal fade whyaply-popup" id="doorstepservicespopup" tabindex="-1" aria-labelledby="doorstepservicespopupLabel" aria-hidden="true">
    <div class="modal-dialog">
      <div class="modal-content">
        <div class="modal-header border-0">
          <h5 class="modal-title" id="doorstepservicespopupLabel">Doorstep Services</h5>
          <button type="button" class="close" data-dismiss="modal" aria-label="Close">
            <span aria-hidden="true">&times;</span>
          </button>
        </div>
        <div class="modal-body pt-0">
            Our streamlined process ensures that your home loan is approved and disbursed quickly.
            With minimal paperwork, we make it easy for you to get the financing you need without
            delay.
        </div>
       
      </div>
    </div>
  </div>

  <div class="modal fade whyaply-popup" id="minimalpaperpopup" tabindex="-1" aria-labelledby="minimalpaperLabel" aria-hidden="true">
    <div class="modal-dialog">
      <div class="modal-content">
        <div class="modal-header border-0">
          <h5 class="modal-title" id="minimalpaperLabel">Minimal Paperwork</h5>
          <button type="button" class="close" data-dismiss="modal" aria-label="Close">
            <span aria-hidden="true">&times;</span>
          </button>
        </div>
        <div class="modal-body pt-0">
            Enjoy a simple home loan application experience with minimal paperwork. We believe in
            simplifying the process, making it easy for you to calculate house loan options and apply
            quickly.
        </div>
       
      </div>
    </div>
  </div>

  <div class="modal fade whyaply-popup" id="personalizedapproachpopup" tabindex="-1" aria-labelledby="personalizedapproachLabel" aria-hidden="true">
    <div class="modal-dialog">
      <div class="modal-content">
        <div class="modal-header border-0">
          <h5 class="modal-title" id="personalizedapproachLabel">Personalized Approach</h5>
          <button type="button" class="close" data-dismiss="modal" aria-label="Close">
            <span aria-hidden="true">&times;</span>
          </button>
        </div>
        <div class="modal-body pt-0">
            We offer a personalized approach to meet your specific needs. Our team works closely with
            you to find the best home loan rates and ensure you get a home loan with an affordable
            interest rate that fits your financial profile.
        </div>
       
      </div>
    </div>
  </div>

<input type="hidden" name="calFormName">
<input type="hidden" name="calFormId">

</form>
    <script src="js-new/jquery.min.js"></script>
    <script src="js-new/popper.min.js"></script>
    <script src="js-new/bootstrap.min.js"></script>
    <script src="js-new/aos.js"></script>
    <script src="js-new/jquery.js"></script>
    <script src="https://finzapp.com/new-version/js/bootstrap.min.js"></script>
    <script src="js-new/slick.min.js"></script>
    <!-- <script src="js-new/h-emical.js"></script> -->
    <script defer src="js-new/rangeslider.js"></script>
    <script defer src="js-new/common.js"></script>
    <script defer src="js-new/basecommon.js"></script>
    <script defer src="js-new/productrevamp.js"></script>
    <script src="js-new/swiper.min.js"></script>
    <script>  AOS.init();</script>

    <script>
    const swiper = new Swiper('.swiper', {

        slidesPerView: 1,  // This will show 3 slides at once
        spaceBetween: 10,   
        autoplay: {
    delay: 2500,  // Slide will change every 2.5 seconds
    disableOnInteraction: false,  // Continue autoplay even after user interaction
  },

  // If we need pagination
  pagination: {
    el: '.swiper-pagination',
    clickable: true,

  },

  


});


       $(".b-tabs-list li").click(function() {
    try {
        var gettag1 = $(this).attr('data-tab');
        if (!gettag1) throw new Error("Data-tab attribute not found!");

        $(this).addClass('active');
        $(this).siblings().removeClass('active');
        $('.b-tab-content').hide();

        var targetContent = $('#' + gettag1);
        if (targetContent.length === 0) throw new Error("Target tab content not found!");

        targetContent.show();
    } catch (error) {
        console.error("An error occurred:", error.message);
    }
});
       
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

