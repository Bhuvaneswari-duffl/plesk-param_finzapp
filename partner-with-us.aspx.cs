using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Net.Mail;
using System.IO;


public partial class partner_with_us : System.Web.UI.Page
{
    Partner partner = new Partner();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {

        }
    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        InsertData();
        Clear();
    }
    public void InsertData()
    {
        thankyou.Attributes.Add("style", "display:none");

        try
        {

            string stError = string.Empty;
            if (string.IsNullOrEmpty(txtName.Text))
                stError = "Enter your name";
            else if (string.IsNullOrEmpty(txtLocation.Text))
                stError = "Enter your location";
            else if (string.IsNullOrEmpty(txtMobileNo.Text))
                stError = "Enter your mobile no";
            else if (string.IsNullOrEmpty(txtEmailId.Text))
                stError = "Enter your email id";
            // else if (string.IsNullOrEmpty(txtCompanyname.Text))
            //     stError = "Enter your company name";
            // else if (string.Equals(ddlYouarea.SelectedItem.Text,""))
            //     stError = "Select what you belong to";
            else if (string.IsNullOrEmpty(txtRemerks.Text))
                stError = "Enter your remarks";

            if (string.IsNullOrEmpty(stError))
            {
                string styouarea = string.Empty;
                // if (!string.Equals(ddlYouarea.SelectedItem.Text, ""))
                //     styouarea = ddlYouarea.SelectedItem.Text.Trim();


                partner.Name = txtName.Text.Trim() ?? string.Empty;
                partner.MobileNo = txtMobileNo.Text.Trim() ?? string.Empty;
                partner.Location = txtLocation.Text.Trim() ?? string.Empty;
                partner.EmailId = txtEmailId.Text.Trim() ?? string.Empty; 
                partner.Remarks = txtRemerks.Text.Trim() ?? string.Empty;
                partner.CompanyName = "";
                partner.Youarea = "";

                int ret = partner.AddPartner(partner);
                if (ret == -1)
                {
                   
                    string emailBody = PopulateEmailBody(styouarea);
                    string stSubject = "Finzapp - Partner with us | New Enquiry";
                    //sendMail(stSubject, emailBody, "veni@duffldigital.com");

                    string thankyouemailBody = PopulateThankYouEmailBody();
                    string stThankYouSubject = "Finzapp | Thanks for Applying";
                    //sendThankYouMail(stThankYouSubject, thankyouemailBody, txtEmailId.Text.Trim());
                    thankyou.Attributes.Add("style", "display:block");
                   

                }


            }

        }
        catch (Exception ex)
        {
            Response.Write(ex.ToString());
        }
    }
    public void Clear()
    {
        txtName.Text = "";
        txtMobileNo.Text = "";
        txtLocation.Text = "";
        txtEmailId.Text = "";
        txtRemerks.Text = "";       
       
        txtCompanyname.Text = "";
        ddlYouarea.SelectedIndex = 0;

    }

    public string PopulateEmailBody(string styouarea)
    {
        string body = string.Empty;
        using (StreamReader reader = new StreamReader(Server.MapPath("mailtemplate/Partner-withus-enquiry.html")))
        {
            body = reader.ReadToEnd();
        }
        body = body.Replace("{FirstName}", txtName.Text.Trim() ?? string.Empty);
        body = body.Replace("{Email}", txtEmailId.Text.Trim() ?? string.Empty);
        body = body.Replace("{Mobile}", txtMobileNo.Text.Trim() ?? string.Empty);
        body = body.Replace("{Location}", txtLocation.Text.Trim() ?? string.Empty);
        body = body.Replace("{Remarks}", txtRemerks.Text.Trim() ?? string.Empty);
        body = body.Replace("{Companyname}", "" );
        body = body.Replace("{Youarea}", styouarea);
        
        return body;
    }

    public string PopulateThankYouEmailBody()
    {
        string body = string.Empty;
        using (StreamReader reader = new StreamReader(Server.MapPath("mailtemplate/Thankyou.html")))
        {
            body = reader.ReadToEnd();
        }
        body = body.Replace("{Name}", txtName.Text.Trim() ?? string.Empty);

        return body;
    }
   
    public static void sendThankYouMail(string subject, string body, string stTomail)
    {

        try
        {
            var SmtpClient = new SmtpClient();
            System.Net.Mail.MailMessage message = new System.Net.Mail.MailMessage();
            message.From = new MailAddress("forms@quick-query.info", subject);
            message.Subject = subject;
            message.To.Add(stTomail);
            // message.Bcc.Add("forms@quick-query.info");
            message.Body = body;
            message.IsBodyHtml = true;
            SmtpClient.EnableSsl = false;
            SmtpClient.Send(message);



        }
        catch (Exception ex)
        {

        }

    }

    // public static void sendMail(string subject, string body, string stTomail)
    // {

    //     try
    //     {
    //         var SmtpClient = new SmtpClient();
    //         System.Net.Mail.MailMessage message = new System.Net.Mail.MailMessage();
    //         message.From = new MailAddress("forms@quick-query.info", subject);
    //         message.Subject = subject;
    //         message.To.Add(stTomail);
    //         // message.Bcc.Add("forms@quick-query.info");
    //         message.Body = body;
    //         message.IsBodyHtml = true;
    //         SmtpClient.EnableSsl = false;
    //         SmtpClient.Send(message);



    //     }
    //     catch (Exception ex)
    //     {

    //     }

    // }
}