<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Index.aspx.cs" Inherits="IndexV2" %>
<%@ Register Src="~/Includes/Navbar.ascx" TagName="UH1" TagPrefix="UH1" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Finzapp</title>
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
    <link rel="stylesheet" href="css-new/bannerslide.css">
    <link rel="stylesheet " href="css-new/indexv2.css">
    <script src="https://www.google.com/recaptcha/api.js" async defer></script>
    <style>
        .g-recaptcha {
            transform: scale(0.65);
            -webkit-transform: scale(0.77);
            transform-origin: 0 0;
            -webkit-transform-origin: 0 0;
        }

        .resend-btn {
            text-decoration: none;
        }

        .nopadbox .img-cont {
            width: 30px;
            margin-right: 18px;
        }

        .nopadbox h4 {
            font-size: 14px;
        }

        .nopadbox .img-cont img {
            width: 30px;
        }

        select {
            font-size: 14px;
        }
        .inner-sub{
            margin-top: 0px;
        }
    </style>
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
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
        <UH1:UH1 ID="header" runat="server" />

        <div class="top-section container-fluid ">
            <div class="banner-section  row">
                <div class="banner-part  col-xl-9 col-12 px-0">

                    <div class="slider">
                        <div class="item">
                            <img src="images-new/index/banner-img.jpg" />
                            <div class="banner-subtext banner-content">
                                <h1>Trusted loan solutions for </br>
                                    Home Loan, Term Loan, Loan against Property</h1>
                            </div>
                        </div>
                        <div class="item">

                            <img src="images-new/index/banner-img2.jpg" />
                            <div class="banner-subtext banner-content">
                                <h1>Expert advice, effortless loans</h1>
                            </div>
                        </div>
                        <div class="item">

                            <img src="images-new/index/banner-img3.jpg" />
                            <div class="banner-subtext banner-content">
                                <h1>Your financial goals, our expert care </h1>
                            </div>
                        </div>
                    </div>

                </div>

                <div class="form-part col-xl-5  px-0">
                    <div class="pt-3 form-box" id="apply-now">
                        <h2 class="form-title pb-3">Apply Now</h2>
                        <div class="col-lg-12 px-0 mb-35">
                            <div class="floating-label">
                                <asp:TextBox ID="TxtLoanAmount" MaxLength="10" onkeyup="keyup(this.id,'lblamount')" class="floating-input input1" runat="server"></asp:TextBox>
                                <%--<input type="text" class="floating-input input1" placeholder="">--%>

                                <label class="label1" style="font-size: 15px;">Loan Amount*</label>
                                <p class="f-letter mb-0">
                                    <asp:Label ID="lblamount" ClientIDMode="static" runat="server" Style="font-size: 14px;"></asp:Label>
                                </p>
                            </div>

                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ValidationGroup="Val" Display="Dynamic" ControlToValidate="TxtLoanAmount" ErrorMessage="Enter loan amount" CssClass="error"></asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="RegularFieldValidator1" runat="server" ControlToValidate="TxtLoanAmount" ValidationGroup="Val" ValidationExpression="^[1-9]\d*$" CssClass="error" ErrorMessage="Enter valid loan amount" Display="Dynamic"></asp:RegularExpressionValidator>
                            <asp:CustomValidator ID="CustomValidator1" runat="server" ValidationGroup="Val" ControlToValidate="TxtLoanAmount" ClientValidationFunction="validateloanamount" CssClass="error" ErrorMessage="Loan amount 20L above only available."></asp:CustomValidator>
                            <!-- <span class="error">Enter entity name</span>  -->
                        </div>
                        <div class="col-lg-12 px-0 mb-35">
                            <div class="floating-label">
                                <%-- <asp:TextBox ID="txtProduct" class="floating-input input1" runat="server"></asp:TextBox>--%>
                                <%--<input type="text" class="floating-input input1" placeholder="">--%>
                                <asp:DropDownList ID="ddlProduct" CssClass="floating-select" runat="server">
                                    <asp:ListItem Value="" disabled Selected>Select </asp:ListItem>

                                    <asp:ListItem Value="Home Loan">Home Loan</asp:ListItem>
                                    <asp:ListItem Value="Loan Against Property">Loan Against Property </asp:ListItem>
                                    <asp:ListItem Value="Bank Overdraft / Cash Credit ">Bank Overdraft / Cash Credit</asp:ListItem>
                                    <asp:ListItem Value="Term Loan">Term Loan</asp:ListItem>
                                </asp:DropDownList>
                                <label class="label1" style="font-size: 15px;">Loan Product*</label>
                            </div>
                            <span class="error">
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" InitialValue="" ValidationGroup="Val" Display="Dynamic" ControlToValidate="ddlProduct" ErrorMessage="Select product" CssClass="error"></asp:RequiredFieldValidator>
                            </span>
                            <!-- <span class="error">Enter entity name</span>  -->
                        </div>
                        <div class="row">
                            <div class="col-lg-6 mb-35">
                                <div class="floating-label">
                                    <%-- <input type="text" class="floating-input input1" placeholder="">--%>
                                    <asp:TextBox ID="txtfirstname" MaxLength="50" class="floating-input input1" runat="server"></asp:TextBox>
                                    <label class="label1 " style="font-size: 15px;">First Name*</label>
                                </div>
                                <span class="error">
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" Display="Dynamic" runat="server" ValidationGroup="Val" ControlToValidate="txtfirstname" ErrorMessage="Enter first name"></asp:RequiredFieldValidator>
                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtfirstname" ValidationGroup="Val"
                                        ValidationExpression="^[A-Za-z ]+(\.)?$" ErrorMessage="Enter vaild first name" Display="Dynamic"></asp:RegularExpressionValidator>

                                </span>
                            </div>
                            <div class="col-lg-6 mb-35">
                                <div class="floating-label">
                                    <%--<input type="text" class="floating-input input1" placeholder="">--%>
                                    <asp:TextBox ID="txtlastname" MaxLength="50" class="floating-input input1" runat="server"></asp:TextBox>

                                    <label class="label1 " style="font-size: 15px;">Last Name*</label>
                                </div>
                                <span class="error">
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ValidationGroup="Val" ControlToValidate="txtlastname" Display="Dynamic" ErrorMessage="Enter last name"></asp:RequiredFieldValidator>
                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txtlastname" ValidationGroup="Val"
                                        ValidationExpression="^[A-Za-z ]+(\.)?$" ErrorMessage="Enter vaild last name" Display="Dynamic"></asp:RegularExpressionValidator>

                                </span>
                            </div>
                        </div>
                        <div class="col-lg-12 px-0 pb-2 mb-4">
                            <div class="floating-label">

                                <asp:TextBox ID="txtnumber" class="floating-input input1" MaxLength="10" runat="server" placeholder=""></asp:TextBox>
                                <label class="label1 " style="font-size: 15px; top: -19px;">Mobile Number*</label>
                            </div>
                            <span class="error">
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" Display="Dynamic" ValidationGroup="Val" ControlToValidate="txtnumber" ErrorMessage="Enter mobile number"></asp:RequiredFieldValidator>
                                <asp:RegularExpressionValidator ID="regmobile" runat="server" ControlToValidate="txtnumber" ValidationGroup="Val"
                                    ValidationExpression="^(?![0-5])\d{10}$" ErrorMessage="Enter vaild mobile number" Display="Dynamic"></asp:RegularExpressionValidator>
                            </span>
                            <!-- <span class="error">Enter entity name</span>  -->
                        </div>
                        <div class="row">
                            <div class="col-lg-6 mb-35">

                                <div class="floating-label">
                                    <asp:TextBox ID="txtEmailId" runat="server" CssClass="floating-input" autocomplete="off"
                                        placeholder="" ClientIDMode="Static"></asp:TextBox>
                                    <label class="label1 " style="font-size: 15px; top: -19px;">Email *</label>
                                </div>

                                <span class="error">
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server"
                                        ValidationGroup="Val" Display="Dynamic" ControlToValidate="txtEmailId"
                                        ErrorMessage="Enter your email id">
                                    </asp:RequiredFieldValidator>
                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server"
                                        ValidationGroup="Val" Display="Dynamic" SetFocusOnError="true"
                                        ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                                        ControlToValidate="txtEmailId" ErrorMessage="Enter valid email id">
                                    </asp:RegularExpressionValidator>
                                </span>

                            </div>


                            <div class="col-lg-6 mb-35">
                                <div class="floating-label">
                                    <asp:DropDownList ID="ddlgender" CssClass="floating-select" runat="server">
                                        <asp:ListItem Value="" disabled Selected>Select</asp:ListItem>
                                        <asp:ListItem Value="Male">Male</asp:ListItem>
                                        <asp:ListItem Value="Female">Female</asp:ListItem>
                                    </asp:DropDownList>
                                    <label class="label1 " style="font-size: 15px;">Gender*</label>
                                </div>

                                <span class="error">
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator31" runat="server"
                                        ValidationGroup="Val" Display="Dynamic" InitialValue="" ControlToValidate="ddlgender"
                                        ErrorMessage="Select gender"></asp:RequiredFieldValidator>
                                </span>
                            </div>
                        </div>


                        <div class="row">
                            <div class="col-lg-6 mb-35">
                                <div class="floating-label">
                                    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                        <ContentTemplate>
                                            <asp:DropDownList ID="ddlstate" OnSelectedIndexChanged="ddlstate_SelectedIndexChanged" AutoPostBack="true" class="floating-select" runat="server">
                                                <asp:ListItem Value="">Select</asp:ListItem>
                                            </asp:DropDownList>
                                        </ContentTemplate>
                                        <Triggers>
                                            <asp:AsyncPostBackTrigger ControlID="ddlstate" EventName="SelectedIndexChanged" />
                                        </Triggers>

                                    </asp:UpdatePanel>
                                    <label class="label1 " style="font-size: 15px; top: -19px;">State</label>
                                </div>
                            </div>
                            <div class="col-lg-6 mb-35">
                                <div class="floating-label">
                                    <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                        <ContentTemplate>
                                            <asp:DropDownList ID="ddlCity" class="floating-select" runat="server">
                                                <asp:ListItem Value="">Select</asp:ListItem>
                                            </asp:DropDownList>
                                        </ContentTemplate>
                                        <Triggers>
                                            <asp:AsyncPostBackTrigger ControlID="ddlstate" EventName="SelectedIndexChanged" />
                                        </Triggers>

                                    </asp:UpdatePanel>
                                    <label class="label1" style="font-size: 15px; top: -19px;">City</label>
                                </div>
                            </div>

                        </div>
                        <asp:HiddenField ID="hdnoccupation" runat="server" />
                        <div class="col-lg-12 px-0 mb-4">
                            <div class="floating-label">

                                <asp:DropDownList ID="ddloccupation" class="floating-select" runat="server">
                                    <asp:ListItem Value="" disabled Selected>Select</asp:ListItem>
                                    <asp:ListItem Value="Salaried">Salaried</asp:ListItem>
                                    <asp:ListItem Value="Self Employed Professional">Self Employed Professional</asp:ListItem>
                                    <asp:ListItem Value="Self Employed Own Business">Self Employed Own Business</asp:ListItem>
                                </asp:DropDownList>

                                <label class="label1 " style="font-size: 15px;">Occupation*</label>
                            </div>
                            <span class="error">
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" InitialValue="" ValidationGroup="Val" Display="Dynamic" ControlToValidate="ddloccupation" ErrorMessage="Select occupation"></asp:RequiredFieldValidator>
                            </span>
                        </div>


                        <div>
                            <div class="g-recaptcha" data-sitekey='6LfiUWcqAAAAABtK8HkbkY5bm2NAGuyMoml9mPCp' data-callback="recaptchaVerified"></div>
                            <span class="Error-msg error" id="captchaError" style="display: none; margin-top: -11px;">Verify captcha</span>
                        </div>
                        <div class="btn-g">
                            <asp:Button
                                ID="btnSave"
                                runat="server"
                                Text="Submit"
                                class="fsubmit-btn" ValidationGroup="Val"
                                OnClick="btnSave_Click"
                                OnClientClick="if (validatePage()) { this.value='Please wait..'; } else { return false; }" />
                            <input type="button" id="bWait" class="fsubmit-btn ml-auto" value="Please wait ..." disabled="disabled" style="display: none" />

                            <asp:HiddenField ID="hdnOTP" runat="server" />
                        </div>
                    </div>
                </div>
            </div>
            <div class="whocanaply-section pt-4">
                <div class="whocanaply-container pb-5">
                    <div class="col-12 text-center pt-1">
                        <img src="images-new/index/whoapply-icon.png" class="aply-icon-img pb-2">
                        <h2 class="whoaply-title">Who can  Apply</h2>
                    </div>
                    <hr class="dots-line">
                    <div class=" apply-list-group">
                        <div class="py-2 aply-listbox listbox1">
                            <p class="loang-title">Salaried Professional</p>
                            <div class="">
                                <ul class="customli">
                                    <li>Private Sector Employee</li>
                                    <li>Public Sector Employee</li>
                                    <!-- <li>Public Ltd Companies</li>
                                    <li>Private Ltd Companies</li> -->
                                    <li>Partnership Firm Employee</li>
                                </ul>
                            </div>
                        </div>
                        <div class="vline vline1"></div>
                        <div class="py-2 aply-listbox listbox2">
                            <p class="loang-title">Self Employed Professionals</p>
                            <ul class="customli">
                                <li>Architects</li>
                                <li>Doctors</li>
                                <li>Chartered Accountants</li>
                                <li>Tax Consultant</li>
                                <li>Engineering Consultants</li>
                                <li>Lawyers</li>
                                <li>Others</li>
                            </ul>
                        </div>
                        <div class="vline vline2"></div>
                        <div class="py-2 aply-listbox listbox3">
                            <p class="loang-title">Self Employed - Own Business</p>
                            <ul class="customli">
                                <li>Distributors</li>
                                <li>Traders</li>
                                <li>Wholesaler</li>
                                <li>Manufacturers</li>
                                <li>Service Providers</li>
                                <li>Retailers</li>
                            </ul>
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
                                                    • KYC documents </br>
                                           • Financial Documents </br>
                                            • Property Documents                                       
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
                            <p>Low Interest Rates</p>
                        </div>
                        <div class="features-list p-3">
                            <div class="icon-box">
                                <img src="images-new/index/fast-processing.svg">
                            </div>
                            <p>Fast Processing</p>
                        </div>
                        <div class="features-list p-3">
                            <div class="icon-box">
                                <img src="images-new/index/doorstepservice.svg">
                            </div>
                            <p>Doorstep Services</p>
                        </div>
                        <div class="features-list p-3">
                            <div class="icon-box">
                                <img src="images-new/index/paperwork.svg">
                            </div>
                            <p>Minimal Paperwork</p>
                        </div>
                        <div class="features-list p-3">
                            <div class="icon-box">
                                <img src="images-new/index/fillter.svg">
                            </div>
                            <p>Personalized Approach</p>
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
                                <a href="tel:+91 90430 33604">+91 90430 33604
                                    <img src="images-new/index/call-icon.svg"></a>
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
                <div class="col-lg-4 col-md-6 text-md-left text-center">
                    <span>©</span>
                    <script type="text/javascript">
                        var today = new Date()
                        var year = today.getFullYear()
                        document.write(year)
                    </script>
                    Panobiz Business Technologies Pvt. Ltd.
                </div>
                <div class="col-lg-4 col-md-3 text-center py-sm-0 py-1">
                    <a href="#" class="text-decoration-none disclaimer-text" data-toggle="modal" data-target="#disclaimerModal">Disclaimer | Privacy</a>
                </div>
                <div class="col-lg-4 col-md-3 text-md-right text-center">
                    <a href="http://duffldigital.com/" target="_blank" class="text-uppercase">Duffl
                    Digital</a>
                </div>
            </div>
        </footer>


        <div id="otpbox" class="overlay-popup-bg " runat="server">
            <div class="popup otpbox">

                <div class="content  my-30">
                    <h1 class="text-center mb-2 otp-title">OTP Verification</h1>
                    <h3 class="text-center mb-4">Enter the OTP sent to your mobile number</h3>
                    <div class="otp-inputs mb-3 d-flex justify-content-center align-items-center">
                        <asp:TextBox ID="txtotp1" MaxLength="1" class="otp-input" runat="server"></asp:TextBox>
                        <asp:TextBox ID="txtotp2" MaxLength="1" class="otp-input" runat="server"></asp:TextBox>
                        <asp:TextBox ID="txtotp3" MaxLength="1" class="otp-input" runat="server"></asp:TextBox>
                        <asp:TextBox ID="txtotp4" MaxLength="1" class="otp-input" runat="server"></asp:TextBox>
                        <%--<input type="text" maxlength="1" class="otp-input" id="otp1" autofocus>
                        <input type="text" maxlength="1" class="otp-input" id="otp2">
                        <input type="text" maxlength="1" class="otp-input" id="otp3">
                        <input type="text" maxlength="1" class="otp-input" id="otp4">--%>
                    </div>
                    <!-- Custom Validator -->

                    <asp:UpdatePanel ID="UpdatePanel3" runat="server" UpdateMode="Conditional">
                        <ContentTemplate>
                            <asp:Label ID="lblTimer" runat="server" Style="display: none" Text=""></asp:Label>
                            <asp:Label ID="lblmsgerror" ForeColor="Red" runat="server" Text=""></asp:Label>
                            <asp:Timer ID="Timer1" runat="server" Interval="1000" OnTick="Timer1_Tick"></asp:Timer>
                            <div class="text-center" id="resend" style="display: none" runat="server">
                                <p class="resend-text mb-0">
                                    Didn't Received?
            <asp:LinkButton ID="BtnResend" class="resend-btn" OnClick="BtnResend_Click" runat="server">Resend</asp:LinkButton>
                                    <%-- <input type="submit" value="Resend" class="resend-btn">--%>
                                </p>
                            </div>

                            <div class="text-center mt-2">
                                <asp:Button ID="btnOTPVerify" runat="server" class="submit-btn " OnClick="btnOTPVerify_Click" Text="Verify" OnClientClick="if (validatePage1()) { this.value='Please wait..'; } else { return false; }" />
                                <input type="button" id="bWait1" class="submit-btn " value="Please wait ..." disabled="disabled" style="display: none" />


                            </div>

                        </ContentTemplate>
                        <Triggers>
                            <asp:AsyncPostBackTrigger ControlID="Timer1" EventName="Tick" />
                            <asp:PostBackTrigger ControlID="BtnResend" />
                            <asp:AsyncPostBackTrigger ControlID="btnOTPVerify" EventName="Click" />
                        </Triggers>
                    </asp:UpdatePanel>


                </div>
            </div>
        </div>

        <div class="modal fade" id="disclaimerModal" tabindex="-1" aria-labelledby="disclaimerModalLabel"
            aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header border-0 pb-0">
                        <h5 class="modal-title w-100 text-center" id="disclaimerModalLabel">Disclaimer</h5>
                        <button type="button" class="btn-close btn-sm small p-0 border-0 bg-transparent outline-0" data-dismiss="modal">X</button>
                    </div>
                    <span class="aboutUsHead-line ml-0"
                        style="margin: auto !important; height: 1px; width: 50px;"></span>
                    <div class="modal-body text-center mb-3">
                        <p>
                            All the information on this website - http://www.finzapp.com/ - is published in good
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
        <script src="js-new/jquery.min.js"></script>
        <script src="js-new/popper.min.js"></script>
        <script src="js-new/bootstrap.min.js"></script>
        <script src="js-new/aos.js"></script>
        <script src="js-new/jquery.js"></script>
        <script src="https://finzapp.com/new-version/js/bootstrap.min.js"></script>
        <script src="js-new/slick.min.js"></script>
        <script>  AOS.init();</script>
        <script>
            AOS.init({ once: true });
            $('.slider').slick({
                draggable: true,
                arrows: false,
                dots: true,
                fade: true,
                speed: 900,
                autoplay: true,
                infinite: true,
                cssEase: 'linear',

            })
        </script>
        <script>
            //   $('.floating-label .input1').focus(function () {
            //         $('.label1').addClass('active');
            //     }).blur(function () {
            //         $('.label1').removeClass('active');
            //     });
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
            function validatePage() {
                var flag = window.Page_ClientValidate('Val');
                var response = grecaptcha.getResponse();
                var errorMessage = document.getElementById('captchaError');

                if (response.length === 0) {
                    flag = false;
                    errorMessage.style.display = 'block';
                } else {
                    errorMessage.style.display = 'none';
                }

                var validamount = validateloanamount();

                flag = flag && validamount;

                return flag;
            }

            function validateloanamount(sender, args) {
                var inputval = document.getElementById('<%= TxtLoanAmount.ClientID %>').value;

                if (inputval != 0)
                {
                    if (inputval >= 2000000)
                    {
                        args.IsValid = true;
                    } else {
                        args.IsValid = false;
                    }
                }
                return args.IsValid;
            }
        </script>







        <script type="text/javascript">
            function validatePage1() {
                var isValid = true;

                // Get values from the OTP input fields
                var otp1 = document.getElementById('<%= txtotp1.ClientID %>').value;
                var otp2 = document.getElementById('<%= txtotp2.ClientID %>').value;
                var otp3 = document.getElementById('<%= txtotp3.ClientID %>').value;
                var otp4 = document.getElementById('<%= txtotp4.ClientID %>').value;

                // Get the error message label
                var lblMessage = document.getElementById('<%= lblmsgerror.ClientID %>');

                // Validation to check if any field is empty
                if (otp1 === "" || otp2 === "" || otp3 === "" || otp4 === "") {
                    isValid = false;
                    alert("Enter OTP.");
                    __doPostBack('<%= UpdatePanel3.ClientID %>', '');
                } else {
                    lblMessage.innerText = "";
                }
                return isValid;
            }
        </script>
        <script>
            function keyup(txtID, lblID) {
                if (lblID == "lblamount") {
                    $("#lblamount").text("");

                }
                var txtamt = $("#" + txtID).val();
                // alert(txtamt);
                if (txtamt != '') {
                    $.ajax({
                        type: "POST",
                        url: "Amtwordconversion.aspx/AmttowordConversion",
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        data: '{stAmt: "' + txtamt + '" }',
                        success: function (data) {
                            $("#" + lblID).text(data.d);
                        },
                        error: (xhr) => {
                            var responseText = jQuery.parseJSON(xhr.responseText);
                            alert(responseText.Message);
                        }
                    });
                }
                else {
                    $("#" + lblID).text("");
                }
            }

        </script>




        <script type="text/javascript">

            function validatespecialcharctore(e) {
                var keyCode = e.keyCode || e.which;
                var emailReg = /^[a-zA-Z0-9_\s.]+$/;
                var isValid = emailReg.test(String.fromCharCode(keyCode));
                return isValid;
            }

            function validateNumber(event) {

                var key = window.event ? event.keyCode : event.which;


                if (key < 48 || key > 57) {
                    return false;
                }
                else return true;
            };
            function validateName(e) {
                var keyCode = e.keyCode || e.which;
                var emailReg = /^[a-zA-Z\s.]+$/;
                var isValid = emailReg.test(String.fromCharCode(keyCode));
                return isValid;
            }
            function validateAddress(e) {
                var keyCode = e.keyCode || e.which;
                var emailReg = /^[a-zA-Z\s,'-]+$/;
                var isValid = emailReg.test(String.fromCharCode(keyCode));
                return isValid;
            }



            $(function () {


                $('[id^=txtfirstname]').keypress(validateName);
                $('[id^=txtlastname]').keypress(validateName);
                $('[id^=txtnumber]').keypress(validateNumber);
                $('[id^=TxtLoanAmount]').keypress(validateNumber);




                $('#btnSave').on('click', function (e) {
                    /*  $("#btnsubmit").val("submit");*/
                    return true;
                });
            });


            $(function () {



                $('[id^=txtotp1]').keypress(validateNumber);
                $('[id^=txtotp2]').keypress(validateNumber);
                $('[id^=txtotp3]').keypress(validateNumber);
                $('[id^=txtotp4]').keypress(validateNumber);





                $('#btnOTPVerify').on('click', function (e) {
                    /*  $("#btnsubmit").val("submit");*/
                    return true;
                });
            });
        </script>





        <script>
            $(document).ready(function () {
                // Move focus to next input on entering a digit
                $(".otp-input").on("input", function () {
                    const currentInput = $(this);
                    const nextInput = currentInput.next('.otp-input');

                    if (currentInput.val().length === 1 && nextInput.length) {
                        nextInput.focus();
                    }
                });

                // Move focus to previous input on pressing backspace
                $(".otp-input").on("keydown", function (e) {
                    const currentInput = $(this);
                    const prevInput = currentInput.prev('.otp-input');

                    if (e.key === "Backspace" && currentInput.val() === "" && prevInput.length) {
                        prevInput.focus();
                    }
                });

                // Handle paste event for 4 digits
                $(".otp-input").on("paste", function (e) {
                    var clipboardData = e.originalEvent.clipboardData.getData('text');
                    if (clipboardData.length === 4 && /^\d+$/.test(clipboardData)) {
                        // Split pasted data into the individual inputs
                        $(".otp-input").each(function (index) {
                            $(this).val(clipboardData[index]);
                        });
                    }
                });

                // Prevent any non-digit characters from being entered
                $(".otp-input").on("keypress", function (e) {
                    if (!/\d/.test(e.key)) {
                        e.preventDefault();
                    }
                });
            });
        </script>
    </form>
</body>
</html>
