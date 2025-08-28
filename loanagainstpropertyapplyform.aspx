<%@ Page Language="C#" AutoEventWireup="true" CodeFile="loanagainstpropertyapplyform.aspx.cs" Inherits="loanapply" %>

<%@ Register Src="~/Includes/Navbar.ascx" TagName="UH1" TagPrefix="UH1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Loan Against Property | Finzapp </title>
    <link href="images/fav-icon.png" rel="shortcut icon" />

    <!-- CSS FILES -->
    <link rel="stylesheet" href="css-new/font-awesome.min.css" />
    <link rel="stylesheet" href="css-new/bootstrap.min.css" />
    <link rel="stylesheet" href="css-new/aos.css" />
    <link rel="stylesheet" href="css-new/style.css" />
    <link rel="stylesheet" href="css-new/animate.min.css" />


    <link rel="stylesheet" href="css-new/vertical-scroll.css" />
    <link rel="stylesheet" href="css-new/new.css" />
    <link rel="stylesheet" href="css-new/menu.css" />
    <link rel="stylesheet" href="css-new/mobile-menu.css" />
    <link rel="stylesheet" href="css-new/homeloan.css" />





    <link rel="stylesheet" href="css-new/vertical-scroll.css" />
    <link rel="stylesheet" href="css-new/new.css" />
    <link rel="stylesheet" href="css-new/menu.css" />
    <link rel="stylesheet" href="css-new/mobile-menu.css" />
    <link rel="stylesheet" href="css-new/bannerslide.css" />
    <link rel="stylesheet " href="css-new/indexv2.css" />
    <script src="https://www.google.com/recaptcha/api.js" async defer></script>
    <style>
        .g-recaptcha {
            transform: scale(0.77);
            -webkit-transform: scale(0.77);
            transform-origin: 0 0;
            -webkit-transform-origin: 0 0;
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

        .divpopup {
            position: fixed;
            z-index: 9999; /* Ensure it is above other elements */
        }

        .v-form-box {
            border-radius: 4px;
            background: #FFF;
            padding: 2rem;
        }

        .vsubmit-btn {
            color: #FFF !important;
            font-family: 'Figtree-Medium';
            font-size: 17.916px;
            line-height: normal;
            border-radius: 7.636px !important;
            background: linear-gradient(90deg, #0C366F 0%, #1768D4 100%);
            border: none;
            padding: 6px 18px 7px;
            transition: all 0.5s ease;
        }

            .vsubmit-btn:not(:disabled) {
                cursor: pointer;
            }

        .SecondDiv .mb-35 {
            margin-bottom: 28px;
        }
    </style>

    <!-- Google tag (gtag.js) -->
    <script async src="https://www.googletagmanager.com/gtag/js?id=G-C2ETBPFG4R"></script>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
        <UH1:UH1 ID="header" runat="server" />
        <asp:UpdatePanel ID="UpdatePanel4" runat="server" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="homeloan-section ">
                    <div class="homeloan-container container py-5 d-flex">
                        <div class="row justify-content-center py-5 w-100">
                            <div class="col-lg-5 col-md-4 left-content align-self-center">
                                <h2 class="title">Loan Against Property</h2>
                            </div>
                            <div class="col-lg-5 col-md-8 right-content align-self-center">


                                <div class="divmain col-md-12 col-sm-10 col-12">
                                    <div class="pt-4 v-form-box row justify-content-center pb-3" id="apply-now">
                                        <div class="col-lg-12 col-md-4 left-content align-self-center">
                                            <h2 class="form-title pb-3">Apply Now</h2>
                                            <div class="divfirst pt-2" runat="server" id="divfirst">
                                                <div class="row">
                                                    <div class="col-lg-6 mb-35">
                                                        <div class="floating-label">
                                                            <asp:TextBox ID="txtfirstname" MaxLength="50" class="floating-input input1" runat="server"></asp:TextBox>
                                                            <label class="label1" style="font-size: 15px;">First Name</label>
                                                        </div>
                                                        <span class="error">
                                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" Display="Dynamic" runat="server" ValidationGroup="Val" ControlToValidate="txtfirstname" ErrorMessage="Enter first name"></asp:RequiredFieldValidator>
                                                            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtfirstname" ValidationGroup="Val" ValidationExpression="^[A-Za-z ]+(\.)?$" ErrorMessage="Enter valid first name" Display="Dynamic"></asp:RegularExpressionValidator>
                                                        </span>
                                                    </div>
                                                    <div class="col-lg-6 mb-35">
                                                        <div class="floating-label">
                                                            <asp:TextBox ID="txtlastname" MaxLength="50" class="floating-input input1" runat="server"></asp:TextBox>
                                                            <label class="label1" style="font-size: 15px;">Last Name</label>
                                                        </div>
                                                        <span class="error">
                                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ValidationGroup="Val" ControlToValidate="txtlastname" Display="Dynamic" ErrorMessage="Enter last name"></asp:RequiredFieldValidator>
                                                            <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txtlastname" ValidationGroup="Val" ValidationExpression="^[A-Za-z ]+(\.)?$" ErrorMessage="Enter valid last name" Display="Dynamic"></asp:RegularExpressionValidator>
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
                                                            <label class="label1" style="font-size: 15px; top: -19px;">State</label>
                                                            <span class="error">
                                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" InitialValue="" Display="Dynamic" runat="server" ValidationGroup="Val" ControlToValidate="ddlstate" ErrorMessage="Select State"></asp:RequiredFieldValidator>
                                                            </span>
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
                                                            <span class="error">
                                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator7" InitialValue="" Display="Dynamic" runat="server" ValidationGroup="Val" ControlToValidate="ddlCity" ErrorMessage="Select City"></asp:RequiredFieldValidator>
                                                            </span>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="mb-4">
                                                    <a class="firstbtnnext vsubmit-btn" onclick="if (validatePage()) { this.value='Please wait..'; } else { return false; }">Next</a>
                                                    <input type="button" id="bWait" class="vsubmit-btn ml-auto" value="Please wait ..." disabled="disabled" style="display: none" />
                                                </div>
                                            </div>
                                            <div style="display: none" class="SecondDiv pt-2" id="SecondDiv" runat="server">
                                                <div class="col-lg-12 px-0 pb-3 mb-35">
                                                    <div class="floating-label">
                                                        <asp:TextBox ID="TxtLoanAmount" MaxLength="10" onkeyup="keyup(this.id,'lblamount')" class="floating-input input1" runat="server"></asp:TextBox>
                                                        <label class="label1" style="font-size: 15px;">Loan Amount</label>
                                                        <p class="f-letter mb-0">
                                                            <asp:Label ID="lblamount" ClientIDMode="static" runat="server" Style="font-size: 14px; display: none; color: #00308d91;"></asp:Label>
                                                        </p>
                                                    </div>

                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ValidationGroup="secVal" Display="Dynamic" ControlToValidate="TxtLoanAmount" ErrorMessage="Enter loan amount" CssClass="error"></asp:RequiredFieldValidator>
                                                    <asp:RegularExpressionValidator ID="RegularFieldValidator1" runat="server" ControlToValidate="TxtLoanAmount" ValidationGroup="secVal" ValidationExpression="^[1-9]\d*$" CssClass="error" ErrorMessage="Enter valid loan amount" Display="Dynamic"></asp:RegularExpressionValidator>
                                                    <asp:CustomValidator ID="CustomValidator1" runat="server" Display="Dynamic" ValidationGroup="secVal" ControlToValidate="TxtLoanAmount" ClientValidationFunction="validateloanamount" CssClass="error" ErrorMessage="Loan amount is available only for a minimum of &#8377; 1,00,000 and above."></asp:CustomValidator>
                                                </div>
                                                <div class="col-lg-12 px-0 pb-3 mb-4">
                                                    <div class="floating-label">
                                                        <asp:DropDownList ID="ddlProduct" CssClass="floating-select" runat="server" Enabled="false">
                                                            <asp:ListItem Value="" disabled>Select</asp:ListItem>
                                                            <asp:ListItem Value="Home Loan">Home Loan</asp:ListItem>
                                                            <asp:ListItem Value="Loan Against Property" Selected="True">Loan Against Property</asp:ListItem>
                                                            <asp:ListItem Value="Bank Overdraft / Cash Credit">Bank Overdraft / Cash Credit</asp:ListItem>
                                                            <asp:ListItem Value="Term Loan">Term Loan</asp:ListItem>
                                                        </asp:DropDownList>

                                                        <label class="label1" style="font-size: 15px; top: -19px;">Loan Product</label>
                                                    </div>
                                                    <span class="error">
                                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" InitialValue="" ValidationGroup="secVal" Display="Dynamic" ControlToValidate="ddlProduct" ErrorMessage="Select product" CssClass="error"></asp:RequiredFieldValidator>
                                                    </span>
                                                </div>

                                                <div class="col-lg-12 px-0 pb-3 mb-4">
                                                    <div class="floating-label">
                                                        <asp:DropDownList ID="ddlpropertytype" ClientIDMode="Static" CssClass="floating-select" runat="server">
                                                            <asp:ListItem Value="" >Select</asp:ListItem>
                                                            <asp:ListItem Value="Residential">Residential</asp:ListItem>
                                                            <asp:ListItem Value="Commercial">Commercial</asp:ListItem>
                                                        </asp:DropDownList>
                                                        <label class="label1" style="font-size: 15px;">
                                                            Property Type
                                                        </label>
                                                    </div>
                                                    <span class="error">
                                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" InitialValue="" ValidationGroup="secVal" Display="Dynamic" ControlToValidate="ddlpropertytype" ErrorMessage="Select property type" CssClass="error"></asp:RequiredFieldValidator>
                                                    </span>
                                                </div>
                                                <div class="col-lg-12 px-0 pb-3 mb-4" clientidmode="Static" runat="server" id="divrefer" style="display: none">
                                                    <div class="floating-label">
                                                        <asp:DropDownList ID="ddlresidentital" ClientIDMode="Static" CssClass="floating-select" runat="server">
                                                            <asp:ListItem Value=""></asp:ListItem>
                                                            <asp:ListItem Value="Self-Occupied">Self-Occupied</asp:ListItem>
                                                            <asp:ListItem Value="Rented Out">Rented Out</asp:ListItem>
                                                        </asp:DropDownList>
                                                        <label class="label1" style="font-size: 15px;">If Residential</label>
                                                    </div>
                                                    <span class="error">
                                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" InitialValue="" ValidationGroup="secVal" Display="Dynamic" ControlToValidate="ddlresidentital" ErrorMessage="Select residential" CssClass="error"></asp:RequiredFieldValidator>
                                                    </span>
                                                </div>
                                                <div class="col-lg-12 px-0 pb-3 mb-4">
                                                    <div class="floating-label">
                                                        <asp:TextBox ID="txtApproximateValueofProperty" class="floating-input input1" MaxLength="10" runat="server" placeholder=""></asp:TextBox>
                                                        <label class="label1" style="font-size: 15px; top: -19px;">Approximate Value of Property</label>
                                                    </div>
                                                    <span class="error">
                                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server" InitialValue="" ValidationGroup="secVal" Display="Dynamic" ControlToValidate="txtApproximateValueofProperty" ErrorMessage="Enter approximate value of property" CssClass="error"></asp:RequiredFieldValidator>
                                                    </span>
                                                </div>
                                                <div class="col-lg-12 px-0 pb-3  mb-3">
                                                    <div class="floating-label">
                                                        <asp:TextBox ID="txtnumber" class="floating-input input1" MaxLength="10" runat="server" placeholder=""></asp:TextBox>
                                                        <label class="label1" style="font-size: 15px; top: -19px;">Mobile Number</label>
                                                    </div>
                                                    <span class="error">
                                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" Display="Dynamic" ValidationGroup="secVal" ControlToValidate="txtnumber" ErrorMessage="Enter mobile number"></asp:RequiredFieldValidator>
                                                        <asp:RegularExpressionValidator ID="regmobile" runat="server" ControlToValidate="txtnumber" ValidationGroup="secVal" ValidationExpression="^(?![0-5])\d{10}$" ErrorMessage="Enter valid mobile number" Display="Dynamic"></asp:RegularExpressionValidator>
                                                    </span>
                                                </div>
                                                <div class="col-lg-8 px-0 mb-30">
                                                    <label class="col-lg-12 px-0 text-left f-14" style="position: unset; font-size: 12px; color: #1E1B1BD1;">Verify the captcha below </label>
                                                    <div class="col-lg-12 d-flex justify-content-between pl-0">
                                                        <div class="g-recaptcha" data-sitekey='6LfiUWcqAAAAABtK8HkbkY5bm2NAGuyMoml9mPCp' data-callback="recaptchaVerified"></div>

                                                    </div>
                                                    <span class="Error-msg error" id="captchaError" style="display: none; margin-top: -11px;">Verify captcha</span>
                                                    <!-- <span class="error">Please verify the captcha</span> -->
                                                </div>

                                                <div class="mb-4">
                                                    <asp:Button
                                                        ID="btnSave"
                                                        runat="server"
                                                        Text="Submit"
                                                        ValidationGroup="secVal" class="vsubmit-btn secondbtn" OnClick="btnSave_Click" OnClientClick="if (SecvalidatePage()) { this.value='Please wait..'; } else { return false; }" />
                                                    <input type="button" id="SecbWait" class="vsubmit-btn ml-auto" value="Please wait ..." disabled="disabled" style="display: none" />
                                                </div>
                                            </div>

                                            <asp:UpdatePanel ID="UpdatePanel3" runat="server" UpdateMode="Conditional">
                                                <ContentTemplate>
                                                    <div id="OtpBox" class="overlay-popup-bg OtpBox" style="display: none" runat="server">
                                                        <div class="popup otpbox">
                                                            <div class="content  my-30">
                                                                <h1 class="text-center mb-2 otp-title">OTP Verification</h1>
                                                                <h3 class="text-center mb-4">Enter the OTP sent to your mobile number</h3>

                                                                <div class="otp-inputs mb-3 d-flex justify-content-center align-items-center">
                                                                    <asp:TextBox ID="txtotp1" MaxLength="1" ClientIDMode="Static" class="otp-input" runat="server"></asp:TextBox>
                                                                    <asp:TextBox ID="txtotp2" MaxLength="1" ClientIDMode="Static" class="otp-input" runat="server"></asp:TextBox>
                                                                    <asp:TextBox ID="txtotp3" MaxLength="1" ClientIDMode="Static" class="otp-input" runat="server"></asp:TextBox>
                                                                    <asp:TextBox ID="txtotp4" MaxLength="1" ClientIDMode="Static" class="otp-input" runat="server"></asp:TextBox>
                                                                </div>


                                                                <asp:Label ID="lblTimer" runat="server" Style="display: none" Text=""></asp:Label>
                                                                <asp:Label ID="lblmsgerror" ClientIDMode="Static" ForeColor="Red" runat="server" Text=""></asp:Label>
                                                                <asp:HiddenField ID="hdnOTP" runat="server" />
                                                                <div class="text-center" id="resend" style="display: block" runat="server">
                                                                    <p class="resend-text mb-0">
                                                                        Didn't Received?
                                                        <asp:LinkButton ID="BtnResend" class="resend-btn" OnClick="BtnResend_Click" runat="server">Resend</asp:LinkButton>
                                                                        <%-- <input type="submit" value="Resend" class="resend-btn">--%>
                                                                    </p>
                                                                </div>
                                                                <div class="text-center mt-2">
                                                                    <asp:Button ID="btnOTPVerify" ValidationGroup="otpVal" runat="server" class="submit-btn " OnClick="btnOTPVerify_Click" Text="Verify" OnClientClick="if (OtpvalidatePage()) { this.value='Please wait..'; this.style.display='none'; document.getElementById('bWait1').style.display = ''; } else { return false; }" />
                                                                    <input type="button" id="bWait1" class="submit-btn " value="Please wait ..." disabled="disabled" style="display: none" />
                                                                </div>

                                                            </div>
                                                        </div>
                                                    </div>
                                                </ContentTemplate>
                                                <Triggers>
                                                    <asp:PostBackTrigger ControlID="BtnResend" />
                                                    <asp:AsyncPostBackTrigger ControlID="btnOTPVerify" EventName="Click" />
                                                </Triggers>
                                            </asp:UpdatePanel>
                                        </div>
                                    </div>
                                </div>

                            </div>
                        </div>



                        <div id="divpopup" style="display: none;" class="overlay-popup-bg" runat="server">
                            <div class="popup1 popup  col-lg-4 co-md-5 col-11">

                                <div class="col-12 text-center">
                                    <!-- <h2 class="text-success">Submission Successfully!</h2> -->
                                    <p class="text-dark">Thank you for sharing your details. We will contact you shortly. </p>
                                </div>
                                <div class="col-12 text-center">
                                    <asp:LinkButton ID="bntclose" runat="server" CssClass="btn btn-dark" OnClick="btnclose_Click" Text="OK">OK</asp:LinkButton>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="BtnResend" />
                <asp:AsyncPostBackTrigger ControlID="btnOTPVerify" EventName="Click" />
                <asp:AsyncPostBackTrigger ControlID="bntclose" EventName="Click" />
                <asp:AsyncPostBackTrigger ControlID="btnSave" EventName="Click" />
            </Triggers>
        </asp:UpdatePanel>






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
                            style="position: absolute; right: 15px; outline: 0px;">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <span class="aboutUsHead-line ml-0"
                        style="margin: auto !important; height: 1px; width: 50px;"></span>
                    <div class="modal-body text-center mb-3">
                        <p>
                            All the information on this website - <a href="http://www.finzapp.com/">http://www.finzapp.com</a>- is published in good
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
            $(document).ready(function () {


                $(".aply-btn").click(function () {
                    // $(".divfirst").css("display", "Block");
                    // $(".divmain").css("display", "Block");
                    $(".startdiv").css("display", "none");

                });

                //$(".firstbtnnext").click(function () {
                //    $(".divfirst").css("display", "none");
                //    $(".divmain").css("display", "Block");
                //    $(".startdiv").css("display", "none");
                //    $(".SecondDiv").css("display", "block");

                //});



            });





        </script>
        <script>
            function keyup(txtID, lblID) {
                var labelElement = document.getElementById('<%= lblamount.ClientID %>');
                if (lblID == "lblamount") {
                    $("#lblamount").text("");


                }
                var txtamt = $("#" + txtID).val();
                if (txtamt != '') {

                    labelElement.style.display = "Block";
                }
                else {
                    labelElement.style.display = "none";
                }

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
            function validatePage() {
                var flag = window.Page_ClientValidate('Val');
                // alert(flag); 
                if (flag == true) {
                    $(".divfirst").hide();
                    // $(".divmain").show();
                    $(".startdiv").hide();
                    $(".SecondDiv").show();
                }
                return flag;
            }


            function validateloanamount(sender, args) {
                var inputval = document.getElementById('<%= TxtLoanAmount.ClientID %>').value;

                if (inputval != 0) {
                    if (inputval >= 100000) {
                        args.IsValid = true;
                    } else {
                        args.IsValid = false;
                    }
                }
                return args.IsValid;
            }
        </script>

        <script>
            function recaptchaVerified() {
                var errorMessage = document.getElementById('captchaError');
                errorMessage.style.display = 'none';  // Hide the error message
            }
            function SecvalidatePage() {
                var flag = window.Page_ClientValidate('secVal');
                var response = grecaptcha.getResponse();
                var requireifresidential = document.getElementById('<%= RequiredFieldValidator9.ClientID %>');
                var ddl = document.getElementById('<%= ddlpropertytype.ClientID %>');
                var divrefer = document.getElementById('<%= divrefer.ClientID %>');

                if (ddl) {
                    if (ddl.value === "Residential") {
                        divrefer.style.display = 'block';
                        requireifresidential.style.display = 'block';
                        ValidatorEnable(requireifresidential, true);
                    } else {
                        divrefer.style.display = 'none';
                        requireifresidential.style.display = 'none';
                        ValidatorEnable(requireifresidential, false);
                    }
                }
                var errorMessage = document.getElementById('captchaError');
                if (response.length === 0) {
                    flag = false;
                    errorMessage.style.display = 'block';
                } else {
                    errorMessage.style.display = 'none';
                }

                if (flag == true) {
                    $(".divfirst").hide();
                    // $(".divmain").show();
                    $(".startdiv").hide();
                    $(".SecondDiv").hide();
                    $(".OtpBox").show();
                    $(".divpopup").hide();
                }
                //alert(flag);
                return flag;
            }
        </script>



        <script>
            document.addEventListener("DOMContentLoaded", function () {
                var ddl = document.getElementById('<%= ddlpropertytype.ClientID %>');
                var divrefer = document.getElementById('<%= divrefer.ClientID %>');
                ddl.addEventListener("change", function () {
                    if (ddl) {
                        if (ddl.value == "Residential") {
                            divrefer.style.display = 'block';
                        }
                        else {
                            divrefer.style.display = 'none';
                        }
                    }
                });
            });
        </script>



        <script>
            function OtpvalidatePage() {
                var flag = window.Page_ClientValidate('otpVal');

                let lblerr = document.getElementById('<%= lblmsgerror.ClientID%>');
                let OTP1 = document.getElementById('<%= txtotp1.ClientID%>');
                let OTP2 = document.getElementById('<%= txtotp2.ClientID%>');
                let OTP3 = document.getElementById('<%= txtotp3.ClientID%>');
                let OTP4 = document.getElementById('<%= txtotp4.ClientID%>');
                // alert(OTP1.value);
                if ((OTP1.value == '') || (OTP2.value == '') || (OTP3.value == '') || (OTP4.value == '')) {
                    lblerr.textContent = "Enter OTP";
                    flag = false;
                }
                else {
                    lblerr.textContent = "";
                    flag = true;
                }
                // alert(flag);
                if (flag == true) {
                    $(".divfirst").hide();
                    // $(".divmain").hide();
                    $(".startdiv").show();
                    $(".SecondDiv").hide();
                    $(".OtpBox").show();
                }
                return flag;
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
                $('[id^=txtApproximateValueofProperty]').keypress(validatespecialcharctore);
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
                $(".otp-input").on("input", function () {
                    alert("key");
                    const currentInput = $(this);
                    const nextInput = currentInput.next('.otp-input');
                    if (currentInput.val().length === 1 && nextInput.length) {
                        nextInput.focus();
                    }
                });


                $(".otp-input").on("keydown", function (e) {
                    const currentInput = $(this);
                    const prevInput = currentInput.prev('.otp-input');
                    if (e.key === "Backspace" && currentInput.val() === "" && prevInput.length) {
                        prevInput.focus();
                    }
                });

                $(".otp-input").on("paste", function (e) {
                    var clipboardData = e.originalEvent.clipboardData.getData('text');
                    if (clipboardData.length === 4 && /^\d+$/.test(clipboardData)) {
                        $(".otp-input").each(function (index) {
                            $(this).val(clipboardData[index]);
                        });
                    }
                });
                $(".otp-input").on("keypress", function (e) {
                    if (!/\d/.test(e.key)) {
                        e.preventDefault();
                    }
                });
            });
        </script>
        <script>
            $(document).ready(function () {
                function bindOtpEvents() {
                    $(".otp-input").off(); // Remove any previously bound events to prevent duplication

                    $(".otp-input").on("input", function () {
                        const currentInput = $(this);
                        const nextInput = currentInput.next('.otp-input');
                        if (currentInput.val().length === 1 && nextInput.length) {
                            nextInput.focus();
                        }
                    });

                    $(".otp-input").on("keydown", function (e) {
                        const currentInput = $(this);
                        const prevInput = currentInput.prev('.otp-input');
                        if (e.key === "Backspace") {
                            if (currentInput.val() === "" && prevInput.length) {
                                prevInput.focus().val("");
                                e.preventDefault();
                            }
                        }
                    });


                    $(".otp-input").on("paste", function (e) {
                        const clipboardData = e.originalEvent.clipboardData.getData('text');
                        if (clipboardData.length === 4 && /^\d+$/.test(clipboardData)) {
                            $(".otp-input").each(function (index) {
                                $(this).val(clipboardData[index]);
                            });
                            $(".otp-input").last().focus();
                            e.preventDefault();
                        }
                    });
                    $(".otp-input").on("keypress", function (e) {
                        if (!/\d/.test(e.key)) {
                            e.preventDefault();
                        }
                    });
                }

                // Bind events initially
                bindOtpEvents();

                // Rebind events after UpdatePanel updates
                Sys.WebForms.PageRequestManager.getInstance().add_endRequest(function () {
                    bindOtpEvents();
                });
            });
        </script>

    </form>
</body>
</html>
