using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;

public partial class DirectLeadForm_Salaried : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        string stLeadId = GetLeadId();
        if(!string.IsNullOrEmpty(stLeadId))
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
            string stMartialStatus = string.Empty;
            string stIsSpouseWorking = string.Empty;
            string stResidenceOwnReneted = string.Empty;
            string stAnyExistingLoans = string.Empty;
            string stDelayRepaymentSixMonths = string.Empty;
            string stBankstmt = string.Empty;
            if (flBankStmt.HasFile)
            {
                SavePDF(LeadId);
                stBankstmt = flBankStmt.FileName.Trim();
            }

            if (rbMarried.Checked)
                stMartialStatus = "Married";
            else if (rbSingle.Checked)
                stMartialStatus = "Single";
            else if (rbSeparated.Checked)
                stMartialStatus = "Separated";

            if (rbYes.Checked)
                stIsSpouseWorking = "Yes";
            else if (rbNo.Checked)
                stIsSpouseWorking = "No";

            if (rbOwn.Checked)
                stResidenceOwnReneted = "Own";
            else if (rbRented.Checked)
                stResidenceOwnReneted = "Rented";

            if (rbLoanYes.Checked)
                stAnyExistingLoans = "Yes";
            else if (rbLoanNo.Checked)
                stAnyExistingLoans = "No";

            if (rbDelayYes.Checked)
                stDelayRepaymentSixMonths = "Yes";
            else if (rbDelayNo.Checked)
                stDelayRepaymentSixMonths = "No";

            List<DirectLeadDetailedFormSalaried> lstContent = new List<DirectLeadDetailedFormSalaried> {
                    new DirectLeadDetailedFormSalaried{
                       EmployerName = (!string.IsNullOrEmpty(txtEmployerName.Text.Trim())) ? txtEmployerName.Text.Trim() : string.Empty,
                       CompanyYears = (!string.IsNullOrEmpty(txtNoOfCompanyYears.Text.Trim())) ? txtNoOfCompanyYears.Text.Trim() : string.Empty,
                       WorkExperience = (!string.IsNullOrEmpty(txtTotalWorkExp.Text.Trim())) ? txtTotalWorkExp.Text.Trim() : string.Empty,
                       MartialStatus=stMartialStatus,
                       IsSpouseWorking=stIsSpouseWorking,
                       ResidenceYears= (!string.IsNullOrEmpty(txtNoOfYearResidence.Text.Trim())) ? txtNoOfYearResidence.Text.Trim() : string.Empty,
                        CityYears = (!string.IsNullOrEmpty(txtNoOfYearsCity.Text.Trim())) ? txtNoOfYearsCity.Text.Trim() : string.Empty,
                        ResidenceOwnReneted=stResidenceOwnReneted,
                        AnyExistingLoans=stAnyExistingLoans,
                        NoOfLaons =(!string.IsNullOrEmpty(txthowManyLoans.Text.Trim())) ? txthowManyLoans.Text.Trim() : string.Empty,
                        ExistingEMITotal=(!string.IsNullOrEmpty(txtExistingEMItotal.Text.Trim())) ? txtExistingEMItotal.Text.Trim() : string.Empty,
                        DelayRepaymentSixMonths=stDelayRepaymentSixMonths,
                       PrimaryBankName= (!string.IsNullOrEmpty(txtPrimaryBankName.Text.Trim())) ? txtPrimaryBankName.Text.Trim() : string.Empty,
                       BankStmt=stBankstmt,
                        CreatedDate = DateTime.Now,
                        CreatedBy="User",
                        LeadId=LeadId
                    }
                };
            DirectLeadDetailedFormSalaried lead = new DirectLeadDetailedFormSalaried();

            int InsContent = lead.AddDirectLeadDetailedFormSalaried(lstContent);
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