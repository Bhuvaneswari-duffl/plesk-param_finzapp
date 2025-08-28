using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Data;

public partial class DirectLeadForm1_SelfEmployed : System.Web.UI.Page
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
        }
    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        string stLeadId =  GetLeadId();
        if (!string.IsNullOrEmpty(stLeadId))
        {
            int leadid = Convert.ToInt32(stLeadId);
            InsertContent(leadid);


        }
    }
    public void BindLead(int LeadId)
    {
        DataSet ds = dl.ViewDirectLeadDetailedFormSelfEmployed(LeadId);
        try
        {
            if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            {

                string Designation = string.Empty;
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["DesignationFirm"])))
                {
                    Designation = Convert.ToString(ds.Tables[0].Rows[0]["DesignationFirm"]);
                    ddlDesignation.Items.FindByText(ddlDesignation.SelectedItem.Text).Selected = false;
                    ddlDesignation.Items.FindByText(Designation).Selected = true;

                }
                string BusinessNature = string.Empty;
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["BusinessNature"])))
                {
                    BusinessNature = Convert.ToString(ds.Tables[0].Rows[0]["BusinessNature"]);
                    ddlIndustryTpe.Items.FindByText(ddlIndustryTpe.SelectedItem.Text).Selected = false;
                    ddlIndustryTpe.Items.FindByText(BusinessNature).Selected = true;

                }
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["BusinessYears"])))
                    txtNoOfYearsSameBusiness.Text = Convert.ToString(ds.Tables[0].Rows[0]["BusinessYears"]);
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["BusinessYearsTotal"])))
                    txttotalnumber.Text = Convert.ToString(ds.Tables[0].Rows[0]["BusinessYearsTotal"]);

                string ITFiled = string.Empty;
                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["ITReturnsLastTwoYears"])))
                {
                    ITFiled = Convert.ToString(ds.Tables[0].Rows[0]["ITReturnsLastTwoYears"]);
                    if (string.Equals(ITFiled, "Yes"))
                        rbYes.Checked = true;
                    else if (string.Equals(ITFiled, "No"))
                        rbNo.Checked = true;
                }

                if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["OfficeOwnOrRented"])))
                {
                    string own = Convert.ToString(ds.Tables[0].Rows[0]["OfficeOwnOrRented"]);
                    if (string.Equals(own, "Own"))
                        rbOwn.Checked = true;
                    else if (string.Equals(own, "Rented"))
                        rbRented.Checked = true;


                }

            }
        }
        catch(Exception ex)
        {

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
            string ITReturnsLastTwoYears = string.Empty;
            if (!string.Equals(ddlDesignation.SelectedItem.Text, "Select Designation"))
                stDesignationFirm = ddlDesignation.SelectedItem.Text;
            if (rbOwn.Checked)
                stOfficeOwnReneted = "Own";
            else if (rbRented.Checked)
                stOfficeOwnReneted = "Rented";

            if (rbYes.Checked)
                ITReturnsLastTwoYears = "Yes";
            else if (rbRented.Checked)
                ITReturnsLastTwoYears = "No";
            string stBusinessNature = string.Empty;
            if (!string.Equals(ddlIndustryTpe.SelectedItem.Text, "Select Industry Type"))
                stBusinessNature = ddlIndustryTpe.SelectedItem.Text;

            List<DirectLeadDetailedFormSelfEmployed> lstContent = new List<DirectLeadDetailedFormSelfEmployed> {
                    new DirectLeadDetailedFormSelfEmployed{
                       DesignationFirm = stDesignationFirm,
                       BusinessNature = stBusinessNature,
                       BusinessYears = (!string.IsNullOrEmpty(txtNoOfYearsSameBusiness.Text.Trim())) ? txtNoOfYearsSameBusiness.Text.Trim() : string.Empty,
                       BusinessYearsTotal=(!string.IsNullOrEmpty(txttotalnumber.Text.Trim())) ? txttotalnumber.Text.Trim() : string.Empty,
                       OfficeOwnOrRented=stOfficeOwnReneted,
                       ITReturnsLastTwoYears=ITReturnsLastTwoYears,
                       CreatedDate = DateTime.Now,
                        CreatedBy="User",
                        LeadId=LeadId
                    }
                };
            DirectLeadDetailedFormSelfEmployed lead = new DirectLeadDetailedFormSelfEmployed();

            int InsContent = lead.AddDirectLeadDetailedForm1SelfEmployed(lstContent);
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

        Response.Redirect("DirectLeadForm2_SelfEmployed.aspx");

    }

  

}