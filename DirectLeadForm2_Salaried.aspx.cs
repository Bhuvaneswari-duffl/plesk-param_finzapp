using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Data;

public partial class DirectLeadForm2_Salaried : System.Web.UI.Page
{
    DirectLeadDetailedFormSalaried dl = new DirectLeadDetailedFormSalaried();
    protected void Page_Load(object sender, EventArgs e)
    {
        string stLeadId = GetLeadId();
        if(string.IsNullOrEmpty(stLeadId))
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
        }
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
    public void BindLead(int LeadId)
    {
        DataSet ds = dl.ViewDirectLeadDetailedFormSalaried(LeadId);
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
                    if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["NoOfLaons"])))
                        txthowManyLoans.Text = Convert.ToString(ds.Tables[0].Rows[0]["NoOfLaons"]);
                    if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["ExistingEMITotal"])))
                        txtExistingEMItotal.Text = Convert.ToString(ds.Tables[0].Rows[0]["ExistingEMITotal"]);
                    string delayLoans = Convert.ToString(ds.Tables[0].Rows[0]["DelayRepaymentSixMonths"]);
                    if (string.Equals(delayLoans, "Yes"))
                        rbDelayYes.Checked = true;
                    else
                        rbDelayNo.Checked = true;
                }
                else if (string.Equals(AnyExistingLoans, "No"))
                {
                    rbLoanNo.Checked = true;
                    dvexistingemi.Attributes.Add("style", "display:none");
                    dvdelayrepayment.Attributes.Add("style", "display:none");
                    dvhowmanyloans.Attributes.Add("style", "display:none");
                }
              

            }
           
            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["PrimaryBankName"])))
                txtPrimaryBankName.Text = Convert.ToString(ds.Tables[0].Rows[0]["PrimaryBankName"]);

            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["BankStmt"])))
            {
                string bnkstmt = Convert.ToString(ds.Tables[0].Rows[0]["BankStmt"]);
                hdnbank.Value = bnkstmt;
                string filePath = System.Configuration.ConfigurationManager.AppSettings["SalariedPDF"];
                string stbnkstmtPath = filePath.Trim() + @"\" + LeadId + @"\" + bnkstmt;
                phview.Controls.Add(new LiteralControl("<a href=" + stbnkstmtPath + " target=\blank\">View Bank Statement</a>"));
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
            string stBankstmt = string.Empty;
            if (flBankStmt.HasFile)
            {
                SavePDF(LeadId);
                stBankstmt = flBankStmt.FileName.Trim();
            }
            else
            {
                stBankstmt = hdnbank.Value.ToString(); 
            }
           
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
                        AnyExistingLoans=stAnyExistingLoans,
                        NoOfLaons =(!string.IsNullOrEmpty(txthowManyLoans.Text.Trim())) ? txthowManyLoans.Text.Trim() : string.Empty,
                        ExistingEMITotal=(!string.IsNullOrEmpty(txtExistingEMItotal.Text.Trim())) ? txtExistingEMItotal.Text.Trim() : string.Empty,
                        DelayRepaymentSixMonths=stDelayRepaymentSixMonths,
                       PrimaryBankName= (!string.IsNullOrEmpty(txtPrimaryBankName.Text.Trim())) ? txtPrimaryBankName.Text.Trim() : string.Empty,
                       BankStmt=stBankstmt,
                        LeadId=LeadId
                    }
                };
            DirectLeadDetailedFormSalaried lead = new DirectLeadDetailedFormSalaried();

            int InsContent = lead.AddDirectLeadDetailedForm2Salaried(lstContent);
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

}