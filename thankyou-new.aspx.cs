using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Net.Mail;
using System.IO;
using System.Data;
using System.Configuration;

public partial class thankyou_new : System.Web.UI.Page
{
    SelfEmployedForm selfemp = new SelfEmployedForm();
    BasicForm basic = new BasicForm();
    TurnOver turnOver = new TurnOver();
    Documents docs = new Documents();
    SalariedForm SF = new SalariedForm();
    protected void Page_Load(object sender, EventArgs e)
    {
        string stApplyId = GetApplyId();
        string basic = BasicFormContent(stApplyId);
        string basicsalaried = BasicSalariedFormContent(stApplyId);

        string emailBodyForm1 = Form1Content(stApplyId);
        string emailBodyForm2 = Form2Content(stApplyId);

        string attachdocument1 = string.Empty;
        string attachdocument2 = string.Empty;
        string attachdocument3 = string.Empty;
        string attachdocument4 = string.Empty;


        attachdocument1 = Form3Content(stApplyId, "GST");
        attachdocument2 = Form3Content(stApplyId, "IT");
        attachdocument3 = Form3Content(stApplyId, "CI");
        attachdocument4 = Form3Content(stApplyId, "BEP");


        //string stSubject = "Finzapp - Apply Now Form Details ";
        string stSubject = GetSubject(stApplyId);

        string emailBody = PopulateEmailBody(basic, emailBodyForm1, emailBodyForm2, basicsalaried);

        sendMail(stSubject, emailBody, "vishysk@panobiz.in", stApplyId, attachdocument1, attachdocument2, attachdocument3, attachdocument4);
        ClearCookies(); /*vishysk@panobiz.in*/
    }

