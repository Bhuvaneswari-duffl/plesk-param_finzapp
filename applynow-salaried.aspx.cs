using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Data;

public partial class applynow_salaried : System.Web.UI.Page
{
    SalariedForm salaryform = new SalariedForm();
    BasicForm basic = new BasicForm();
    protected void Page_Load(object sender, EventArgs e)
    {
        string stApplyId = GetApplyId();
        if (!string.IsNullOrEmpty(stApplyId))
        {
            int ApplyId = Convert.ToInt32(stApplyId);
            if (!IsPostBack)
            {

                txtProduct.Text = GetProduct(ApplyId);
            }
        }
        else
        {
            Response.Redirect("index.aspx");
        }
    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        InsertData();
        Clear();
    }
    protected void btnSkip_Click(object sender, EventArgs e)
    {
        Response.Redirect("thankyou-new.aspx", true);
    }
    public void InsertData()
    {

        try
        {

            string stError = string.Empty;
            if (string.IsNullOrEmpty(txtEmpCompanyName.Text))
                stError = "Enter name of company employed";
            else if (string.IsNullOrEmpty(txtGrossSalary.Text))
                stError = "Enter gross salary per month";
            else if (string.IsNullOrEmpty(txtNetSalary.Text))
                stError = "Enter net salary per month";
            else if (string.IsNullOrEmpty(txtNoOfYears.Text))
                stError = "Enter no. of years in the company";
            else if (string.Equals(ddlcompanyType.SelectedItem.Text, ""))
                stError = "Select type of company";
            else if (string.IsNullOrEmpty(txtworkexperience.Text))
                stError = "Enter total work experience";
            //else if (string.IsNullOrEmpty(txtLoanAmtreq.Text))
            //    stError = "Enter loan amount required";
            else if (string.Equals(ddlResidence.SelectedItem.Text, ""))
                stError = "Select residence";


            if (string.IsNullOrEmpty(stError))
            {


                string stResidence = string.Empty;
                string stLocation = string.Empty;
                string stOccupation = string.Empty;
                string stLocationType = string.Empty;
                string stCompanyType = string.Empty;

                if (!string.Equals(ddlResidence.SelectedItem.Text, ""))
                    stResidence = ddlResidence.SelectedItem.Text.Trim();
                if (!string.Equals(ddlcompanyType.SelectedItem.Text, ""))
                    stCompanyType = ddlcompanyType.SelectedItem.Text.Trim();


                int ApplyId =  Convert.ToInt32(GetApplyId());
                salaryform.ApplyId = ApplyId;
                salaryform.CompanyName = txtEmpCompanyName.Text.Trim() ?? string.Empty;
                salaryform.GrossSalary = txtGrossSalary.Text.Trim() ?? string.Empty;
                salaryform.NetSalary = txtNetSalary.Text.Trim() ?? string.Empty;
                salaryform.NoofYears = txtNoOfYears.Text.Trim() ?? string.Empty;
                salaryform.TotalWorkExp = txtworkexperience.Text.Trim() ?? string.Empty;
                salaryform.LoanAmtRequired = string.Empty;
                salaryform.Residence = stResidence;
                salaryform.CompanyType = stCompanyType;
                int ret = salaryform.AddSalariedForm(salaryform);
                if (ret == -1)
                {
                    Response.Redirect("thankyou-new.aspx", true);
                }

            }


        }
        catch (Exception ex)
        {
            Response.Write(ex.ToString());
        }
    }
    public void Clear()
    {
        txtEmpCompanyName.Text = "";
        txtGrossSalary.Text = "";
        txtNetSalary.Text = "";
        txtNoOfYears.Text = "";
        txtworkexperience.Text = "";
       // txtLoanAmtreq.Text = "";
        ddlResidence.SelectedIndex = 0;
       

    }
    public string GetProduct(int ApplyId)
    {
        string stProduct = string.Empty;
        DataSet ds = basic.ViewProductById(ApplyId);
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            stProduct = Convert.ToString(ds.Tables[0].Rows[0]["Product"]);
        return stProduct;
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
}