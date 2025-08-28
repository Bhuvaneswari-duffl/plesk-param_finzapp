using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Net.Mail;
using System.IO;
using System.Data;
using System.Security.Cryptography;

public partial class jobs : System.Web.UI.Page
{
    Jobsnew jobsnew = new Jobsnew();
    Job JObj = new Job();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindJob();
        }
    }



    public void BindJob()
    {
        try
        {
            DataTable dt = JObj.ViewAllCMSjobPostalByFilter("", "1");
            if (dt.Rows.Count > 0)
            {

                string currentClass = divmaster.Attributes["class"] ?? "";
                if (currentClass.Contains("overlay-added"))
                {
                    currentClass = currentClass.Replace("overlay-added", "").Trim();
                    divmaster.Attributes["class"] = currentClass;
                }
                divnorecords.Style.Add("Display", "none");

                rprdetails.Visible = true;
                rprdetails.DataSource = dt;
                rprdetails.DataBind();
            }
            else
            {
                divnorecords.Style.Add("Display", "block");
                divmaster.Attributes["class"] += " overlay-added";
                rprdetails.Visible = false;
            }
        }
        catch (Exception ex)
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
            if (string.IsNullOrEmpty(txtFirstName.Text))
                stError = "Enter your first name";
            else if (string.IsNullOrEmpty(txtAge.Text))
                stError = "Enter your age";
            else if (string.IsNullOrEmpty(txtMobileNo.Text))
                stError = "Enter your mobile no";
            else if (string.IsNullOrEmpty(txtEmailId.Text))
                stError = "Enter your email id";
            else if (string.Equals(ddlGender.SelectedItem.Text, ""))
                stError = "Select gender";
            else if (string.IsNullOrEmpty(txtCurrentCTC.Text))
                stError = "Enter your Current CTC";
            else if (string.Equals(ddlPositionApplied.SelectedItem.Text, ""))
                stError = "Select Position Applied";


            if (string.IsNullOrEmpty(stError))
            {
                string sPositionApplied = string.Empty;
                string sGender = string.Empty;
                string sLocation = string.Empty;
                string sResume = string.Empty;
                string stProduct = string.Empty;
                string stFunction = string.Empty;

                if (!string.Equals(ddlPositionApplied.SelectedItem.Text, ""))
                    sPositionApplied = ddlPositionApplied.SelectedItem.Text.Trim();
                if (!string.Equals(ddlGender.SelectedItem.Text, ""))
                    sGender = ddlGender.SelectedItem.Text.Trim();

                if (!string.Equals(ddlLocation.SelectedItem.Text, ""))
                    sLocation = ddlLocation.SelectedItem.Text.Trim();

                if (flResume.HasFile)
                {
                    sResume=SaveFile(flResume, "ResumeFolderPath", txtFirstName.Text +"Resume");
                    //sResume = flResume.FileName.Trim();
                }

                if (!string.Equals(ddlProduct.SelectedItem.Text, ""))
                    stProduct = ddlProduct.SelectedItem.Text.Trim();

                if (!string.Equals(ddlFunction.SelectedItem.Text, ""))
                    stFunction = ddlFunction.SelectedItem.Text.Trim();

                jobsnew.FirstName = txtFirstName.Text.Trim() ?? string.Empty;
                jobsnew.LastName = txtLastName.Text.Trim() ?? string.Empty;
                jobsnew.Age = txtAge.Text.Trim() ?? string.Empty;
                jobsnew.Gender = sGender;
                jobsnew.MobileNo = txtMobileNo.Text.Trim() ?? string.Empty;
                jobsnew.EmailId = txtEmailId.Text.Trim() ?? string.Empty;
                jobsnew.CurrentCTC = txtCurrentCTC.Text.Trim() ?? string.Empty;
                jobsnew.PositionApplied = sPositionApplied;
                jobsnew.Location = sLocation;
                jobsnew.Resume = sResume;
                jobsnew.Product = stProduct;
                jobsnew.JobFunction = stFunction;

                int ret = jobsnew.AddJobs(jobsnew);
                if (ret == -1)
                {

                    string emailBody = PopulateEmailBody(sGender, sPositionApplied, sLocation, stProduct, stFunction);
                    string stSubject = "Finzapp - Job Application | New Enquiry";
                    sendMail(stSubject, emailBody, "vishysk@panobiz.in");

                    //string thankyouemailBody = PopulateThankYouEmailBody();
                    //string stThankYouSubject = "Finzapp | Thanks for Applying";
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
    //public int SaveResume(FileUpload flupload)
    //{
    //    int savefile = 0;
    //    try
    //    {
    //        string filePath = System.Configuration.ConfigurationManager.AppSettings["ResumeFolderPath"];
    //        string temppath = filePath.Trim() + @"\" + flupload.FileName;
    //        string savepath = Server.MapPath(temppath);
    //        flupload.SaveAs(savepath);
    //        string strPath = flupload.FileName;
    //        savefile = 1;
    //    }
    //    catch (Exception ex)
    //    {
    //        savefile = -1;
    //        Response.Write(ex.ToString());
    //    }
    //    return savefile;
    //}


    public string SaveFile(FileUpload uploadedFile, string appkey, string name)
    {
        int savefile = 0;
        string filename = string.Empty;
        try
        {
            if (uploadedFile.HasFile)
            {

                string filepath = System.Configuration.ConfigurationManager.AppSettings[appkey];
                string fileName = Path.GetFileName(uploadedFile.FileName);
                string fileExtension = Path.GetExtension(fileName);
                filename = GenerateFileName(name.Trim(), fileExtension).Trim('-');
                string temppath = filepath.Trim() + @"\" + filename.Trim().Replace(" ", "");
                string savepath = Server.MapPath(temppath);
                uploadedFile.SaveAs(savepath);

                savefile = 1;
            }
            else
            {
                filename = "";
            }
        }
        catch (Exception ex)
        {
        }

        return filename.Contains(" ") ? filename.Replace(" ", "") : filename;
    }
    public string GenerateFileName(string Projectname, string fileExtension)
    {
        string randomString = GenerateRandomString(4);
        string newFileName = Projectname + randomString + fileExtension;
        return newFileName;
    }
    private string GenerateRandomString(int length)
    {
        const string chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
        var byteArray = new byte[length];
        using (var rng = RandomNumberGenerator.Create())
        {
            rng.GetBytes(byteArray);
        }

        var randomString = new char[length];
        for (int i = 0; i < length; i++)
        {
            randomString[i] = chars[byteArray[i] % chars.Length];
        }

        return new string(randomString);
    }

    public void Clear()
    {
        txtFirstName.Text = "";
        txtLastName.Text = "";
        txtAge.Text = "";
        ddlGender.SelectedIndex = 0;
        txtMobileNo.Text = "";
        txtEmailId.Text = "";
        txtCurrentCTC.Text = "";
        ddlPositionApplied.SelectedIndex = 0;
        ddlProduct.SelectedIndex = 0;
        ddlFunction.SelectedIndex = 0;
        
        ddlLocation.SelectedIndex = 0;
        flResume.Dispose();


    }

    public string PopulateEmailBody(string stGender, string stApplied, string stLocation, string stProduct, string stFunction)
    {
        string body = string.Empty;
        using (StreamReader reader = new StreamReader(Server.MapPath("mailtemplate/Job-Application.html")))
        {
            body = reader.ReadToEnd();
        }
        body = body.Replace("{FirstName}", txtFirstName.Text.Trim() ?? string.Empty);
        body = body.Replace("{LastName}", txtLastName.Text.Trim() ?? string.Empty);
        body = body.Replace("{Age}", txtAge.Text.Trim() ?? string.Empty);
        body = body.Replace("{Gender}", stGender);
        body = body.Replace("{Email}", txtEmailId.Text.Trim() ?? string.Empty);
        body = body.Replace("{Mobile}", txtMobileNo.Text.Trim() ?? string.Empty);
        body = body.Replace("{CTC}", txtCurrentCTC.Text.Trim() ?? string.Empty);
        body = body.Replace("{AppliedFor}", stApplied);
        body = body.Replace("{Location}", stLocation);
        body = body.Replace("{Product}", stProduct);
        body = body.Replace("{Function}", stFunction);
        return body;
    }

    public string PopulateThankYouEmailBody()
    {
        string body = string.Empty;
        using (StreamReader reader = new StreamReader(Server.MapPath("mailtemplate/Thankyou.html")))
        {
            body = reader.ReadToEnd();
        }
        body = body.Replace("{Name}", txtFirstName.Text.Trim() ?? string.Empty + " " + txtLastName.Text.Trim() ?? string.Empty);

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

    public void sendMail(string subject, string body, string stTomail)
    {

        try
        {
            var SmtpClient = new SmtpClient();
            System.Net.Mail.MailMessage message = new System.Net.Mail.MailMessage();
            message.From = new MailAddress("forms@quick-query.info", subject);
            message.Subject = subject;
            message.To.Add(stTomail);
            if (!string.IsNullOrEmpty(flResume.PostedFile.FileName))
            {
                string FileName = Path.GetFileName(flResume.PostedFile.FileName);
                message.Attachments.Add(new Attachment(flResume.PostedFile.InputStream, FileName));
            }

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