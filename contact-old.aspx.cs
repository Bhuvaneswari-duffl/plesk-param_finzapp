using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Net;
using System.Net.Mail;
public partial class contact : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
       
        string filePath = System.Web.HttpRuntime.AppDomainAppPath + "\\MailTemplates\\contactus.html";
        string body = string.Empty;

        using (StreamReader reader = new StreamReader(filePath))
        {
            body = reader.ReadToEnd();
        }
        body = body.Replace("{Name}", txtName.Text.Trim() ?? string.Empty);
        body = body.Replace("{EmailId}", txtEmailId.Text.Trim() ?? string.Empty);
        body = body.Replace("{Mobile}", txtMobile.Text.Trim() ?? string.Empty);
        body = body.Replace("{Message}", txtMessage.Text.Trim() ?? string.Empty);
       
        SendMail(body, "Finzapp (Website) - Enquiry", "vishysk@finzapp.com");
        MBox1.Show("Thanks for your interest. We’ll get in touch shortly. ", "Finzapp", Resources_MBox.MessageBoxIcons.Info, Resources_MBox.MessageBoxButtons.OK);
        clear();
    }
    protected void MBox1_BtnOkClicked(object sender, EventArgs e)
    {
        MBox1.Visible = false;
    }
    public void clear()
    {
        txtName.Text = "";
        txtEmailId.Text = "";
        txtMobile.Text = "";
        txtMessage.Text = "";
    }
    public void SendMail(string content, string subject, string tomail)
    {
        SmtpClient smtpClient = new SmtpClient();
        System.Net.Mail.MailMessage message = new System.Net.Mail.MailMessage();
        message.From = new MailAddress("finzapp<source@finzapp.com>");
        message.Subject = subject;
        message.To.Add(tomail);
        message.Bcc.Add("vishysk@panobiz.in");
        message.Body = content;
        message.IsBodyHtml = true;
        SmtpClient smtp = new SmtpClient();
        smtp.Host = "relay-hosting.secureserver.net";
        // smtp.Host = "smtp.gmail.com";
        // smtp.Port = 587;
        smtp.EnableSsl = false;
        smtp.UseDefaultCredentials = true;
        smtp.Credentials = new System.Net.NetworkCredential("source@finzapp.com", "Source@135");
        smtp.Port = 25;
        smtp.Send(message);
    }
}