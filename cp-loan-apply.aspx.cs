using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Net.Mail;
using System.IO;
using System.Text;
using System.Data;


public partial class apply_now : System.Web.UI.Page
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
            string stProductGrp = string.Empty;


            if (!string.Equals(ddlProduct.SelectedItem.Text, ""))
                     stProductGrp = ddlProduct.SelectedItem.Text.Trim();


            if (string.IsNullOrEmpty(txtName.Text))
                stError = "Enter your name";
            else if (string.IsNullOrEmpty(txtMobileNo.Text))
                stError = "Enter your mobile no";
            else if (string.Equals(ddlLocation.SelectedItem.Text, ""))
                stError = "Select location";
            else if (string.Equals(ddlProduct.SelectedItem.Text, ""))
                stError = "Select Product";
            else if (string.IsNullOrEmpty(txtloanamt.Text))
                stError = "Enter loan amount";
            else if (string.Equals(ddlTurnOver.SelectedItem.Text, ""))
                stError = "Select turn over";
            else if (string.Equals(ddlnoyrs.SelectedItem.Text, ""))
                stError = "Select no. of years";
            else if (string.Equals(ddlITR.SelectedItem.Text, ""))
                stError = "Is ITR available for last 2 years";
            // else if (string.Equals(ddlGST.SelectedItem.Text, ""))
            //     stError = "Is GST Registration Done";
            // else if (string.Equals(ddlentity.SelectedItem.Text, ""))
            //     stError = "Select type of entity";
            //else if (string.IsNullOrEmpty(txtEmailId.Text))
            //    stError = "Enter your email id";

            if (string.IsNullOrEmpty(stError))
            {
                partner.Name = txtName.Text.Trim() ?? string.Empty;
                partner.MobileNo = txtMobileNo.Text.Trim() ?? string.Empty;
                partner.Location = ddlLocation.SelectedItem.Text.Trim();
                //partner.EmailId = txtEmailId.Text.Trim() ?? string.Empty; 
                partner.Product = ddlProduct.SelectedItem.Text.Trim();
                partner.LoanAmt = txtloanamt.Text.Trim() ?? string.Empty;
                partner.Turnover = ddlTurnOver.SelectedItem.Text.Trim();
                partner.Noyrs = ddlnoyrs.SelectedItem.Text.Trim();
                partner.ITR = ddlITR.SelectedItem.Text.Trim();
                partner.GST = string.Empty;
                partner.Entity = string.Empty;
                partner.Remarks = txtRemerks.Text.Trim() ?? string.Empty;
                partner.LocationType = txtLocationType.Text.Trim() ?? string.Empty;

                int ret = partner.Add_ApplyNow(partner);
                if (ret == -1)
                {
                    string emailBody = PopulateEmailBody();
                    string stSubject = "Finzapp - Campaign Enquiry | "+ txtName.Text.Trim() + " - Applied for " + stProductGrp.Trim();
                    //sendMail(stSubject, emailBody, "vishysk@panobiz.in");
                    sendMail(stSubject, emailBody, "vishysk@panobiz.in");

                    //string thankyouemailBody = PopulateThankYouEmailBody();
                    //string stThankYouSubject = "Finzapp | Thanks for Applying";
                    //sendThankYouMail(stThankYouSubject, thankyouemailBody, txtEmailId.Text.Trim());
                    //thankyou.Attributes.Add("style", "display:block");
                    Response.Redirect("cp-thankyou.aspx");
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
        ddlLocation.Text = "";
        //txtEmailId.Text = "";
        txtRemerks.Text = "";
        txtLocationType.Text = "";
        ddlProduct.SelectedIndex = 0;
        txtloanamt.Text = "";
        ddlTurnOver.SelectedIndex = 0;
        ddlnoyrs.SelectedIndex = 0;
        ddlITR.SelectedIndex = 0;
        //ddlGST.SelectedIndex = 0;
        //ddlentity.SelectedIndex = 0;
    }

    public string PopulateEmailBody()
    {
        string body = string.Empty;
        using (StreamReader reader = new StreamReader(Server.MapPath("mailtemplate/Campaign-Applynow.html")))
        {
            body = reader.ReadToEnd();
        }
        body = body.Replace("{FirstName}", txtName.Text.Trim() ?? string.Empty);
        body = body.Replace("{Product}", ddlProduct.Text.Trim() ?? string.Empty);
        body = body.Replace("{Loanamount}", txtloanamt.Text.Trim() ?? string.Empty);
        body = body.Replace("{Turnover}", ddlTurnOver.Text.Trim() ?? string.Empty);
        body = body.Replace("{Years}", ddlnoyrs.Text.Trim() ?? string.Empty);
        body = body.Replace("{ITR}", ddlITR.Text.Trim() ?? string.Empty);
        //body = body.Replace("{GST}", ddlGST.Text.Trim() ?? string.Empty);
        //body = body.Replace("{Entity}", ddlentity.Text.Trim() ?? string.Empty);
        body = body.Replace("{Mobile}", txtMobileNo.Text.Trim() ?? string.Empty);
        body = body.Replace("{Location}", ddlLocation.Text.Trim() ?? string.Empty);
        body = body.Replace("{Remarks}", txtRemerks.Text.Trim() ?? string.Empty);

        return body;
    }

    //public string PopulateThankYouEmailBody()
    //{
    //    //string body = string.Empty;
    //    //using (StreamReader reader = new StreamReader(Server.MapPath("mailtemplate/Thankyou.html")))
    //    //{
    //    //    body = reader.ReadToEnd();
    //    //}
    //    //body = body.Replace("{Name}", txtName.Text.Trim() ?? string.Empty);

    //    //return body;
    //}

    public static void sendThankYouMail(string subject, string body, string stTomail)
    {
        try
        {
            var SmtpClient = new SmtpClient();
            System.Net.Mail.MailMessage message = new System.Net.Mail.MailMessage();
            message.From = new MailAddress("forms@quick-query.info", subject);
            message.Subject = subject;
            message.To.Add(stTomail);
            message.Bcc.Add("veni@duffldigital.com");
            message.Body = body;
            message.IsBodyHtml = true;
            SmtpClient.EnableSsl = false;
            SmtpClient.Send(message);
        }
        catch (Exception ex)
        {

        }
    }

    public static void sendMail(string subject, string body, string stTomail)
    {

        try
        {
            var SmtpClient = new SmtpClient();
            System.Net.Mail.MailMessage message = new System.Net.Mail.MailMessage();
            message.From = new MailAddress("forms@quick-query.info", subject);
            message.Subject = subject;
            message.To.Add(stTomail);
           //message.Bcc.Add("forms@quick-query.info");
            message.Bcc.Add("veni@duffldigital.com");
            message.Body = body;
            message.IsBodyHtml = true;
            SmtpClient.EnableSsl = false;
            SmtpClient.Send(message);



        }
        catch (Exception ex)
        {

        }

    }
}