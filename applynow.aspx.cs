using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Data;


public partial class applynow : System.Web.UI.Page
{
    SelfEmployedForm selfemp = new SelfEmployedForm();
    TurnOver turnover = new TurnOver();
    Documents docu = new Documents();
    protected void Page_Load(object sender, EventArgs e)
    {
        string stApplyId = GetApplyId();
        if (!string.IsNullOrEmpty(stApplyId))
        {
            int ApplyId = Convert.ToInt32(stApplyId);
            if (!IsPostBack)
            {

               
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
    protected void btnSubTurnOver_Click(object sender, EventArgs e)
    {
        InsertTurnOverData();
        ClearTurnOver();
    }
    protected void btnDoc_Click(object sender, EventArgs e)
    {
        InsertDocsData();
       
    }
    public bool CreateFolder(string stApplyId)
    {
        bool DirectotyExists = false;

        string path = HttpContext.Current.Server.MapPath(System.Configuration.ConfigurationManager.AppSettings["DocsFolderPath"]);

        if (!System.IO.Directory.Exists(path + "\\" + stApplyId.Trim()))
        {

            System.IO.Directory.CreateDirectory(path + "\\" + stApplyId.Trim());


        }

        else
        {
            DirectotyExists = true;

        }
        return DirectotyExists;

    }

    public bool IsDirectotyExists(string stApplyId)
    {
        bool DirectotyExists = false;
        string path = HttpContext.Current.Server.MapPath(System.Configuration.ConfigurationManager.AppSettings["DocsFolderPath"]);

        if (!System.IO.Directory.Exists(path + "\\" + stApplyId.Trim()))
        {

            DirectotyExists = false;


        }

        else
        {
            DirectotyExists = true;

        }
        return DirectotyExists;
    }
    protected void btnSkip_Click(object sender, EventArgs e)
    {
        Response.Redirect("thankyou-new.aspx", true);
    }
    protected void btnskipTurnOve_Click(object sender, EventArgs e)
    {
        Response.Redirect("thankyou-new.aspx", true);
    }
    protected void btnDocSkip_Click(object sender, EventArgs e)
    {
        Response.Redirect("thankyou-new.aspx", true);
    }
    public void InsertData()
    {

        try
        {

            string stError = string.Empty;
            if (string.IsNullOrEmpty(txtNoOfYears.Text))
                stError = "Enter no. of years in this business";
            else if (string.IsNullOrEmpty(txtEntityName.Text))
                stError = "Enter entity name";  
            else if (string.Equals(ddlBusinessCategory.SelectedItem.Text, ""))
                stError = "Select business category";
            else if (string.Equals(ddlEntityType.SelectedItem.Text, ""))
                stError = "Select entity type";
         

            if (string.IsNullOrEmpty(stError))
            {


                string stBusinessCategory = string.Empty;
                string stEntityType = string.Empty;
                

                if (!string.Equals(ddlBusinessCategory.SelectedItem.Text, ""))
                    stBusinessCategory = ddlBusinessCategory.SelectedItem.Text.Trim();
                if (!string.Equals(ddlEntityType.SelectedItem.Text, ""))
                    stEntityType = ddlEntityType.SelectedItem.Text.Trim();


                int ApplyId = Convert.ToInt32(GetApplyId());
                selfemp.ApplyId = ApplyId;
                selfemp.BusinessCategory = stBusinessCategory;
                selfemp.NoofYearInBusiness = txtNoOfYears.Text.Trim() ?? string.Empty;
                selfemp.EntityType = stEntityType;
                selfemp.EntityName = txtEntityName.Text.Trim() ?? string.Empty;
                selfemp.GSTNo = txtGSTNo.Text.Trim() ?? string.Empty;               
                int ret = selfemp.AddSelfEmployedForm(selfemp);
                if (ret == -1)
                {
                    dvturnover.Attributes.Add("style", "display:block");
                    dvBasic.Attributes.Add("style", "display:none");
                }

            }


        }
        catch (Exception ex)
        {
            Response.Write(ex.ToString());
        }
    }

    public void InsertTurnOverData()
    {
       
        try
        {

            string stError = string.Empty;
            if (string.IsNullOrEmpty(txTurnOver2020.Text))
                stError = "Enter turnover 2020 details";
            else if (string.IsNullOrEmpty(txTurnOver2019.Text))
                stError = "Enter turnover 2019 details";
            else if (string.IsNullOrEmpty(txtNetProfit2019.Text))
                stError = "Enter net profit 2019 details";
            else if (string.IsNullOrEmpty(txtNetProfit2020.Text))
                stError = "Enter net profit 2020 details";
            else if (string.IsNullOrEmpty(txtDepreciation2019.Text))
                stError = "Enter Depreciation 2019 details";
            else if (string.IsNullOrEmpty(txtDepreciation2020.Text))
                stError = "Enter Depreciation 2020 details";


            if (string.IsNullOrEmpty(stError))
            {


                double netprofit2019 = !string.IsNullOrEmpty(txtNetProfit2019.Text.Trim()) ? Convert.ToDouble(txtNetProfit2019.Text.Trim()) : 0.0;
                double netprofit2020 = !string.IsNullOrEmpty(txtNetProfit2020.Text.Trim()) ? Convert.ToDouble(txtNetProfit2020.Text.Trim()) : 0.0;
                double Depreciation2019 = !string.IsNullOrEmpty(txtDepreciation2019.Text.Trim()) ? Convert.ToDouble(txtDepreciation2019.Text.Trim()) : 0.0;
                double Depreciation2020 = !string.IsNullOrEmpty(txtDepreciation2020.Text.Trim()) ? Convert.ToDouble(txtDepreciation2020.Text.Trim()) : 0.0;
                string stProfitType = string.Empty;
                string stProfitType2019 = string.Empty;
                double totalCashFlow2019 = 0;
                double totalCashFlow2020 = 0;
                if (rbNetProfit2020.Checked)
                {
                    
                    totalCashFlow2020 = netprofit2020 + Depreciation2020;
                    stProfitType = "Profit";
                }
                else if (rbNetLoss2020.Checked)
                {
                   
                    totalCashFlow2020 = -(netprofit2020) + Depreciation2020;
                    stProfitType = "Loss";
                }
                if (rbNetProfit2019.Checked)
                {
                    totalCashFlow2019 = netprofit2019 + Depreciation2019;
                    stProfitType2019 = "Profit";
                }
                else if (rbNetLoss2019.Checked)
                {
                    totalCashFlow2019 = -(netprofit2019) + Depreciation2019;
                    stProfitType2019 = "Loss";
                }
                int ApplyId = Convert.ToInt32(GetApplyId());
                turnover.ApplyId = ApplyId;
                turnover.TurnOver2021 = txTurnOver2020.Text.Trim() ?? string.Empty;
                turnover.NetProfit2021 = txtNetProfit2020.Text.Trim() ?? string.Empty;
                turnover.Depreciation2021 = txtDepreciation2020.Text.Trim() ?? string.Empty;
                turnover.Total2021 = Math.Abs(totalCashFlow2020).ToString();
                turnover.TurnOver2020 = txTurnOver2019.Text.Trim() ?? string.Empty;
                turnover.NetProfit2020 = txtNetProfit2019.Text.Trim() ?? string.Empty;
                turnover.Depreciation2020 = txtDepreciation2019.Text.Trim() ?? string.Empty;
                turnover.Total2020 = Math.Abs(totalCashFlow2019).ToString();
                turnover.Comments = txtComments.Text.Trim() ?? string.Empty;
                turnover.ProfitType = stProfitType;
                turnover.ProfitType2019 = stProfitType2019;
                int ret = turnover.AddTurnOverForm(turnover);
                if (ret == -1)
                {
                    dvDocs.Attributes.Add("style", "display:block");
                    dvturnover.Attributes.Add("style", "display:none");
                    dvBasic.Attributes.Add("style", "display:none");
                }

            }


        }
        catch (Exception ex)
        {
            Response.Write(ex.ToString());
        }
    }

    public void InsertDocsData()
    {

        try
        {
            if(!flGSTReturns.HasFile && !flITReturns.HasFile && !flBusinessEntity.HasFile && !flComputation.HasFile)
            {
                Response.Redirect("thankyou-new.aspx", true);
            }
            else
            {
                string stApplyId = GetApplyId();
                int ApplyId = Convert.ToInt32(stApplyId);
                if (!IsDirectotyExists(stApplyId))
                    CreateFolder(stApplyId);
                string stGSTReturns = string.Empty;
                string stITReturns = string.Empty;
                string stComputation = string.Empty;
                string stBusinessEntity = string.Empty;
                if (flGSTReturns.HasFile)
                {
                    SaveDocsFile(stApplyId, flGSTReturns);
                    stGSTReturns = flGSTReturns.FileName.Trim();
                }
                if (flITReturns.HasFile)
                {
                    SaveDocsFile(stApplyId, flITReturns);
                    stITReturns = flITReturns.FileName.Trim();
                }
                if (flBusinessEntity.HasFile)
                {
                    SaveDocsFile(stApplyId, flBusinessEntity);
                    stBusinessEntity = flBusinessEntity.FileName.Trim();
                }
                if (flComputation.HasFile)
                {
                    SaveDocsFile(stApplyId, flComputation);
                    stComputation = flComputation.FileName.Trim();
                }

                docu.ApplyId = ApplyId;
                docu.GSTReturns = stGSTReturns;
                docu.ITReturns = stITReturns;
                docu.ComputationIncome = stComputation;
                docu.BusinessEntityProof = stBusinessEntity;
                int ret = docu.AddDocumentsForm(docu);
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
    public int SaveDocsFile(string stApplyId,FileUpload flupload)
    {
        int savefile = 0;
        try
        {
            string filePath = System.Configuration.ConfigurationManager.AppSettings["DocsFolderPath"];
            string temppath = filePath.Trim() + @"\" + stApplyId + @"\" + flupload.FileName;
            string savepath = Server.MapPath(temppath);
            flupload.SaveAs(savepath);
            string strPath = flupload.FileName;
            savefile = 1;
        }
        catch (Exception ex)
        {
            savefile = -1;
            Response.Write(ex.ToString());
        }
        return savefile;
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
    public void Clear()
    {
        txtNoOfYears.Text = "";
        txtGSTNo.Text = "";
        txtEntityName.Text = "";
        ddlEntityType.SelectedIndex = 0;
        ddlBusinessCategory.SelectedIndex = 0;


    }
    public void ClearTurnOver()
    {
        txtComments.Text = "";
        txtDepreciation2019.Text = "";
        txtDepreciation2020.Text = "";
        txtNetProfit2019.Text = "";
        txtNetProfit2020.Text = "";
        txTurnOver2019.Text = "";
        txTurnOver2020.Text = "";
    }
    
}