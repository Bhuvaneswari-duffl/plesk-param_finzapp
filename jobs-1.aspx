<%@ Page Language="C#" AutoEventWireup="true" CodeFile="jobs.aspx.cs" Inherits="jobs" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
     <meta charset="utf-8" />
    <title>Finzapp</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta content=" " name="description" />
    <meta content=" " name="author" />
    <!-- FAVICON FILES -->
    <link href="images/fav-icon.png" rel="shortcut icon">

    <!-- CSS FILES -->
    <link rel="stylesheet" href="css-new/font-awesome.min.css">
    <link rel="stylesheet" href="css-new/bootstrap.min.css">
    <link rel="stylesheet" href="css-new/aos.css">
    <link rel="stylesheet" href="css-new/style.css">
    <link rel="stylesheet" href="css-new/animate.min.css">

    <link href="css-new/jobs.css" rel="stylesheet" type="text/css" />


    <link rel="stylesheet" href="css-new/menu.css" />
    <link rel="stylesheet" href="css-new/mobile-menu.css">

</head>
<body>
    <form id="form1" runat="server">
       <header class="row mx-0">
        <div class="col-lg-2 col-sm-2 col-6 align-self-center">
            <div class="logo">
                <a href="index-new.aspx"><img src="images-new/logo.png"></a>
            </div>
        </div>
        <div class="col-lg-10 col-sm-10 menu-list d-sm-block d-none">
            <ul class="mr-auto">
                <li><a href="index-new.aspx">Home</a></li>
                <li>
                    <a href="index-new.aspx#loans">Loans <img src="images-new/down-arrow.png"></a>
                    <div class="inner-sub">
                        <div class="d-single-sec row mx-0">
                            <div class="col-lg-4 col-sm-6 d-single-sec-list">
                                <div class="nopadbox">
                                    <div class="img-cont text-center">
                                        <img src="images-new/loan-icons/1.png">
                                    </div>
                                    <div class="text-cont">
                                        <h4>Gold Loan</h4>
                                        <div class="bull-points">
                                            <span>Vanilla Gold Loan</span>
                                            <span>Agri Gold Loan</span>
                                            <span>Overdraft Against Gold </span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-lg-4 col-sm-6 d-single-sec-list">
                                <div class="nopadbox">
                                    <div class="img-cont text-center">
                                        <img src="images-new/loan-icons/2.png">
                                    </div>
                                    <div class="text-cont">
                                        <h4>Property Loans</h4>
                                        <div class="bull-points">
                                            <span>Home Loan </span>
                                            <span> Loan Against Property</span>
                                            <span> Home Improvement Loan</span>
                                            <span> Approved Plot Loan  </span>
                                            <span> Loan Basis Rental Income</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-lg-4 col-sm-6 d-single-sec-list">
                                <div class="nopadbox">
                                    <div class="img-cont text-center">
                                        <img src="images-new/loan-icons/3.png">
                                    </div>
                                    <div class="text-cont">
                                        <h4>Working Capital</h4>
                                        <div class="bull-points">
                                            <span>Overdraft & Cash Credit</span>
                                            <span> Term Loan</span>
                                            <span> Bank Guarantee</span>
                                            <span> Letter Of Credit </span>
                                            <span> Cheque Discounting </span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-lg-4 col-sm-6 d-single-sec-list">
                                <div class="nopadbox">
                                    <div class="img-cont text-center">
                                        <img src="images-new/loan-icons/4.png">
                                    </div>
                                    <div class="text-cont">
                                        <h4>Equipment Loans</h4>
                                        <div class="bull-points">
                                            <span>Machinery Loan </span>
                                            <span> Medical Equipment Loan</span>
                                            <span> Construction Equipment Loan</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-lg-4 col-sm-6 d-single-sec-list">
                                <div class="nopadbox">
                                    <div class="img-cont text-center">
                                        <img src="images-new/loan-icons/5.png">
                                    </div>
                                    <div class="text-cont">
                                        <h4>Unsecured Loans</h4>
                                        <div class="bull-points">
                                            <span>Personal Loans for Salaried  </span>
                                            <span> Business Loan for Self Employed  </span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-lg-4 col-sm-6 d-single-sec-list">
                                <a href="index-new.aspx#apply-now"><div class="apply-now-btn">
                                    Apply Now
                                </div></a>
                            </div>
                        </div>
                    </div>
                </li>
                <li><a href="partner-with-us.aspx">Partner With Us</a></li>
                <li><a href="jobs.aspx">Jobs</a></li>
                <li><a href="contact-new.aspx">Contact</a></li>

                <div class="phone-number menu_list">
                    <a href="tel:9043033604">
                        <img src="images-new/phone.png">
                        <span>+91 90430 33604</span>
                    </a>
                </div>

            </ul>
        </div>
        <div class="menu-bar-icon d-block d-sm-none" onclick="openNav()">
            <img src="images-new/menu.png">
        </div>
        <div id="mySidenav" class="sidenav">
            <a href="javascript:void(0)" class="closebtn" onclick="closeNav()">&times;</a>
            <ul class="navbar-nav mx-auto headerMenu cl-effect-21">
                <li class="nav-item  px-2">
                    <a class="nav-link px-3 py-1 " href="index-new.aspx">Home</a>
                </li>
                <li class="nav-item  px-2">
                    <a class="nav-link px-3 py-1  " href="index-new.aspx#loans">Loans</a>
                </li>
                <li class="nav-item  px-2">
                    <a class="nav-link px-3 py-1 " href="partner-with-us.aspx">Partner With Us</a>
                </li>
                <li class="nav-item  px-2">
                    <a class="nav-link px-3 py-1 " href="jobs.aspx">Jobs</a>
                </li>
                <li class="nav-item  px-2">
                    <a class="nav-link px-3 py-1 " href="contact-new.aspx">Contact</a>
                </li>
             
            </ul>
        </div>
    </header>
    
    <!--==== BANNER SECTION 
    ==============================-->
    <div class="inner-banner" data-aos="fade-in" data-aos-duration="2000" data-aos-once="true">
        <img src="images-new/job-banner.png">
        <div class="inner-banner-text">
            <p>
                We are a professionally run sales management company focused on banking products. Work with us for a long term rewarding career. Apply Now for Available list of openings displayed.
            </p>
        </div>
    </div>
    <!--==== END: BANNER SECTION 
    ==============================-->
    <div class="abt-text">
        <p>
            We are a professionally run sales management company focused on banking products. Work with us for a long term rewarding career. Apply Now for Available list of openings displayed.
        </p>
    </div>
    <!--==== JOBS SECTION 
    ==============================-->
    <div class="job-section row col-xl-11 col-lg-12 mx-auto my-5">
        <div class="col-lg-7 job-section_left">
            <div class="job-lists">
                <h4><div class="number">#1</div> Sales Executive</h4>
                <div class="location-list">
                    <span>Chennai</span> <span>|</span> <span>Trivandrum</span> <span>|</span> <span>Coimbatore</span> <span>|</span>
                </div>
                <div class="ctc">
                    <div class="ctc1">Monthly CTC : <span>Rs.25,000 + Perks</span></div>
                    <div class="space">|</div>
                    <div class="ctc1">Product / Function :  <span>Home Loans & LAP</span></div>
                </div>
                <p>
                    Lorem ipsum dolor sit amet, consectetur adipiscing elit ut aliquam, purus sit amet luctus venenatis, lectus magna fringilla urna, porttitor rhoncus dolor purus non enim praesent elementum facilisis leo.
                </p>
            </div>

            <div class="job-lists">
                <h4><div class="number">#2</div> Field Executives</h4>
                <div class="location-list">
                    <span>Chennai</span> <span>|</span>
                </div>
                <div class="ctc">
                    <div class="ctc1">Monthly CTC : <span>Rs.25,000 + Perks</span></div>
                    <div class="space">|</div>
                    <div class="ctc1">Product / Function :  <span>Gold Loans</span></div>
                </div>
                <p>
                    Lorem ipsum dolor sit amet, consectetur adipiscing elit ut aliquam, purus sit amet luctus venenatis, lectus magna fringilla urna, porttitor rhoncus dolor purus non enim praesent elementum facilisis leo.
                </p>
            </div>

            <div class="job-lists">
                <h4><div class="number">#3</div> Sales Managers</h4>
                <div class="location-list">
                    <span>Chennai</span> <span>|</span> <span>Trivandrum</span> <span>|</span> <span>Coimbatore</span> <span>|</span>
                </div>
                <div class="ctc">
                    <div class="ctc1">Monthly CTC : <span>Rs.25,000 + Perks</span></div>
                    <div class="space">|</div>
                    <div class="ctc1">Product / Function :  <span>Property Loans</span></div>
                </div>
                <p>
                    Lorem ipsum dolor sit amet, consectetur adipiscing elit ut aliquam, purus sit amet luctus venenatis, lectus magna fringilla urna, porttitor rhoncus dolor purus non enim praesent elementum facilisis leo.
                </p>
            </div>

            <div class="job-lists">
                <h4><div class="number">#4</div> Sales Executive</h4>
                <div class="location-list">
                    <span>Chennai</span> <span>|</span> <span>Trivandrum</span> <span>|</span> <span>Coimbatore</span> <span>|</span>
                </div>
                <div class="ctc">
                    <div class="ctc1">Monthly CTC : <span>Rs.25,000 + Perks</span></div>
                    <div class="space">|</div>
                    <div class="ctc1">Product / Function :  <span>Home Loans & LAP</span></div>
                </div>
                <p>
                    Lorem ipsum dolor sit amet, consectetur adipiscing elit ut aliquam, purus sit amet luctus venenatis, lectus magna fringilla urna, porttitor rhoncus dolor purus non enim praesent elementum facilisis leo.
                </p>
            </div>

            <div class="job-lists">
                <h4><div class="number">#5</div> Field Executives</h4>
                <div class="location-list">
                    <span>Chennai</span> <span>|</span>
                </div>
                <div class="ctc">
                    <div class="ctc1">Monthly CTC : <span>Rs.25,000 + Perks</span></div>
                    <div class="space">|</div>
                    <div class="ctc1">Product / Function :  <span>Gold Loans</span></div>
                </div>
                <p>
                    Lorem ipsum dolor sit amet, consectetur adipiscing elit ut aliquam, purus sit amet luctus venenatis, lectus magna fringilla urna, porttitor rhoncus dolor purus non enim praesent elementum facilisis leo.
                </p>
            </div>

            <div class="job-lists">
                <h4><div class="number">#6</div> Sales Managers</h4>
                <div class="location-list">
                    <span>Chennai</span> <span>|</span> <span>Trivandrum</span> <span>|</span> <span>Coimbatore</span> <span>|</span>
                </div>
                <div class="ctc">
                    <div class="ctc1">Monthly CTC : <span>Rs.25,000 + Perks</span></div>
                    <div class="space">|</div>
                    <div class="ctc1">Product / Function :  <span>Property Loans</span></div>
                </div>
                <p>
                    Lorem ipsum dolor sit amet, consectetur adipiscing elit ut aliquam, purus sit amet luctus venenatis, lectus magna fringilla urna, porttitor rhoncus dolor purus non enim praesent elementum facilisis leo.
                </p>
            </div>
        </div>
        <div class="col-lg-5 col-sm-7 mx-auto job-section_right">
            <div class="applyform overall-post-sticky">
                <div class="applyform-inside">
                    <div class="title">
                        Apply Now
                    </div>
                    <div class="floating-form">
                        <div class="col-lg-12 px-0 mb-30">
                            <div class="floating-label">      
                                <asp:TextBox ID="txtFirstName" runat="server" CssClass="floating-input"
                                                autocomplete="off" placeholder=" " ClientIDMode="Static"></asp:TextBox>
                                <label>First Name <span class="req">*</span></label>
                            </div>
                              <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
                                                    ValidationGroup="val" Display="Dynamic" ControlToValidate="txtFirstName"
                                                    ErrorMessage="Enter your name"></asp:RequiredFieldValidator>
                                                <asp:RegularExpressionValidator ID="regv" runat="server"
                                                    ControlToValidate="txtFirstName" ValidationGroup="val"
                                                    ValidationExpression="^[a-zA-Z'.\s]{3,54}"
                                                    ErrorMessage="Enter your valid name" Display="Dynamic">
                                                </asp:RegularExpressionValidator></span>
                            <!-- <span class="error">Enter your first name</span> -->
                        </div>
                        <div class="col-lg-12 px-0 mb-30">
                            <div class="floating-label">      
                                <asp:TextBox ID="txtLastName" runat="server" CssClass="floating-input text-capitalize"
                                                autocomplete="off" placeholder=" " ClientIDMode="Static"></asp:TextBox>
                                <label>Last Name</label>
                            </div>   
                            <span class="error">
                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server"
                                                    ControlToValidate="txtLastName" ValidationGroup="val"
                                                    ValidationExpression="^[a-zA-Z'.\s]{3,54}"
                                                    ErrorMessage="Enter your valid name" Display="Dynamic">
                                                </asp:RegularExpressionValidator>

                            </span>
                        </div>
                        <div class="col-lg-12 px-0 mb-30">
                            <div class="floating-label">      
                               <asp:TextBox ID="txtAge" runat="server" CssClass="floating-input" maxlength="2"
                                                autocomplete="off" placeholder=" " ClientIDMode="Static"></asp:TextBox>
                                <label>Age <span class="req">*</span></label>
                            </div>
                            <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server"
                                                    ValidationGroup="val" Display="Dynamic"
                                                    ControlToValidate="txtAge" ErrorMessage="Enter your age">
                                                </asp:RequiredFieldValidator></span>
                            <!-- <span class="error">Enter your age</span> -->
                        </div>
                        <div class="col-lg-12 px-0 mb-30">
                            <div class="floating-label">   
                                <asp:DropDownList ID="ddlGender" runat="server" CssClass="floating-select" OnClick="this.setAttribute('value', this.value);" value="">
                           <asp:ListItem Value=""></asp:ListItem>
                            <asp:ListItem Value="Male">Male</asp:ListItem>
                            <asp:ListItem Value="Female">Female</asp:ListItem>
                            <asp:ListItem Value="Transgender">Transgender</asp:ListItem>                           
                        </asp:DropDownList>
                              
                                <label>Gender <span class="req">*</span></label>
                            </div>
                            <!-- <span class="error">Enter your gender</span> -->
                        </div>
                        <div class="col-lg-12 px-0 mb-30">
                            <div class="floating-label">      
                               <asp:TextBox ID="txtMobileNo" runat="server" CssClass="floating-input" maxlength="10"
                                                autocomplete="off" placeholder=" " ClientIDMode="Static"></asp:TextBox>
                                <label>Mobile No <span class="req">*</span></label>
                            </div>   
                             <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
                                                    ValidationGroup="val" Display="Dynamic"
                                                    ControlToValidate="txtMobileNo" ErrorMessage="Enter your mobile number">
                                                </asp:RequiredFieldValidator>
                                 <asp:RegularExpressionValidator ID="RegularExpressionValidator4" runat="server"
                                                    ControlToValidate="txtMobileNo" ValidationGroup="val"
                                                    ValidationExpression="^\d{10}$"
                                                    ErrorMessage="Enter your valid Mobile No" Display="Dynamic">
                                                </asp:RegularExpressionValidator>
                             </span>
                            <!-- <span class="error">Enter your mobile number</span> -->
                        </div>
                        <div class="col-lg-12 px-0 mb-30">
                            <div class="floating-label">      
                                <asp:TextBox ID="txtEmailId" runat="server" CssClass="floating-input" 
                                                autocomplete="off" placeholder=" " ClientIDMode="Static"></asp:TextBox>
                                <label>Email Id <span class="req">*</span></label>
                            </div>  
                            <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server"
                                                    ValidationGroup="val" Display="Dynamic" 
                                                    ControlToValidate="txtEmailId" ErrorMessage="Enter your Email Id">
                                                </asp:RequiredFieldValidator>
                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator2"
                                                    runat="server" ValidationGroup="val" Display="Dynamic" SetFocusOnError="true"
                                                    ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                                                    ControlToValidate="txtEmailId"
                                                    ErrorMessage="Please Enter Valid Email Id">
                                                </asp:RegularExpressionValidator></span>
                            <!-- <span class="error">Enter your email id</span> -->
                        </div>
                        <div class="col-lg-12 px-0 mb-30">
                            <div class="floating-label">      
                               <asp:TextBox ID="txtCurrentCTC" runat="server" CssClass="floating-input" 
                                                autocomplete="off" placeholder=" " ClientIDMode="Static"></asp:TextBox>
                                <label>Current / Last Drawn Monthly CTC <span class="req">*</span></label>
                            </div>  
                             
                     <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server"
                                                    ValidationGroup="val" Display="Dynamic"
                                                    ControlToValidate="txtCurrentCTC" ErrorMessage="Enter your current / last drawn monthly CTC">
                                                </asp:RequiredFieldValidator></span>
                            <!-- <span class="error">Enter your current / last drawn monthly CTC</span> -->
                        </div>

                        <div class="col-lg-12 px-0 mb-30">
                            <div class="floating-label">
                                  <select Class="floating-select" OnClick="this.setAttribute('value', this.value);" value="">
                                    <option value=""></option>
                                        <option value="Car Loans">Car Loans</option>
                                        <option value="Gold Loans">Gold Loans</option>
                                        <option value="Home Loans / LAP">Home Loans / LAP</option>
                                        <option value="Working Captial">Working Captial</option>
                                        <option value="CASA">CASA</option>
                                        <option value="General Insurance">General Insurance</option>
                           
                                  </select>
                             
                                <label>Product <span class="req">*</span></label>
                            </div>
                            <!-- <span class="error">Select your product</span> -->
                        </div>
                        <div class="col-lg-12 px-0 mb-30">
                            <div class="floating-label">
                                  <select Class="floating-select" OnClick="this.setAttribute('value', this.value);" value="">
                                    <option value=""></option>
                                        <option value="Sales">Sales</option>
                                        <option value="HR / MIS">HR / MIS</option>
                                        <option value="Customer Service">Customer Service</option>
                           
                                  </select>
                             
                                <label>Function <span class="req">*</span></label>
                            </div>
                            <!-- <span class="error">Select your function</span> -->
                        </div>
                        
                        <div class="col-lg-12 px-0 mb-30">
                            <div class="floating-label">
                                  <asp:DropDownList ID="ddlPositionApplied" runat="server" CssClass="floating-select" OnClick="this.setAttribute('value', this.value);" value="">
                           <asp:ListItem Value=""></asp:ListItem>
                            <asp:ListItem Value="Sales Executive">Sales Executive</asp:ListItem>
                            <asp:ListItem Value="Field Executives">Field Executives</asp:ListItem>
                            <asp:ListItem Value="Sales Managers">Sales Managers</asp:ListItem>
                           
                        </asp:DropDownList>
                             
                                <label>Positon applied for <span class="req">*</span></label>
                            </div>
                             <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server"
                                                    ValidationGroup="val" Display="Dynamic" InitialValue=""
                                                    ControlToValidate="ddlPositionApplied" ErrorMessage="Select your positon applied for">
                                                </asp:RequiredFieldValidator></span>
                            <!-- <span class="error">Select your positon applied for</span> -->
                        </div>
                        <div class="col-lg-12 px-0 mb-30">
                            <div class="floating-label">      
                                 <asp:DropDownList ID="ddlLocation" runat="server" CssClass="floating-select" OnClick="this.setAttribute('value', this.value);" value="">
                           <asp:ListItem Value=""></asp:ListItem>
                            <asp:ListItem Value="Chennai">Chennai</asp:ListItem>
                            <asp:ListItem Value="Madurai">Madurai</asp:ListItem>
                            <asp:ListItem Value="Coimbatore">Coimbatore</asp:ListItem>
                            <asp:ListItem Value="Bangalore">Bangalore</asp:ListItem>
                            <asp:ListItem Value="Others">Others</asp:ListItem>
                        </asp:DropDownList>
                                <label>Location Preferred</label>
                            </div>    
                        </div>
                        <div class="col-lg-12 px-0 mb-30">
                            <label style="color: #1E539B;">Upload Resume </br> <i style="font-size: 12px; color: black !important">(* In PDF/Word Doc format only. File size not to exceed to 2 MB.)</i></label>
                            <div class="custom-file">
                                <asp:FileUpload id ="flResume" runat="server" CssClass="custom-file-input" onchange="return fileValidation()"  /> 
                                <label class="custom-file-label ellipsis" for="customFile">Choose file</label>
                              </div>
                            
                                 <span class="error">  
                                    
                                <asp:RegularExpressionValidator id="RegularExpressionValidator3" runat="server" 
                                    ErrorMessage="Please upload resume in doc/docx/pdf format" Display="Dynamic" 
                                    ValidationExpression="([a-zA-Z0-9\s_\\.\-:])+(.doc|.docx|.DOC|.DOCX|.pdf|.PDF)$" 
                                    ValidationGroup="val" ControlToValidate="flResume" />
                                <asp:Label ID="lblFileMesg" Text="File size exceeds 2 MB" style="display:none" runat="server" clientidmode="static"></asp:Label>
                            </span>
                        </div>
                        <div class="row mx-0">
                            <div class="col-lg-8 px-0 mb-30">
                                <label class="col-lg-12 px-0 text-left f-14" style="position: unset; font-size: 12px; color: #1E539B;"> Please verify the captcha below <span class="req">*</span></label>
                                <div class="col-lg-12 d-flex justify-content-between pl-0">
                                    <div class="col-md-12 text-left mb-3 d-flex px-0">
                                        <span class="captcha-border align-self-end">
                                           <asp:Label ID="lblEnqQue1"  runat="server" class="mb-0" style="color:#1E1B1BD1;margin-right: 5px;"></asp:Label>
                                            <span id="enquiry_Label1" style="color:#1E1B1BD1;margin-left: 5px;">+</span>
                                            &nbsp;&nbsp;<asp:Label ID="lblEnqQue2" runat="server"  class="mb-0" style="color:#1E1B1BD1;margin-right: 5px;"></asp:Label>
                                        </span>
                                        <asp:HiddenField ID="hdnEnqAns" ClientIDMode="Static" runat="server" />   <span class="my-auto" style="color:#1E1B1BD1;">= </span>
                                        <asp:TextBox ID="txtEnqAnswer" runat="server" ClientIDMode="Static" maxlength="2" class="form-control ml-3" 
                                        style="width: 55px; text-align: center;border-bottom: 1px solid #1E1B1BD1; border-radius: 0px; color: #1E1B1BD1; border-top: none;border-left: none; box-shadow: none !important;border-right: none;padding: 0; margin-left: 5px; background: transparent;"></asp:TextBox>
                                        <button type="button" style="background: none; border: none; outline: none;cursor: pointer;" id="btnReferesh">
                                            <img src="images-new/refresh.png" style="width: 15px;filter: invert(100);
                                            opacity: .6;">
                                        </button>
                                    </div>
                                </div>
                                 <span class="error" style="display: block;"><asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ControlToValidate="txtEnqAnswer"
                                    ValidationGroup="val"
                                    ErrorMessage="Please enter verification answer" Display="Dynamic" SetFocusOnError="true"
                                    ForeColor="Red"></asp:RequiredFieldValidator></span>
                     <span id="enqfail" class="error" style="display:none">Wrong Verification Code</span>
                                <!-- <span class="error">Please verify the captcha</span> -->
                            </div>
                            <div class="col-lg-4 px-0 d-flex justify-content-end align-self-center">
                                <asp:Button ID="btnSubmit" Text="Submit" CssClass="submit-btn" runat="server" OnClick="btnSubmit_Click" OnClientClick=" if (validateEnqPage()) { this.value='Please wait..';this.style.display='none';getElementById('EnqbWait').style.display = '';return true; } else { return false;}"   />
                                     <input type="button" class="submit-btn"  id="EnqbWait"  value="Please wait ..." disabled="disabled" style="display:none;width:150px"  /> 
                            </div>
                        </div>
                    </div>
                </div>
                
            </div>
        </div>
    </div>
    <!--==== END: JOBS SECTION 
    ==============================-->


    <div id="thankyou" class="overlay-popup-bg" runat="server">
        <div class="popup">
            <a class="close" id="closethankyou">×</a>
            <div class="content font-weight-bold my-30">
                <img src="images-new/check-mark.png">
                <h3>Thank you for your details!</h3>
                <p style="font-weight: 400;
                margin-top: 5px;
                ">We will get back to you.</p>
            </div>
        </div>
    </div>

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

    </form>
     <!-- JS FILES -->

    <script src="js-new/jquery.min.js"></script>
    <script src="js-new/popper.min.js"></script>
    <script src="js-new/bootstrap.min.js"></script>
    <script src="js-new/aos.js"></script>
    <script src="js-new/jquery.js"></script>

    <script src="https://code.jquery.com/jquery-1.12.4.js"></script>
     <script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>

     <script>  AOS.init();</script>
    <script>
       

        $(document).ready(function(){
            if (window.location.hash == "#apply-now") {
            $('html, body').animate({
                scrollTop: $("#apply-now").offset().top
            }, 1000);
            }
             $("#closethankyou").click(function () {
            $("#thankyou").css("display", "none");
        });
        });

        //sidemenu bar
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
<script>
    // Add the following code if you want the name of the file appear on select
    $(".custom-file-input").on("change", function() {
      var fileName = $(this).val().split("\\").pop();
      $(this).siblings(".custom-file-label").addClass("selected").html(fileName);
    });
    </script>
    <script>
    
    function validateEnqPage() {
        var flag1 = window.Page_ClientValidate('val');

        $("#enqfail").css("display", "none");
        if (flag1) {

            if ($("#txtEnqAnswer").val() != "" && $("#txtEnqAnswer").val() != $("#hdnEnqAns").val()) {
                $("#enqfail").css("display", "block");
                flag1 = false;
            }

        }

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
		 function validateName1(e) {
             var keyCode = e.keyCode || e.which;
            var emailReg = /^[a-zA-Z\s.]+$/;
            var isValid = emailReg.test(String.fromCharCode(keyCode));
            return isValid;
             }
        function Captcha() {

            var alpha = new Array('1', '2', '3', '4', '5', '6', '7', '8', '9');


            var i;

            var a = alpha[Math.floor(Math.random() * alpha.length)];

            var b = alpha[Math.floor(Math.random() * alpha.length)];


            var code = parseInt(a) + parseInt(b);

            document.getElementById("lblEnqQue1").innerHTML = a;

            document.getElementById("lblEnqQue2").innerHTML = b;

            document.getElementById("hdnEnqAns").value = code;
        }
        $(document).ready(function () {
                  Captcha();
            $("#btnReferesh").click(function () {

                Captcha();

            });
           $('[id^=txtEnqAnswer]').keypress(validateNumber1);
                  $('[id^=txtFirstName').keypress(validateName1); 
                   $('[id^=txtLastName').keypress(validateName1);    
            $('[id^=txtMobileNo]').keypress(validateNumber1);
            $('[id^=txtAge]').keypress(validateNumber1);
             $('[id^=txtCurrentCTC').keypress(validateNumber1);
        });

        function fileValidation() { 
            var fileInput =  
                document.getElementById('flResume'); 
              
            var filePath = fileInput.value; 
          
            // Allowing file type 
           var files = fileInput.files;
               var file = files[0];
                var size = parseFloat(files[0].size / 1024).toFixed(2);
                var r = (size / 1024).toFixed(2);
            if (r > 2) {
                
                     document.getElementById("lblFileMesg").style.display = "block";
                    document.getElementById("flResume").value = null;
                   return false; 
                }
            else {
                 document.getElementById("lblFileMesg").style.display = "none";
                    return false; 
                    
              }
        } 
</script>
</body>
</html>
