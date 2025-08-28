using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Net.Mail;
using System.Net;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;
using System.Data;
using System.Security.Cryptography;
using System.Text;

public partial class referralpartner_new : System.Web.UI.Page
{

    Referralpartner RF = new Referralpartner();

    private static string _numbers = "0123456789";
    private static string emailid = string.Empty;
    private static string mobileno = string.Empty;
  
    private static int elapsedSeconds = 60;

    protected void Page_Load(object sender, EventArgs e)
    {
        //enrollform.Style.Add("Display", "none");
        //mobilenumberform.Style.Add("Display", "none");
        if (!IsPostBack)
        {
            //header.HiddenFieldValue = "0";


            BindStates();
            Timer1.Enabled = false;

            HttpCookie CookiePartnerRefer = Request.Cookies["btnPartnerRefer"];
            if (CookiePartnerRefer!=null) {
                if (!string.IsNullOrEmpty(Convert.ToString(CookiePartnerRefer.Value)))
                {
                 string strcookie= CookiePartnerRefer.Value.Replace("btnPartnerRefer=", "");
                    if (strcookie == "PartnerReferallpartner")
                    {
                        mobilenumberform.Style.Add("Display", "Block");
                        
                    }
                    else
                    {
                        mobilenumberform.Style.Add("Display", "none");
                    }



                }
            }


            HttpCookie CookieEnroll = Request.Cookies["btnEnroll"];
            if (CookieEnroll != null)
            {
                if (!string.IsNullOrEmpty(Convert.ToString(CookieEnroll.Value)))
                {

                    if (CookieEnroll.Value.Replace("btnEnroll=","") == "EnrollBtn")
                    {
                        enrollform.Style.Add("Display", "Block");
                        leftsideform.Style.Add("Display", "none");
                    }
                    else
                    {
                        enrollform.Style.Add("Display", "none");
                    }



                }

            }



                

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

        ddlstatenew.DataSource = states;
        ddlstatenew.DataTextField = "Value";
        ddlstatenew.DataValueField = "Key";
        ddlstatenew.DataBind();
        ddlstatenew.Items.Insert(0, new ListItem("Select", ""));
    }
    //private void BindrefStates()
    //{
    //    // Dictionary to store states and their IDs
    //    var states1 = new Dictionary<string, string>
    //{
    //    { "MH", "Maharashtra" },
    //    { "TN", "Tamil Nadu" }
    //};

    //    ddlstate.DataSource = states1;
    //    ddlstate.DataTextField = "Value";
    //    ddlstate.DataValueField = "Key";
    //    ddlstate.DataBind();
    //    ddlstate.Items.Insert(0, new ListItem("Select", ""));
    //}


    protected void ddlstatenew_SelectedIndexChanged(object sender, EventArgs e)
    {
        BindCities(ddlstatenew.SelectedValue);
    }


    protected void ddlstate_SelectedIndexChanged(object sender, EventArgs e)
    {
        BindrefCities(ddlstate.SelectedValue);
    }

    private void BindCities(string stateId)
    {
        ddlcitynew.Items.Clear();
        var cities1 = new List<string>();

        switch (stateId)
        {
            case "MH":
                cities1 = new List<string> { "Mumbai", "Pune" };
                break;
            case "TN":
                cities1 = new List<string> { "Chennai" };
                break;
        }

        ddlcitynew.DataSource = cities1;
        ddlcitynew.DataBind();
        ddlcitynew.Items.Insert(0, new ListItem("Select City", ""));
    }


    private void BindrefCities(string stateId)
    {
        //  ddlcity.Items.Clear();
        List<string> cities;

        switch (stateId)
        {
            case "MH":
                cities = new List<string> { "Mumbai", "Pune" };
                break;
            case "TN":
                cities = new List<string> { "Chennai" };
                break;
            default:
                cities = new List<string>();
                break;
        }

        if (cities.Count > 0)
        {
            ddlcity.DataSource = cities;
            ddlcity.DataBind();
        }

        ddlcity.Items.Insert(0, new ListItem("Select City", ""));
    }
    protected void btnSave_Click(object sender, EventArgs e)
    {

    }

    protected void btnSave1_Click(object sender, EventArgs e)
    {
        try
        {
            string strError = string.Empty;
            string stname = txtnamenew.Text.Trim();
            string stemailid = txtEmailIdnew.Text.Trim();
            string stmobile = txtnumbernew.Text.Trim();
            string stcity = ddlcitynew.SelectedItem.Text;
            string stgender = ddlgender.SelectedItem.Text;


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

            if (!IsalreadyexistReferalenroll(stmobile))
            {
                if (string.IsNullOrEmpty(strError))
                {
                    try
                    {
                        RF.strname = stname;
                        RF.strgender = stgender;
                        RF.strmobileno = stmobile;
                        mobileno = stmobile;
                        RF.stremailid = stemailid;
                        if (ddlcitynew.SelectedValue == "Other")
                        {
                            //RF.strcity = txtcity.Text;
                        }
                        else
                        {
                            RF.strcity = stcity;
                        }
                        RF.strstate = ddlstatenew.SelectedItem.Text;
                        int ret = 0;
                        ret = RF.AddReferrals(RF);
                        if (ret == 1)
                        {
                            string emailbody = PopulateEmailBody(txtnamenew.Text);
                            SendMail(new string[] { stemailid }, "Finzapp - Enroll Thank You Mail", emailbody);
                            string adminemailbody = PopulateAdminEmailBody();
                            SendMailAdmin(new string[] { "veni@duffldigital.com", "2admin@panobiz.in", "omprakash.m@panobiz.in" }, "Finzapp - Referral Enrolment Details", adminemailbody);

                            // SendMail("admin2@panobiz.in, omprakash.m@panobiz.in, vishysk@panobiz.in", "Panobiz - Loan Enquiry", adminemailbody);
                            // ClientScript.RegisterStartupScript(this.GetType(), "ShowResend", "document.getElementById('enrollsubmitpopup').style.display = 'block';", true);
                            Clearnew();


                            enrollalredyexist.Style.Add("display", "none");
                            submitpopup.Style.Add("display", "none");

                            OTPFormstart(mobileno);

                        }
                    }
                    catch (Exception EX)
                    {
                        SendMail(new string[] { "muthuraman@duffldigital.com", "", "", "" }, "Issue mail referralpartner-new.aspx page.btnSave1_Click() method", EX.Message);
                    }
                }
                else
                {
                    lblalready.Text = strError;
                    enrollalredyexist.Style.Add("display", "block");
                    submitpopup.Style.Add("display", "none");
                    //lblmsg.Text = strError;
                }
            }
            else
            {
                lblalready.Text = "Enroll details already exist";
                submitpopup.Style.Add("display", "none");
                enrollalredyexist.Style.Add("display", "block");
                enrollform.Style.Add("display", "block");
            }
        }
        catch (Exception ex)
        {

        }
    }






    public void Clearnew()
    {
        txtnamenew.Text = "";
        txtnumbernew.Text = "";
        txtEmailIdnew.Text = "";
        ddlgender.SelectedIndex = 0;
        ddlstatenew.SelectedIndex = 0;
        ddlcitynew.Items.Clear();
        ddlcitynew.Items.Insert(0, new ListItem("Select City", ""));
    }

    protected void btnverify_Click(object sender, EventArgs e)
    {
       
        if (!Isalreadyexist(txtverifynumber.Text))
        {
            lblnotvalid.Text = "Click here to register as our referral partner before referring a lead.";
            string script = "document.getElementById('mobilenumberform').style.display = 'block';";
            ScriptManager.RegisterStartupScript(this, GetType(), "ShowDiv", script, true);
        }
        else
        {
            Session["isreferallead"] = "true";
            OTPFormstart(txtverifynumber.Text);
            mobilenumberform.Style.Add("Display", "none");
        }
    }


    public void OTPFormstart(string number)
    {
        mobileno = number;
        Session["Mobilenumber"] = number;
        OTPgeneration();
        elapsedSeconds = 60;
        lblTimer.Text = String.Format("Elapsed time: {0} seconds", elapsedSeconds);
        Timer1.Enabled = true;
        btnOTPVerify.Visible = true;
        btnOTPVerify.Enabled = true;
        ClientScript.RegisterStartupScript(this.GetType(), "ShowResend", "document.getElementById('resend').style.display = 'none';", true);
        lblTimer.Style.Add("Display", "Block");
        otpbox.Style.Add("display", "Block");
        lblnotvalid.Text = "";
        
    }


    protected void Timer1_Tick(object sender, EventArgs e)
    {
        elapsedSeconds--;
        lblTimer.Text = String.Format("Elapsed time: {0} seconds", elapsedSeconds);
        if (elapsedSeconds <= 0)
        {
            lblmsgerror.Text = "";
            Timer1.Enabled = false;
            lblTimer.Text = "Time Up.";
            btnOTPVerify.Visible = false;
            resend.Style.Add("Display", "Block");
            ClientScript.RegisterStartupScript(this.GetType(), "ShowResend", "document.getElementById('resend').style.display = 'block';", true);
        }
    }
    #region Send OTP
    private void SendOTPSMS(string stMobileNo, string stOTP)
    {
        try
        {
            string Message = stOTP + " is your verification code to apply for loan request. Please ignore if not initiated by you. PANOBIZ";
            HttpWebRequest request = (HttpWebRequest)WebRequest.Create("http://sms.duffldigital.com/api/v2/sms/send?access_token=20982|4cIwOJzjftb80rQcAlrpbv0owUqkv5NbDkonMaVw&message=" + HttpUtility.UrlEncode(Message) + "&sender=PANOBI&to=" + stMobileNo + "&service=T&entity_id=1701159280568999610&template_id=1707173029422634571");
            HttpWebResponse response = (HttpWebResponse)request.GetResponse();
            Stream responseStream = response.GetResponseStream();
            StreamReader readStream = new StreamReader(responseStream, Encoding.UTF8);
            var _Result = readStream.ReadToEnd();

            //Response.Write(_Result);
        }
        catch (Exception ex)
        {
            Response.Write(ex.Message);
        }
    }
    #endregion

    protected void BtnResend_Click(object sender, EventArgs e)
    {
        lblmsgerror.Text = "";
        OTPgeneration();
        elapsedSeconds = 60;
        lblTimer.Text = String.Format("Elapsed time: {0} seconds", elapsedSeconds);
        Timer1.Enabled = true;
        resend.Style.Add("Display", "none");
        btnOTPVerify.Visible = true;
        ClientScript.RegisterStartupScript(this.GetType(), "ShowResend", "document.getElementById('resend').style.display = 'none';", true);

    }

    public static string GenerateOTP()
    {
        Random random = new Random();
        StringBuilder builder = new StringBuilder(6);
        string OTPCode = "";
        for (int i = 0; i < 4; i++)
        {
            builder.Append(_numbers[random.Next(0, _numbers.Length)]);
        }
        OTPCode = builder.ToString();
        return OTPCode;
    }

    public string maskmobileNo(string mobileNo)
    {
        string maskno = string.Empty;
        if (!string.IsNullOrEmpty(mobileNo))
        {
            char[] ch = new char[mobileNo.Length];
            for (int i = 0; i < mobileNo.Length; i++)
            {
                if (i < 7)
                {
                    ch[i] = 'X';
                }
                else
                {
                    ch[i] = mobileNo[i];
                }
            }

            maskno = new string(ch);
        }
        return maskno;
    }


    public void OTPgeneration()
    {
        txtotp1.Text = "";
        txtotp2.Text = "";
        txtotp3.Text = "";
        txtotp4.Text = "";


        try
        {
            //lblotpmsg.Visible = true;
            //txtverifynumber.Visible = true;
            string OTPcode = GenerateOTP();
            //otpdisplay.Text = OTPcode;
            hdnOTP.Value = OTPcode;
            RF.OTP = Convert.ToInt32(OTPcode);
            RF.strlPhone = Convert.ToString(Session["Mobilenumber"]);
            int ret = 0;

            ret = RF.UpdateLeadReferralsOTP(RF);
            if (ret == 1)
            {
                SendOTPSMS(Convert.ToString(Session["Mobilenumber"]), OTPcode);
               // txtverifynumber.Text = maskmobileNo(txtverifynumber.Text.Trim());
            }
            else
            {

            }
        }
        catch (Exception EX)
        {
            SendMail(new string[] { "muthuraman@duffldigital.com", "", "", "" }, "Issue mail referralpartner-new.aspx page.OTPgeneration() method", EX.Message);
        }


        //div_otp.Attributes.Add("style", "display:block");
        //div_verifybutton.Attributes.Add("style", "display:none");
    }


    protected void btnOTPVerify_Click(object sender, EventArgs e)
    {
        string otp = txtotp1.Text + txtotp2.Text + txtotp3.Text + txtotp4.Text;
        if (string.IsNullOrEmpty(txtotp1.Text) || string.IsNullOrEmpty(txtotp2.Text) || string.IsNullOrEmpty(txtotp3.Text) || string.IsNullOrEmpty(txtotp4.Text))
        {
            lblmsgerror.Text = "Enter OTP.";
        }
        else
        {
            if (elapsedSeconds > 0)
            {
                if (otp == hdnOTP.Value)
                {
                    string var = (Convert.ToString(Session["isreferallead"]));
                    if(var == "true")
                    {
                        
                        otpbox.Visible = false;
                        leftsideform.Style.Add("display", "none");
                        referralform.Style.Add("display", "Blcok");
                    }
                    else
                    {
                        otpbox.Visible = false;
                        enrollsubmitpopup.Style.Add("display", "block");
                    }
                }
                else
                {
                    lblmsgerror.Text = "Enter valid OTP";
                }

            }
        }
    }


    public bool Isalreadyexist(string number)
    {
        bool isavail = false;
        DataSet ds = RF.ViewAllReferralbynumber(number);
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            isavail = true;
        }

        return isavail;
    }

