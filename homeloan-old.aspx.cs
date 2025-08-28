using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Net;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Web.Security;
using System.Web.Services;
using System.Net.Mail;
using System.Net;
using RestSharp;



public partial class homeloan : System.Web.UI.Page
{
    BasicForm basic = new BasicForm();
    private static string _numbers = "0123456789";
    long ApplyId = 0;

    private static int elapsedSeconds = 60;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            //Timer1.Enabled = false;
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
        ddlstate.Items.Insert(0, new ListItem("Select", ""));
    }
    protected void ddlstate_SelectedIndexChanged(object sender, EventArgs e)
    {
        BindCities(ddlstate.SelectedValue);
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
    }
    //protected void Timer1_Tick(object sender, EventArgs e)
    //{
    //    //elapsedSeconds--;
    //    //lblTimer.Text = String.Format("Elapsed time: {0} seconds", elapsedSeconds);
    //    //if (elapsedSeconds <= 0)
    //    //{
    //        lblmsgerror.Text = "";
    //        //Timer1.Enabled = false;
    //        //lblTimer.Text = "Time Up.";
    //        btnOTPVerify.Visible = false;
    //        resend.Style.Add("Display", "Block");
    //        ClientScript.RegisterStartupScript(this.GetType(), "ShowResend", "document.getElementById('resend').style.display = 'block';", true);
    //    }
    //}


    protected void btnSave_Click(object sender, EventArgs e)
    {
        string StrErrorlabel = string.Empty;
        if (string.IsNullOrEmpty(txtfirstname.Text) && string.IsNullOrEmpty(txtlastname.Text) && string.IsNullOrEmpty(ddlstate.SelectedValue) && string.IsNullOrEmpty(ddlCity.SelectedValue) && string.IsNullOrEmpty(TxtLoanAmount.Text) && string.IsNullOrEmpty(ddlProduct.SelectedValue) && string.IsNullOrEmpty(txtnumber.Text))
        {
            StrErrorlabel = "Fill the mandatory field.";
        }
        else if (string.IsNullOrEmpty(txtfirstname.Text))
        {
            StrErrorlabel = "Enter first name";
        }
        else if (string.IsNullOrEmpty(txtlastname.Text))
        {
            StrErrorlabel = "Enter last name";
        }

        else if (string.IsNullOrEmpty(txtlastname.Text))
        {
            StrErrorlabel = "Enter last name";
        }
        else if (string.IsNullOrEmpty(ddlstate.SelectedValue))
        {
            StrErrorlabel = "Select state";
        }
        else if (string.IsNullOrEmpty(ddlCity.SelectedValue))
        {
            StrErrorlabel = "Select city";
        }
        else if (string.IsNullOrEmpty(ddlCity.SelectedValue))
        {
            StrErrorlabel = "Select city";
        }
        else if (string.IsNullOrEmpty(TxtLoanAmount.Text))
        {
            StrErrorlabel = "Enter Loan Amount";
        }
        else if (string.IsNullOrEmpty(ddlProduct.SelectedValue))
        {
            StrErrorlabel = "Select product";
        }
        else if (string.IsNullOrEmpty(txtnumber.Text))
        {
            StrErrorlabel = "Enter number";
        }

        if (string.IsNullOrEmpty(StrErrorlabel))
        {
            OTPSEND();
        }
    }




    public void OTPSEND()
    {
        string OTP = GenerateOTP();
        //basic.UpdateOTP(basic);
        if (!string.IsNullOrEmpty(OTP) && !string.IsNullOrEmpty(txtnumber.Text))
        {
            hdnOTP.Value = OTP;
            string Message =  OTP + " is your verification code to apply for loan request. Please ignore if not initiated by you. PANOBIZ";
            string strTemplateId = "1707173029422634571";
            string MobileNumber = "91" + txtnumber.Text;
            Utility.SendOTPSMS(MobileNumber, strTemplateId, Message);

            divfirst.Style.Add("Display", "none");
            startdiv.Style.Add("Display", "none");
            SecondDiv.Style.Add("Display", "Block");
            divmain.Style.Add("Display", "Block");
            OtpBox.Style.Add("Display", "Block");
            divpopup.Style.Add("Display", "none");
        }      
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
    protected void BtnResend_Click(object sender, EventArgs e)
    {
        lblmsgerror.Text = "";

        //elapsedSeconds = 60;
        //lblTimer.Text = String.Format("Elapsed time: {0} seconds", elapsedSeconds);
        //Timer1.Enabled = true;
        //resend.Style.Add("Display", "none");
        //basic.UpdateOTP(basic);
        OTPSEND();
        btnOTPVerify.Visible = true;
        txtotp1.Text = "";
        txtotp2.Text = "";
        txtotp3.Text = "";
        txtotp4.Text = "";
    }
    protected void btnclose_Click(object sender, EventArgs e)
    {
        Response.Redirect("homeloan.aspx");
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
            //if (elapsedSeconds > 0)
            //{
                if (otp == hdnOTP.Value)
                {
                    basic.FirstName = txtfirstname.Text;
                    basic.LastName = txtlastname.Text;
                    basic.MobileNo = txtnumber.Text.Trim();
                    basic.Location = ddlCity.Text;
                    basic.LocationType = "";
                    basic.Occupation = "";
                    basic.EmailId = "";
                    basic.ProductGroup = "";
                    basic.Product = ddlProduct.SelectedItem.Text;
                    basic.EntityType = "";
                    basic.LoanAmtRequired = TxtLoanAmount.Text;
                    basic.NoofYearInBusiness = "";
                    basic.ITRFiling = "";
                    basic.TurnoverLastYear = "";
                    basic.gender = "";
                    basic.CampaignName = "";
                    int ret = basic.AddBasicFormNew(basic, ref ApplyId);
                    if (ret == -1)
                    {
                        divfirst.Style.Add("Display", "none");
                        startdiv.Style.Add("Display", "none");
                        SecondDiv.Style.Add("Display", "none");
                        divmain.Style.Add("Display", "none");
                        startdiv.Style.Add("Display", "Block");
                        OtpBox.Style.Add("Display", "none");
                        divpopup.Style.Add("Display", "block");
                      
                        txtfirstname.Text = "";
                        txtlastname.Text = "";
                        txtnumber.Text = "";
                        ddlProduct.SelectedIndex = 0;
                        TxtLoanAmount.Text = "";
                    }
                }
                else
                {
                    lblmsgerror.Text = "Enter valid OTP";

                    divfirst.Style.Add("Display", "none");
                    startdiv.Style.Add("Display", "none");
                    SecondDiv.Style.Add("Display", "Block");
                    divmain.Style.Add("Display", "Block");
                    OtpBox.Style.Add("Display", "Block");
                    divpopup.Style.Add("Display", "none");
                }
            //}
            //else
            //{
            //    lblmsgerror.Text = "Enter valid OTP";

            //    divfirst.Style.Add("Display", "none");
            //    startdiv.Style.Add("Display", "none");
            //    SecondDiv.Style.Add("Display", "Block");
            //    divmain.Style.Add("Display", "Block");
            //    OtpBox.Style.Add("Display", "Block");
            //    divpopup.Style.Add("Display", "none");
            //}
        }
    }
}