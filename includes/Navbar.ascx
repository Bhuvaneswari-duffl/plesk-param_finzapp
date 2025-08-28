<%@ Control Language="C#" AutoEventWireup="true" CodeFile="Navbar.ascx.cs" Inherits="Includes_Navbar" %>
<style>
    a.active {
    color: #007bff;
    font-weight: bold;
}

   
</style>

<header class="row mx-0">
    <div class="col-xxl-3 col-xl-3 col-sm-5 col-6 align-self-center">
        <div class="logo">
            <a href="http://www.finzapp.com/">
                <img src="images-new/logo.png"></a>
        </div>
    </div>
    <div class="col-xxl-9 col-xl-9 col-lg-10 col-sm-10 menu-list ">
        <ul class="mr-auto">
            <li class="nav-itemactive ">
                <li class="menu-item "><a class="<%= GetActiveClass("index.aspx") %>" href="http://www.finzapp.com/">Home</a></li>
            </li>
            <li>
                <a href="#" class="<%= GetActiveClass("homeloan.aspx") %> <%= GetActiveClass("loanagainstproperty.aspx") %> <%= GetActiveClass("loanapplyform.aspx") %> <%= GetActiveClass("loanagainstpropertyapplyform.aspx") %>">Loans
                        <img src="images-new/down-arrow.png"></a>
                <div class="inner-sub">
                    <div class="d-single-sec row mx-0">
                        <div class="col-lg-4 col-sm-6 d-single-sec-list">
                            <a class="nopadbox <%= GetActiveClass("homeloan.aspx") %> <%= GetActiveClass("loanapplyform.aspx") %>" href="homeloan.aspx">
                                <div class="img-cont text-center">
                                    <img src="images-new/loan-icons/2.png">
                                </div>
                                <div class="text-cont">
                                    <h4>Home Loan</h4>

                                </div>
                            </a>
                        </div>
                        <div class="col-lg-4 col-sm-6 d-single-sec-list">
                            <a class="nopadbox <%= GetActiveClass("loanagainstproperty.aspx") %> <%= GetActiveClass("loanagainstpropertyapplyform.aspx") %>" href="loanagainstproperty.aspx">
                                <div class="img-cont text-center">
                                    <img src="images-new/loan-icons/3.png">
                                </div>
                                <div class="text-cont">
                                    <h4>Loan Against Property</h4>

                                </div>
                            </a>
                        </div>
                        <div class="col-lg-4 col-sm-6 d-single-sec-list">
                            <a class="nopadbox" href="http://www.finzapp.com/#apply-now">
                                <div class="img-cont text-center">
                                    <img src="images-new/loan-icons/4.png">
                                </div>
                                <div class="text-cont">
                                    <h4>Bank Overdraft / Cash Credit</h4>

                                </div>
                            </a>
                        </div>
                        <div class=" col-lg-4  col-sm-6 d-single-sec-list">
                            <a class="nopadbox" href="http://www.finzapp.com/#apply-now">
                                <div class="img-cont text-center">
                                    <img src="images-new/loan-icons/5.png">
                                </div>
                                <div class="text-cont">
                                    <h4>Term Loan</h4>

                                </div>
                            </a>
                        </div>
                        <div class="col-lg-4 col-sm-6 d-single-sec-list d-none">
                            <a class="nopadbox" href="http://www.finzapp.com/#apply-now">
                                <div class="img-cont text-center">
                                    <img src="images-new/loan-icons/1.png">
                                </div>
                                <div class="text-cont">
                                    <h4>Business Loan</h4>

                                </div>
                            </a>
                        </div>
                        <div class="nav-itemactive  d-none col-lg-4  col-sm-6 d-single-sec-list align-self-center">
                            <a href="http://www.finzapp.com/#apply-now">
                                <div class="apply-now-btn">
                                    Apply Now
                                </div>
                            </a>
                        </div>
                    </div>
                </div>
            </li>
            <!-- <li><a href="partner-with-us.aspx">Partner With Us</a></li> -->
            <li class=" nav-itemactive  position-relative">
                <a href="referralpartner.aspx" class="<%= GetActiveClass("referralpartner.aspx") %>">Referral Partner
                    <img src="images-new/down-arrow.png"></a>
                <div class="inner-sub  dropdown-menu">
                    <a>
                        <div class="">
                            <asp:Button ID="btnreferallalead" runat="server" OnClick="btnreferallalead_Click" Text="Refer a lead" />
                            <asp:HiddenField ID="hdnfunc" runat="server" />
                        </div>
                    </a>
                    <a>
                        <div class="">
                            <asp:Button ID="Btnenroll" runat="server" OnClick="Btnenroll_Click" Text="Enroll now" />

                        </div>
                    </a>
                </div>
            </li>
          <li class="menu-item"><a href="emicalculator.aspx" class="<%= GetActiveClass("emicalculator.aspx") %>">Emi Calculator</a></li>
          <li class="menu-item"><a href="blog.aspx" class="<%= GetActiveClass("blog.aspx") %> <%= GetActiveClass("blog-details.aspx") %>">Blog</a></li>
            <li class="menu-item"><a href="jobs.aspx"  class="<%= GetActiveClass("jobs.aspx") %>">Jobs</a></li>
            <li class="menu-item"><a href="contact.aspx"  class="<%= GetActiveClass("contact.aspx") %>">Contact</a></li>

            <div class="d-flex align-items-center">
                <a href="#" class="">
                    <img src="images-new/index/binstagram.svg"></a>
                <a href="#" class="mx-3">
                    <img src="images-new/index/bfacebook.svg"></a>
                <a href="#">
                    <img src="images-new/index/blinkedin.svg"></a>
            </div>

            <!-- <div class="phone-number menu_list">
            <a href="tel:9043033604">
                <img src="images-new/phone.png">
                <span>+91 90430 33604</span>
            </a>
        </div> -->

        </ul>
    </div>
    <div class="menu-bar-icon col  " onclick="openNav()">
        <img src="images-new/menu.png" class="ml-auto">
    </div>
    <div id="mySidenav" class="sidenav mobile-menu">
        <a href="javascript:void(0)" class="closebtn" onclick="closeNav()">&times;</a>
        <ul class="navbar-nav mx-auto headerMenu cl-effect-21">
            <li class="nav-item   px-2">
                <a class="nav-link px-3 py-1  <%= GetActiveClass("index.aspx") %>" href="http://www.finzapp.com/">Home</a>
            </li>
            <li class="nav-item  px-2">
                <a class="nav-link px-3 py-1  <%= GetActiveClass("homeloan.aspx") %>" href="homeloan.aspx">Home Loan</a>
            </li>
            <!-- <li class="nav-item  px-2">
                    <a class="nav-link px-3 py-1 " href="partner-with-us.aspx">Partner With Us</a>
                </li> -->
                 <li class="nav-item  px-2">
                <a class="nav-link px-3 py-1 <%= GetActiveClass("loanagainstproperty.aspx") %>" href="loanagainstproperty.aspx">Loan Against Property</a>
            </li>
            <li class="nav-item   px-2">
                <a class="nav-link px-3 py-1 <%= GetActiveClass("referralpartner.aspx") %> ">
                    <asp:Button ID="mobilebtnreferallalead"  runat="server" OnClick="btnreferallalead_Click" Text="Refer a lead" style="padding-left:0px;padding-right:0px;" />

                </a>
            </li>
            <li class="nav-item  px-2">
                <a class="nav-link px-3 py-1 <%= GetActiveClass("referralpartner.aspx") %> ">
                    <asp:Button ID="mobileBtnenroll" runat="server" OnClick="Btnenroll_Click" Text="Enroll now" style="padding-left:0px;padding-right:0px;" />
                </a>
            </li>


            <li class="nav-item  px-2">
                <a class="nav-link px-3 py-1 <%= GetActiveClass("jobs.aspx") %>" href="jobs.aspx">Jobs</a>
            </li>
            <li class="nav-item  px-2">
                <a class="nav-link px-3 py-1 <%= GetActiveClass("emicalculator.aspx") %>" href="emicalculator.aspx">EMI Calculator</a>
            </li>
             <li class="nav-item  px-2">
                <a class="nav-link px-3 py-1 <%= GetActiveClass("blog.aspx") %>" href="blog.aspx">Blog</a>
            </li>
            <!-- <li class="nav-item  px-2">
                    <a class="nav-link px-3 py-1 " href="faq.html">FAQ</a>
                </li> -->
            <li class="nav-item  px-2">
                <a class="nav-link px-3 py-1 <%= GetActiveClass("contact.aspx") %>" href="contact.aspx">Contact</a>
            </li>

        </ul>
    </div>
</header>
<script type="text/javascript">



    document.addEventListener("DOMContentLoaded", function () {
        const currentPage = window.location.pathname.split("/").pop().toLowerCase();
        const menuItems = document.querySelectorAll(".menu-item a"); 

        menuItems.forEach(link => {
            const linkHref = link.getAttribute("href"); /

            if (linkHref) {
                const linkPage = linkHref.split("/").pop().toLowerCase();

                // Debugging outputs
                //console.log(`Checking: ${linkPage} against current page: ${currentPage}`);

                if (linkPage === currentPage) {
                    link.classList.add("active"); 
                   // console.log(`Active class added to: ${linkHref}`);
                }
            } else {
                //console.warn(`No href attribute found for link:`, link);
            }
        });
    });





</script>
