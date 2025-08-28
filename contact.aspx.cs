using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Net.Mail;
using System.IO;

public partial class contact : System.Web.UI.Page
{
    Contactnew contactnew = new Contactnew();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindStates();
        }
    }

    protected void ddlstate_SelectedIndexChanged(object sender, EventArgs e)
    {
        BindCities(ddlstate.SelectedValue);
    }


    private void BindStates()
    {
        // Dictionary to store states and their IDs
        var states = new Dictionary<string, string>
    {
        { "MH", "Maharashtra" },
        { "TN", "Tamil Nadu" }
    };

        ddlstate.DataSource = states;
        ddlstate.DataTextField = "Value";
        ddlstate.DataValueField = "Key";
        ddlstate.DataBind();
        ddlstate.Items.Insert(0, new ListItem(" Select State ", ""));
    }


    private void BindCities(string stateId)
    {
        ddlCity.Items.Clear();
        var cities = new List<string>();

        switch (stateId)
        {
            case "MH":
                cities = new List<string> { "Mumbai", "Pune" };
                break;
            case "TN":
                cities = new List<string> { "Chennai" };
                break;
        }

        ddlCity.DataSource = cities;
        ddlCity.DataBind();
        ddlCity.Items.Insert(0, new ListItem(" Select City ", ""));
        ddlCity.Items.Add(new ListItem("Other", "Other"));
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
            else if (string.IsNullOrEmpty(txtMobileNo.Text))
                stError = "Enter your mobile no";
            else if (string.IsNullOrEmpty(txtEmailId.Text))
                stError = "Enter your email id";


            if (string.IsNullOrEmpty(stError))
            {


                contactnew.Name = txtName.Text.Trim() ?? string.Empty;
                contactnew.MobileNo = txtMobileNo.Text.Trim() ?? string.Empty;
                contactnew.EmailId = txtEmailId.Text.Trim() ?? string.Empty;
                contactnew.Message = txtMessage.Text.Trim() ?? string.Empty;

                int ret = contactnew.AddContact(contactnew);
                if (ret == -1)
                {

                    string emailBody = PopulateEmailBody();
                    string stSubject = "Finzapp - Contact Page Enquiry";
                    sendMail(stSubject, emailBody, "vishysk@panobiz.in");

                    string thankyouemailBody = PopulateThankYouEmailBody();
                    string stThankYouSubject = "Finzapp | Thanks for Contacting us";
                    sendThankYouMail(stThankYouSubject, thankyouemailBody, txtEmailId.Text.Trim());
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
        txtEmailId.Text = "";
        ddlCity.SelectedIndex = 0;
        txtMessage.Text = "";


    }

    public string PopulateEmailBody()
    {
        string body = string.Empty;
        using (StreamReader reader = new StreamReader(Server.MapPath("mailtemplate/Contact-Form.html")))
        {
            body = reader.ReadToEnd();
        }
        body = body.Replace("{FirstName}", txtName.Text.Trim() ?? string.Empty);
        body = body.Replace("{Email}", txtEmailId.Text.Trim() ?? string.Empty);
        body = body.Replace("{Mobile}", txtMobileNo.Text.Trim() ?? string.Empty);
        body = body.Replace("{state}", ddlstate.SelectedItem.Text);
        body = body.Replace("{city}", ddlCity.SelectedItem.Text);
        body = body.Replace("{Message}", txtMessage.Text.Trim() ?? string.Empty);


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

    public static void sendMail(string subject, string body, string stTomail)
    {

        try
        {
            var SmtpClient = new SmtpClient();
            System.Net.Mail.MailMessage message = new System.Net.Mail.MailMessage();
            message.From = new MailAddress("forms@quick-query.info", subject);
            message.Subject = subject;
            message.To.Add(stTomail);

            message.CC.Add("veni@duffldigital.com");
            message.CC.Add("2admin@panobiz.in");
            message.CC.Add("omprakash.m@panobiz.in");
            // message.Bcc.Add("vignesh@duffldigital.com");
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