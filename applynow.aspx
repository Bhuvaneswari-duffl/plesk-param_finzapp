<%@ Page Language="C#" AutoEventWireup="true" CodeFile="applynow.aspx.cs" Inherits="applynow" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title>Finzapp</title>
    <meta name="description" content="">
    <meta name="keywords" content="">

    <!-- SOCIAL MEDIA META -->
    <meta property="og:description" content="Finzapp">
    <meta property="og:image" content="">
    <meta property="og:site_name" content="Finzapp">
    <meta property="og:title" content="Finzapp">
    <meta property="og:type" content="website">
    <meta property="og:url" content="">

    <!-- TWITTER META -->
    <meta name="twitter:card" content="summary">
    <meta name="twitter:site" content="@Finzapp">
    <meta name="twitter:creator" content="@Finzapp">
    <meta name="twitter:title" content="Finzapp">
    <meta name="twitter:description" content="Finzapp">
    <meta name="twitter:image" content="">

    <!-- FAVICON FILES -->
    <link href="images/fav-icon.png" rel="shortcut icon">

    <!-- CSS FILES -->
    <link rel="stylesheet" href="css-new/font-awesome.min.css">
    <link rel="stylesheet" href="css-new/bootstrap.min.css">
    <link rel="stylesheet" href="css-new/aos.css">
    <link rel="stylesheet" href="css-new/style.css">
    <link rel="stylesheet" href="css-new/animate.min.css">

    <link rel="stylesheet" href="css-new/apply-now.css">

    <link rel="stylesheet" href="css-new/mobile-menu.css">

    <!-- Global site tag (gtag.js) - Google Analytics -->
<script async src="https://www.googletagmanager.com/gtag/js?id=G-98TVN3S4X2"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());

  gtag('config', 'G-98TVN3S4X2');
