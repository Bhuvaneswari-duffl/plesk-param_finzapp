<%@ Page Language="C#" AutoEventWireup="true" CodeFile="blog.aspx.cs" Inherits="blog" %>
<%@ Register Src="~/Includes/Navbar.ascx" TagName="UH1" TagPrefix="UH1" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Blog</title>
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
    <link rel="stylesheet" href="css-new/rborder-style.css">
    <link rel="stylesheet" href="css-new/blog.css">

    <style>
        .simple-pagination ul {
            margin: 0 0 20px;
            padding: 0;
            list-style: none;
            text-align: center;
        }

        .simple-pagination li {
            display: inline-block;
            margin-right: 5px;
        }

            .simple-pagination li a,
            .simple-pagination li span {
                color: #666;
                padding: 5px 10px;
                text-decoration: none;
                border: 1px solid #EEE;
                background-color: #FFF;
                box-shadow: 0px 0px 10px 0px #EEE;
            }

        .simple-pagination .current {
            color: #FFF;
            background-color: #FF7182;
            border-color: #FF7182;
        }

        .simple-pagination .prev.current,
        .simple-pagination .next.current {
            background: #e04e60;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <UH1:UH1 ID="header" runat="server" />
        <div class="banner-section">
            <img src="images-new/blog-bg.jpg" class="w-100 img-fluid">
            <div class="banner-heading">
                <div class="">
                    <h2>Blog</h2>
                </div>
            </div>
        </div>

        <section>
            <div class="blog-container">
                <div class="blogdetailsgroup">
                    <div class="row mx-0">
                        <asp:Repeater ID="Repeater1" OnItemCommand="Repeater1_ItemCommand" runat="server">
                            <ItemTemplate>
                                <div class="col-lg-4 col-md-6 blog-box borders-all ">
                                    <div class="blog-img-box">
                                        <img src='<%# ResolveUrl("~/images/blog/") + Eval("BlogImage") %>' class="img-fluid">

                                        <div class="blog-date">
                                            <p><%# Eval("BlogDate", "{0:dd/MMM/yyyy}") %></p>
                                        </div>
                                    </div>
                                    <div class="blog-content">
                                        <h2><%# Eval("BlogTitle")%></h2>
                                        <p><%# Eval("ShortDescription")%></p>
                                        <asp:LinkButton ID="btn" CommandName="Redirect" CommandArgument='<%# Eval("BlogId") %>' runat="server">
                                            Read more
                                        <img src="images-new/blog/read-more.svg">
                                        </asp:LinkButton>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                       
                    </div>
                </div>
            </div>
        </section>
        <br>
        <%--<div id="pagination-container"></div>--%>
        <br>
        <br>
        <footer>
            <div class="col-lg-11 row mx-auto">
                <div class="col-lg-4 col-sm-6 text-sm-left text-center">
                    <span>©</span>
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
                        <h5 class="modal-title w-100 text-center" id="disclaimerModalLabel">Disclaimer</h5>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close"
                            style="position: absolute; right: 15px; outline: none;">
                            <span aria-hidden="true">&times;</span>
                        </button>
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
        <script src="js-new/simplepagination.js"></script>

        <%--js pagination--%>
      <%--  <script>
            var items = $(".blog-box");
            var numItems = items.length;
            var perPage = 9;
            items.slice(perPage).hide();
            $('#pagination-container').pagination({
                items: numItems,
                itemsOnPage: perPage,
                prevText: "&laquo; Prev",
                nextText: "Next &raquo;",
                onPageClick: function (pageNumber) {
                    var showFrom = perPage * (pageNumber - 1);
                    var showTo = showFrom + perPage;
                    items.hide().slice(showFrom, showTo).show();
                }
            });
        </script>--%>
    </form>
</body>
</html>
