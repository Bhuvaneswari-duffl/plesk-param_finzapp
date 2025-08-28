using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text;
using System.IO;
using System.Net.Mail;
using System.Net;
public partial class events : System.Web.UI.Page
{


    protected void Page_Load(object sender, EventArgs e)
    {
        submitpopup.Attributes.Add("style", "display:none");
        if (!IsPostBack)
        {
            BindStates();
        }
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
        ddlstate.Items.Insert(0, new ListItem("Select State", ""));
    }


    protected void ddlstate_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (!string.IsNullOrEmpty(ddlstate.SelectedValue))
        {
            BindCities(ddlstate.SelectedValue);
        }
        else
        {
            ddlCity.Items.Clear();
            ddlCity.Items.Insert(0, new ListItem("Select City", ""));
        }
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
        ddlCity.Items.Insert(0, new ListItem("Select City", ""));
        ddlCity.Items.Add(new ListItem("Other", "Other"));
    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        try
        {
            string strError = string.Empty;
            string stname = txtName.Text.Trim();
            string stemailid = txtemailid.Text.Trim();
            string stmobile = txtMobileNo.Text.Trim();
            string stcity = ddlCity.SelectedItem.Value;
            string stgender = ddlGender.SelectedItem.Value;


            if (string.IsNullOrEmpty(stname))
                strError = "enter name";
            else if (string.IsNullOrEmpty(stemailid))
                strError = "enter email id";
            else if (string.IsNullOrEmpty(stmobile))
                strError = "enter mobile no";
            else if (string.IsNullOrEmpty(stcity))
                strError = "enter city";
            else if (string.IsNullOrEmpty(stgender))
                strError = "enter gender";



            if (string.IsNullOrEmpty(strError))
            {
                // add.LoanAmount = stloanamount;
                // add.Name = stname;
                // add.Mobile = stmobile;
                // add.Occupation = stoccupation;
                // add.City = stcity;
                // add.State = ststate;
                // add.LoanProduct = stloanproduct; 
                // add.AddedDate = Utility.IndianTime;

                // int ret = 0;
                // ret = add.AddSalesMgmt(add);
                // if (ret == -1)
                // {
                string emailbody = PopulateEmailBody(stname);
                SendMail(new string[] { stemailid }, "Finzapp - Connectors", emailbody);
                string adminemailbody = PopulateAdminEmailBody();
                SendMailAdmin(new string[] { "admin2@panobiz.in", "", "vishysk@panobiz.in", "Veni@duffldigital.com" }, "Finzapp - Connectors", adminemailbody);

               // SendMail("admin2@panobiz.in, omprakash.m@panobiz.in, vishysk@panobiz.in", "Panobiz - Loan Enquiry", adminemailbody);
                submitpopup.Attributes.Add("style", "display:block");
                clear();
                // }
            }
            else
            {
                lblmsg.Text = strError;
            }
        }
        catch (Exception ex)
        {
            SendMailIssue(new string[] { "bhuvaneswari@duffldigital.com", "veni@duffldigital.com", "vignesh@duffldigital.com", "Muthuraman@duffldigital.com" }, "Finzapp connectors Page:Error", ex.ToString());
        }
    }

    public void SendMailAdmin(string[] ToMails, string Subject, string body)
    {
        try
        {
            using (System.Net.Mail.MailMessage mm = new System.Net.Mail.MailMessage())
            {
                mm.From = new MailAddress("info@quick-query.info", "Finzapp - Connectors");
                foreach (var toMail in ToMails)
                {
                    mm.To.Add(new MailAddress(toMail));
                }
                //               mm.CC.Add("veni@duffldigital.com"); 
                // mm.CC.Add("maniyarasan@duffldigital.com"); 
                mm.Subject = Subject;
                mm.Body = body;
                mm.IsBodyHtml = true;

                SmtpClient smtp = new SmtpClient
                {
                    Host = "relay-hosting.secureserver.net",
                    Credentials = new NetworkCredential("info@quick-query.info", "info2023##"),
                    Port = 25,
                    UseDefaultCredentials = true,
                    EnableSsl = false
                };
                smtp.Send(mm);
            }
        }
        catch (Exception ex)
        {

        }
    }
    public void SendMail(string[] ToMails, string Subject, string body)
    {
        try
        {
            using (System.Net.Mail.MailMessage mm = new System.Net.Mail.MailMessage())
            {
                mm.From = new MailAddress("info@quick-query.info", "Finzapp - Connectors");
                foreach (var toMail in ToMails)
                {
                    mm.To.Add(new MailAddress(toMail));
                }

                mm.Subject = Subject;
                mm.Body = body;
                mm.IsBodyHtml = true;

                SmtpClient smtp = new SmtpClient
                {
                    Host = "relay-hosting.secureserver.net",
                    Credentials = new NetworkCredential("info@quick-query.info", "info2023##"),
                    Port = 25,
                    UseDefaultCredentials = true,
                    EnableSsl = false
                };
                smtp.Send(mm);
            }
        }
        catch (Exception ex)
        {

        }
    }
    public void SendMailIssue(string[] ToMails, string Subject, string body)
    {
        try
        {
            using (System.Net.Mail.MailMessage mm = new System.Net.Mail.MailMessage())
            {
                mm.From = new MailAddress("info@quick-query.info", "Finzapp - Connectors");
                foreach (var toMail in ToMails)
                {
                    mm.To.Add(new MailAddress(toMail));
                }
                //mm.CC.Add("veni@duffldigital.com");
                mm.CC.Add("muthuraman@duffldigital.com");
                mm.Subject = Subject;
                mm.Body = body;
                mm.IsBodyHtml = true;

                SmtpClient smtp = new SmtpClient
                {
                    Host = "relay-hosting.secureserver.net",
                    Credentials = new NetworkCredential("info@quick-query.info", "info2023##"),
                    Port = 25,
                    UseDefaultCredentials = true,
                    EnableSsl = false
                };
                smtp.Send(mm);
            }
        }
        catch (Exception ex)
        {

        }
    }




    public string PopulateEmailBody(string stName)
    {
        string body = string.Empty;
        try
        {
            using (StreamReader reader = new StreamReader(Server.MapPath("MailTemplates/finzapp-ThankYou.html")))
            {
                body = reader.ReadToEnd();
            }
            body = body.Replace("{Name}", stName.Trim());

        }
        catch (Exception ex)
        {

        }
        return body;
    }

    public string PopulateAdminEmailBody()
    {
        string body = string.Empty;
        try
        {
            using (StreamReader reader = new StreamReader(Server.MapPath("MailTemplates/finzapp-ConnectorsEnquiryDetails.html")))
            {
                body = reader.ReadToEnd();
            }
            body = body.Replace("{Name}", txtName.Text.Trim() ?? string.Empty);
            body = body.Replace("{Emailid}", txtemailid.Text.Trim() ?? string.Empty);
            body = body.Replace("{Gender}", ddlGender.SelectedItem.Value);
            body = body.Replace("{MobileNo}", txtMobileNo.Text.Trim() ?? string.Empty);
            if (ddlCity.SelectedItem.Value == "Other")
            {
                body = body.Replace("{City}", txtcity.Text);
            }
            else
            {
                body = body.Replace("{City}", ddlCity.SelectedItem.Value);
            }

        }
        catch (Exception ex)
        {

        }
        return body;
    }
    public void clear()
    {
        txtName.Text = "";
        ddlGender.SelectedIndex = 0;
        txtMobileNo.Text = "";

        ddlCity.Items.Clear();
        ddlCity.Items.Insert(0, new ListItem("Select City", ""));
        ddlstate.SelectedIndex = 0;
        lblmsg.Text = "";
        txtemailid.Text = "";

        txtcity.Text = "";
    }

}