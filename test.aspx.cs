using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Net;
using System.Net.Mail;
using System.Data;

public partial class test : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

        //SendMail("test", "test mail", "leads@finzapp.com");
       tt();

    }
    public void SendMail(string content, string subject, string tomail)
    {
        SmtpClient smtpClient = new SmtpClient();
        System.Net.Mail.MailMessage message = new System.Net.Mail.MailMessage();
        message.From = new MailAddress("finzapp<source@finzapp.com>");
        message.Subject = subject;
        message.To.Add(tomail);
        message.Bcc.Add("vishysk@panobiz.in");
        message.Bcc.Add("asmvelan@parampriti.com");
        message.Body = content;
        message.IsBodyHtml = true;
        SmtpClient smtp = new SmtpClient();
       // smtp.Host = "relay-hosting.secureserver.net";
         smtp.Host = "smtp.gmail.com";
         smtp.Port = 587;
        smtp.EnableSsl = false;
        smtp.UseDefaultCredentials = true;
        smtp.Credentials = new System.Net.NetworkCredential("source@finzapp.com", "Source@135");
        smtp.Port = 25;
        smtp.Send(message);
    }
    public void tt()
        {

        MailMessage msg = new MailMessage();
        msg.To.Add("refp@finzapp.com");
        msg.From = new MailAddress("finzapp<inputsfrom@sitequery.info>");
        msg.Subject = "Azure Web App Email using smtp.office365.com";
        msg.Body = "Test message using smtp.office365.com on Azure from a Web App";
        msg.IsBodyHtml = true;
        SmtpClient client = new SmtpClient();
        client.UseDefaultCredentials = false;
        client.Credentials = new System.Net.NetworkCredential("Source@finzapp.com", "Finz@!@#$");
        client.Port = 25;
        client.Host = "relay-hosting.secureserver.net";
        client.DeliveryMethod = SmtpDeliveryMethod.Network;
        client.EnableSsl = false;
        client.Send(msg);
    }

}