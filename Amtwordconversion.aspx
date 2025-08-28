<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Amtwordconversion.aspx.cs" Inherits="Amtwordconversion" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:TextBox ID="txtLoanAmtreq" runat="server" clientidmode="static" CssClass="floating-input rupee-symbol"
              autocomplete="off" placeholder="Loan Amount Required *" ></asp:TextBox>
            <span class="error"><asp:RequiredFieldValidator ID="reqamt" runat="server"
                                                    ValidationGroup="val" Display="Dynamic" 
                                                    ControlToValidate="txtLoanAmtreq" ErrorMessage="Enter loan amount required">
                                                </asp:RequiredFieldValidator>
                <asp:Label ID="lblamt" clientidmode="static" runat="server"></asp:Label></span>

        </div>
<script src = "https://code.jquery.com/jquery-1.10.2.js"></script>
<script src = "https://code.jquery.com/ui/1.10.4/jquery-ui.js"></script>

    <script type="text/javascript">
        $('#txtLoanAmtreq').blur(function ()
        {
            var txtamt = $('#txtLoanAmtreq').val();
            if (txtamt != '') {
                $.ajax({
                    type: "POST",
                    url: "Amtwordconversion.aspx/AmttowordConversion",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    data: '{stAmt: "' + $("#<%=txtLoanAmtreq.ClientID%>")[0].value + '" }',
                    success: function (data) {
                        $('#lblamt').text(data.d);
                    },
                    error: (xhr) => {
                        var responseText = jQuery.parseJSON(xhr.responseText);
                        alert(responseText.Message);
                    }
                });
            }
            else {
                $('#lblamt').text("");
            }
        });  
	</script>
</form></body>
</html>
