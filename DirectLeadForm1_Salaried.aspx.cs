using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Data;

public partial class DirectLeadForm1_Salaried : System.Web.UI.Page
{
    DirectLeadDetailedFormSalaried dl = new DirectLeadDetailedFormSalaried();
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
    public void BindLead(int LeadId)
    {
        DataSet ds = dl.ViewDirectLeadDetailedFormSalaried(LeadId);
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {

            //if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["EmployerName"])))
            //    txtEmployerName.Text = Convert.ToString(ds.Tables[0].Rows[0]["EmployerName"]);
            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["CompanyYears"])))
                txtNoOfCompanyYears.Text = Convert.ToString(ds.Tables[0].Rows[0]["CompanyYears"]);
            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["WorkExperience"])))
                txtTotalWorkExp.Text = Convert.ToString(ds.Tables[0].Rows[0]["WorkExperience"]);
            string martialstatus = string.Empty;
            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["MartialStatus"])))
            {
                martialstatus = Convert.ToString(ds.Tables[0].Rows[0]["MartialStatus"]);
                if (string.Equals(martialstatus, "Married"))
                    rbMarried.Checked = true;
                else if (string.Equals(martialstatus, "Single"))
                    rbSingle.Checked = true;
                else
                    rbSeparated.Checked = true;

            }
            string IsSpouseWorking = string.Empty;
            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["IsSpouseWorking"])))
            {
                IsSpouseWorking = Convert.ToString(ds.Tables[0].Rows[0]["IsSpouseWorking"]);
                if (string.Equals(IsSpouseWorking, "Yes"))
                    rbYes.Checked = true;
                else if (string.Equals(IsSpouseWorking, "No"))
                    rbNo.Checked = true;
            }
            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["ResidenceYears"])))
                txtNoOfYearResidence.Text = Convert.ToString(ds.Tables[0].Rows[0]["ResidenceYears"]);
            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["CityYears"])))
                txtNoOfYearsCity.Text = Convert.ToString(ds.Tables[0].Rows[0]["CityYears"]);

            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["ResidenceOwnReneted"])))
            {
                string own = Convert.ToString(ds.Tables[0].Rows[0]["ResidenceOwnReneted"]);
                if (string.Equals(own, "Own"))
                    rbOwn.Checked = true;
                else if (string.Equals(own, "Rented"))
                    rbRented.Checked = true;


            }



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


            List<DirectLeadDetailedFormSalaried> lstContent = new List<DirectLeadDetailedFormSalaried> {
                    new DirectLeadDetailedFormSalaried{
                       EmployerName = string.Empty,
                       CompanyYears = (!string.IsNullOrEmpty(txtNoOfCompanyYears.Text.Trim())) ? txtNoOfCompanyYears.Text.Trim() : string.Empty,
                       WorkExperience = (!string.IsNullOrEmpty(txtTotalWorkExp.Text.Trim())) ? txtTotalWorkExp.Text.Trim() : string.Empty,
                       MartialStatus=stMartialStatus,
                       IsSpouseWorking=stIsSpouseWorking,
                       ResidenceYears= (!string.IsNullOrEmpty(txtNoOfYearResidence.Text.Trim())) ? txtNoOfYearResidence.Text.Trim() : string.Empty,
                        CityYears = (!string.IsNullOrEmpty(txtNoOfYearsCity.Text.Trim())) ? txtNoOfYearsCity.Text.Trim() : string.Empty,
                        ResidenceOwnReneted=stResidenceOwnReneted,
                        AnyExistingLoans=stAnyExistingLoans,
                        CreatedDate = DateTime.Now,
                        CreatedBy="User",
                        LeadId=LeadId
                    }
                };
            DirectLeadDetailedFormSalaried lead = new DirectLeadDetailedFormSalaried();

            int InsContent = lead.AddDirectLeadDetailedForm1Salaried(lstContent);
            if (InsContent == -1)
            {

                string msg = "Details Saved Successfully!";
                MBox1.Show(msg, "FinzApp", Resources_MBox.MessageBoxIcons.Info, Resources_MBox.MessageBoxButtons.OK);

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
        Response.Redirect("DirectLeadForm2_Salaried.aspx");

    }
   
}