    public string BasicFormContent(string stApplyId)
    {
        string htmltag = string.Empty;

        try
        {
            DataSet dsBasic = basic.ViewBasicDetailsById(Convert.ToInt32(stApplyId));
            string fname = string.Empty;
            string lname = string.Empty;
            string mobileno = string.Empty;
            string EmailId = string.Empty;
            string Location = string.Empty;
            string occupation = string.Empty;
            string LoanAmtRequired = string.Empty;
            string Product = string.Empty;
            string EntityType = string.Empty;
            string NoYears = string.Empty;
            string LastTurnover = string.Empty;
            string ITRfiled = string.Empty;

            if (dsBasic.Tables.Count > 0 && dsBasic.Tables[0].Rows.Count > 0)
            {
                if (!string.IsNullOrEmpty(Convert.ToString(dsBasic.Tables[0].Rows[0]["FirstName"])))
                    fname = Convert.ToString(dsBasic.Tables[0].Rows[0]["FirstName"]);
                if (!string.IsNullOrEmpty(Convert.ToString(dsBasic.Tables[0].Rows[0]["LastName"])))
                    lname = Convert.ToString(dsBasic.Tables[0].Rows[0]["LastName"]);
                if (!string.IsNullOrEmpty(Convert.ToString(dsBasic.Tables[0].Rows[0]["MobileNo"])))
                    mobileno = Convert.ToString(dsBasic.Tables[0].Rows[0]["MobileNo"]);
                if (!string.IsNullOrEmpty(Convert.ToString(dsBasic.Tables[0].Rows[0]["EmailId"])))
                    EmailId = Convert.ToString(dsBasic.Tables[0].Rows[0]["EmailId"]);
                if (!string.IsNullOrEmpty(Convert.ToString(dsBasic.Tables[0].Rows[0]["Location"])))
                    Location = Convert.ToString(dsBasic.Tables[0].Rows[0]["Location"]);
                if (!string.IsNullOrEmpty(Convert.ToString(dsBasic.Tables[0].Rows[0]["LoanAmtRequired"])))
                    LoanAmtRequired = Convert.ToString(dsBasic.Tables[0].Rows[0]["LoanAmtRequired"]);
                if (!string.IsNullOrEmpty(Convert.ToString(dsBasic.Tables[0].Rows[0]["ProductGroup"])))
                    Product = Convert.ToString(dsBasic.Tables[0].Rows[0]["ProductGroup"]);
                if (!string.IsNullOrEmpty(Convert.ToString(dsBasic.Tables[0].Rows[0]["EntityType"])))
                    EntityType = Convert.ToString(dsBasic.Tables[0].Rows[0]["EntityType"]);
                if (!string.IsNullOrEmpty(Convert.ToString(dsBasic.Tables[0].Rows[0]["NoofYearInBusiness"])))
                    NoYears = Convert.ToString(dsBasic.Tables[0].Rows[0]["NoofYearInBusiness"]);
                if (!string.IsNullOrEmpty(Convert.ToString(dsBasic.Tables[0].Rows[0]["ITRFiling"])))
                    ITRfiled = Convert.ToString(dsBasic.Tables[0].Rows[0]["ITRFiling"]);
                if (!string.IsNullOrEmpty(Convert.ToString(dsBasic.Tables[0].Rows[0]["TurnoverLastYear"])))
                    LastTurnover = Convert.ToString(dsBasic.Tables[0].Rows[0]["TurnoverLastYear"]);
                if (!string.IsNullOrEmpty(Convert.ToString(dsBasic.Tables[0].Rows[0]["Occupation"])))
                    occupation = Convert.ToString(dsBasic.Tables[0].Rows[0]["Occupation"]);

                htmltag = "<table style = 'border-collapse:collapse; border:solid 1px #ddd; width:100%;' border = '1'><tr style = 'height:30px;'>" +
                  "<td width = '180px;'> &nbsp; First Name</td><td> &nbsp;" + fname + "</td></tr><tr style = 'height:30px;'>" +
                  "<td width = '180px;'> &nbsp; Last Name</td><td> &nbsp;" + lname + "</td></tr><tr style = 'height:30px;'>" +
                  "<td width = '180px;'> &nbsp; Mobile No</td><td> &nbsp;" + mobileno + "</td></tr><tr style = 'height:30px;'>" +
                  "<td width = '180px;'> &nbsp; Email Id</td><td> &nbsp;" + EmailId + "</td></tr><tr style = 'height:30px;'>" +
                  "<td width = '180px;'> &nbsp; Location</td><td> &nbsp;" + Location + "</td></tr><tr style = 'height:30px;'>" +
                  "<td width = '180px;'> &nbsp; Occupation</td><td> &nbsp;" + occupation + "</td></tr><tr style = 'height:30px;'>" +
                  "<td width = '180px;'> &nbsp; Loan Amount Required</td><td> &nbsp;" + LoanAmtRequired + "</td></tr></table>";
                //   "<td width = '180px;'> &nbsp; Product</td><td> &nbsp;" + Product + "</td></tr><tr style = 'height:30px;'>" +
                //   "<td width = '180px;'> &nbsp; Entity Type</td><td> &nbsp;" + EntityType + "</td></tr><tr style = 'height:30px;'>" +
                //   "<td width = '180px;'> &nbsp; No. of Years in Business</td><td> &nbsp;" + NoYears + "</td></tr><tr style = 'height:30px;'>" +
                //   "<td width = '180px;'> &nbsp; Last Year Turnover</td><td> &nbsp;" + LastTurnover + "</td></tr><tr style = 'height:30px;'>" +
                //   "<td width = '180px;'> &nbsp; ITR filed status for last 2 years</td><td> &nbsp;" + ITRfiled + "</td></tr></table>"
            }
        }
        catch (Exception ex)
        {
        }
        return htmltag;
    }


