<%@ Page Language="C#" AutoEventWireup="true" EnableEventValidation="false" CodeFile="referralpartner-new.aspx.cs" Inherits="referralpartner_new" %>

<%@ Register Src="~/Includes/Navbar.ascx" TagName="UH1" TagPrefix="UH1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Referral Partner -  Finzapp</title>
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
    <link rel="canonical" href="https://finzapp.com/connectors.aspx" />

    <!-- CSS FILES -->
    <link rel="stylesheet" href="css-new/font-awesome.min.css">
    <link rel="stylesheet" href="css-new/bootstrap-v5.min.css">
    <link rel="stylesheet" href="css-new/aos.css">
    <link rel="stylesheet" href="css-new/style.css">
    <link rel="stylesheet" href="css-new/animate.min.css">

    <link rel="stylesheet" href="css-new/new.css">
    <link rel="stylesheet" href="css-new/menu.css" />
    <link rel="stylesheet" href="css-new/mobile-menu.css">
    <link rel="stylesheet" href="css-new/referralpartner.css">

    <script src="https://www.google.com/recaptcha/api.js" async defer></script>
    <style>
        .g-recaptcha {
            transform: scale(0.65);
            -webkit-transform: scale(0.77);
            transform-origin: 0 0;
            -webkit-transform-origin: 0 0;
        }

        .btn-close:focus, .btn-close:hover {
            outline: 0;
            box-shadow: none;
        }

        .po-arrow-icon {
            color: #000;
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

        .menu-list {
            position: relative;
        }

        .g-recaptcha {
            transform: scale(0.65);
            -webkit-transform: scale(0.77);
            transform-origin: 0 0;
            -webkit-transform-origin: 0 0;
        }

        @media (max-width:600px) {
            .content-group {
                min-height: calc(100vh - 125px);
            }
        }

        .dropdown-menu {
            width: max-content;
           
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
    <script src="https://www.google.com/recaptcha/api.js" async defer></script>

</head>

<body style="overflow-x: hidden;">
    <form id="form1" runat="server">

        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

        <UH1:UH1 ID="header" runat="server" />

        <div class="content-section overflow-hidden">
            <div class="content-group">
                <div class="row position-relative ">
                    <div class="col-lg-7   left-section ps-md-5 pt-md-4 pt-5 pb-lg-5 pb-3">
                        <div class="connectors-section pt-md-5 text-start">
                            <h2 class="main-h2-title pt-md-4 px-md-0 px-3 ">Enroll Now as our Referral Partner / Associate</h2>
                            <p class="pt-2 pe-md-5 px-md-0 px-3 text-start  mt-md-5 mt-4 mb-5">
                                Our sales team will work on the lead you pass on and facilitate the loan from our lending partners for all deserving cases that are in line with the policies of our lending partners. Once you give us the lead you can be rest assured that our team will work on that lead and keep you constantly updated on the progress. Post disbursement the connector payout will be released to you promptly within 30 days of the disbursement and in many cases even within 15 days.
                            </p>
                            <div id="leftsideform" runat="server" style="display: block">
                                <div class="form-link text-start ps-md-0 ps-3" id="form-link">
                                    <a href="#" class="btn btn-dark btn-sm " id="referlead">Refer a lead</a>
                                    <img src="images-new/arrow2.svg" class="mx-3">
                                    <a id="enrollbtn" class="btn btn-dark btn-sm">Enroll</a>
                                </div>
                            </div>
                        </div>
                    </div>



                    <div class="col-lg-5 ps-lg-0  " style="background-image: url('images-new/referralpartnerimg.jpg'); background-repeat: no-repeat; background-size: cover;">
                        <div class="col-lg-10 col-md-10 col-11 align-self-center pt-5 pb-5 mx-auto" runat="server" id="referralform" style="display: none;">
                            <div class="form-section frm-left-s connectors-sec ">
                                <div class="form-title pb-lg-0 pb-2">
                                    <h4 class="frm-title-h4 mb-4">Refer a Lead</h4>
                                    <div id="form2" runat="server">
                                        <div class="form-blog row">
                                            <div class="col-lg-12 col-md-6 px-lg-0 px-2  mb-30">
                                                <div class="floating-label">
                                                    <asp:TextBox ID="txtname" runat="server" MaxLength="80" class="floating-input text-capitalize" autocomplete="off" placeholder=" "></asp:TextBox>
                                                    <label>Lead First Name <span class="req">*</span></label>
                                                </div>
                                                <span class="error">
                                                    <asp:RequiredFieldValidator Display="Dynamic" ID="RequiredFieldValidator1" ControlToValidate="txtname" runat="server" ValidationGroup="val" ErrorMessage="Enter lead first name"></asp:RequiredFieldValidator>
                                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator4"
                                                        Display="Dynamic" runat="server" ValidationGroup="val"
                                                        SetFocusOnError="true" ControlToValidate="txtname"
                                                        ErrorMessage="Enter valid lead first name"
                                                        ValidationExpression="^[a-zA-Z.\s]{3,50}">
                                                    </asp:RegularExpressionValidator>
                                                </span>
                                            </div>
                                            <div class="col-lg-12 col-md-6 px-lg-0 px-2  mb-30">
                                                <div class="floating-label">
                                                    <asp:TextBox ID="txtlastname" MaxLength="80" CssClass="floating-input text-capitalize" autocomplete="off" placeholder=" " runat="server"></asp:TextBox>
                                                    <label>Lead Last Name <span class="req">*</span></label>
                                                </div>
                                                <span class="error">
                                                    <asp:RequiredFieldValidator Display="Dynamic" ID="RequiredFieldValidator2" ControlToValidate="txtlastname" runat="server" ValidationGroup="val" ErrorMessage="Enter lead last name"></asp:RequiredFieldValidator>
                                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator1"
                                                        Display="Dynamic" runat="server" ValidationGroup="val"
                                                        SetFocusOnError="true" ControlToValidate="txtlastname"
                                                        ErrorMessage="Enter valid lead last name"
                                                        ValidationExpression="^[A-Za-z ]+(\.)?$">
                                                    </asp:RegularExpressionValidator>


                                                </span>
                                            </div>
                                            <div class="col-lg-12 col-md-6 px-lg-0 px-2  mb-30">
                                                <div class="floating-label">
                                                    <asp:TextBox ID="txtmobileno" MaxLength="10" CssClass="floating-input text-capitalize" autocomplete="off" placeholder=" " runat="server"></asp:TextBox>
                                                    <label>Lead Mobile No <span class="req">*</span></label>
                                                </div>
                                                <span class="error">
                                                    <asp:RequiredFieldValidator Display="Dynamic" ID="RequiredFieldValidator3" ControlToValidate="txtmobileno" runat="server" ValidationGroup="val" ErrorMessage="Enter mobile number"></asp:RequiredFieldValidator>
                                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator7"
                                                        Display="Dynamic" runat="server" ValidationGroup="val"
                                                        SetFocusOnError="true" ControlToValidate="txtMobileNo"
                                                        ErrorMessage="Enter valid mobile number"
                                                        ValidationExpression="^(?![0-5])\d{10}$">
                                                    </asp:RegularExpressionValidator>
                                                </span>
                                            </div>
                                            <asp:UpdatePanel ID="UpdatePanel6" style="width: 100;" class="px-0" runat="server">
                                                <ContentTemplate>
                                                    <div class="col-lg-12 col-md-6 px-lg-0 px-2  mb-30">
                                                        <div class="floating-label">
                                                            <div>
                                                                <asp:DropDownList ID="ddlstate" class="floating-input" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlstate_SelectedIndexChanged">
                                                                    <asp:ListItem Selected="True" Value="">Select State</asp:ListItem>
                                                                    <asp:ListItem Value="MH">Maharashtra</asp:ListItem>
                                                                    <asp:ListItem Value="TN">Tamil Nadu</asp:ListItem>
                                                                </asp:DropDownList>

                                                            </div>
                                                            <label style="top: -18px;">Lead State <span class="req">*</span></label>
                                                        </div>
                                                        <span class="error ">
                                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" ControlToValidate="ddlstate" InitialValue="" runat="server" ValidationGroup="val" ErrorMessage="Select State"></asp:RequiredFieldValidator>
                                                        </span>
                                                    </div>
                                                </ContentTemplate>
                                                <Triggers>
                                                    <asp:AsyncPostBackTrigger ControlID="ddlstate" EventName="SelectedIndexChanged" />
                                                </Triggers>
                                            </asp:UpdatePanel>
                                            <asp:UpdatePanel ID="UpdatePanel5" class="px-0" style="max-width: 100;" runat="server">
                                                <ContentTemplate>
                                                    <div class="col-lg-12 col-md-6 px-lg-0 px-2  pl-md-2 mb-30">
                                                        <div class="floating-label">
                                                            <div>
                                                                <asp:DropDownList ID="ddlcity" class="floating-input" runat="server">
                                                                    <asp:ListItem Selected="True" Value="">Select city </asp:ListItem>

                                                                </asp:DropDownList>
                                                            </div>
                                                            <label style="top: -18px;">Lead City<sup class="req">*</sup></label>
                                                        </div>
                                                        <span class="error ">
                                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator5" ControlToValidate="ddlcity" InitialValue="" runat="server" ValidationGroup="val" ErrorMessage="Select State"></asp:RequiredFieldValidator>
                                                        </span>
                                                    </div>
                                                </ContentTemplate>
                                                <Triggers>
                                                    <asp:AsyncPostBackTrigger ControlID="ddlstate" EventName="SelectedIndexChanged" />
                                                </Triggers>
                                            </asp:UpdatePanel>

                                            <div class="col-lg-12 col-md-6 px-lg-0 px-2  pl-md-2 mb-30">
                                                <div class="floating-label">
                                                    <div>
                                                        <asp:DropDownList ID="ddlproduct" class="floating-input" runat="server">
                                                            <asp:ListItem Value="" disabled Selected>Select </asp:ListItem>

                                                            <asp:ListItem Value="Home Loan">Home Loan</asp:ListItem>
                                                            <asp:ListItem Value="Loan Against Property">Loan Against Property </asp:ListItem>
                                                            <asp:ListItem Value="Bank Overdraft / Cash Credit ">Bank Overdraft / Cash Credit</asp:ListItem>
                                                            <asp:ListItem Value="Term Loan">Term Loan</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </div>
                                                    <label style="top: -18px;">Lead Prdouct<sup class="req">*</sup></label>
                                                </div>


                                                <span class="error ">
                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator6" ControlToValidate="ddlproduct" InitialValue="" runat="server" ValidationGroup="val" ErrorMessage="Select State"></asp:RequiredFieldValidator>
                                                </span>
                                            </div>
                                            <div class="col-lg-12 col-md-6 px-lg-0 px-2 mb-4">
                                                <div class="floating-label">
                                                    <asp:TextBox ID="txtamount" MaxLength="10" onkeyup="keyup(this.id,'lblamount')" CssClass="floating-input text-capitalize" autocomplete="off" placeholder=" " runat="server"></asp:TextBox>
                                                    <label>Lead Amount <span class="req">*</span></label>
                                                    <div class="">
                                                        <asp:Label ID="lblamount" ClientIDMode="static" runat="server" Style="font-size: 13px; line-height: 15px;"></asp:Label>
                                                    </div>

                                                </div>


                                                <span class="error">
                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator7" ControlToValidate="txtamount" runat="server" ValidationGroup="val" ErrorMessage="Enter lead amount" Display="Dynamic"></asp:RequiredFieldValidator>
                                                    <asp:RegularExpressionValidator ID="RegularFieldValidator1" runat="server" ControlToValidate="txtamount" ValidationGroup="val" ValidationExpression="^(?:[1-9]\d{4,})$" ErrorMessage="Enter valid lead amount (minimum 10,000) only numbers" Display="Dynamic"></asp:RegularExpressionValidator>


                                                </span>
                                            </div>
                                            <div class="col-lg-0 col-md-6"></div>
                                            <div class="col-lg-12 col-md-6 px-0 mb-30">
                                                <div class="floating-label d-lg-flex ">
                                                    <lable>Can we refer your name to the client</lable>
                                                    <div class="d-lg-flex align-items-center justify-content-between ms-md-4">
                                                        <div class="me-2">
                                                            <input id="radio1yes" runat="server" class="radio-custom" name="radio-group" type="radio" checked>
                                                            <label for="radio-1" class="radio-custom-label">Yes</label>
                                                        </div>
                                                        <div>
                                                            <input id="radio2no" runat="server" class="radio-custom" name="radio-group" type="radio">
                                                            <label for="radio-2" class="radio-custom-label">No</label>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-lg-12 col-md-6">
                                                <div>
                                                    <div class="g-recaptcha" data-sitekey='6LfiUWcqAAAAABtK8HkbkY5bm2NAGuyMoml9mPCp' data-callback="form1CaptchaCallback"></div>
                                                    <span class="Error-msg error" id="captchaError" style="display: none; margin-top: -11px;">Verify captcha</span>
                                                </div>
                                            </div>

                                            <div class="d-lg-flex align-items-center justify-content-between mt-1">
                                                <div>
                                                    <asp:Button ID="btnsubmitlead" runat="server" OnClick="btnsubmitlead_Click" ValidationGroup="val" OnClientClick="if (validatePage()) { this.value='Please wait..'; this.style.display='none'; document.getElementById('bWait').style.display = ''; } else { return false; }" class="btn btn-dark submitbtn rounded rounded-0" value="Submit" Text="Submit" />
                                                    <button type="button" style="display: none" id="bWait" class="btn btn-dark submitbtn rounded rounded-0">Please wait</button>
                                                </div>
                                                <div>
                                                    <div class="terms-txt pt-lg-0 pt-4 ">*Terms & Conditions Apply</div>
                                                    <div class="terms-txt ">*On Loans Disbursed Through Us</div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-lg-10 col-md-10 col-11 align-self-center pt-5 pb-5 mx-auto" runat="server" id="enrollform" style="display: none;">
                            <div class="form-section frm-left-s connectors-sec ">
                                <div class="form-title pb-lg-0 pb-2">
                                    <h4 class="frm-title-h4 mb-4">Register as our Referral Partners</h4>
                                    <div id="form3">
                                        <div class="form-blog row">
                                            <div class="col-lg-12 col-md-6 px-lg-0 px-2 mb-30">
                                                <div class="floating-label">
                                                    <asp:TextBox ID="txtnamenew" MaxLength="80" CssClass="floating-input text-capitalize" autocomplete="off" placeholder=" " runat="server"></asp:TextBox>
                                                    <label>Name <span class="req">*</span></label>
                                                </div>
                                                <span class="error">
                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator9"
                                                        SetFocusOnError="true" runat="server"
                                                        ErrorMessage="Enter name"
                                                        Display="Dynamic" ControlToValidate="txtnamenew"
                                                        ValidationGroup="newval">
                                                    </asp:RequiredFieldValidator>
                                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator2"
                                                        Display="Dynamic" runat="server" ValidationGroup="neval"
                                                        SetFocusOnError="true" ControlToValidate="txtnamenew"
                                                        ErrorMessage="Enter valid name"
                                                        ValidationExpression="^[a-zA-Z.\s]{3,50}">
                                                    </asp:RegularExpressionValidator>
                                                </span>
                                            </div>
                                            <div class="col-lg-12 col-md-6 px-lg-0 px-2 pr-md-2 mb-30">
                                                <div class="floating-label">
                                                    <div id="UpdatePanel1">
                                                        <asp:DropDownList ID="ddlgender" class="floating-input" runat="server">
                                                            <asp:ListItem Value="" disabled Selected>Select</asp:ListItem>
                                                            <asp:ListItem Value="Male">Male</asp:ListItem>
                                                            <asp:ListItem Value="Female">Female</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </div>
                                                    <label style="top: -18px;">Gender <span class="req">*</span></label>
                                                </div>
                                                <span class="error ">
                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator31" runat="server"
                                                        ValidationGroup="newval" Display="Dynamic" InitialValue="" ControlToValidate="ddlgender"
                                                        ErrorMessage="Select gender"></asp:RequiredFieldValidator>
                                                </span>
                                            </div>
                                            <div class="col-lg-12 col-md-6 px-lg-0 px-2 mb-30">
                                                <div class="floating-label">

                                                    <asp:TextBox ID="txtnumbernew" class="floating-input text-capitalize" MaxLength="10" runat="server" placeholder=""></asp:TextBox>
                                                    <label>Mobile No <span class="req">*</span></label>
                                                </div>
                                                <span class="error">
                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" Display="Dynamic" ValidationGroup="newval" ControlToValidate="txtnumbernew" ErrorMessage="Enter mobile number"></asp:RequiredFieldValidator>
                                                    <asp:RegularExpressionValidator ID="regmobile" runat="server" ControlToValidate="txtnumbernew" ValidationGroup="newval"
                                                        ValidationExpression="^(?![0-5])\d{10}$" ErrorMessage="Enter vaild mobile number" Display="Dynamic"></asp:RegularExpressionValidator>

                                                </span>
                                            </div>
                                            <div class="col-lg-12 col-md-6 px-lg-0 px-2 mb-30">
                                                <div class="floating-label">
                                                    <asp:TextBox ID="txtEmailIdnew" runat="server" class="floating-input " autocomplete="off"
                                                        placeholder="" ClientIDMode="Static"></asp:TextBox>
                                                    <label>Email Id<span class="req">*</span></label>
                                                </div>
                                                <span class="error">
                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server"
                                                        ValidationGroup="newval" Display="Dynamic" ControlToValidate="txtEmailIdnew"
                                                        ErrorMessage="Enter email id">
                                                    </asp:RequiredFieldValidator>
                                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server"
                                                        ValidationGroup="newval" Display="Dynamic" SetFocusOnError="true"
                                                        ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                                                        ControlToValidate="txtEmailIdnew" ErrorMessage="Enter valid email id">
                                                    </asp:RegularExpressionValidator>
                                                </span>
                                            </div>

                                            <asp:UpdatePanel ID="UpdatePanel3" runat="server" class="col-lg-12 col-md-6 px-lg-0 px-2 pr-md-2 mb-30">
                                                <ContentTemplate>
                                                    <div class="col-12 px-0">
                                                        <div class="floating-label">
                                                            <div id="UpdatePanel1">
                                                                <asp:DropDownList ID="ddlstatenew" OnSelectedIndexChanged="ddlstatenew_SelectedIndexChanged" AutoPostBack="true" class="floating-input" runat="server">
                                                                    <asp:ListItem Value="">Select</asp:ListItem>
                                                                </asp:DropDownList>
                                                            </div>
                                                            <label style="top: -18px;">State <span class="req">*</span></label>
                                                        </div>
                                                        <span class="error ">
                                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator11" runat="server" Display="Dynamic" ValidationGroup="newval" InitialValue="" ControlToValidate="ddlstatenew" ErrorMessage="Select state"></asp:RequiredFieldValidator>

                                                        </span>
                                                    </div>
                                                </ContentTemplate>
                                                <Triggers>
                                                    <asp:AsyncPostBackTrigger ControlID="ddlstatenew" EventName="SelectedIndexChanged" />
                                                </Triggers>
                                            </asp:UpdatePanel>


                                            <asp:UpdatePanel ID="UpdatePanel4" runat="server" class="col-lg-12 col-md-6 px-lg-0 px-2 pl-md-2 mb-30">
                                                <ContentTemplate>
                                                    <div class="col-12 px-0">
                                                        <div class="floating-label">
                                                            <div>
                                                                <asp:DropDownList ID="ddlcitynew" class="floating-select" runat="server">
                                                                    <asp:ListItem Value="">Select</asp:ListItem>
                                                                </asp:DropDownList>
                                                            </div>
                                                            <label style="top: -18px;">City<sup class="req">*</sup></label>
                                                        </div>
                                                        <span class="error ">
                                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator12" runat="server" Display="Dynamic" ValidationGroup="newval" InitialValue="" ControlToValidate="ddlcitynew" ErrorMessage="Select city"></asp:RequiredFieldValidator>
                                                        </span>
                                                    </div>
                                                </ContentTemplate>
                                                <Triggers>
                                                    <asp:AsyncPostBackTrigger ControlID="ddlstate" EventName="SelectedIndexChanged" />
                                                </Triggers>
                                            </asp:UpdatePanel>

                                            <div>
                                                <div>
                                                    <div class="g-recaptcha " data-sitekey='6LfiUWcqAAAAABtK8HkbkY5bm2NAGuyMoml9mPCp' data-callback="form2CaptchaCallback"></div>
                                                    <span class="Error-msg error" id="captchaError1" style="display: none; margin-top: -11px;">Verify captcha</span>
                                                </div>
                                            </div>

                                            <div class=" mt-2">
                                                <div>
                                                    <asp:Button
                                                        ID="btnSave1"
                                                        runat="server"
                                                        Text="Submit"
                                                        class="btn btn-dark submitbtn rounded rounded-0"
                                                        ValidationGroup="newval"
                                                        OnClick="btnSave1_Click"
                                                        OnClientClick="if (validatePage1()) { 
        this.value='Please wait..'; 
        this.style.display='none'; 
        document.getElementById('bWait2').style.display = ''; 
        return true; 
    } else { 
        return false; 
    }" />
                                                    <input type="button" id="bWait2" class="btn btn-dark submitbtn rounded rounded-0"
                                                        value="Please wait ..."
                                                        disabled="disabled"
                                                        style="display: none" />

                                                </div>
                                                <div>
                                                    <div class="terms-txt pt-4 ">*Terms & Conditions Apply</div>
                                                    <div class="terms-txt ">*On Loans Disbursed Through Us</div>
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
        </div>

        <div style="display: none" id="submitpopup" class="overlay-popup-bg" runat="server">
            <div class="popup1 col-lg-4 co-md-5 col-11">

                <div class="col-12 text-center">
                    <!-- <h2 class="text-success">Submission Successfully!</h2> -->
                    <h3>Your Lead has been Received</h3>
                    <p class="text-dark text-capitalize">We will check our Database for Duplicates and will get back to you </p>
                </div>
                <div class="col-12 text-center">
                    <p id="submitpopupclose" class="btn btn-dark" style="line-height: 19px;">Ok</p>
                </div>
            </div>
        </div>
        <div style="display: none" id="enrollsubmitpopup" class="overlay-popup-bg enrollpopup" runat="server">
            <div class="popup1 col-lg-4 co-md-5 col-11">

                <div class="col-12 text-center">
                    <!-- <h2 class="text-success">Submission Successfully!</h2> -->
                    <p>Thank you for joining as our referral Partner!</p>
                    <p class="text-dark text-capitalize">Welcome aboard! </p>
                </div>
                <div class="col-12 text-center">
                    <p id="enrollsubmitpopupclose" class="btn btn-dark" style="line-height: 19px;">Ok</p>
                </div>
            </div>
        </div>

        <div style="display: none" id="enrollalredyexist" class="overlay-popup-bg enrollpopup" runat="server">
            <div class="popup1 col-lg-4 co-md-5 col-11">

                <div class="col-12 text-center">
                    <!-- <h2 class="text-success">Submission Successfully!</h2> -->
                    <%--       <p>Thank you for joining as our referral Partner!</p>--%>
                    <p class="text-dark text-capitalize">
                        <asp:Label ID="lblalready" runat="server" Text=""></asp:Label>
                    </p>
                </div>
                <div class="col-12 text-center">
                    <p id="enrollenrollalredyexistclose" class="btn btn-dark" style="line-height: 19px;">Ok</p>
                </div>
            </div>
        </div>
        <footer>
            <div class="col-lg-11 row mx-auto">
                <div class="col-lg-4 col-md-6 text-md-start text-center">
                    <span>&copy;</span>
                    <script type="text/javascript">
                        var today = new Date()
                        var year = today.getFullYear()
                        document.write(year)
                    </script>
                    Panobiz Business Technologies Pvt. Ltd.
                </div>
                <div class="col-lg-4 col-md-3 text-center py-sm-0 py-1">
                    <a href="#" class="text-decoration-none disclaimer-text" data-bs-toggle="modal" data-bs-target="#disclaimerModal">Disclaimer | Privacy</a>
                </div>
                <div class="col-lg-4 col-md-3 text-md-end text-center">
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
                        <button type="button" class="btn-close btn-sm small p-0" data-bs-dismiss="modal"></button>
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
        <div id="mobilenumberform" runat="server" class="overlay-popup-bg " style="display: none">
            <div class="popup otpbox mobilenumberform">

                <div class="content  my-30">
                    <div class="text-end">
                        <p type="button" class="btn-close btn-sm small p-0 ms-auto " id="close-mobilenumberform"></p>
                    </div>
                    <label>Enter Registered Mobile Number</label>
                    <div class="mb-2">
                        <asp:TextBox ID="txtverifynumber" MaxLength="10" class="form-control form-control mt-4 " runat="server"></asp:TextBox>
                        <%--<input type="number" class="form-control form-control mt-4 ">--%>
                        <span class="error">
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator13" runat="server" Display="Dynamic" ValidationGroup="verival" ControlToValidate="txtverifynumber" ErrorMessage="Enter mobile number"></asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="RegularExpressionValidator5" runat="server" ClientIDMode="Static" ControlToValidate="txtverifynumber" ValidationGroup="verival"
                                ValidationExpression="^(?![0-5])\d{10}$" ErrorMessage="Enter vaild mobile number" Display="Dynamic"></asp:RegularExpressionValidator>
                            <asp:Label ID="lblnotvalid" runat="server" Text="" class="text-primary" Style="font-size: 13px; cursor: pointer; text-decoration: underline;"></asp:Label>
                        </span>

                    </div>

                    <!-- Custom Validator -->
                    <div class="text-center pt-3">

                        <asp:Button
                            ID="btnverify"
                            runat="server"
                            Text="Submit"
                            class="submit-btn "
                            ValidationGroup="verival"
                            OnClick="btnverify_Click"
                            OnClientClick="if (validatePage3()) { 
    this.value='Please wait..'; 
    this.style.display='none'; 
    document.getElementById('bWait3').style.display = ''; 
    return true; 
} else { 
    return false; 
}" />
                        <input type="button" id="bWait3" class="submit-btn "
                            value="Please wait ..."
                            disabled="disabled"
                            style="display: none" />

                        <%--<input type="submit" name="btnsubmitnumber" value="Submit" onclick="if (validatePage3()) { this.value='Please wait..'; } else { return false; };" id="btnsubmitnumber" class="submit-btn ">
                            <input type="button" id="bWait1" class="submit-btn " value="Please wait ..." disabled="disabled" style="display: none">
                        <--%>
                    </div>
                </div>
            </div>
        </div>
        <div id="otpbox" runat="server" class="overlay-popup-bg ">
            <div class="popup otpbox">
                <asp:HiddenField ID="hdnOTP" runat="server" />
                <div class="ccontent font-weight-bold my-30">
                    <h1 class="text-center mb-4 otp-title">OTP Verification</h1>
                    <h4 class="text-center mb-4">Enter the OTP sent to your mobile number</h4>
                    <div class="otp-inputs mb-3 d-flex justify-content-center align-items-center">
                        <asp:TextBox ID="txtotp1" MaxLength="1" class="otp-input  otp-input-field" runat="server"></asp:TextBox>
                        <asp:TextBox ID="txtotp2" MaxLength="1" class="otp-input  otp-input-field" runat="server"></asp:TextBox>
                        <asp:TextBox ID="txtotp3" MaxLength="1" class="otp-input  otp-input-field" runat="server"></asp:TextBox>
                        <asp:TextBox ID="txtotp4" MaxLength="1" class="otp-input  otp-input-field" runat="server"></asp:TextBox>
                    </div>
                    <!-- Custom Validator -->

                    <asp:UpdatePanel ID="UpdatePanel2" runat="server" UpdateMode="Conditional" class="text-center">
                        <ContentTemplate>
                            <asp:Label ID="lblTimer" runat="server" Style="display: none" Text="" class="text-center pb-2"></asp:Label>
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
                                <asp:Button ID="btnOTPVerify" runat="server" class="submit-btn " OnClick="btnOTPVerify_Click" Text="Verify" OnClientClick="if (validatePage4()) { this.value='Please wait..'; } else { return false; }" />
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
        <%--            <div id="enrollotpbox" class="overlay-popup-bg ">
                <div class="popup otpbox">

                    <div class="content font-weight-bold my-30">
                        <h1 class="text-center mb-4 otp-title">OTP Verification</h1>
                        <h4 class="text-center mb-4">Enter the OTP sent to your mobile number</h4>
                        <div class="otp-inputs mb-3 d-flex justify-content-center align-items-center">
                            <input type="text" maxlength="1" class="otp-input1 otp-input-field" id="otp1" autofocus="">
                            <input type="text" maxlength="1" class="otp-input1  otp-input-field" id="otp2">
                            <input type="text" maxlength="1" class="otp-input1  otp-input-field" id="otp3">
                            <input type="text" maxlength="1" class="otp-input1  otp-input-field" id="otp4">
                        </div>
                        <div class="text-center">
                            <p class="resend-text">Didn't Received?<input type="submit" value="Resend" class="resend-btn"></p>
                        </div>
                        <div class="text-center">
                            <input type="submit" value="Verify" class="submit-btn " id="enrollverifyotp">
                        </div>
                    </div>

                </div>
            </div>--%>
        <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
        <script src="js-new/jquery.min.js"></script>
        <script src="js-new/popper.min.js"></script>
        <script src="js-new/bootstrap-v5.min.js"></script>
        <script src="js-new/jquery.js"></script>
        <script src="js-new/aos.js"></script>
        <script src="https://finzapp.com/new-version/js/bootstrap.min.js"></script>




        <script>
    function keyup(txtID, lblID) {
        //alert("hi");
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

            AOS.init({
                once: true,
            });




            $(document).ready(function () {

                $('#submitpopupclose').click(function () {
                    $("#submitpopup").css('display', 'none');
                    $("#leftsideform").css('display', 'block');
                    $("#referralform").css('display', 'none');

                    windows.location.href = "referralpartner-new.aspx";
                });
                $('#enrollenrollalredyexistclose').click(function () {
                    $("#enrollalredyexist").css('display', 'none');
                });
                $('#referlead').click(function () {
                    $("#mobilenumberform").show();
                    $("body").css("overflow-y", "hidden");
                });
                $('#btnsubmitnumber').click(function () {
                    $("#mobilenumberform").hide();
                    $("#otpbox").show();
                });
                $('#verifyotp').click(function () {
                    $("#otpbox").hide();
                    $("#mobilenumberform").hide();
                    $("body").css("overflow-y", "auto");
                    $("#referralform").show();
                    $("#form-link").hide();
                })
                $('#Leadsubmit').click(function () {
                    $("#submitpopup").css('display', 'block');
                });
                $("#enrollbtn").click(function () {

                    $("#enrollform").show();
                    $("#form-link").hide();
                });
                $("#lblnotvalid").click(function(){
                    $("#mobilenumberform").hide();
                    $("#enrollform").show();
                    $("#form-link").hide();
                })
                $("#enrollsubmit").click(function () {
                    $("#enrollotpbox").show();
                });
                $("#enrollverifyotp").click(function () {
                    $("#enrollotpbox").hide();
                    $("#enrollsubmitpopup").show();
                });
                $("#enrollsubmitpopupclose").click(function () {
                    $("#enrollsubmitpopup").hide();
                    location.href = "referralpartner-new.aspx";
                });

           $("#close-mobilenumberform").click(function () {
   

    $("#txtverifynumber").val(''); 
    $('#mobilenumberform').hide();
    $("body").css("overflow-y", "auto");

  
    location.href = "referralpartner-new.aspx"; // Redirect
});

            })

            $(function () {
                $('[id^=txtnamenew]').keypress(validateName);
                $('[id^=txtlastname]').keypress(validateName);
                $('[id^=txtnumbernew]').keypress(validateNumber);
                $('#btnSave1').on('click', function (e) {
                    /*  $("#btnsubmit").val("submit");*/
                    return true;
                });
            });
        </script>

        <script>
// Variables to store reCAPTCHA states
let form1CaptchaVerified = false;
    let form2CaptchaVerified = false;
      // Callback functions for reCAPTCHA verification
      window.form1CaptchaCallback = function () {
        form1CaptchaVerified = true;
    };

    window.form2CaptchaCallback = function () {
        form2CaptchaVerified = true;
    };
            function validatePage() {
                /*  document.getElementById("fail").innerHTML = "";*/
                var flag = window.Page_ClientValidate('val');
            var errorMessage =document.getElementById('captchaError');


  
              
                if (form1CaptchaVerified == false) {

                    flag = false;
                    errorMessage.style.display = 'block';

                } else {

                    errorMessage.style.display = 'none';
                }


              
                return flag;
            }



            $(function () {


                $('[id^=txtname]').keypress(validateName);
                $('[id^=txtlastname]').keypress(validateName);
                $('[id^=txtmobileno]').keypress(validateNumber);
                $('[id^=txtamount]').keypress(validateNumber);




                $('#btnSave').on('click', function (e) {
                    /*  $("#btnsubmit").val("submit");*/
                    return true;
                });
            });

            $(function () {



                $('[id^=txtverifynumber]').keypress(validateNumber);





                $('#btnverify').on('click', function (e) {
                    /*  $("#btnsubmit").val("submit");*/
                    return true;
                });
            });





            function validateloanamount(sender, args) {
                //alert("hi");
                var inputval = document.getElementById('txtamount').value;

                if (inputval != 0) {
                    if (inputval >= 2000000) {
                        args.IsValid = true;
                    } else {
                        args.IsValid = false;
                    }
                }


                if (args) {
                    args.IsValid = isAnyChecked;
                }
                return isAnyChecked;
            }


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

            function validateAmount(event) {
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

            function validateName(e) {
                var keyCode = e.keyCode || e.which;
                var emailReg = /^[a-zA-Z\s.]+$/;
                var isValid = emailReg.test(String.fromCharCode(keyCode));
                return isValid;
            }



        </script>

        <script>
            function validatePage1() {
                var flag = window.Page_ClientValidate('newval');
                var errorMessage =document.getElementById('captchaError1');
                if (form2CaptchaVerified == false) {

                    flag = false;
                    errorMessage.style.display = 'block';

                    } else {

                    errorMessage.style.display = 'none';
                    }
                return flag;
            }
        </script>


        <script>
            function validatePage3()
            {
                var flag = window.Page_ClientValidate('verival');
                if (!flag) {
                    flag = false;
                }
                var number = document.getElementById('<%= txtverifynumber.ClientID %>').value.trim();
                var lbl = document.getElementById('<%= lblnotvalid.ClientID %>'); 
                if (number === '') {
                    //alert("hi");
                    lbl.textContent = ""; 
                } else if (number.length !== 10) {
                   // alert("hilenght");
                    lbl.textContent = ""; 
                } else {
                    lbl.textContent = ""; 
                }               
                //alert(flag);
                return flag;
            }
        </script>





        <script>
            function bindDropdownChange() {

                $("#ddlCity").change(function () {
                    var selectedValue = $("#ddlCity option:selected").val();

                    if (selectedValue === "Other") {
                        $('#divcity').show();

                    } else {
                        $('#divcity').hide();
                    }
                });
            }

            $(document).ready(function () {
                bindDropdownChange();

                Sys.WebForms.PageRequestManager.getInstance().add_endRequest(function () {
                    bindDropdownChange();
                });
            });
        </script>


        <script type="text/javascript">
            function validatePage4() {
                var isValid = true;

                var otp1 = document.getElementById('<%= txtotp1.ClientID %>').value;
                var otp2 = document.getElementById('<%= txtotp2.ClientID %>').value;
                var otp3 = document.getElementById('<%= txtotp3.ClientID %>').value;
                var otp4 = document.getElementById('<%= txtotp4.ClientID %>').value;

                var lblMessage = document.getElementById('<%= lblmsgerror.ClientID %>');

                if (otp1 === "" || otp2 === "" || otp3 === "" || otp4 === "") {
                    isValid = false;
                    alert("Enter OTP.");
                    __doPostBack('<%= UpdatePanel2.ClientID %>', '');
                } else {
                    lblMessage.innerText = "";
                }
                return isValid;
            }
        </script>
        <script>
                $(document).ready(function() {
    $(".otp-input").on("input", function() {
        const currentInput = $(this);
        const nextInput = currentInput.next('.otp-input');

        if (currentInput.val().length === 1 && nextInput.length) {
            nextInput.focus();
        }
    });

    $(".otp-input").on("keydown", function(e) {
        const currentInput = $(this);
        const prevInput = currentInput.prev('.otp-input');

        if (e.key === "Backspace" && currentInput.val() === "" && prevInput.length) {
            prevInput.focus();
        }
    });

    $(".otp-input").on("paste", function(e) {
        var clipboardData = e.originalEvent.clipboardData.getData('text');
        if (clipboardData.length === 4 && /^\d+$/.test(clipboardData)) {
            $(".otp-input").each(function(index) {
                $(this).val(clipboardData[index]);
            });
        }
    });

    $(".otp-input").on("keypress", function(e) {
        if (!/\d/.test(e.key)) {
            e.preventDefault();
        }
    });






     $(".otp-input1").on("input", function() {
        const currentInput = $(this);
        const nextInput = currentInput.next('.otp-input1');

        if (currentInput.val().length === 1 && nextInput.length) {
            nextInput.focus();
        }
    });

    $(".otp-input1").on("keydown", function(e) {
        const currentInput = $(this);
        const prevInput = currentInput.prev('.otp-input1');

        if (e.key === "Backspace" && currentInput.val() === "" && prevInput.length) {
            prevInput.focus();
        }
    });

    $(".otp-input1").on("paste", function(e) {
        var clipboardData = e.originalEvent.clipboardData.getData('text');
        if (clipboardData.length === 4 && /^\d+$/.test(clipboardData)) {
            $(".otp-input1").each(function(index) {
                $(this).val(clipboardData[index]);
            });
        }
    });

    $(".otp-input1").on("keypress", function(e) {
        if (!/\d/.test(e.key)) {
            e.preventDefault();
        }
    });
});
        </script>



            <script src="https://cdnjs.cloudflare.com/ajax/libs/js-cookie/3.0.1/js.cookie.min.js"></script>
    <script>
    $(document).ready(function () {
        $("#close-mobilenumberform").click(function () {
           
            if (typeof Cookies !== "undefined") 
            {
                
                var cookieValue = Cookies.get('btnPartnerRefer');
                if (cookieValue) {
                   // alert("Cookie value: " + cookieValue);
                    Cookies.remove('btnPartnerRefer');
                    //alert("Cookie removed");
                } else {
                    //alert("Cookie not found");
                }
            } else {
                //console.error("Cookies library not loaded");
            }
        });
    });
</script>






    </form>

</body>
</html>
