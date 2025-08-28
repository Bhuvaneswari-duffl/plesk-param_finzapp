using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text;
using System.Net.Mail;
using System.IO;
using System.Net;

public partial class welcome : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        thankyou.Attributes.Add("style", "display:none");
        try
        {
            string emailBody = PopulateEmailBody();
            string stSubject = txtName.Text.Trim() + " | Enquiry | Finzapp";
            sendEnquiryGodaddyMail(stSubject, emailBody);            
            thankyou.Attributes.Add("style", "display:block");
            Clear();
            btnSubmit.Text = "Submit";
            btnSubmit.Attributes.Add("Enabled", "true");
        }
        catch (Exception ex)
        {

        }
    }
    public void Clear()
    {
        txtName.Text = "";
        txtMobileNo.Text = "";
        txtLoanAmountReq.Text = "";
        ddlLoacation.SelectedIndex = 0;
        ddlProduct.SelectedIndex = 0;
    }
    public void sendEnquiryGodaddyMail(string subject, string body)
    {


        try
        {
            var SmtpClient = new SmtpClient();
            System.Net.Mail.MailMessage message = new System.Net.Mail.MailMessage();
            message.From = new MailAddress("forms@quick-query.info", "Finzapp");
            message.Subject = subject;
            message.To.Add("veni@duffldigital.com");
            //message.To.Add("support@tubelightproduction.com");
            message.CC.Add("formtest.ppweb@gmail.com");

            message.Body = body;
            message.IsBodyHtml = true;
            SmtpClient.EnableSsl = false;
            SmtpClient.Send(message);



        }
        catch (Exception ex)
        {

        }

    }
   
    public string PopulateEmailBody()
    {
        string body = string.Empty;
        using (StreamReader reader = new StreamReader(Server.MapPath("mailtemplate/Enquiry-Form.html")))
        {
            body = reader.ReadToEnd();
        }
        body = body.Replace("{FirstName}", txtName.Text.Trim());        
        body = body.Replace("{Mobile}", txtMobileNo.Text.Trim());
        body = body.Replace("{Location}", ddlLoacation.SelectedItem.Text.Trim());
        body = body.Replace("{Amount}", txtLoanAmountReq.Text.Trim());
        body = body.Replace("{Product}", ddlProduct.SelectedItem.Text.Trim());
        return body;
    }
    
}