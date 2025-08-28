using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Data;

public partial class DirectLeadForm_SelfEmployed : System.Web.UI.Page
{
    DirectLeadDetailedFormSelfEmployed dl = new DirectLeadDetailedFormSelfEmployed();
    protected void Page_Load(object sender, EventArgs e)
    {
        string stLeadId = GetLeadId();
        if (string.IsNullOrEmpty(stLeadId))
        {
            Response.Redirect("DirectLeadForm.aspx");
        }
        else
        {
            int Id = Convert.ToInt32(stLeadId);
            if (!IsPostBack)
            {
                BindLead(Id);
                
            }
            RequiredFieldValidator8.Enabled = false;
            RequiredFieldValidator12.Enabled = false;
        }
    }
    public void BindLead(int LeadId)
    {
        DataSet ds = dl.ViewDirectLeadDetailedFormSelfEmployed(LeadId);
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {



            string AnyExistingLoans = string.Empty;
            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["AnyExistingLoans"])))
            {
                AnyExistingLoans = Convert.ToString(ds.Tables[0].Rows[0]["AnyExistingLoans"]);
                if (string.Equals(AnyExistingLoans, "Yes"))
                {
                    rbLoanYes.Checked = true;
                    dvexistingemi.Attributes.Add("style", "display:block");
                    dvdelayrepayment.Attributes.Add("style", "display:block");
                    dvhowmanyloans.Attributes.Add("style", "display:block");
                    if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["NumberOfLoans"])))
                        txthowManyLoans.Text = Convert.ToString(ds.Tables[0].Rows[0]["NumberOfLoans"]);
                    if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["TotalAmountEMI"])))
                        txtExistingEMItotal.Text = Convert.ToString(ds.Tables[0].Rows[0]["TotalAmountEMI"]);
                    string delayLoans = Convert.ToString(ds.Tables[0].Rows[0]["DelayRepayment"]);
                    if (string.Equals(delayLoans, "Yes"))
                        rbDelayYes.Checked = true;
                    else
                        rbDelayNo.Checked = true;
                }
                else if (string.Equals(AnyExistingLoans, "No"))
                {
                    rbLoanNo.Checked = true;
                    RequiredFieldValidator5.Enabled = false;
                    RequiredFieldValidator6.Enabled = false;
                }


            }

            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["LastYearTurnOver"])))
                txtLastYearTurnOver.Text = Convert.ToString(ds.Tables[0].Rows[0]["LastYearTurnOver"]);
            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["LastYearNetProfit"])))
                txtLastYearProfit.Text = Convert.ToString(ds.Tables[0].Rows[0]["LastYearNetProfit"]);
            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["LastYearDepriciation"])))
                txtLastYeardepreciation.Text = Convert.ToString(ds.Tables[0].Rows[0]["LastYearDepriciation"]);
            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["LastYearPartnerSalary"])))
                txtLastYearPartnerSalary.Text = Convert.ToString(ds.Tables[0].Rows[0]["LastYearPartnerSalary"]);
            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["PreviousYearTurnOver"])))
                txtPreviousYear.Text = Convert.ToString(ds.Tables[0].Rows[0]["PreviousYearTurnOver"]);
            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["PreviousYearNetProfit"])))
                txtPreviousYearNetProfit.Text = Convert.ToString(ds.Tables[0].Rows[0]["PreviousYearNetProfit"]);
            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["PreviousYearDepreciation"])))
                txtPreviousYearDepreciation.Text = Convert.ToString(ds.Tables[0].Rows[0]["PreviousYearDepreciation"]);
            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["PrimaryBankName"])))
                txtPrimaryBankName.Text = Convert.ToString(ds.Tables[0].Rows[0]["PrimaryBankName"]);
            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["PreviousYearSalary"])))
                txtPreviousYearSalary.Text = Convert.ToString(ds.Tables[0].Rows[0]["PreviousYearSalary"]);
            
            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["OneYearBankStatement"])))
            {
                string bnkstmt = Convert.ToString(ds.Tables[0].Rows[0]["OneYearBankStatement"]);
                hdn1.Value = bnkstmt;
                string filePath = System.Configuration.ConfigurationManager.AppSettings["SalariedPDF"];
                string stbnkstmtPath = filePath.Trim() + @"\" + LeadId + @"\" + bnkstmt;
                phview.Controls.Add(new LiteralControl("<a href=" + stbnkstmtPath + " target=\blank\">View Bank Statement</a>"));
            }
            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["LatestITReturns"])))
            {
                string ITReturns = Convert.ToString(ds.Tables[0].Rows[0]["LatestITReturns"]);
                hdn2.Value = ITReturns;
                string filePath = System.Configuration.ConfigurationManager.AppSettings["SalariedPDF"];
                string stITReturnstmtPath = filePath.Trim() + @"\" + LeadId + @"\" + ITReturns;
                phITreturns.Controls.Add(new LiteralControl("<a href=" + stITReturnstmtPath + " target=\blank\">View IT Returns</a>"));
            }



        }
    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        string stLeadId = GetLeadId();
        if (!string.IsNullOrEmpty(stLeadId))
        {
            int leadid = Convert.ToInt32(stLeadId);
            InsertContent(leadid);


        }
    }
    public string GetLeadId()
    {
        string strLeadId = string.Empty;
        try
        {


            if (HttpContext.Current.Session["LeadId"] != null)
            {
                strLeadId = Convert.ToString(HttpContext.Current.Session["LeadId"]);

            }
            else
            {
                if (HttpContext.Current.Request.Cookies["DirectLead"] != null)
                {
                    HttpCookie Logincookie = HttpContext.Current.Request.Cookies["DirectLead"];
                    strLeadId = Logincookie["LeadId"];
                }
            }
        }
        catch
        {
        }
        return strLeadId;
    }

    public void InsertContent(int LeadId)
    {
        try
        {
          
            string stAnyExistingLoans = string.Empty;
            string stDelayRepaymentSixMonths = string.Empty;
            string stBankstmt = string.Empty;
            string stLatestITReturns = string.Empty;
            if (FileUpload1.HasFile)
            {
                SaveITPDF(LeadId);
                stLatestITReturns = FileUpload1.FileName.Trim();
            }
            else
            {
                stLatestITReturns = hdn2.Value;
            }

            if (flBankStmt.HasFile)
            {
                SavePDF(LeadId);
                stBankstmt = flBankStmt.FileName.Trim();
            }
            else
            {
                stBankstmt = hdn1.Value;
            }
           
            if (rbLoanYes.Checked)
                stAnyExistingLoans = "Yes";
            else if (rbLoanNo.Checked)
                stAnyExistingLoans = "No";

            if (rbDelayYes.Checked)
                stDelayRepaymentSixMonths = "Yes";
            else if (rbDelayNo.Checked)
                stDelayRepaymentSixMonths = "No";

            List<DirectLeadDetailedFormSelfEmployed> lstContent = new List<DirectLeadDetailedFormSelfEmployed> {
                    new DirectLeadDetailedFormSelfEmployed{
                     
                     
                       LastYearTurnOver= (!string.IsNullOrEmpty(txtLastYearTurnOver.Text.Trim())) ? txtLastYearTurnOver.Text.Trim() : string.Empty,
                        LastYearNetProfit = (!string.IsNullOrEmpty(txtLastYearProfit.Text.Trim())) ? txtLastYearProfit.Text.Trim() : string.Empty,
                        LastYearDepriciation=(!string.IsNullOrEmpty(txtLastYeardepreciation.Text.Trim())) ? txtLastYeardepreciation.Text.Trim() : string.Empty,
                        LastYearPartnerSalary=(!string.IsNullOrEmpty(txtLastYearPartnerSalary.Text.Trim())) ? txtLastYearPartnerSalary.Text.Trim() : string.Empty,
                        PreviousYearTurnOver =(!string.IsNullOrEmpty(txtPreviousYear.Text.Trim())) ? txtPreviousYear.Text.Trim() : string.Empty,
                        PreviousYearNetProfit=(!string.IsNullOrEmpty(txtPreviousYearNetProfit.Text.Trim())) ? txtPreviousYearNetProfit.Text.Trim() : string.Empty,
                        PreviousYearDepreciation=(!string.IsNullOrEmpty(txtPreviousYearDepreciation.Text.Trim())) ? txtPreviousYearDepreciation.Text.Trim() : string.Empty,
                       PreviousYearSalary=(!string.IsNullOrEmpty(txtPreviousYearSalary.Text.Trim())) ? txtPreviousYearSalary.Text.Trim() : string.Empty,
                        AnyExistingLoans=stAnyExistingLoans,
                        NumberOfLoans=(!string.IsNullOrEmpty(txthowManyLoans.Text.Trim())) ? txthowManyLoans.Text.Trim() : string.Empty,
                        TotalAmountEMI=(!string.IsNullOrEmpty(txtExistingEMItotal.Text.Trim())) ? txtExistingEMItotal.Text.Trim() : string.Empty,
                        DelayRepayment =stDelayRepaymentSixMonths,
                       PrimaryBankName= (!string.IsNullOrEmpty(txtPrimaryBankName.Text.Trim())) ? txtPrimaryBankName.Text.Trim() : string.Empty,
                       OneYearBankStatement=stBankstmt,
                       LatestITReturns=stLatestITReturns,
                        LeadId=LeadId
                    }
                };
            DirectLeadDetailedFormSelfEmployed lead = new DirectLeadDetailedFormSelfEmployed();

            int InsContent = lead.AddDirectLeadDetailedForm2SelfEmployed(lstContent);
            if (InsContent == -1)
            {
                string msg = "Details Saved Successfully!";
                MBox1.Show(msg, "FinzApp", Resources_MBox.MessageBoxIcons.Info, Resources_MBox.MessageBoxButtons.OK);


            }
        }
        catch (Exception ex)
        {
            Response.Write(ex.ToString());
        }
    }
    protected void MBox1_BtnOkClicked(object sender, EventArgs e)
    {
        Response.Redirect("Thankyou_DirectLead.aspx");
      
    }

    public int SavePDF(int LeadId)
    {
        int savefile = 0;
        try
        {
            string filePath = System.Configuration.ConfigurationManager.AppSettings["SalariedPDF"];
            string stDirectory = filePath.Trim() + @"\" + LeadId;
            if (!Directory.Exists(Server.MapPath(stDirectory)))
            {
                Directory.CreateDirectory(Server.MapPath(stDirectory));
            }
            string temppath = stDirectory.Trim() + @"\" + flBankStmt.FileName;
            if (File.Exists(temppath))
                File.Delete(temppath);
            string savepath = Server.MapPath(temppath);
            flBankStmt.SaveAs(savepath);
            string strPath = flBankStmt.FileName;
            savefile = 1;
        }
        catch (Exception ex)
        {
            savefile = 0;
            Response.Write(ex.ToString());
        }
        return savefile;
    }
    public int SaveITPDF(int LeadId)
    {
        int savefile = 0;
        try
        {
            string filePath = System.Configuration.ConfigurationManager.AppSettings["SalariedPDF"];
            string stDirectory = filePath.Trim() + @"\" + LeadId;
            if (!Directory.Exists(Server.MapPath(stDirectory)))
            {
                Directory.CreateDirectory(Server.MapPath(stDirectory));
            }
            string temppath = stDirectory.Trim() + @"\" + FileUpload1.FileName;
            if (File.Exists(temppath))
                File.Delete(temppath);
            string savepath = Server.MapPath(temppath);
            FileUpload1.SaveAs(savepath);
            string strPath = FileUpload1.FileName;
            savefile = 1;
        }
        catch (Exception ex)
        {
            savefile = 0;
            Response.Write(ex.ToString());
        }
        return savefile;
    }
}