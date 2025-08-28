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
    <style>
        .g-recaptcha{
    transform:scale(0.65);-webkit-transform:scale(0.65);transform-origin:0 0;-webkit-transform-origin:0 0;
}
    </style>
    <script src="https://www.google.com/recaptcha/api.js" async defer></script>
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
        <header class="row mx-0">
            <div class="col-xl-2 col-sm-5 col-6 align-self-center">
                <div class="logo">
                    <a href="http://www.finzapp.com/"><img src="images-new/logo.png"></a>
                </div>
            </div>
            <div class="col-xl-10 col-sm-10 menu-list ">
                <ul class="mr-auto">
                    <li class=""><a class="" href="http://www.finzapp.com/">Home</a></li>
                    <li>
                        <a href="index.aspx#loans">Loans <img src="images-new/down-arrow.png"></a>
                        <div class="inner-sub">
                            <div class="d-single-sec row mx-0">
                                <div class="col-lg-4 col-sm-6 d-single-sec-list">
                                    <div class="nopadbox">
                                        <div class="img-cont text-center">
                                             <img src="images-new/loan-icons/2.png">
                                        </div>
                                        <div class="text-cont">
                                            <h4>Home Loans</h4>
                                            
                                        </div>
                                    </div>
                                </div>
                                <div class="col-lg-4 col-sm-6 d-single-sec-list">
                                    <div class="nopadbox">
                                        <div class="img-cont text-center">
                                            <img src="images-new/loan-icons/3.png">
                                        </div>
                                        <div class="text-cont">
                                            <h4>Loan Against Property</h4>
                                            
                                        </div>
                                    </div>
                                </div>
                                <div class="col-lg-4 col-sm-6 d-single-sec-list">
                                    <div class="nopadbox">
                                        <div class="img-cont text-center">
                                            <img src="images-new/loan-icons/4.png">
                                        </div>
                                        <div class="text-cont">
                                            <h4>Bank Overdraft / Cash Credit</h4>
                                           
                                        </div>
                                    </div>
                                </div>
                                <div class="col-lg-4 col-sm-6 d-single-sec-list">
                                    <div class="nopadbox">
                                        <div class="img-cont text-center">
                                            <img src="images-new/loan-icons/5.png">
                                        </div>
                                        <div class="text-cont">
                                            <h4>Term Loan</h4>
                                          
                                        </div>
                                    </div>
                                </div>
                                <div class="col-lg-4 col-sm-6 d-single-sec-list d-none">
                                    <div class="nopadbox">
                                        <div class="img-cont text-center">
                                            <img src="images-new/loan-icons/1.png">
                                        </div>
                                        <div class="text-cont">
                                            <h4>Business Loan</h4>
                                           
                                        </div>
                                    </div>
                                </div>
                                <div class="col-lg-4 col-sm-6 d-single-sec-list align-self-center">
                                    <a href="index.aspx#apply-now"><div class="apply-now-btn">
                                        Apply Now
                                    </div></a>
                                </div>
                            </div>
                        </div>
                    </li>
                    <li><a href="partner-with-us.aspx">Partner With Us</a></li>
                    <li><a href="connector.aspx">connector</a></li>
                    <li><a href="jobs.aspx" class="active">Jobs</a></li>
                    <li><a href="emicalculator.aspx">EMI Calculator</a></li>
                    <li><a href="faq.aspx">FAQ</a></li>
                    <li><a href="contact.aspx">Contact</a></li>
                    <div class="d-flex align-items-center">
                        <a href="#" class=""><img src="images-new/index/binstagram.svg"></a>
                        <a href="#" class="mx-3"><img src="images-new/index/bfacebook.svg"></a>
                        <a href="#"><img src="images-new/index/blinkedin.svg"></a>
                    </div>
    
                    <!-- <div class="phone-number menu_list">
                        <a href="tel:9043033604">
                            <img src="images-new/phone.png">
                            <span>+91 90430 33604</span>
                        </a>
                    </div> -->
    
                </ul>
            </div>
            <div class="menu-bar-icon col  ">
                <img src="images-new/menu.png" class="ml-auto mobile-menu-icon" >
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
                        <a class="nav-link px-3 py-1 " href="connector.aspx">Connector</a>
                    </li>
                  
                    <li class="nav-item  px-2">
                        <a class="nav-link px-3 py-1 " href="jobs.aspx">Jobs</a>
                    </li>
                    <li class="nav-item  px-2">
                        <a class="nav-link px-3 py-1 " href="emicalcultor.aspx">EMI Calculator</a>
                    </li>
                    <li class="nav-item  px-2">
                        <a class="nav-link px-3 py-1 " href="faq.aspx">FAQ</a>
                    </li>
                    <li class="nav-item  px-2">
                        <a class="nav-link px-3 py-1 " href="contact.aspx">Contact</a>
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
                                <asp:DropDownList ID="ddlProduct" runat="server" CssClass="floating-select" OnClick="this.setAttribute('value', this.value);" value="">
                                     <asp:ListItem Value=""></asp:ListItem>
                            <asp:ListItem Value="Car Loans">Car Loans</asp:ListItem>
                            <asp:ListItem Value="Gold Loans">Gold Loans</asp:ListItem>
                            <asp:ListItem Value="Home Loans / LAP">Home Loans / LAP</asp:ListItem>
                                    <asp:ListItem Value="Home Loans / LAP">Home Loans / LAP</asp:ListItem>
                                    <asp:ListItem Value="Working Captial">Working Captial</asp:ListItem>
                                    <asp:ListItem Value="CASA">CASA</asp:ListItem>
                                    <asp:ListItem Value="General Insurance">General Insurance</asp:ListItem>
                                </asp:DropDownList>
                             
                                <label>Product <span class="req">*</span></label>
                            </div>
                              <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server"
                                                    ValidationGroup="val" Display="Dynamic" InitialValue=""
                                                    ControlToValidate="ddlProduct" ErrorMessage="Select your product">
                                                </asp:RequiredFieldValidator></span>
                            <!-- <span class="error">Select your product</span> -->
                        </div>
                        <div class="col-lg-12 px-0 mb-30">
                            <div class="floating-label">
                                <asp:DropDownList ID="ddlFunction" runat="server" CssClass="floating-select" OnClick="this.setAttribute('value', this.value);" value="">
                                     <asp:ListItem Value=""></asp:ListItem>
                            <asp:ListItem Value="Sales">Sales</asp:ListItem>
                            <asp:ListItem Value="HR / MIS">HR / MIS</asp:ListItem>
                            <asp:ListItem Value="Customer Service">Customer Service</asp:ListItem>                               
                                </asp:DropDownList>
                               
                                <label>Function <span class="req">*</span></label>
                            </div>
                            <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server"
                                                    ValidationGroup="val" Display="Dynamic" InitialValue=""
                                                    ControlToValidate="ddlFunction" ErrorMessage="Select your function">
                                                </asp:RequiredFieldValidator></span>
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
                           <asp:ListItem Value="Adilabad">Adilabad</asp:ListItem>
                           <asp:ListItem Value="Agra">Agra</asp:ListItem>
                           <asp:ListItem Value="Ahmedabad">Ahmedabad</asp:ListItem>
                           <asp:ListItem Value="Aizawl">Aizawl</asp:ListItem>
                           <asp:ListItem Value="Ajitgarh (Mohali)">Ajitgarh (Mohali)</asp:ListItem>
                           <asp:ListItem Value="Ajmer">Ajmer</asp:ListItem>
                           <asp:ListItem Value="Akola">Akola</asp:ListItem>
                           <asp:ListItem Value="Alappuzha">Alappuzha</asp:ListItem>
                           <asp:ListItem Value="Aligarh">Aligarh</asp:ListItem>
                           <asp:ListItem Value="Alirajpur">Alirajpur</asp:ListItem>
                           <asp:ListItem Value="Allahabad">Allahabad</asp:ListItem>
                           <asp:ListItem Value="Almora">Almora</asp:ListItem>
                           <asp:ListItem Value="Alwar">Alwar</asp:ListItem>
                           <asp:ListItem Value="Ambala">Ambala</asp:ListItem>
                           <asp:ListItem Value="Ambedkar Nagar">Ambedkar Nagar</asp:ListItem>
                           <asp:ListItem Value="Amravati">Amravati</asp:ListItem>
                           <asp:ListItem Value="Amreli district">Amreli district</asp:ListItem>
                           <asp:ListItem Value="Amritsar">Amritsar</asp:ListItem>
                           <asp:ListItem Value="Anantapur">Anantapur</asp:ListItem>
                           <asp:ListItem Value="Anantnag">Anantnag</asp:ListItem>
                           <asp:ListItem Value="Angul">Angul</asp:ListItem>
                           <asp:ListItem Value="Anjaw">Anjaw</asp:ListItem>
                           <asp:ListItem Value="Anuppur">Anuppur</asp:ListItem>
                           <asp:ListItem Value="Araria">Araria</asp:ListItem>
                           <asp:ListItem Value="Ariyalur">Ariyalur</asp:ListItem>
                           <asp:ListItem Value="Arwal">Arwal</asp:ListItem>
                           <asp:ListItem Value="Auraiya">Auraiya</asp:ListItem>
                           <asp:ListItem Value="Aurangabad">Aurangabad</asp:ListItem>
                           <asp:ListItem Value="Azamgarh">Azamgarh</asp:ListItem>
                           <asp:ListItem Value="Badgam">Badgam</asp:ListItem>
                           <asp:ListItem Value="Bagalkot">Bagalkot</asp:ListItem>
                           <asp:ListItem Value="Bageshwar">Bageshwar</asp:ListItem>
                           <asp:ListItem Value="Bagpat">Bagpat</asp:ListItem>
                           <asp:ListItem Value="Bahraich">Bahraich</asp:ListItem>
                           <asp:ListItem Value="Balaghat">Balaghat</asp:ListItem>
                           <asp:ListItem Value="Balangir">Balangir</asp:ListItem>
                           <asp:ListItem Value="Balasore">Balasore</asp:ListItem>
                           <asp:ListItem Value="Ballia">Ballia</asp:ListItem>
                           <asp:ListItem Value="Balrampur">Balrampur</asp:ListItem>
                           <asp:ListItem Value="Banaskantha">Banaskantha</asp:ListItem>
                           <asp:ListItem Value="Banda">Banda</asp:ListItem>
                           <asp:ListItem Value="Bandipora">Bandipora</asp:ListItem>
                           <asp:ListItem Value="Banka">Banka</asp:ListItem>
                           <asp:ListItem Value="Bankura">Bankura</asp:ListItem>
                           <asp:ListItem Value="Banswara">Banswara</asp:ListItem>
                           <asp:ListItem Value="Barabanki">Barabanki</asp:ListItem>
                           <asp:ListItem Value="Baramulla">Baramulla</asp:ListItem>
                           <asp:ListItem Value="Baran">Baran</asp:ListItem>
                           <asp:ListItem Value="Bardhaman">Bardhaman</asp:ListItem>
                           <asp:ListItem Value="Bareilly">Bareilly</asp:ListItem>
                           <asp:ListItem Value="Bargarh (Baragarh)">Bargarh (Baragarh)</asp:ListItem>
                           <asp:ListItem Value="Barmer">Barmer</asp:ListItem>
                           <asp:ListItem Value="Barnala">Barnala</asp:ListItem>
                           <asp:ListItem Value="Barpeta">Barpeta</asp:ListItem>
                           <asp:ListItem Value="Barwani">Barwani</asp:ListItem>
                           <asp:ListItem Value="Bastar">Bastar</asp:ListItem>
                           <asp:ListItem Value="Basti">Basti</asp:ListItem>
                           <asp:ListItem Value="Bathinda">Bathinda</asp:ListItem>
                           <asp:ListItem Value="Begusarai">Begusarai</asp:ListItem>
                           <asp:ListItem Value="Belgaum">Belgaum</asp:ListItem>
                           <asp:ListItem Value="Bellary">Bellary</asp:ListItem>
                           <asp:ListItem Value="Betul">Betul</asp:ListItem>
                           <asp:ListItem Value="Bhadrak">Bhadrak</asp:ListItem>
                           <asp:ListItem Value="Bhagalpur">Bhagalpur</asp:ListItem>
                           <asp:ListItem Value="Bhandara">Bhandara</asp:ListItem>
                           <asp:ListItem Value="Bharatpur">Bharatpur</asp:ListItem>
                           <asp:ListItem Value="Bharuch">Bharuch</asp:ListItem>
                           <asp:ListItem Value="Bhavnagar">Bhavnagar</asp:ListItem>
                           <asp:ListItem Value="Bhilwara">Bhilwara</asp:ListItem>
                           <asp:ListItem Value="Bhind">Bhind</asp:ListItem>
                           <asp:ListItem Value="Bhiwani">Bhiwani</asp:ListItem>
                           <asp:ListItem Value="Bhojpur">Bhojpur</asp:ListItem>
                           <asp:ListItem Value="Bhopal">Bhopal</asp:ListItem>
                           <asp:ListItem Value="Bidar">Bidar</asp:ListItem>
                           <asp:ListItem Value="Bijapur">Bijapur</asp:ListItem>
                           <asp:ListItem Value="Bijnor">Bijnor</asp:ListItem>
                           <asp:ListItem Value="Bikaner">Bikaner</asp:ListItem>
                           <asp:ListItem Value="Bilaspur">Bilaspur</asp:ListItem>
                           <asp:ListItem Value="Birbhum">Birbhum</asp:ListItem>
                           <asp:ListItem Value="Bishnupur">Bishnupur</asp:ListItem>
                           <asp:ListItem Value="Bokaro">Bokaro</asp:ListItem>
                           <asp:ListItem Value="Bongaigaon">Bongaigaon</asp:ListItem>
                           <asp:ListItem Value="Boudh (Bauda)">Boudh (Bauda)</asp:ListItem>
                           <asp:ListItem Value="Budaun">Budaun</asp:ListItem>
                           <asp:ListItem Value="Bulandshahr">Bulandshahr</asp:ListItem>
                           <asp:ListItem Value="Buldhana">Buldhana</asp:ListItem>
                           <asp:ListItem Value="Bundi">Bundi</asp:ListItem>
                           <asp:ListItem Value="Burhanpur">Burhanpur</asp:ListItem>
                           <asp:ListItem Value="Buxar">Buxar</asp:ListItem>
                           <asp:ListItem Value="Cachar">Cachar</asp:ListItem>
                           <asp:ListItem Value="Central Delhi">Central Delhi</asp:ListItem>
                           <asp:ListItem Value="Chamarajnagar">Chamarajnagar</asp:ListItem>
                           <asp:ListItem Value="Chamba">Chamba</asp:ListItem>
                           <asp:ListItem Value="Chamoli">Chamoli</asp:ListItem>
                           <asp:ListItem Value="Champawat">Champawat</asp:ListItem>
                           <asp:ListItem Value="Champhai">Champhai</asp:ListItem>
                           <asp:ListItem Value="Chandauli">Chandauli</asp:ListItem>
                           <asp:ListItem Value="Chandel">Chandel</asp:ListItem>
                           <asp:ListItem Value="Chandigarh">Chandigarh</asp:ListItem>
                           <asp:ListItem Value="Chandrapur">Chandrapur</asp:ListItem>
                           <asp:ListItem Value="Chandrapur">Chandrapur</asp:ListItem>
                           <asp:ListItem Value="Changlang">Changlang</asp:ListItem>
                           <asp:ListItem Value="Chatra">Chatra</asp:ListItem>
                           <asp:ListItem Value="Chhatarpur">Chhatarpur</asp:ListItem>
                           <asp:ListItem Value="Chhindwara">Chhindwara</asp:ListItem>
                           <asp:ListItem Value="Chikkaballapur">Chikkaballapur</asp:ListItem>
                           <asp:ListItem Value="Chikkamagaluru">Chikkamagaluru</asp:ListItem>
                           <asp:ListItem Value="Chirang">Chirang</asp:ListItem>
                           <asp:ListItem Value="Chitradurga">Chitradurga</asp:ListItem>
                           <asp:ListItem Value="Chitrakoot">Chitrakoot</asp:ListItem>
                           <asp:ListItem Value="Chittoor">Chittoor</asp:ListItem>
                           <asp:ListItem Value="Chittorgarh">Chittorgarh</asp:ListItem>
                           <asp:ListItem Value="Churachandpur">Churachandpur</asp:ListItem>
                           <asp:ListItem Value="Churu">Churu</asp:ListItem>
                           <asp:ListItem Value="Cooch Behar">Cooch Behar</asp:ListItem>
                           <asp:ListItem Value="Cuddalore">Cuddalore</asp:ListItem>
                           <asp:ListItem Value="Cuttack">Cuttack</asp:ListItem>
                           <asp:ListItem Value="Dahod">Dahod</asp:ListItem>
                           <asp:ListItem Value="Daman">Daman</asp:ListItem>
                           <asp:ListItem Value="Damoh">Damoh</asp:ListItem>
                           <asp:ListItem Value="Darbhanga">Darbhanga</asp:ListItem>
                           <asp:ListItem Value="Datia">Datia</asp:ListItem>
                           <asp:ListItem Value="Delhi">Delhi</asp:ListItem>
                           <asp:ListItem Value="Deoghar">Deoghar</asp:ListItem>
                           <asp:ListItem Value="Deoria">Deoria</asp:ListItem>
                           <asp:ListItem Value="Dewas">Dewas</asp:ListItem>
                           <asp:ListItem Value="Dhamtari">Dhamtari</asp:ListItem>
                           <asp:ListItem Value="Dhanbad">Dhanbad</asp:ListItem>
                           <asp:ListItem Value="Dhar">Dhar</asp:ListItem>
                           <asp:ListItem Value="Dharmapuri">Dharmapuri</asp:ListItem>
                           <asp:ListItem Value="Dharwad">Dharwad</asp:ListItem>
                           <asp:ListItem Value="Dhenkanal">Dhenkanal</asp:ListItem>
                           <asp:ListItem Value="Dhule">Dhule</asp:ListItem>
                           <asp:ListItem Value="Dibrugarh">Dibrugarh</asp:ListItem>
                           <asp:ListItem Value="Dindigul">Dindigul</asp:ListItem>
                           <asp:ListItem Value="Diu">Diu</asp:ListItem>
                           <asp:ListItem Value="Doda">Doda</asp:ListItem>
                           <asp:ListItem Value="Dumka">Dumka</asp:ListItem>
                           <asp:ListItem Value="Durgapur">Durgapur</asp:ListItem>
                           <asp:ListItem Value="Durg">Durg</asp:ListItem>
                           <asp:ListItem Value="Eluru">Eluru</asp:ListItem>
                           <asp:ListItem Value="Ernakulam">Ernakulam</asp:ListItem>
                           <asp:ListItem Value="Erode">Erode</asp:ListItem>
                           <asp:ListItem Value="Etah">Etah</asp:ListItem>
                           <asp:ListItem Value="Etawah">Etawah</asp:ListItem>
                           <asp:ListItem Value="Faizabad">Faizabad</asp:ListItem>
                           <asp:ListItem Value="Faridabad">Faridabad</asp:ListItem>
                           <asp:ListItem Value="Faridkot">Faridkot</asp:ListItem>
                           <asp:ListItem Value="Farrukhabad">Farrukhabad</asp:ListItem>
                           <asp:ListItem Value="Fatehpur">Fatehpur</asp:ListItem>
                           <asp:ListItem Value="Firozpur">Firozpur</asp:ListItem>
                           <asp:ListItem Value="Gandhinagar">Gandhinagar</asp:ListItem>
                           <asp:ListItem Value="Ganganagar">Ganganagar</asp:ListItem>
                           <asp:ListItem Value="Gaya">Gaya</asp:ListItem>
                           <asp:ListItem Value="Gorakhpur">Gorakhpur</asp:ListItem>
                           <asp:ListItem Value="Guna">Guna</asp:ListItem>
                           <asp:ListItem Value="Guntur">Guntur</asp:ListItem>
                           <asp:ListItem Value="Gurdaspur">Gurdaspur</asp:ListItem>
                           <asp:ListItem Value="Gurgaon">Gurgaon</asp:ListItem>
                           <asp:ListItem Value="Gwalior">Gwalior</asp:ListItem>
                           <asp:ListItem Value="Hamirpur">Hamirpur</asp:ListItem>
                           <asp:ListItem Value="Hanumangarh">Hanumangarh</asp:ListItem>
                           <asp:ListItem Value="Hardoi">Hardoi</asp:ListItem>
                           <asp:ListItem Value="Haridwar">Haridwar</asp:ListItem>
                           <asp:ListItem Value="Hassan">Hassan</asp:ListItem>
                           <asp:ListItem Value="Hazaribag">Hazaribag</asp:ListItem>
                           <asp:ListItem Value="Hoshangabad">Hoshangabad</asp:ListItem>
                           <asp:ListItem Value="Hoshiarpur">Hoshiarpur</asp:ListItem>
                           <asp:ListItem Value="Hyderabad">Hyderabad</asp:ListItem>
                           <asp:ListItem Value="Idukki">Idukki</asp:ListItem>
                           <asp:ListItem Value="Imphal">Imphal</asp:ListItem>
                           <asp:ListItem Value="Indore">Indore</asp:ListItem>
                           <asp:ListItem Value="Jabalpur">Jabalpur</asp:ListItem>
                           <asp:ListItem Value="Jaipur">Jaipur</asp:ListItem>
                           <asp:ListItem Value="Jaisalmer">Jaisalmer</asp:ListItem>
                           <asp:ListItem Value="Jajpur">Jajpur</asp:ListItem>
                           <asp:ListItem Value="Jalandhar">Jalandhar</asp:ListItem>
                           <asp:ListItem Value="Jalaun">Jalaun</asp:ListItem>
                           <asp:ListItem Value="Jalgaon">Jalgaon</asp:ListItem>
                           <asp:ListItem Value="Jalpaiguri">Jalpaiguri</asp:ListItem>
                           <asp:ListItem Value="Jammu">Jammu</asp:ListItem>
                           <asp:ListItem Value="Jamnagar">Jamnagar</asp:ListItem>
                           <asp:ListItem Value="Jaunpur">Jaunpur</asp:ListItem>
                           <asp:ListItem Value="Jhabua">Jhabua</asp:ListItem>
                           <asp:ListItem Value="Jhalawar">Jhalawar</asp:ListItem>
                           <asp:ListItem Value="Jhansi">Jhansi</asp:ListItem>
                           <asp:ListItem Value="Jhunjhunu">Jhunjhunu</asp:ListItem>
                           <asp:ListItem Value="Jind">Jind</asp:ListItem>
                           <asp:ListItem Value="Jodhpur">Jodhpur</asp:ListItem>
                           <asp:ListItem Value="Jorhat">Jorhat</asp:ListItem>
                           <asp:ListItem Value="Junagadh">Junagadh</asp:ListItem>
                           <asp:ListItem Value="Kadapa">Kadapa</asp:ListItem>
                           <asp:ListItem Value="Kaithal">Kaithal</asp:ListItem>
                           <asp:ListItem Value="Kakinada">Kakinada</asp:ListItem>
                           <asp:ListItem Value="Kanchipuram">Kanchipuram</asp:ListItem>
                           <asp:ListItem Value="Kangra">Kangra</asp:ListItem>
                           <asp:ListItem Value="Kannauj">Kannauj</asp:ListItem>
                           <asp:ListItem Value="Kannur">Kannur</asp:ListItem>
                           <asp:ListItem Value="Kanpur">Kanpur</asp:ListItem>
                           <asp:ListItem Value="Kanyakumari">Kanyakumari</asp:ListItem>
                           <asp:ListItem Value="Kapurthala">Kapurthala</asp:ListItem>
                           <asp:ListItem Value="Karaikal">Karaikal</asp:ListItem>
                           <asp:ListItem Value="Kargil">Kargil</asp:ListItem>
                           <asp:ListItem Value="Karimnagar">Karimnagar</asp:ListItem>
                           <asp:ListItem Value="Karnal">Karnal</asp:ListItem>
                           <asp:ListItem Value="Karur">Karur</asp:ListItem>
                           <asp:ListItem Value="Kathua">Kathua</asp:ListItem>
                           <asp:ListItem Value="Keonjhar">Keonjhar</asp:ListItem>
                           <asp:ListItem Value="Khammam">Khammam</asp:ListItem>
                           <asp:ListItem Value="Khandwa">Khandwa</asp:ListItem>
                           <asp:ListItem Value="Khargone">Khargone</asp:ListItem>
                           <asp:ListItem Value="Kohima">Kohima</asp:ListItem>
                           <asp:ListItem Value="Kolar">Kolar</asp:ListItem>
                           <asp:ListItem Value="Kolhapur">Kolhapur</asp:ListItem>
                           <asp:ListItem Value="Kolkata">Kolkata</asp:ListItem>
                           <asp:ListItem Value="Kollam">Kollam</asp:ListItem>
                           <asp:ListItem Value="Koraput">Koraput</asp:ListItem>
                           <asp:ListItem Value="Korba">Korba</asp:ListItem>
                           <asp:ListItem Value="Kozhikode">Kozhikode</asp:ListItem>
                           <asp:ListItem Value="Kullu">Kullu</asp:ListItem>
                           <asp:ListItem Value="Kurnool">Kurnool</asp:ListItem>
                           <asp:ListItem Value="Kurukshetra">Kurukshetra</asp:ListItem>
                           <asp:ListItem Value="Lakhimpur">Lakhimpur</asp:ListItem>
                           <asp:ListItem Value="Lalitpur">Lalitpur</asp:ListItem>
                           <asp:ListItem Value="Leh">Leh</asp:ListItem>
                           <asp:ListItem Value="Lucknow">Lucknow</asp:ListItem>
                           <asp:ListItem Value="Madhubani">Madhubani</asp:ListItem>
                           <asp:ListItem Value="Mandla">Mandla</asp:ListItem>
                           <asp:ListItem Value="Mandsaur">Mandsaur</asp:ListItem>
                           <asp:ListItem Value="Mandya">Mandya</asp:ListItem>
                           <asp:ListItem Value="Mathura">Mathura</asp:ListItem>
                           <asp:ListItem Value="Meerut">Meerut</asp:ListItem>
                           <asp:ListItem Value="Mirzapur">Mirzapur</asp:ListItem>
                           <asp:ListItem Value="Mon">Mon</asp:ListItem>
                           <asp:ListItem Value="Moradabad">Moradabad</asp:ListItem>
                           <asp:ListItem Value="Morena">Morena</asp:ListItem>
                           <asp:ListItem Value="Mumbai">Mumbai</asp:ListItem>
                           <asp:ListItem Value="Murshidabad">Murshidabad</asp:ListItem>
                           <asp:ListItem Value="Muzaffarnagar">Muzaffarnagar</asp:ListItem>
                           <asp:ListItem Value="Muzaffarpur">Muzaffarpur</asp:ListItem>
                           <asp:ListItem Value="Mysore">Mysore</asp:ListItem>
                           <asp:ListItem Value="Nadia">Nadia</asp:ListItem>
                           <asp:ListItem Value="Nagaon">Nagaon</asp:ListItem>
                           <asp:ListItem Value="Nagapattinam">Nagapattinam</asp:ListItem>
                           <asp:ListItem Value="Nagaur">Nagaur</asp:ListItem>
                           <asp:ListItem Value="Nagpur">Nagpur</asp:ListItem>
                           <asp:ListItem Value="Namakkal">Namakkal</asp:ListItem>
                           <asp:ListItem Value="Nanded">Nanded</asp:ListItem>
                           <asp:ListItem Value="Nashik">Nashik</asp:ListItem>
                           <asp:ListItem Value="Navsari">Navsari</asp:ListItem>
                           <asp:ListItem Value="Neemuch">Neemuch</asp:ListItem>
                           <asp:ListItem Value="Nellore">Nellore</asp:ListItem>
                           <asp:ListItem Value="Nilgiris">Nilgiris</asp:ListItem>
                           <asp:ListItem Value="Nizamabad">Nizamabad</asp:ListItem>
                           <asp:ListItem Value="Osmanabad">Osmanabad</asp:ListItem>
                           <asp:ListItem Value="Palakkad">Palakkad</asp:ListItem>
                           <asp:ListItem Value="Pali">Pali</asp:ListItem>
                           <asp:ListItem Value="Palwal">Palwal</asp:ListItem>
                           <asp:ListItem Value="Panipat">Panipat</asp:ListItem>
                           <asp:ListItem Value="Panna">Panna</asp:ListItem>
                           <asp:ListItem Value="Parbhani">Parbhani</asp:ListItem>
                           <asp:ListItem Value="Patan">Patan</asp:ListItem>
                           <asp:ListItem Value="Patna">Patna</asp:ListItem>
                           <asp:ListItem Value="Perambalur">Perambalur</asp:ListItem>
                           <asp:ListItem Value="Phek">Phek</asp:ListItem>
                           <asp:ListItem Value="Pilibhit">Pilibhit</asp:ListItem>
                           <asp:ListItem Value="Pithoragarh">Pithoragarh</asp:ListItem>
                           <asp:ListItem Value="Pudukkottai">Pudukkottai</asp:ListItem>
                           <asp:ListItem Value="Pulwama">Pulwama</asp:ListItem>
                           <asp:ListItem Value="Pune">Pune</asp:ListItem>
                           <asp:ListItem Value="Puri">Puri</asp:ListItem>
                           <asp:ListItem Value="Purnia">Purnia</asp:ListItem>
                           <asp:ListItem Value="Purulia">Purulia</asp:ListItem>
                           <asp:ListItem Value="Raichur">Raichur</asp:ListItem>
                           <asp:ListItem Value="Raipur">Raipur</asp:ListItem>
                           <asp:ListItem Value="Raisen">Raisen</asp:ListItem>
                           <asp:ListItem Value="Rajauri">Rajauri</asp:ListItem>
                           <asp:ListItem Value="Rajgarh">Rajgarh</asp:ListItem>
                           <asp:ListItem Value="Rajkot">Rajkot</asp:ListItem>
                           <asp:ListItem Value="Rajnandgaon">Rajnandgaon</asp:ListItem>
                           <asp:ListItem Value="Ramanathapuram">Ramanathapuram</asp:ListItem>
                           <asp:ListItem Value="Rampur">Rampur</asp:ListItem>
                           <asp:ListItem Value="Ranchi">Ranchi</asp:ListItem>
                           <asp:ListItem Value="Ratlam">Ratlam</asp:ListItem>
                           <asp:ListItem Value="Ratnagiri">Ratnagiri</asp:ListItem>
                           <asp:ListItem Value="Rewa">Rewa</asp:ListItem>
                           <asp:ListItem Value="Rewari">Rewari</asp:ListItem>
                           <asp:ListItem Value="Rohtak">Rohtak</asp:ListItem>
                           <asp:ListItem Value="Rupnagar">Rupnagar</asp:ListItem>
                           <asp:ListItem Value="Sagar">Sagar</asp:ListItem>
                           <asp:ListItem Value="Saharanpur">Saharanpur</asp:ListItem>
                           <asp:ListItem Value="Saharsa">Saharsa</asp:ListItem>
                           <asp:ListItem Value="Salem">Salem</asp:ListItem>
                           <asp:ListItem Value="Samastipur">Samastipur</asp:ListItem>
                           <asp:ListItem Value="Sambalpur">Sambalpur</asp:ListItem>
                           <asp:ListItem Value="Sangrur">Sangrur</asp:ListItem>
                           <asp:ListItem Value="Satara">Satara</asp:ListItem>
                           <asp:ListItem Value="Satna">Satna</asp:ListItem>
                           <asp:ListItem Value="Sawai Madhopur">Sawai Madhopur</asp:ListItem>
                           <asp:ListItem Value="Sehore">Sehore</asp:ListItem>
                           <asp:ListItem Value="Seoni">Seoni</asp:ListItem>
                           <asp:ListItem Value="Shahjahanpur">Shahjahanpur</asp:ListItem>
                           <asp:ListItem Value="Shajapur">Shajapur</asp:ListItem>
                           <asp:ListItem Value="Sheopur">Sheopur</asp:ListItem>
                           <asp:ListItem Value="Shimla">Shimla</asp:ListItem>
                           <asp:ListItem Value="Shivpuri">Shivpuri</asp:ListItem>
                           <asp:ListItem Value="Sibsagar">Sibsagar</asp:ListItem>
                           <asp:ListItem Value="Sikar">Sikar</asp:ListItem>
                           <asp:ListItem Value="Sirohi">Sirohi</asp:ListItem>
                           <asp:ListItem Value="Sirsa">Sirsa</asp:ListItem>
                           <asp:ListItem Value="Sitapur">Sitapur</asp:ListItem>
                           <asp:ListItem Value="Siwan">Siwan</asp:ListItem>
                           <asp:ListItem Value="Solapur">Solapur</asp:ListItem>
                           <asp:ListItem Value="Sonipat">Sonipat</asp:ListItem>
                           <asp:ListItem Value="Srikakulam">Srikakulam</asp:ListItem>
                           <asp:ListItem Value="Srinagar">Srinagar</asp:ListItem>
                           <asp:ListItem Value="Sultanpur">Sultanpur</asp:ListItem>
                           <asp:ListItem Value="Surat">Surat</asp:ListItem>
                           <asp:ListItem Value="Surendranagar">Surendranagar</asp:ListItem>
                           <asp:ListItem Value="Thanjavur">Thanjavur</asp:ListItem>
                           <asp:ListItem Value="Theni">Theni</asp:ListItem>
                           <asp:ListItem Value="Thiruvananthapuram">Thiruvananthapuram</asp:ListItem>
                           <asp:ListItem Value="Thoothukudi">Thoothukudi</asp:ListItem>
                           <asp:ListItem Value="Thrissur">Thrissur</asp:ListItem>
                           <asp:ListItem Value="Tiruchirappalli">Tiruchirappalli</asp:ListItem>
                           <asp:ListItem Value="Tirunelveli">Tirunelveli</asp:ListItem>
                           <asp:ListItem Value="Tirupur">Tirupur</asp:ListItem>
                           <asp:ListItem Value="Tiruvallur">Tiruvallur</asp:ListItem>
                           <asp:ListItem Value="Tiruvannamalai">Tiruvannamalai</asp:ListItem>
                           <asp:ListItem Value="Tiruvarur">Tiruvarur</asp:ListItem>
                           <asp:ListItem Value="Tonk">Tonk</asp:ListItem>
                           <asp:ListItem Value="Tumkur">Tumkur</asp:ListItem>
                           <asp:ListItem Value="Udaipur">Udaipur</asp:ListItem>
                           <asp:ListItem Value="Udhampur">Udhampur</asp:ListItem>
                           <asp:ListItem Value="Ujjain">Ujjain</asp:ListItem>
                           <asp:ListItem Value="Una">Una</asp:ListItem>
                           <asp:ListItem Value="Valsad">Valsad</asp:ListItem>
                           <asp:ListItem Value="Varanasi">Varanasi</asp:ListItem>
                           <asp:ListItem Value="Vellore">Vellore</asp:ListItem>
                           <asp:ListItem Value="Vidisha">Vidisha</asp:ListItem>
                           <asp:ListItem Value="Viluppuram">Viluppuram</asp:ListItem>
                           <asp:ListItem Value="Virudhunagar">Virudhunagar</asp:ListItem>
                           <asp:ListItem Value="Visakhapatnam">Visakhapatnam</asp:ListItem>
                           <asp:ListItem Value="Vizianagaram">Vizianagaram</asp:ListItem>
                           <asp:ListItem Value="Warangal">Warangal</asp:ListItem>
                           <asp:ListItem Value="Wokha">Wokha</asp:ListItem>
                           <asp:ListItem Value="Yanam">Yanam</asp:ListItem>
                           <asp:ListItem Value="Yavatmal">Yavatmal</asp:ListItem>
                           <asp:ListItem Value="Zunheboto">Zunheboto</asp:ListItem>
                           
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
                                   
                                        <div class="g-recaptcha" data-sitekey='6LfiUWcqAAAAABtK8HkbkY5bm2NAGuyMoml9mPCp' data-callback="recaptchaVerified" ></div>
                                    
                                </div>
                                <span class="Error-msg error" id="captchaError"  style="display: none; margin-top: -22px;">Verify captcha</span>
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

        $(document).ready(function () {
            $("#mySidenav a").click(function () {
                $("#mySidenav").css("width", "0");
            });
            $(".mobile-menu-icon").click(function(){
               
                $("#mySidenav").css("width", "260px");
              
            })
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
            function recaptchaVerified() {
    var errorMessage = document.getElementById('captchaError');
    errorMessage.style.display = 'none';  // Hide the error message
}
    function validateEnqPage() {
        var flag1 = window.Page_ClientValidate('val');

        var response = grecaptcha.getResponse();
                                var errorMessage = document.getElementById('captchaError');
                                
                                if (response.length === 0) {
                                    // alert('length ok');
                                    // reCAPTCHA not verified, show error message
                                    flag1 = false;
                                    errorMessage.style.display = 'block';  // Show the error message
                                    
                                } else {
                                    // reCAPTCHA verified, hide error message if it's showing
                                    errorMessage.style.display = 'none';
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