    public bool IsalreadyexistReferalenroll(string number)
    {
        bool isavail = false;
        DataSet ds = RF.ViewEnrollrefrralByNumber(number);
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            isavail = true;
        }

        return isavail;
    }

    protected void btnsubmitlead_Click(object sender, EventArgs e)
    {
        string strlabel = string.Empty;
        if (string.IsNullOrEmpty(txtname.Text) && string.IsNullOrEmpty(txtlastname.Text) && string.IsNullOrEmpty(txtmobileno.Text) && string.IsNullOrEmpty(ddlstate.SelectedValue) && string.IsNullOrEmpty(ddlcity.SelectedValue) && string.IsNullOrEmpty(ddlproduct.SelectedValue) && string.IsNullOrEmpty(txtamount.Text))
        {
            strlabel = "Fill the all field";
        }
        else if (string.IsNullOrEmpty(txtname.Text))
        {
            strlabel = "Enter first name";
        }
        else if (string.IsNullOrEmpty(txtlastname.Text))
        {
            strlabel = "Enter last name";
        }
        else if (string.IsNullOrEmpty(txtmobileno.Text))
        {
            strlabel = "Enter mobile number";
        }
        else if (string.IsNullOrEmpty(ddlstate.SelectedValue))
        {
            strlabel = "select state";
        }
        else if (string.IsNullOrEmpty(ddlcity.SelectedValue))
        {
            strlabel = "select city";
        }
        else if (string.IsNullOrEmpty(ddlproduct.SelectedValue))
        {
            strlabel = "select product";
        }
        else if (string.IsNullOrEmpty(txtamount.Text))
        {
            strlabel = "enter amount";
        }
        if (string.IsNullOrEmpty(strlabel))
        {

            int ret = 0;
            ret = ADDRefaralLead();
            if (ret == 1)
            {
                string emailbody = PopulateEmailBodyreferral(txtname.Text);//
                SendMail(new string[] { ""+emailid+"" }, "Finzapp - Referral Partner Thank you Mail", emailbody);
                string adminemailbody = PopulatereferalAdminEmailBody();
                SendMailAdmin(new string[] { "veni@duffldigital.com", "2admin@panobiz.in", "omprakash.m@panobiz.in" }, "Finzapp - Referral Lead Details", adminemailbody);
                submitpopup.Style.Add("display", "block");
                Clear();
                enrollform.Style.Add("display", "none");
            }
        }
    }


    public int ADDRefaralLead()
    {

        int ret = 0;
        try
        {


            RF.strFname = txtname.Text;
            RF.strlname = txtlastname.Text;
            RF.strlPhone = txtmobileno.Text;
            RF.strstate = ddlstate.SelectedItem.Text;
            RF.strcity = ddlcity.SelectedItem.Text;
            RF.strproduct = ddlproduct.SelectedValue;
            RF.strloanamount = txtamount.Text;
            if (!string.IsNullOrEmpty(Convert.ToString(Session["Mobilenumber"])))
            {
                DataSet ds = RF.ViewAllReferralbynumber(Convert.ToString(Session["Mobilenumber"]));
                if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
                {
                    emailid = Convert.ToString(ds.Tables[0].Rows[0]["Emailid"]);
                    RF.referalID = Convert.ToInt32(ds.Tables[0].Rows[0]["Sno"]);
                }
            }
        ;
            if (radio1yes.Checked)
            {
                RF.referalnamestatus = true;
            }
            else
            {
                RF.referalnamestatus = false;
            }

            ret = RF.AddLeadReferrals(RF);
        }
        catch (Exception ex)
        {
            SendMail(new string[] { "muthuraman@duffldigital.com", "", "", "" }, "Issue mail referralpartner-new.aspx page.ADDRefaralLead() method", ex.Message);
        }
        return ret;
    }



    public void Clear()
    {
        txtname.Text = "";
        txtlastname.Text = "";
        txtmobileno.Text = "";
        ddlstate.SelectedIndex = 0;
        ddlcity.Items.Clear();
        ddlcity.Items.Insert(0, new ListItem("Select City", ""));
        ddlproduct.SelectedIndex = 0;
        txtamount.Text = "";
    }






    public void SendMailAdmin(string[] ToMails, string Subject, string body)
    {
        try
        {
            using (System.Net.Mail.MailMessage mm = new System.Net.Mail.MailMessage())
            {

                mm.From = new MailAddress("info@quick-query.info", "Finzapp - Referral");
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
    public void SendMail(string[] ToMails, string Subject, string body)
    {
        try
        {
            using (System.Net.Mail.MailMessage mm = new System.Net.Mail.MailMessage())
            {
                mm.From = new MailAddress("info@quick-query.info", "Finzapp - Referral");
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
                mm.From = new MailAddress("info@quick-query.info", "Finzapp - Referral");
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
    //thank you enroll
    public string PopulateEmailBody(string stName)
    {
        string body = string.Empty;
        try
        {
            using (StreamReader reader = new StreamReader(Server.MapPath("mailtemplate/referralpartner/thankyou-entroll.html")))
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

    //thankyou referal
    public string PopulateEmailBodyreferral(string stName)
    {
        string body = string.Empty;
        try
        {
            using (StreamReader reader = new StreamReader(Server.MapPath("mailtemplate/referralpartner/thankyou-referalead.html")))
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
    //admin enroll
    public string PopulateAdminEmailBody()
    {
        string body = string.Empty;
        //try
        //{
            using (StreamReader reader = new StreamReader(Server.MapPath("mailtemplate/referralpartner/entroll-details.html")))
            {
                body = reader.ReadToEnd();
            }
            body = body.Replace("{FirstName}", txtnamenew.Text.Trim() ?? string.Empty);
            body = body.Replace("{Email}", txtEmailIdnew.Text.Trim() ?? string.Empty);
            body = body.Replace("{Gender}", ddlgender.SelectedItem.Value);
            body = body.Replace("{Mobile}", txtnumbernew.Text.Trim() ?? string.Empty);
            body = body.Replace("{state}", ddlstatenew.SelectedItem.Text.Trim() ?? string.Empty);


            if (ddlcitynew.SelectedItem.Value == "Other")
            {
                //body = body.Replace("{city}", txtcity.Text);
            }
            else
            {
                body = body.Replace("{city}", ddlcitynew.SelectedItem.Value);
            }

        //}
        //catch (Exception ex)
        //{

        //}
        return body;
    }
    //admin referral
    public string PopulatereferalAdminEmailBody()
    {
        string body = string.Empty;
        try
        {
            using (StreamReader reader = new StreamReader(Server.MapPath("mailtemplate/referralpartner/referalead-details.html")))
            {
                body = reader.ReadToEnd();
            }
            body = body.Replace("{LeadFirstName}", txtname.Text.Trim() ?? string.Empty);
            body = body.Replace("{LeadLastName}", txtlastname.Text.Trim() ?? string.Empty);
           DataSet ds= RF.ViewAllReferralbynumber(mobileno);
            if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            {
                body = body.Replace("{referredby}",Convert.ToString(ds.Tables[0].Rows[0]["Name"]));
            }
              
            body = body.Replace("{LeadMobile}", txtmobileno.Text);
            body = body.Replace("{Leadstate}", ddlstate.SelectedItem.Text);
            body = body.Replace("{Leadcity}", ddlcity.SelectedItem.Text.Trim() ?? string.Empty);
            body = body.Replace("{LeadPrdouct}", ddlproduct.SelectedValue);
            body = body.Replace("{LeadAmount}", txtamount.Text);
        }
        catch (Exception ex)
        {

        }
        return body;
    }


}