    public string BasicSalariedFormContent(string stApplyId)
    {
        string htmltag = string.Empty;

        try
        {
            DataSet dsBasic = SF.ViewSalariedById(Convert.ToInt32(stApplyId));
            string cname = string.Empty;
            string ctype = string.Empty;
            string grosssalary = string.Empty;
            string netsalary = string.Empty;
            string Noofyear = string.Empty;
            string Totalnoexp = string.Empty;
            string Residency = string.Empty;


            if (dsBasic.Tables.Count > 0 && dsBasic.Tables[0].Rows.Count > 0)
            {
                if (!string.IsNullOrEmpty(Convert.ToString(dsBasic.Tables[0].Rows[0]["CompanyName"])))
                    cname = Convert.ToString(dsBasic.Tables[0].Rows[0]["CompanyName"]);
                if (!string.IsNullOrEmpty(Convert.ToString(dsBasic.Tables[0].Rows[0]["CompanyType"])))
                    ctype = Convert.ToString(dsBasic.Tables[0].Rows[0]["CompanyType"]);
                if (!string.IsNullOrEmpty(Convert.ToString(dsBasic.Tables[0].Rows[0]["GrossSalary"])))
                    grosssalary = Convert.ToString(dsBasic.Tables[0].Rows[0]["GrossSalary"]);
                if (!string.IsNullOrEmpty(Convert.ToString(dsBasic.Tables[0].Rows[0]["NetSalary"])))
                    netsalary = Convert.ToString(dsBasic.Tables[0].Rows[0]["NetSalary"]);
                if (!string.IsNullOrEmpty(Convert.ToString(dsBasic.Tables[0].Rows[0]["NoofYears"])))
                    Noofyear = Convert.ToString(dsBasic.Tables[0].Rows[0]["NoofYears"]);
                if (!string.IsNullOrEmpty(Convert.ToString(dsBasic.Tables[0].Rows[0]["TotalWorkExp"])))
                    Totalnoexp = Convert.ToString(dsBasic.Tables[0].Rows[0]["TotalWorkExp"]);
                if (!string.IsNullOrEmpty(Convert.ToString(dsBasic.Tables[0].Rows[0]["Residence"])))
                    Residency = Convert.ToString(dsBasic.Tables[0].Rows[0]["Residence"]);

                htmltag = "<table style = 'border-collapse:collapse; border:solid 1px #ddd; width:100%;' border = '1'><tr style = 'height:30px;'>" +
                  "<td width = '180px;'> &nbsp; Name of Company Employed</td><td> &nbsp;" + cname + "</td></tr><tr style = 'height:30px;'>" +
                  "<td width = '180px;'> &nbsp; Type of company</td><td> &nbsp;" + ctype + "</td></tr><tr style = 'height:30px;'>" +
                  "<td width = '180px;'> &nbsp; Gross Salary per month </td><td> &nbsp;" + grosssalary + "</td></tr><tr style = 'height:30px;'>" +
                  "<td width = '180px;'> &nbsp; Net Salary per month</td><td> &nbsp;" + netsalary + "</td></tr><tr style = 'height:30px;'>" +
                  "<td width = '180px;'> &nbsp; No of years in the company</td><td> &nbsp;" + Noofyear + "</td></tr><tr style = 'height:30px;'>" +
                  "<td width = '180px;'> &nbsp; Total work experience (in yrs)</td><td> &nbsp;" + Totalnoexp + "</td></tr><tr style = 'height:30px;'>" +
                  "<td width = '180px;'> &nbsp; Residence</td><td> &nbsp;" + Residency + "</td></tr></table>";
            }
        }
        catch (Exception ex)
        {
        }
        return htmltag;
    }
    public string Form1Content(string stApplyId)
    {
        string htmltag = string.Empty;

        try
        {
            string BusinessCategory = string.Empty;
            string EntityName = string.Empty;
            string GSTNo = string.Empty;
            string GSTNostring = string.Empty;

            DataSet dsContent = selfemp.ViewSelfEmployedById(Convert.ToInt32(stApplyId));
            if (dsContent.Tables.Count > 0 && dsContent.Tables[0].Rows.Count > 0)
            {
                if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["BusinessCategory"])))
                    BusinessCategory = Convert.ToString(dsContent.Tables[0].Rows[0]["BusinessCategory"]);
                if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["EntityName"])))
                    EntityName = Convert.ToString(dsContent.Tables[0].Rows[0]["EntityName"]);
                if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["GSTNo"])))
                {
                    GSTNo = Convert.ToString(dsContent.Tables[0].Rows[0]["GSTNo"]);
                    GSTNostring = "<tr style = 'height:30px;'><td width = '180px;'> &nbsp; GSTNo</td><td> &nbsp;" + GSTNo + "</td></tr>";
                }


                htmltag = "<table style = 'border-collapse:collapse; border:solid 1px #ddd; width:100%;' border = '1'><tr style = 'height:30px;'>" +
                  "<td width = '180px;'> &nbsp; Business Category</td><td> &nbsp;" + BusinessCategory + "</td></tr><tr style = 'height:30px;'>" +
                  "<td width = '180px;'> &nbsp; Entity Name</td><td> &nbsp;" + EntityName + "</td></tr>" + GSTNostring +
                  "</table>";
            }
        }
        catch (Exception ex)
        {
        }
        return htmltag;
    }

    public string Form2Content(string stApplyId)
    {
        string htmltag = string.Empty;

        try
        {
            string turnovercurrentyr = string.Empty;
            string ProfitType = string.Empty;
            string netcurrentyr = string.Empty;
            string depcurrentyr = string.Empty;
            string nettotalcurrentyr = string.Empty;

            string turnoverpreviousyr = string.Empty;
            string ProfitTypepreviousyr = string.Empty;
            string netpreviousyr = string.Empty;
            string deppreviousyr = string.Empty;
            string nettotalpreviousyr = string.Empty;

            DataSet dsContent = turnOver.ViewTurnOverById(Convert.ToInt32(stApplyId));
            if (dsContent.Tables.Count > 0 && dsContent.Tables[0].Rows.Count > 0)
            {
                if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["TurnOver2021"])))
                    turnovercurrentyr = Convert.ToString(dsContent.Tables[0].Rows[0]["TurnOver2021"]);
                if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["ProfitType"])))
                    ProfitType = Convert.ToString(dsContent.Tables[0].Rows[0]["ProfitType"]);
                if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["NetProfit2021"])))
                    netcurrentyr = Convert.ToString(dsContent.Tables[0].Rows[0]["NetProfit2021"]);
                if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["Depreciation2021"])))
                    depcurrentyr = Convert.ToString(dsContent.Tables[0].Rows[0]["Depreciation2021"]);
                if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["Total2021"])))
                    nettotalcurrentyr = Convert.ToString(dsContent.Tables[0].Rows[0]["Total2021"]);

                if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["TurnOver2020"])))
                    turnoverpreviousyr = Convert.ToString(dsContent.Tables[0].Rows[0]["TurnOver2020"]);
                if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["ProfitType2019"])))
                    ProfitTypepreviousyr = Convert.ToString(dsContent.Tables[0].Rows[0]["ProfitType2019"]);
                if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["NetProfit2020"])))
                    netpreviousyr = Convert.ToString(dsContent.Tables[0].Rows[0]["NetProfit2020"]);
                if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["Depreciation2020"])))
                    deppreviousyr = Convert.ToString(dsContent.Tables[0].Rows[0]["Depreciation2020"]);
                if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["Total2020"])))
                    nettotalpreviousyr = Convert.ToString(dsContent.Tables[0].Rows[0]["Total2020"]);

                htmltag = "<table style = 'border-collapse:collapse; border:solid 1px #ddd; width:100%;' border = '1'><tr style = 'height:30px;'>" +
                  "<td width = '180px;'> &nbsp; Turn Over Current year</td><td> &nbsp;" + turnovercurrentyr + "</td></tr><tr style = 'height:30px;'>" +
                  "<td width = '180px;'> &nbsp; Profit Type</td><td> &nbsp;" + ProfitType + "</td></tr><tr style = 'height:30px;'>" +
                   "<td width = '180px;'> &nbsp; Net " + ProfitType + "</td><td> &nbsp;" + netcurrentyr + "</td><tr style = 'height:30px;'>" +
                  "<td width = '180px;'> &nbsp; Depreciation</td><td> &nbsp;" + depcurrentyr + "</td></tr><tr style = 'height:30px;'>" +
                   "<td width = '180px;'> &nbsp; Total</td><td> &nbsp;" + nettotalcurrentyr + "</td></tr><tr style = 'height:30px;'>" +
                   "<td width = '180px;'> &nbsp; Turn Over Previous Year</td><td> &nbsp;" + turnoverpreviousyr + "</td></tr><tr style = 'height:30px;'>" +
                  "<td width = '180px;'> &nbsp; Profit Type</td><td> &nbsp;" + ProfitTypepreviousyr + "</td></tr><tr style = 'height:30px;'>" +
                  "<td width = '180px;'> &nbsp; Net " + ProfitTypepreviousyr + "</td><td> &nbsp;" + netpreviousyr + "</td><tr style = 'height:30px;'>" +
                   "<td width = '180px;'> &nbsp; Depreciation</td><td> &nbsp;" + deppreviousyr + "</td></tr><tr style = 'height:30px;'>" +
                  "<td width = '180px;'> &nbsp; Total</td><td> &nbsp;" + nettotalpreviousyr + "</td></tr></table>";
            }
        }
        catch (Exception ex)
        {
        }
        return htmltag;
    }

    public string Form3Content(string stApplyId, string flag)
    {
        string Docs = string.Empty;

        try
        {
            string GSTReturns = string.Empty;
            string ITReturns = string.Empty;
            string ComputationIncome = string.Empty;
            string BusinessEntityProof = string.Empty;

            DataSet dsContent = docs.ViewDocumentsById(Convert.ToInt32(stApplyId));
            if (dsContent.Tables.Count > 0 && dsContent.Tables[0].Rows.Count > 0)
            {
                if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["GSTReturns"])))
                    GSTReturns = Convert.ToString(dsContent.Tables[0].Rows[0]["GSTReturns"]);
                if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["ITReturns"])))
                    ITReturns = Convert.ToString(dsContent.Tables[0].Rows[0]["ITReturns"]);
                if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["ComputationIncome"])))
                    ComputationIncome = Convert.ToString(dsContent.Tables[0].Rows[0]["ComputationIncome"]);
                if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["BusinessEntityProof"])))
                    BusinessEntityProof = Convert.ToString(dsContent.Tables[0].Rows[0]["BusinessEntityProof"]);

            }
            if (flag == "GST")
            {
                Docs = GSTReturns;
            }
            if (flag == "IT")
            {
                Docs = ITReturns;
            }
            if (flag == "CI")
            {
                Docs = ComputationIncome;
            }
            if (flag == "BEP")
            {
                Docs = BusinessEntityProof;
            }
        }
        catch (Exception ex)
        {
        }
        return Docs;
    }

    public string PopulateEmailBody(string basic, string form1, string form2, string BasicSal)
    {
        string body = string.Empty;
        using (StreamReader reader = new StreamReader(Server.MapPath("mailtemplate/ApplyNow-Details.html")))
        {
            body = reader.ReadToEnd();
        }
        body = body.Replace("{BasicDetails}", basic);
        body = body.Replace("{Form1Details}", form1);
        body = body.Replace("{Form2Details}", form2);
        body = body.Replace("{BasicSalDetails}", BasicSal);
        return body;
    }
    public void ClearCookies()
    {
        if (Session["ApplyId"] != null)
            Session["ApplyId"] = null;

        if (Request.Cookies["UserAPPLY"] != null)
        {
            var c = new HttpCookie("UserAPPLY");
            c.Expires = DateTime.Now.AddDays(-1);
            Response.Cookies.Add(c);

        }
    }


    public void sendMail(string subject, string body, string stTomail, string stApplyId, string attachdoc1, string attachdoc2, string attachdoc3, string attachdoc4)
    {
        //try
        //{
        var SmtpClient = new SmtpClient();
        System.Net.Mail.MailMessage message = new System.Net.Mail.MailMessage();
        message.From = new MailAddress("forms@quick-query.info", subject);
        message.Subject = subject;
        message.To.Add(stTomail);
        message.CC.Add("veni@duffldigital.com");
        message.CC.Add("2admin@panobiz.in");
        message.CC.Add("omprakash.m@panobiz.in");
        //message.CC.Add("ainul@duffldigital.com");
        //message.CC.Add("maniyarasan@duffldigital.com");
        message.Body = body;
        message.IsBodyHtml = true;

        string filePath = System.Configuration.ConfigurationManager.AppSettings["DocsFolderPath"];

        if (!string.IsNullOrEmpty(attachdoc1))
        {
            string temppath = Server.MapPath(filePath.Trim() + @"\" + stApplyId + @"\" + attachdoc1);
            Attachment _attach = new Attachment(temppath);
            message.Attachments.Add(_attach);
        }

        if (!string.IsNullOrEmpty(attachdoc2))
        {
            string temppath = Server.MapPath(filePath.Trim() + @"\" + stApplyId + @"\" + attachdoc2);
            Attachment _attach = new Attachment(temppath);
            message.Attachments.Add(_attach);
        }

        if (!string.IsNullOrEmpty(attachdoc3))
        {
            string temppath = Server.MapPath(filePath.Trim() + @"\" + stApplyId + @"\" + attachdoc3);
            Attachment _attach = new Attachment(temppath);
            message.Attachments.Add(_attach);
        }

        if (!string.IsNullOrEmpty(attachdoc4))
        {
            string temppath = Server.MapPath(filePath.Trim() + @"\" + stApplyId + @"\" + attachdoc4);
            Attachment _attach = new Attachment(temppath);
            message.Attachments.Add(_attach);
        }
        SmtpClient.EnableSsl = false;
        SmtpClient.Send(message);
        //}
        //catch (Exception ex)
        //{

        //}

    }
    public string GetApplyId()
    {
        string strApplyId = string.Empty;
        try
        {


            if (Session["ApplyId"] != null)
            {
                strApplyId = Convert.ToString(Session["ApplyId"]);

            }
            if (string.IsNullOrEmpty(strApplyId))
            {
                if (HttpContext.Current.Request.Cookies["UserAPPLY"] != null)
                {
                    System.Web.HttpCookie Logincookie = HttpContext.Current.Request.Cookies["UserAPPLY"];
                    strApplyId = Logincookie["ApplyId"];
                }
            }

        }
        catch
        {
        }

        return strApplyId;
    }

    public string GetSubject(string stApplyId)
    {
        string strSubject = string.Empty;
        string stfirstname = string.Empty;
    string stlastname = string.Empty;
    string stcampaignname = string.Empty;
    string stamount = string.Empty;
    string stProduct = string.Empty;
    string stgender = string.Empty;
    string stcity = string.Empty;
    string stOccupation = string.Empty;


        try
        {
            DataSet dsContent = basic.ViewBasicDetailsById(Convert.ToInt32(stApplyId));
            if (dsContent.Tables.Count > 0 && dsContent.Tables[0].Rows.Count > 0)
        {
            if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["FirstName"])))
            {
                stfirstname = Convert.ToString(dsContent.Tables[0].Rows[0]["FirstName"]);
            }

            if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["LastName"])))
            {
                stlastname = Convert.ToString(dsContent.Tables[0].Rows[0]["LastName"]);
            }

            if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["CampaignName"])))
            {
                stcampaignname = Convert.ToString(dsContent.Tables[0].Rows[0]["CampaignName"]);
            }

            if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["LoanAmtRequired"])))
            {
                stamount = Convert.ToString(dsContent.Tables[0].Rows[0]["LoanAmtRequired"]);
            }

            if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["Product"])))
            {
                stProduct = Convert.ToString(dsContent.Tables[0].Rows[0]["Product"]);
            }

            if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["Gender"])))
            {
                stgender = Convert.ToString(dsContent.Tables[0].Rows[0]["Gender"]);
            }

            if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["Location"])))
            {
                stcity = Convert.ToString(dsContent.Tables[0].Rows[0]["Location"]);
            }

            if (!string.IsNullOrEmpty(Convert.ToString(dsContent.Tables[0].Rows[0]["Occupation"])))
            {
                stOccupation = Convert.ToString(dsContent.Tables[0].Rows[0]["Occupation"]);
            }

            // Use the declared variables in the subject string
            strSubject = "FZ//" + stcampaignname + "//" + stOccupation + "//" + stProduct + " of Rs " + stamount + "/- by " + stgender + " " + stfirstname + " " + stlastname + ", " + stcity;
        }
    }
    catch
    {
        // Handle exceptions (optional: log the error)
    }

    return strSubject;
    }
}