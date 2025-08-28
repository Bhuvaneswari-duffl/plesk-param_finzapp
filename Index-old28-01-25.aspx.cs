using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Net;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Timers;
using System.Threading;
using System.Net.Mail;
using System.Activities;

public partial class IndexV2 : System.Web.UI.Page
{
	BasicForm basic = new BasicForm();
	private static string _numbers = "0123456789";
	long ApplyId = 0;

	private static int elapsedSeconds = 60;


	protected void Page_Load(object sender, EventArgs e)
	{
		if (!IsPostBack)
		{
			Timer1.Enabled = false;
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


	protected void btnSave_Click(object sender, EventArgs e)
	{
		string labelerror = string.Empty;
		if (string.IsNullOrEmpty(txtfirstname.Text) && string.IsNullOrEmpty(txtlastname.Text) && string.IsNullOrEmpty(ddlProduct.SelectedValue) && string.IsNullOrEmpty(TxtLoanAmount.Text) && string.IsNullOrEmpty(ddlCity.SelectedValue) && string.IsNullOrEmpty(ddlstate.SelectedValue))
		{
			labelerror = "Fill the all field";
		}
		else if (string.IsNullOrEmpty(txtfirstname.Text))
		{
			labelerror = "Enter first name";
		}
		else if (string.IsNullOrEmpty(txtlastname.Text))
		{
			labelerror = "Enter last name";
		}
		else if (string.IsNullOrEmpty(ddlProduct.SelectedValue))
		{
			labelerror = "Select Product";
		}
		else if (string.IsNullOrEmpty(TxtLoanAmount.Text))
		{
			labelerror = "Enter Loan Amount";
		}
		else if (string.IsNullOrEmpty(ddlCity.SelectedValue))
		{
			labelerror = "Select City";
		}
		else if (string.IsNullOrEmpty(ddlstate.SelectedValue))
		{
			labelerror = "Select State";
		}

		if (string.IsNullOrEmpty(labelerror))
		{
			InsertData();
			Clear();
		}
		else
		{

		}

	}


	public void InsertData()
	{
		try
		{
			string stgender = string.Empty;

			if (!string.Equals(ddlgender.SelectedValue, ""))
			{
				if (ddlgender.SelectedValue == "Male")
					stgender = "Mr.";
				else if (ddlgender.SelectedValue == "Female")
					stgender = "Ms.";


			}

			var cultureInfo = new System.Globalization.CultureInfo("en-IN");
			decimal amount = 0;
			string stamount = string.Empty;

			if (decimal.TryParse(TxtLoanAmount.Text, out amount))
			{
				stamount = string.Format(cultureInfo, "{0:N0}", amount);
			}
			else
			{
				stamount = "0";
			}



			basic.FirstName = txtfirstname.Text;
			basic.LastName = txtlastname.Text;
			basic.MobileNo = txtnumber.Text.Trim();
			basic.Location = ddlCity.Text;
			basic.LocationType = "";
			basic.Occupation = ddloccupation.SelectedValue;
			hdnoccupation.Value = ddloccupation.SelectedValue;
			basic.EmailId = txtEmailId.Text;
			basic.ProductGroup = "";
			basic.Product = ddlProduct.SelectedItem.Text;
			basic.EntityType = "";
			basic.LoanAmtRequired = stamount;
			basic.NoofYearInBusiness = "";
			basic.ITRFiling = "";
			basic.TurnoverLastYear = "";
			basic.gender = ddlgender.SelectedValue;
			basic.CampaignName = getCampaignName();


			int ret = basic.AddBasicFormNew(basic, ref ApplyId);
			if (ret == -1)
			{
				Session["ApplyId"] = ApplyId;
				Session["Mobilenumber"] = txtnumber.Text;
				otpbox.Style.Add("Display", "Block");
				OTPgeneration();
				elapsedSeconds = 60;
				lblTimer.Text = String.Format("Elapsed time: {0} seconds", elapsedSeconds);
				Timer1.Enabled = true;
				btnOTPVerify.Visible = true;
				resend.Style.Add("Display", "none");
				ClientScript.RegisterStartupScript(this.GetType(), "ShowResend", "document.getElementById('resend').style.display = 'none';", true);
				lblTimer.Style.Add("Display", "Block");

				string emailBody = PopulateEmailBody(stgender + txtfirstname.Text.Trim() + " " + txtlastname.Text, stamount);
				string stSubject = "FZ//" + getCampaignName() + "//" + ddlProduct.SelectedItem.Text + " of Rs " + stamount + "/- by " + stgender + "" + txtfirstname.Text + " " + txtlastname.Text + "," + ddlCity.SelectedItem.Text;
				sendMail(stSubject, emailBody, "veni@duffldigital.com");
                //vishysk@panobiz.in


                string thankyouemailBody = PopulateThankYouEmailBody(ddlProduct.SelectedItem.Text, stamount);
				string stThankYouSubject = ddlProduct.SelectedItem.Text + " - Your application with Finzapp.com";
				sendThankYouMail(stThankYouSubject, thankyouemailBody, txtEmailId.Text.Trim());



			}
			Clear();
		}
		catch (Exception ex)
		{

		}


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
			string Message = stOTP + " is your verification code to apply for loan request. Please ignore if not initiated by you. PANOBIZ" ;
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

	public void Clear()
	{
		txtfirstname.Text = "";
		txtlastname.Text = "";
		txtnumber.Text = "";
		ddlProduct.SelectedIndex = 0;
		TxtLoanAmount.Text = "";
		ddlCity.SelectedIndex = 0;
		ddlgender.SelectedIndex = 0;
		ddlstate.SelectedIndex = 0;
		txtEmailId.Text = "";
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

	public string getCampaignName()
	{
		string stsource = string.Empty;
		string stsourceName = string.Empty;
		if (Request.QueryString["utm_source"] != null)
		{
			stsource = Convert.ToString(Request.QueryString["utm_source"]);
			if (string.Equals(stsource.ToLower(), "X", StringComparison.OrdinalIgnoreCase) || string.Equals(stsource.ToLower(), "s_fb", StringComparison.OrdinalIgnoreCase))
				stsourceName = "FACEBOOK/INSTA";

			else if (string.Equals(stsource.ToLower(), "E", StringComparison.OrdinalIgnoreCase))
				stsourceName = "Email";
			else if (string.Equals(stsource.ToLower(), "W", StringComparison.OrdinalIgnoreCase))
				stsourceName = "Whatsapp";
			else if (string.Equals(stsource.ToLower(), "G", StringComparison.OrdinalIgnoreCase))
				stsourceName = "Google search";
			else if (string.Equals(stsource.ToLower(), "D", StringComparison.OrdinalIgnoreCase))
				stsourceName = "Google Display";
			else if (string.Equals(stsource.ToLower(), "S", StringComparison.OrdinalIgnoreCase))
				stsourceName = "SMS";
			else if (string.Equals(stsource.ToLower(), "L", StringComparison.OrdinalIgnoreCase))
				stsourceName = "LINKED IN PAID ADVTS";
			else if (string.Equals(stsource.ToLower(), "T", StringComparison.OrdinalIgnoreCase))
				stsourceName = "TELE-CALLER";
			else if (string.Equals(stsource.ToLower(), "P", StringComparison.OrdinalIgnoreCase))
				stsourceName = "LINKED IN POSTS";
			else if (string.Equals(stsource.ToLower(), "", StringComparison.OrdinalIgnoreCase))
				stsourceName = "SEO";
			else
				stsourceName = stsource;
		}
		if (string.IsNullOrEmpty(stsourceName))
			stsourceName = " ";
		return stsourceName;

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
					//Session["ApplyId"] = ApplyId;

					if (hdnoccupation.Value == "Salaried")
					{
						Response.Redirect("applynow-salaried.aspx");
					}
					else if (hdnoccupation.Value == "Self Employed Professional")
					{
						Response.Redirect("applynow-salaried.aspx");
					}
					else
					{
						Response.Redirect("applynow-new.aspx");
					}
				}
				else
				{
					lblmsgerror.Text = "Enter valid OTP";
				}
			}
		}
	}

	public void OTPgeneration()
	{
		txtotp1.Text = "";
		txtotp2.Text = "";
		txtotp3.Text = "";
		txtotp4.Text = "";



		//lblotpmsg.Visible = true;
		txtnumber.Visible = true;
		string OTPcode = GenerateOTP();
		//otpdisplay.Text = OTPcode;
		hdnOTP.Value = OTPcode;
		basic.OTP = OTPcode;
		basic.MobileNo = Convert.ToString(Session["Mobilenumber"]);
		basic.Sno = Convert.ToInt32(Session["ApplyId"]);
		basic.UpdateOTP(basic);
		SendOTPSMS(Convert.ToString(Session["Mobilenumber"]), OTPcode);
		txtnumber.Text = maskmobileNo(txtnumber.Text.Trim());
		//div_otp.Attributes.Add("style", "display:block");
		//div_verifybutton.Attributes.Add("style", "display:none");
	}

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



	public string PopulateEmailBody(string name, string amount)
	{
		string body = string.Empty;
		using (StreamReader reader = new StreamReader(Server.MapPath("mailtemplate/Apply-Now-New.html")))
		{
			body = reader.ReadToEnd();
		}

		body = body.Replace("{FirstName}", name);
		body = body.Replace("{Gender}", ddlgender.SelectedValue.Trim());
		body = body.Replace("{Mobile}", Convert.ToString(Session["Mobilenumber"]));
		body = body.Replace("{EmailId}", txtEmailId.Text.Trim());
		body = body.Replace("{Location}", ddlCity.SelectedItem.Text);
		body = body.Replace("{Occupation}", ddloccupation.SelectedValue);
		body = body.Replace("{State}", ddlstate.SelectedItem.Text);
		body = body.Replace("{Product}", ddlProduct.SelectedValue);
		body = body.Replace("{LoanAmount}", amount);

		return body;
	}



	public string PopulateThankYouEmailBody(string sProduct, string amount)
	{
		string body = string.Empty;
		using (StreamReader reader = new StreamReader(Server.MapPath("mailtemplate/Thankyou-loan-New.html")))
		{
			body = reader.ReadToEnd();
		}
		//body = body.Replace("{Name}", txtFirstName.Text.Trim() ?? string.Empty + " "+ txtLastName.Text.Trim() ?? string.Empty);
		body = body.Replace("{FirstName}", txtfirstname.Text.Trim());
		body = body.Replace("{LastName}", txtlastname.Text.Trim());
		body = body.Replace("{Mobile}", Convert.ToString(Session["Mobilenumber"]));
		body = body.Replace("{LoanAmount}", amount);

		body = body.Replace("{Product}", sProduct.Trim());
		return body;
	}


	public bool IsViewUserDetailsByProduct(string strMobileNo, string stProduct, string stProductGroup)
	{
		bool IsExists = false;
		DataSet ds = basic.ViewProductDetails(strMobileNo, stProduct, stProductGroup);
		if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
			IsExists = true;
		return IsExists;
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
			//message.CC.Add("2admin@panobiz.in");
			//message.CC.Add("omprakash.m@panobiz.in");
			//message.CC.Add("ainul@duffldigital.com");
            message.Body = body;
			message.IsBodyHtml = true;
			SmtpClient.EnableSsl = false;
			SmtpClient.Send(message);

		}
		catch (Exception ex)
		{

		}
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
			//message.Bcc.Add("veni@duffldigital.com");
			// message.Bcc.Add("vishysk@panobiz.in");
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