</script>
</head>
<body>
    <form id="form1" runat="server">
        <!--==== FORM SECTION 
    ==============================-->
    <div class="row mx-0 col-lg-12 px-0 mb-5">
        <div class="col-lg-6 form_left px-0" data-aos="fade-right" data-aos-duration="2000" data-aos-once="true">
            <img src="images-new/apply/form-left.png">
            <div class="menu-section">
                <div class="menu-logo animatable fadeInLeft" style="animation-delay: .5s">
                    <a href="http://www.finzapp.com/"><img src="images-new/logo.png"></a>
                </div>
                <!-- <ul class="breadcrumbs">
                    <li><a href="index-new.aspx"><i class="fa fa-home"></i> Home</a></li> <li>Apply Now</li>
                </ul> -->
            </div>
            <div class="banner-cont animatable fadeIn" style="animation-delay: .5s">
                <h4>Financial Support For Your <span>Business Growth</span></h4>
            </div>
            <div class="menu-bar-icon" onclick="openNav()">
                <img src="images-new/menu.png" class=" animatable fadeIn" style="animation-delay: .5s">
            </div>
            <div id="mySidenav" class="sidenav">
                <a href="javascript:void(0)" class="closebtn" onclick="closeNav()">&times;</a>
                <ul class="navbar-nav mx-auto headerMenu cl-effect-21">
                    <li class="nav-item  px-2">
                        <a class="nav-link px-3 py-1 " href="http://www.finzapp.com/">Home</a>
                    </li>
                    <li class="nav-item  px-2">
                        <a class="nav-link px-3 py-1  " href="index.aspx#loans">Loans</a>
                    </li>
                    <li class="nav-item  px-2">
                        <a class="nav-link px-3 py-1 " href="partner-with-us.aspx">Partner With Us</a>
                    </li>
                    <li class="nav-item  px-2">
                        <a class="nav-link px-3 py-1 " href="jobs.aspx">Jobs</a>
                    </li>
                    <li class="nav-item  px-2">
                        <a class="nav-link px-3 py-1 " href="contact.aspx">Contact</a>
                    </li>
                 
                </ul>
            </div>
        </div>
  
 
        <!-- SELF EMPLOYED PEOPLE BASIC DETAILS FORM-->
        <div class="col-lg-6 form_right px-0 basic_det" data-aos="fade-left" data-aos-duration="2000" data-aos-once="true" id="dvBasic" runat="server">
            <div class="title-sec animatable fadeInRight" style="animation-delay: .5s">
                <div class="circle-check">
                    <img src="images-new/apply/tick.png">
                </div>
                <div class="form_right-title">
                    <h4>Thank you for your details!</h4>
                    <p>Few basic details please...</p>
                </div>
            </div>
            <div class="floating-form">
                <div class="col-lg-12 px-0 mb-30">
                    <div class="floating-label">   
                        <asp:DropDownList ID="ddlBusinessCategory" runat="server" CssClass="floating-select input2" OnClick="this.setAttribute('value', this.value);" value="">
                            <asp:ListItem Value=""></asp:ListItem>
                             <asp:ListItem Value="Trader">Trader</asp:ListItem>
                            <asp:ListItem Value="Manufacturer">Manufacturer</asp:ListItem>
                            <asp:ListItem Value="Services">Services</asp:ListItem>
                            <asp:ListItem Value="Consultant">Consultant</asp:ListItem>
                            <asp:ListItem Value="Doctor">Doctor</asp:ListItem>
                            <asp:ListItem Value="Architect">Architect</asp:ListItem>
                            <asp:ListItem Value="Others">Others</asp:ListItem>
                        </asp:DropDownList>
                      
                        <label class="label2">Business Category</label>
                    </div> 
                    <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server"
                                                    ValidationGroup="val" Display="Dynamic" InitialValue=""
                                                    ControlToValidate="ddlBusinessCategory" ErrorMessage="Select business category">
                                                </asp:RequiredFieldValidator></span>
                    <!-- <span class="error">Select business category</span>    -->
                </div>
                <div class="col-lg-12 px-0 mb-30">
                    <div class="floating-label"> 
                        <asp:TextBox ID="txtNoOfYears" runat="server" CssClass="floating-input input3" MaxLength="3"
                                                autocomplete="off" placeholder=" " ClientIDMode="Static"></asp:TextBox>
                      
                        <label class="label3">Number of Years In this Business</label>
                    </div> 
                    <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server"
                                                    ValidationGroup="val" Display="Dynamic" 
                                                    ControlToValidate="txtNoOfYears" ErrorMessage="Enter no. of years in this business">
                                                </asp:RequiredFieldValidator></span>
                    <!-- <span class="error">Enter no. of years in this business</span>     -->
                </div>
                <div class="col-lg-12 px-0 mb-30">
                    <div class="floating-label">  
                         <asp:DropDownList ID="ddlEntityType" runat="server" CssClass="floating-select input7" OnClick="this.setAttribute('value', this.value);" value="">
                            <asp:ListItem Value=""></asp:ListItem>
                             <asp:ListItem Value="Sole Proprietorship">Sole Proprietorship</asp:ListItem>
                            <asp:ListItem Value="Partnership">Partnership</asp:ListItem>
                            <asp:ListItem Value="Pvt. Ltd. Company">Pvt. Ltd. Company</asp:ListItem>
                            <asp:ListItem Value="Public Ltd. Company">Public Ltd. Company</asp:ListItem>
                         
                            <asp:ListItem Value="Others">Others</asp:ListItem>
                           
                        </asp:DropDownList>
                      
                        <label class="label7">Entity Type</label>
                         <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
                                                    ValidationGroup="val" Display="Dynamic" InitialValue=""
                                                    ControlToValidate="ddlEntityType" ErrorMessage="Select entity type">
                                                </asp:RequiredFieldValidator></span>
                        <!-- <span class="error">Select entity type</span>  -->
                    </div>    
                </div>
                <div class="col-lg-12 px-0 mb-30">
                    <div class="floating-label"> 
                        <asp:TextBox ID="txtEntityName" runat="server" CssClass="floating-input input8  text-capitalize"
                                                autocomplete="off" placeholder=" " ClientIDMode="Static"></asp:TextBox>
                        
                        <label class="label8">Entity Name</label>
                    </div>    
                     <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
                                                    ValidationGroup="val" Display="Dynamic" 
                                                    ControlToValidate="txtEntityName" ErrorMessage="Enter entity name">
                                                </asp:RequiredFieldValidator></span>
                    <!-- <span class="error">Enter entity name</span>  -->
                </div>
                <div class="col-lg-12 px-0 mb-30">
                    <div class="floating-label"> 
                         <asp:TextBox ID="txtGSTNo" runat="server" CssClass="floating-input input8"
                                                autocomplete="off" placeholder=" " ClientIDMode="Static"></asp:TextBox>
                       
                        <label class="label8">GST No. (if available)</label>
                    </div>    
                </div>
                <div class="col-lg-12 px-0 mb-30 mt-5">
                      <asp:Button ID="btnSubmit" Text="Submit" CssClass="submit-btn mr-2 btnNext1" runat="server" OnClick="btnSubmit_Click" OnClientClick=" if (validateEnqPage()) { this.value='Please wait..';this.style.display='none';getElementById('EnqbWait').style.display = '';return true; } else { return false;}"   />
                                     <input type="button" class="submit-btn mr-2"  id="EnqbWait"  value="Please wait ..." disabled="disabled" style="display:none;width:150px"  /> 
                    <asp:Button ID="btnSkip" Text="Skip" CssClass="submit-btn skip-btn" runat="server" OnClick="btnSkip_Click"   />
                   
                </div>
            </div>
        </div>
        <div class="col-lg-6 form_right px-0 turn_over" style="display: none;" id="dvturnover" runat="server">
            <div class="title-sec">
                <div class="circle-check">
                    <img src="images-new/apply/tick.png">
                </div>
                <div class="form_right-title">
                    <h4>Thank you for your details!</h4>
                    <p>Please submit Turnover details if available</p>
                </div>
            </div>
            <div class="floating-form">
                <div class="table-responsive">
                    <table class="table table-bordered">
                        <thead>
                        <tr>
                            <th rowspan="2" scope="col" style="width: 130px;" class="det_th">Details</th>
                            <th colspan="2" scope="col" class="text-center fin_th" style="width: 265px; padding: 10px 20px;">Financial Year</th>
                        </tr>
                        <tr>
                            <th rowspan="1" scope="col" class="text-center">2020-21</th>
                            <th rowspan="1" scope="col" class="text-center">2019-20</th>
                        </tr>
                        </thead>
                        <tbody>
                        <tr>
                            <td style="vertical-align: middle;">Turnover <span>(&#8377;)</span></td>
                            <td>
                                <span class="blinking-cursor">|</span>
                                <asp:TextBox ID="txTurnOver2020" runat="server" CssClass="form-control turnOver-fst" 
                                                autocomplete="off" placeholder=" " ClientIDMode="Static"></asp:TextBox>
                            </td>
                            <td><asp:TextBox ID="txTurnOver2019" runat="server" CssClass="form-control"
                                                autocomplete="off" placeholder=" " ClientIDMode="Static"></asp:TextBox></td>
                        </tr>
                        <tr>
                            <td>Net Profit  / Net Loss <span> (&#8377;)</span>
                            <span class="d-block mt-2">Select Enter Amount</span>
                            </td>
                           <!-- <td style="padding: 5px 10px;">
                                
                            </td> -->
                            <td>
                                <div class="form-check">
                                    <label class="form-check-label">
                                      <asp:RadioButton ID="rbNetProfit2020" runat="server" CssClass="form-check-input input_rad" Checked="true" GroupName="Net" />Net Profit <span></span>
                                    </label>
                                  </div>
                                  <div class="form-check">
                                    <label class="form-check-label">
                                      <asp:RadioButton ID="rbNetLoss2020" runat="server" CssClass="form-check-input input_rad" GroupName="Net" />Net Loss <span></span>
                                    </label>
                                  </div>
                                  <span class="blinking-cursor1">|</span>
                                <asp:TextBox ID="txtNetProfit2020" runat="server" CssClass="form-control turnOver-fst1" 
                                                autocomplete="off" placeholder=" " ClientIDMode="Static"></asp:TextBox>
                            </td>
                            <td>
                                <div class="form-check">
                                    <label class="form-check-label">
                                      <asp:RadioButton ID="rbNetProfit2019" runat="server" CssClass="form-check-input input_rad" Checked="true" GroupName="Net19" />Net Profit <span></span>
                                    </label>
                                  </div>
                                  <div class="form-check">
                                    <label class="form-check-label">
                                      <asp:RadioButton ID="rbNetLoss2019" runat="server" CssClass="form-check-input input_rad" GroupName="Net19" />Net Loss <span></span>
                                    </label>
                                  </div>
                                  <span class="blinking-cursor2">|</span>
                                <asp:TextBox ID="txtNetProfit2019" runat="server" CssClass="form-control turnOver-fst2"
                                                autocomplete="off" placeholder=" " ClientIDMode="Static"></asp:TextBox>
                            </td>
                        </tr>
                        <tr>
                            <td style="vertical-align: middle;">Depreciation <span>(&#8377;)</span></td>
                            <td><asp:TextBox ID="txtDepreciation2020" runat="server" CssClass="form-control"
                                                autocomplete="off" placeholder=" " ClientIDMode="Static"></asp:TextBox></td>
                            <td><asp:TextBox ID="txtDepreciation2019" runat="server" CssClass="form-control"
                                                autocomplete="off" placeholder=" " ClientIDMode="Static"></asp:TextBox>
                           </td>
                        </tr>
                        <!-- <tr class="total">
                            <th><div class="total-th">Total</div></th>
                            <td><div class="total-td">0</div></td>
                            <td><div class="total-td">0</div></td>
                        </tr> -->
                        </tbody>
                    </table>
                    
                     <span class="error"><asp:Label ID="lblErr" runat="server" ></asp:Label></span>
                </div>
                <div class="col-lg-12 px-0 mb-30 mt-5">
                    <div class="floating-label">      
                        <asp:TextBox ID="txtComments" runat="server" CssClass="floating-input input8 w-100 text-capitalize" TextMode="MultiLine"
                                                autocomplete="off" placeholder=" " ClientIDMode="Static"></asp:TextBox>
                       
                        <label class="label8">Your Comments</label>
                    </div>    
                </div>
               
                <div class="col-lg-12 px-0 mb-30 mt-5 d-flex justify-content-end">
                      <asp:Button ID="btnSubTurnOver" Text="Submit" CssClass="submit-btn mr-2" runat="server" OnClick="btnSubTurnOver_Click" OnClientClick=" if (validateTurnOverEnqPage()) { this.value='Please wait..';this.style.display='none';getElementById('EnqbWait1').style.display = '';return true; } else { return false;}"   />
                                     <input type="button" class="submit-btn mr-2"  id="EnqbWait1"  value="Please wait ..." disabled="disabled" style="display:none;width:150px"  /> 
                    <asp:Button ID="btnskipTurnOve" Text="Skip" CssClass="submit-btn skip-btn" runat="server" OnClick="btnskipTurnOve_Click"   />
                    
                </div>
            </div>
        </div>
        <div class="col-lg-6 form_right px-0 upload_doc" style="display: none;" id="dvDocs" runat="server">
            <div class="title-sec">
                <div class="circle-check">
                    <img src="images-new/apply/tick.png">
                </div>
                <div class="form_right-title">
                    <h4>Thank you for your details!</h4>
                    <p>Upload Documents</p>
                </div>
            </div>
            <div class="floating-form">
                <div class="upload-section mt-5">
                    <!-- <div class="upload-section-title">
                        <h4>Upload Documents</h4>
                    </div> -->
                    <div class="col-lg-12 row mx-0 px-0 mb-2 mt-4">
                        <div class="col-lg-7 doc-label">
                            <h5>GST Returns</h5>
                            <span>Latest Doc</span>
                        </div>
                        <div class="col-lg-5">
                            <div class="custom-file">
                                 <asp:FileUpload id ="flGSTReturns" runat="server" CssClass="custom-file-input" onchange="return fileValidation()"  />   
                                
                                <label class="custom-file-label custom-file-label1 ellipsis" for="flGSTReturns">Upload</label>
                                <span class="error">                                    
                                <asp:RegularExpressionValidator id="RegularExpressionValidator1" runat="server" 
                                    ErrorMessage="Please upload GST Returns in doc/docx/pdf format" Display="Dynamic" 
                                    ValidationExpression="([a-zA-Z0-9\s_\\.\-:])+(.doc|.docx|.DOC|.DOCX|.pdf|.PDF)$" 
                                    ValidationGroup="btn" ControlToValidate="flGSTReturns" />
                                <asp:Label ID="lblFileMesg" Text="File size exceeds 2 MB" style="display:none" runat="server" clientidmode="static"></asp:Label>
                            </span>
                              </div>
                        </div>
                    </div>
                    <div class="col-lg-12 row mx-0 px-0 mb-2">
                        <div class="col-lg-7 doc-label">
                            <h5>IT Returns</h5>
                            <span>Latest Doc</span>
                        </div>
                        <div class="col-lg-5">
                            <div class="custom-file">
                                 <asp:FileUpload id ="flITReturns" runat="server" CssClass="custom-file-input" onchange="return fileValidation1()"  />   
                                
                                <label class="custom-file-label custom-file-label1 ellipsis" for="flITReturns">Upload</label>
                                <span class="error">                                    
                                <asp:RegularExpressionValidator id="RegularExpressionValidator2" runat="server" 
                                    ErrorMessage="Please upload IT Returns in doc/docx/pdf format" Display="Dynamic" 
                                    ValidationExpression="([a-zA-Z0-9\s_\\.\-:])+(.doc|.docx|.DOC|.DOCX|.pdf|.PDF)$" 
                                    ValidationGroup="btn" ControlToValidate="flITReturns" />
                                <asp:Label ID="lblFileMesg1" Text="File size exceeds 2 MB" style="display:none" runat="server" clientidmode="static"></asp:Label>
                            </span>
                              </div>
                        </div>
                    </div>
                    <div class="col-lg-12 row mx-0 px-0 mb-2">
                        <div class="col-lg-7 doc-label">
                            <h5>Computation of Income</h5>
                            <span>Latest Doc</span>
                        </div>
                        <div class="col-lg-5">
                            <div class="custom-file">
                                
                                <asp:FileUpload id ="flComputation" runat="server" CssClass="custom-file-input" onchange="return fileValidation2()"  />   
                                <label class="custom-file-label custom-file-label1 ellipsis" for="flComputation">Upload</label>
                                 <span class="error">                                    
                                <asp:RegularExpressionValidator id="RegularExpressionValidator3" runat="server" 
                                    ErrorMessage="Please upload Computation of Income in doc/docx/pdf format" Display="Dynamic" 
                                    ValidationExpression="([a-zA-Z0-9\s_\\.\-:])+(.doc|.docx|.DOC|.DOCX|.pdf|.PDF)$" 
                                    ValidationGroup="btn" ControlToValidate="flComputation" />
                                <asp:Label ID="lblFileMesg2" Text="File size exceeds 2 MB" style="display:none" runat="server" clientidmode="static"></asp:Label>
                            </span>
                              </div>
                        </div>
                    </div>
                    <div class="col-lg-12 row mx-0 px-0 mb-2">
                        <div class="col-lg-7 doc-label">
                            <h5>Business Entity Proof</h5>
                            <!-- <span>Last Year & Previous Year</span> -->
                        </div>
                        <div class="col-lg-5">
                            <div class="custom-file">
                                <asp:FileUpload id ="flBusinessEntity" runat="server" CssClass="custom-file-input" onchange="return fileValidation3()"  />   
                                
                                <label class="custom-file-label custom-file-label1 ellipsis" for="flBusinessEntity">Upload</label>
                                 <span class="error">                                    
                                <asp:RegularExpressionValidator id="RegularExpressionValidator4" runat="server" 
                                    ErrorMessage="Please upload Business Entity Proof in doc/docx/pdf format" Display="Dynamic" 
                                    ValidationExpression="([a-zA-Z0-9\s_\\.\-:])+(.doc|.docx|.DOC|.DOCX|.pdf|.PDF)$" 
                                    ValidationGroup="btn" ControlToValidate="flBusinessEntity" />
                                <asp:Label ID="lblFileMesg3" Text="File size exceeds 2 MB" style="display:none" runat="server" clientidmode="static"></asp:Label>
                            </span>
                              </div>
                        </div>
                    </div>
                    <div class="note text-left mt-4"><i style="font-size: 12px;">* Documents in PDF/Word Doc format only. File size not to exceed to 2 MB.</i></div>
                </div>
                <div class="col-lg-12 px-0 mb-30 mt-5 d-flex justify-content-end">
                     <asp:Button ID="btnDoc" Text="Submit" CssClass="submit-btn mr-2" runat="server" OnClick="btnDoc_Click" OnClientClick=" if (validateDocPage()) { this.value='Please wait..';this.style.display='none';getElementById('EnqbWait3').style.display = '';return true; } else { return false;}"   />
                                     <input type="button" class="submit-btn mr-2"  id="EnqbWait3"  value="Please wait ..." disabled="disabled" style="display:none;width:150px"  />
                    <asp:Button ID="btnDocSkip" Text="Skip" CssClass="submit-btn skip-btn" runat="server" OnClick="btnDocSkip_Click"   />
                   
                </div>
            </div>
            
            
        </div>
    </div>
    <!--==== END: FORM SECTION 
    ==============================-->
    

    <!--==== FOOTER SECTION 
    ==============================-->
    <footer>
        <div class="col-lg-12 row mx-0">
            <div class="col-lg-4 col-sm-6 text-sm-left text-center">
                <span>©</span>
                <script type="text/javascript">
                    var today = new Date()
                    var year = today.getFullYear()
                    document.write(year)
                </script> | Panobiz Business Technologies Pvt. Ltd.
            </div>
            <div class="col-lg-4 col-sm-3 text-center py-sm-0 py-1">
                <a href="#" class="text-decoration-none" data-toggle="modal" data-target="#disclaimerModal">Disclaimer | Privacy</a> 
            </div>
            <div class="col-lg-4 col-sm-3 text-sm-right text-center">
                <a href="http://duffldigital.com/" target="_blank" style="letter-spacing: 1.5px;">Duffl Digital</a>
            </div>
        </div>
    </footer>
    <!--==== END: FOOTER SECTION 
    ==============================-->

    <!-- Modal -->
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
                    <p>All the information on this website - http://www.finzapp.com/ - is published in good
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
    <!-- JS FILES -->
    </form>
     <script src="js-new/jquery.min.js"></script>
    <script src="js-new/popper.min.js"></script>
    <script src="js-new/bootstrap.min.js"></script>
    <script src="js-new/aos.js"></script>
    <script src="js-new/jquery.js"></script>
    <script src="https://code.jquery.com/jquery-1.11.3.js"></script>
    <script>  AOS.init();</script>
    
    
    <script>
        //sidemenu bar
        function openNav() {
            document.getElementById("mySidenav").style.width = "260px";
            $(".form_right").css("z-index", "-1");
        }

        function closeNav() {
            document.getElementById("mySidenav").style.width = "0";
            $(".form_right").css("z-index", "1");
        }
        $(document).ready(function () {
            $("#mySidenav a").click(function () {
                $("#mySidenav").css("width", "0");
            });
            $(".menu-bar-icon img").hover(function () {
                $("#mySidenav").css("width", "260px");
            });
        });

        $(".turnOver-fst").click(function(){
            $(".blinking-cursor").css("display", "none");
        });
        $(".turnOver-fst1").click(function(){
            $(".blinking-cursor1").css("display", "none");
        });
        $(".turnOver-fst2").click(function(){
            $(".blinking-cursor2").css("display", "none");
        });
    </script>
    <script>
           $('.floating-label .input1').focus(function () {
                $('.label1').addClass('active');
            }).blur(function () {
                $('.label1').removeClass('active');
            });

            $('.floating-label .input2').focus(function () {
                $('.label2').addClass('active');
            }).blur(function () {
                $('.label2').removeClass('active');
            });

            $('.floating-label .input3').focus(function () {
                $('.label3').addClass('active');
            }).blur(function () {
                $('.label3').removeClass('active');
            });

            $('.floating-label .input4').focus(function () {
                $('.label4').addClass('active');
            }).blur(function () {
                $('.label4').removeClass('active');
            });

            $('.floating-label .input5').focus(function () {
                $('.label5').addClass('active');
            }).blur(function () {
                $('.label5').removeClass('active');
            });

            $('.floating-label .input6').focus(function () {
                $('.label6').addClass('active');
            }).blur(function () {
                $('.label6').removeClass('active');
            });

            $('.floating-label .input7').focus(function () {
                $('.label7').addClass('active');
            }).blur(function () {
                $('.label7').removeClass('active');
            });

            $('.floating-label .input8').focus(function () {
                $('.label8').addClass('active');
            }).blur(function () {
                $('.label8').removeClass('active');
            });

            $('.floating-label .input9').focus(function () {
                $('.label9').addClass('active');
            }).blur(function () {
                $('.label9').removeClass('active');
            });


</script>

<script>
    // Add the following code if you want the name of the file appear on select
    $(".custom-file-input").on("change", function() {
      var fileName = $(this).val().split("\\").pop();
      $(this).siblings(".custom-file-label").addClass("selected").html(fileName);
    });
    // $(".custom-file-label1.selected").click(function(){
    //     $("#customFile1").val(null);
    // });
    </script>
   <script>
    jQuery(function ($) {
        // Function which adds the 'animated' class to any '.animatable' in view
        var doAnimations = function () {
            // Calc current offset and get all animatables
            var offset = $(window).scrollTop() + $(window).height(),
                $animatables = $('.animatable');
            // Unbind scroll handler if we have no animatables
            if ($animatables.length == 0) {
                $(window).off('scroll', doAnimations);
            }
            // Check all animatables and animate them if necessary
            $animatables.each(function (i) {
                var $animatable = $(this);
                if (($animatable.offset().top + $animatable.height() - 20) < offset) {
                    $animatable.removeClass('animatable').addClass('animated');
                }
            });
        };
        // Hook doAnimations on scroll, and trigger a scroll
        $(window).on('scroll', doAnimations);
        $(window).trigger('scroll');
    });

    $(document).ready(function(){
            if (window.location.hash == "#loans") {
            $('html, body').animate({
                scrollTop: $("#loans").offset().top
            }, 1000);
            }
        });
</script>
    <script>
    
    function validateEnqPage() {
        var flag1 = window.Page_ClientValidate('val');       
        return flag1;
        } 
        function validateDocPage() {
        var flag1 = window.Page_ClientValidate('btn');       
        return flag1;
    } 
     function validateNumber1(event) {
             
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
		 function validateNumber2(event) {
             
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
        $(document).ready(function () {
                  
           $('[id^=txtNoOfYears]').keypress(validateNumber1);
            $('[id^=txTurnOver2020]').keypress(validateNumber1);
            $('[id^=txTurnOver2019]').keypress(validateNumber1);
            $('[id^=txtNetProfit2020]').keypress(validateNumber2);
            $('[id^=txtNetProfit2019]').keypress(validateNumber2);
            $('[id^=txtDepreciation2020]').keypress(validateNumber2);
            $('[id^=txtDepreciation2019]').keypress(validateNumber2);

             $('#txTurnOver2020').bind("cut copy paste", function (e) {
                e.preventDefault();
            });

             $('#txTurnOver2019').bind("cut copy paste", function (e) {
                e.preventDefault();
            });
             $('#txtNetProfit2020').bind("cut copy paste", function (e) {
                e.preventDefault();
            });
             $('#txtNetProfit2019').bind("cut copy paste", function (e) {
                e.preventDefault();
            });
             $('#txtDepreciation2020').bind("cut copy paste", function (e) {
                e.preventDefault();
            });
             $('#txtDepreciation2019').bind("cut copy paste", function (e) {
                e.preventDefault();
            });
            
        
        });
      function validateTurnOverEnqPage() {
          var flag1 = true;
        if ($("#txTurnOver2020").val() == "" && $("#txTurnOver2019").val() == "" && $("#txtNetProfit2020").val() == "" && $("#txtNetProfit2019").val() == "" && $("#txtDepreciation2020").val() == "" && $("#txtDepreciation2019").val() == "") {
                $("#lblErr").text("Enter turnover details");
                alert("Enter turnover details");
                flag1 = false;
            }
            else if ($("#txTurnOver2020").val() == "") {
                $("#lblErr").text("Enter turnover 2020 details");
                alert("Enter turnover 2020 details");
                flag1 = false;
            }
            else if ($("#txTurnOver2019").val() == "") {
                $("#lblErr").text("Enter turnover 2019 details");
                alert("Enter turnover 2019 details");
                flag1 = false;
            }
            else if ($("#txtNetProfit2020").val() == "") {
                $("#lblErr").text("Enter net profit 2020 deta ils");
                alert("Enter net profit 2020 details");
                flag1 = false;
            }
            else if ($("#txtNetProfit2019").val() == "") {
                $("#lblErr").text("Enter net profit 2019 details");
                 alert("Enter net profit 2019 details");
                flag1 = false;
            }
            else if ($("#txtDepreciation2020").val() == "") {
                $("#lblErr").text("Enter depreciation 2020 details");
                 alert("Enter depreciation 2020 details");
                flag1 = false;
            }
            else if ($("#txtDepreciation2019").val() == "") {
                $("#lblErr").text("Enter depreciation 2019 details");
                 alert("Enter depreciation 2019 details");
                flag1 = false;
            }
          if (flag1)
              $("#lblErr").text("");
          //alert(flag1);
        return flag1;
    }  
</script>
    <script> 
        function fileValidation() { 
            var fileInput =  
                document.getElementById('flGSTReturns'); 
              
            var filePath = fileInput.value; 
          
            // Allowing file type 
           var files = fileInput.files;
               var file = files[0];
                var size = parseFloat(files[0].size / 1024).toFixed(2);
                var r = (size / 1024).toFixed(2);
            if (r > 2) {
                
                     document.getElementById("lblFileMesg").style.display = "block";
                    document.getElementById("flGSTReturns").value = null;
                   return false; 
                }
            else {
                 document.getElementById("lblFileMesg").style.display = "none";
                    return false; 
                    
              }
        } 

         function fileValidation1() { 
            var fileInput =  
                document.getElementById('flITReturns'); 
              
            var filePath = fileInput.value; 
          
            // Allowing file type 
           var files = fileInput.files;
               var file = files[0];
                var size = parseFloat(files[0].size / 1024).toFixed(2);
                var r = (size / 1024).toFixed(2);
            if (r > 2) {
                
                     document.getElementById("lblFileMesg1").style.display = "block";
                    document.getElementById("flITReturns").value = null;
                   return false; 
                }
            else {
                 document.getElementById("lblFileMesg1").style.display = "none";
                    return false; 
                    
              }
        } 

        function fileValidation2() { 
            var fileInput =  
                document.getElementById('flComputation'); 
              
            var filePath = fileInput.value; 
          
            // Allowing file type 
           var files = fileInput.files;
               var file = files[0];
                var size = parseFloat(files[0].size / 1024).toFixed(2);
                var r = (size / 1024).toFixed(2);
            if (r > 2) {
                
                     document.getElementById("lblFileMesg2").style.display = "block";
                    document.getElementById("flComputation").value = null;
                   return false; 
                }
            else {
                 document.getElementById("lblFileMesg2").style.display = "none";
                    return false; 
                    
              }
        } 

        function fileValidation3() { 
            var fileInput =  
                document.getElementById('flBusinessEntity'); 
              
            var filePath = fileInput.value; 
          
            // Allowing file type 
           var files = fileInput.files;
               var file = files[0];
                var size = parseFloat(files[0].size / 1024).toFixed(2);
                var r = (size / 1024).toFixed(2);
            if (r > 2) {
                
                     document.getElementById("lblFileMesg3").style.display = "block";
                    document.getElementById("flBusinessEntity").value = null;
                   return false; 
                }
            else {
                 document.getElementById("lblFileMesg3").style.display = "none";
                    return false; 
                    
              }
        } 
    </script>
</body>
</html>
