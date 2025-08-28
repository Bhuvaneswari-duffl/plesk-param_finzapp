using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;

public partial class DirectLeadForm_SelfEmployed : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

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
            string stDesignationFirm = string.Empty;
            string stOfficeOwnReneted = string.Empty;
            string stAnyExistingLoans = string.Empty;
            string stDelayRepaymentSixMonths = string.Empty;
            string stBankstmt = string.Empty;
            string stLatestITReturns = string.Empty;

            
            string stITReturnsLastTwoYears = string.Empty;
            if (!string.Equals(ddlDesignation.SelectedItem.Text, "Select Designation"))
                stDesignationFirm = ddlDesignation.SelectedItem.Text;

            if (flBankStmt.HasFile)
            {
                SavePDF(LeadId);
                stBankstmt = flBankStmt.FileName.Trim();
            }
            if (flITReturns.HasFile)
            {
                SavePDF(LeadId);
                stLatestITReturns = flITReturns.FileName.Trim();
            }

            if (rbOwn.Checked)
                stOfficeOwnReneted = "Own";
            else if (rbRented.Checked)
                stOfficeOwnReneted = "Rented";

            if (rbYes.Checked)
                stITReturnsLastTwoYears = "Yes";
            else if (rbNo.Checked)
                stITReturnsLastTwoYears = "No";

           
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
                       DesignationFirm = stDesignationFirm,
                       BusinessNature = (!string.IsNullOrEmpty(txtNatureofBusiness.Text.Trim())) ? txtNatureofBusiness.Text.Trim() : string.Empty,
                       BusinessYears = (!string.IsNullOrEmpty(txtNoOfYearsSameBusiness.Text.Trim())) ? txtNoOfYearsSameBusiness.Text.Trim() : string.Empty,
                       BusinessYearsTotal=(!string.IsNullOrEmpty(txttotalnumber.Text.Trim())) ? txttotalnumber.Text.Trim() : string.Empty,
                       OfficeOwnOrRented=stOfficeOwnReneted,
                       ITReturnsLastTwoYears=stITReturnsLastTwoYears,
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
                        CreatedDate = DateTime.Now,
                        CreatedBy="User",
                        LeadId=LeadId
                    }
                };
            DirectLeadDetailedFormSelfEmployed lead = new DirectLeadDetailedFormSelfEmployed();

            int InsContent = lead.AddDirectLeadDetailedFormSelfEmployed(lstContent);
            if (InsContent == -1)
            {
                Response.Redirect("Thankyou_DirectLead.aspx");


                //string msg = "Applicant Details Saved Successfully!";
                //MBox1.Show(msg, "FinzApp", Resources_MBox.MessageBoxIcons.Info, Resources_MBox.MessageBoxButtons.OK);

                // Page.ClientScript.RegisterStartupScript(this.GetType(), "Alert", "<script>alert('Successfully Added');</script>");
            }
        }
        catch (Exception ex)
        {
            Response.Write(ex.ToString());
        }
    }
    protected void MBox1_BtnOkClicked(object sender, EventArgs e)
    {

        //MBox2.ShowNew(msg, "OSMS", Resources_MBoxNew.MessageBoxIcons.Error, Resources_MBoxNew.MessageBoxButtons.YesNo);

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

}