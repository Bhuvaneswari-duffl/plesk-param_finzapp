using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text;
using System.IO;
using System.Net;
using System.Net.Mail;
using System.Data;
using System.Web.Security;
using System.Web.Script.Serialization;
public partial class DirectLeadForm : System.Web.UI.Page
{
    private static string _numbers = "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ";
    Random random = new Random();
    DirectLead dl = new DirectLead();
    protected void Page_Load(object sender, EventArgs e)
    {

       
        //RequiredFieldValidator10.Enabled = false;
        RequiredFieldValidator9.Enabled = false;
        string stLeadId = GetLeadId();
        
        if (!string.IsNullOrEmpty(stLeadId))
        {
            int Id = Convert.ToInt32(stLeadId);
            BindLead(Id);
            btnNext.Visible = true;
            btnSubmit.Visible = false;
        }
        else
        {
            btnSubmit.Visible = true;
            btnNext.Visible = false;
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
    public void BindLead(int LeadId)
    {
        DataSet ds = dl.ViewDirectLeadBasicFormById(LeadId);
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            chkAgree.Visible = false;
            string product = string.Empty;
            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["Product"])))
            {
                product = Convert.ToString(ds.Tables[0].Rows[0]["Product"]);
                ddlProduct.Items.FindByText(ddlProduct.SelectedItem.Text).Selected = false;
                ddlProduct.Items.FindByText(product).Selected = true;
                ddlProduct.Enabled = false;
                BindPropertyDetails(product);
                if (string.Equals(product, "Home Loan") || string.Equals(product, "Loan Against Property"))
                {
                    ddlPropertyDetails.Enabled = false;
                    txtApproximateValue.Enabled = false;
                }
                if (string.Equals(product, "New Car Loan"))
                {
                    BindCarMake();
                    dvCarMake.Attributes.Add("style", "display:block");
                    dvCarModel.Attributes.Add("style", "display:block");
                    ddlCarMake.Enabled = false;
                    ddlCarModel.Enabled = false;
                    string carMake = string.Empty;
                    if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["CarMake"])))
                    {
                        carMake = Convert.ToString(ds.Tables[0].Rows[0]["CarMake"]);
                        ddlCarMake.Items.FindByText(ddlCarMake.SelectedItem.Text).Selected = false;
                        ddlCarMake.Items.FindByText(carMake).Selected = true;
                        ddlCarMake.Enabled = false;
                    }
                    string carModel = string.Empty;
                    if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["CarModel"])))
                    {
                        BindCarModel(carMake);
                        carModel = Convert.ToString(ds.Tables[0].Rows[0]["CarModel"]);
                        ddlCarModel.Items.FindByText(ddlCarModel.SelectedItem.Text).Selected = false;
                        ddlCarModel.Items.FindByText(carModel).Selected = true;
                        ddlCarModel.Enabled = false;
                    }
                    
                }
                if (string.Equals(product, "Used Car Loan") || string.Equals(product, "Car Refinance"))
                {
                    BindCarMake();
                    dvCarMake.Attributes.Add("style", "display:block");
                    dvCarModel.Attributes.Add("style", "display:block");
                    dvCarAge.Attributes.Add("style", "display:block");
                    ddlCarMake.Enabled = false;
                    ddlCarModel.Enabled = false;
                    ddlCarAge.Enabled = false;
                    string carMake = string.Empty;
                    if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["CarMake"])))
                    {
                        carMake = Convert.ToString(ds.Tables[0].Rows[0]["CarMake"]);
                        ddlCarMake.Items.FindByText(ddlCarMake.SelectedItem.Text).Selected = false;
                        ddlCarMake.Items.FindByText(carMake).Selected = true;
                        ddlCarMake.Enabled = false;
                    }
                    string carModel = string.Empty;
                    if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["CarModel"])))
                    {
                        BindCarModel(carMake);
                        carModel = Convert.ToString(ds.Tables[0].Rows[0]["CarModel"]);
                        ddlCarModel.Items.FindByText(ddlCarModel.SelectedItem.Text).Selected = false;
                        ddlCarModel.Items.FindByText(carModel).Selected = true;
                        ddlCarModel.Enabled = false;
                    }
                    string carAge = string.Empty;
                    if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["CarAge"])))
                    {
                        carAge = Convert.ToString(ds.Tables[0].Rows[0]["CarAge"]);
                        ddlCarAge.Items.FindByText(ddlCarAge.SelectedItem.Text).Selected = false;
                        ddlCarAge.Items.FindByText(carAge).Selected = true;
                        ddlCarAge.Enabled = false;
                    }
                }
            }
            
            string state = string.Empty;
            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["State"])))
            {
                state = Convert.ToString(ds.Tables[0].Rows[0]["State"]);
                BindDistrict(state);
                ddlState.Items.FindByText(ddlState.SelectedItem.Text).Selected = false;
                ddlState.Items.FindByText(state).Selected = true;
                ddlState.Enabled = false;
            }
            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["LoanAmtReq"])))
            {
                string LoanAmtReq = Convert.ToString(ds.Tables[0].Rows[0]["LoanAmtReq"]);
                txtLoanAmtReq.Text = LoanAmtReq;
                txtLoanAmtReq.Enabled = false;
            }
            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["District"])))
            {
                string district = Convert.ToString(ds.Tables[0].Rows[0]["District"]);
                ddlDistrict.Items.FindByText(ddlDistrict.SelectedItem.Text).Selected = false;
                ddlDistrict.Items.FindByText(district).Selected = true;
                ddlDistrict.Enabled = false;
            }
            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["EmailId"])))
            {
                txtEmailId.Text = Convert.ToString(ds.Tables[0].Rows[0]["EmailId"]);
                txtEmailId.Enabled = false;
            }
            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["MobieNo"])))
            {
                txtMobile.Text = Convert.ToString(ds.Tables[0].Rows[0]["MobieNo"]);
                txtMobile.Enabled = false;
            }
            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["CustomerName"])))
            {
                txtCustomerName.Text = Convert.ToString(ds.Tables[0].Rows[0]["CustomerName"]);
                txtCustomerName.Enabled = false;
            }
            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["City"])))
            {
                txtCity.Text = Convert.ToString(ds.Tables[0].Rows[0]["City"]);
                txtCity.Enabled = false;
            }
            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["Gender"])))
            {
                string Gender = Convert.ToString(ds.Tables[0].Rows[0]["Gender"]);
                if (string.Equals(Gender, "Female"))
                    rbFemale.Checked = true;
                else
                    rbMale.Checked = true;
                rbFemale.Disabled = true;
                rbMale.Disabled = true;
            }
            string occu = string.Empty;
            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["EmploymentType"])))
            {
                occu = Convert.ToString(ds.Tables[0].Rows[0]["EmploymentType"]);
                ddlOccupation.Items.FindByText(ddlOccupation.SelectedItem.Text).Selected = false;
                ddlOccupation.Items.FindByText(occu).Selected = true;
                ddlOccupation.Enabled = false;
                if (string.Equals(occu, "Salaried"))
                {
                    txtSalaried.Text = Convert.ToString(ds.Tables[0].Rows[0]["NetMonthlySalary"]);
                    txtSalaried.Enabled = false;
                    dvSalaried.Attributes.Add("style", "display:block");
                    dvNatureEmployer.Attributes.Add("style", "display:block");
                    dvLoanTurn.Attributes.Add("style", "display:none");
                    lblSalariedOrSelfEmployed.Text = "Net monthly salary (Min Rs.35000)";
                    txtNatureEmployer.Text = Convert.ToString(ds.Tables[0].Rows[0]["EmployerNature"]);
                    txtNatureEmployer.Enabled = false;
                }
                else if (string.Equals(occu, "Self Employed or Business"))
                {
                    
                    dvNatureEmployer.Attributes.Add("style", "display:none");
                    dvProfessionType.Attributes.Add("style", "display:block");
                    dvApplicantType.Attributes.Add("style", "display:block");
                    dvSalaried.Attributes.Add("style", "display:none");
                    dvLoanTurn.Attributes.Add("style", "display:block");
                    string stSelfEmp = Convert.ToString(ds.Tables[0].Rows[0]["LastFinYearTurnOver"]);
                    txtSelfEmployed.Enabled = false;
                    string prof = Convert.ToString(ds.Tables[0].Rows[0]["ProfessionType"]);
                    ddlProfessionType.Items.FindByText(ddlProfessionType.SelectedItem.Text).Selected = false;
                    ddlProfessionType.Items.FindByText(prof).Selected = true;
                    ddlProfessionType.Enabled = false;
                    string appl = Convert.ToString(ds.Tables[0].Rows[0]["ApplicatiionType"]);
                    ddlApplicantType.Items.FindByText(ddlApplicantType.SelectedItem.Text).Selected = false;
                    ddlApplicantType.Items.FindByText(appl).Selected = true;
                    ddlApplicantType.Enabled = false;
                    txtSelfEmployed.Text = stSelfEmp;
                   
                    if (string.Equals(appl, "Employer Entity Structure"))
                    {
                        dvEntity.Attributes.Add("style", "display:block");
                        string entity = Convert.ToString(ds.Tables[0].Rows[0]["EntityConstitution"]);
                        ddlEntityConstitution.Items.FindByText(ddlEntityConstitution.SelectedItem.Text).Selected = false;
                        ddlEntityConstitution.Items.FindByText(entity).Selected = true;
                        ddlEntityConstitution.Enabled = false;
                    }
                }

            }
            if (!string.IsNullOrEmpty(Convert.ToString(ds.Tables[0].Rows[0]["Age"])))
            {
                txtAge.Text = Convert.ToString(ds.Tables[0].Rows[0]["Age"]);
                txtAge.Enabled = false;
            }
        }
    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        btnSubmit.Attributes.Add("style", "display:none");
        lblpleasewait2.Attributes.Add("style", "display:block;");
        string stError = string.Empty;
        string stOccupation = string.Empty;
        if (!string.Equals(ddlOccupation.SelectedItem.Text, "Select Occupation"))
            stOccupation = ddlOccupation.SelectedItem.Text;
        if (string.Equals(stOccupation, "Salaried"))
        {
            if (string.IsNullOrEmpty(txtSalaried.Text))
                stError = "Please enter net monthly salary";
           
        }
        else if (string.Equals(stOccupation, "Self Employed or Business"))
        {
            if (string.IsNullOrEmpty(txtSelfEmployed.Text))
                stError = "Please enter Last Fin Year Turnover";
            
        }
        if (string.IsNullOrEmpty(stError))
        {
            if (chkAgree.Checked)
            {
                if (!IsAlreadyRegistered(txtEmailId.Text))
                {
                    InsertContent();
                }
                else
                {
                    string msg = "EmailId is already registered";
                    MBox1.Show(msg, "FinzApp", Resources_MBox.MessageBoxIcons.Error, Resources_MBox.MessageBoxButtons.OK);
                    btnSubmit.Attributes.Add("style", "display:block");
                    lblpleasewait2.Attributes.Add("style", "display:none;");
                }
                //btnSubmit.Attributes.Add("style", "display:block");
                //lblpleasewait2.Attributes.Add("style", "display:none");
            }
            else
            {
                string msg = "please accept terms and conditions";
                MBox1.Show(msg, "FinzApp", Resources_MBox.MessageBoxIcons.Error, Resources_MBox.MessageBoxButtons.OK);
                btnSubmit.Attributes.Add("style", "display:block");
                lblpleasewait2.Attributes.Add("style", "display:none;");
            }
        }
        else
        {
            MBox1.Show(stError, "FinzApp", Resources_MBox.MessageBoxIcons.Error, Resources_MBox.MessageBoxButtons.OK);
            btnSubmit.Attributes.Add("style", "display:block");
            lblpleasewait2.Attributes.Add("style", "display:none;");
        }
    }
    public bool IsAlreadyRegistered(string stEmailId)
    {
        bool Isregistered = false;
        //DataSet ds = dl.ViewDirectLeadBasicFormByEmailId(stEmailId);
        //if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        //{
        //    Isregistered = true;
        //}
        //
        return Isregistered;
    }
    protected void btnNext_Click(object sender, EventArgs e)
    {
        string stOccupation = string.Empty;
        if (!string.Equals(ddlOccupation.SelectedItem.Text, "Select Occupation"))
            stOccupation = ddlOccupation.SelectedItem.Text;

        if (string.Equals(stOccupation, "Salaried"))
        {
            Response.Redirect("DirectLeadForm1_Salaried.aspx");
        }
        else
        {
            Response.Redirect("DirectLeadForm1_SelfEmployed.aspx");
        }
    }
    public string GeneratePassword()
    {
        StringBuilder builder = new StringBuilder(6);
        string Password = "";
        for (var i = 0; i < 6; i++)
        {
            builder.Append(_numbers[random.Next(0, _numbers.Length)]);
        }
        Password = builder.ToString();
        return Password;
    }

    public void InsertContent()
    {
        try
        {
            string stProduct = string.Empty;
            string stGender = string.Empty;
            string stState = string.Empty;
            string stOccupation = string.Empty;
            string stEmployerNature = string.Empty;
            string stPropertyDetails = string.Empty;
            string stApproxValue = string.Empty;
            string stCarMake = string.Empty;
            string stCarModel = string.Empty;
            string stCarAge = string.Empty;
            bool blStatus = true;
            if (rbMale.Checked)
                stGender = "Male";
            else if (rbFemale.Checked)
                stGender = "Female";

            string stNetMonthlySalary = string.Empty;
            string stTurnOver = string.Empty;
            string stProfessionType = string.Empty;
            string stApplicatiionType = string.Empty;
            string stEntityConstitution = string.Empty;
            string stNorms = string.Empty;
            string stDistrict = string.Empty;
            string stLoanAmtReq = string.Empty;
            string stLastFinYear = string.Empty;

            if (!string.Equals(ddlProduct.SelectedItem.Text, "Please select product"))
            {
                stProduct = ddlProduct.SelectedItem.Text;
                if (string.Equals(stProduct, "Home Loan") || string.Equals(stProduct, "Loan Against Property"))
                {
                    stPropertyDetails = ddlPropertyDetails.SelectedItem.Text;
                    stApproxValue = txtApproximateValue.Text.Trim();
                }
                if (string.Equals(stProduct, "New Car Loan"))
                {
                    if (!string.Equals(ddlCarMake.SelectedItem.Text, "Select Car Make"))
                        stCarMake = ddlCarMake.SelectedItem.Text;
                    if (!string.Equals(ddlCarModel.SelectedItem.Text, "Select Car Model"))
                        stCarModel = ddlCarModel.SelectedItem.Text;
                   
                }
                if (string.Equals(stProduct, "Used Car Loan") || string.Equals(stProduct, "Car Refinance"))
                {
                    if (!string.Equals(ddlCarMake.SelectedItem.Text, "Select Car Make"))
                        stCarMake = ddlCarMake.SelectedItem.Text;
                    if (!string.Equals(ddlCarModel.SelectedItem.Text, "Select Car Model"))
                        stCarModel = ddlCarModel.SelectedItem.Text;
                    if (!string.Equals(ddlCarAge.SelectedItem.Text, "Select"))
                        stCarAge = ddlCarAge.SelectedItem.Text;
                }
            }
            if (!string.Equals(ddlState.SelectedItem.Text, "Select State"))
                stState = ddlState.SelectedItem.Text;
            if (!string.Equals(ddlOccupation.SelectedItem.Text, "Select Occupation"))
                stOccupation = ddlOccupation.SelectedItem.Text;
            if (!string.Equals(ddlApplicantType.SelectedItem.Text, "Select Applicant Type"))
                stApplicatiionType = ddlApplicantType.SelectedItem.Text;
            if (!string.Equals(ddlDistrict.SelectedItem.Text, "Select District"))
                stDistrict = ddlDistrict.SelectedItem.Text;
            if (!string.IsNullOrEmpty(txtLoanAmtReq.Text))
            {
                stLoanAmtReq = txtLoanAmtReq.Text;
            }
          
            if (string.Equals(stOccupation, "Salaried"))
            {
                stNetMonthlySalary = txtSalaried.Text.Trim();
                int salary = Convert.ToInt32(stNetMonthlySalary);
                if (salary >= 35000 && salary <= 39999)
                    stNorms = "MAY MEET";
                else if (salary >= 25000)
                    stNorms = "MET";
                else if (salary <= 35000)
                    stNorms = "NOT MET";
                if (!string.IsNullOrEmpty(txtNatureEmployer.Text))
                    stEmployerNature = txtNatureEmployer.Text.Trim();

            }
            else
            {
                stTurnOver = txtSelfEmployed.Text.Trim();
                if (!string.Equals(ddlProfessionType.SelectedItem.Text, "Select Nature of Business"))
                    stProfessionType = ddlProfessionType.SelectedItem.Text;
                int salary = Convert.ToInt32(txtSelfEmployed.Text);
                if (salary >= 4000000 && salary <= 5900000)
                    stNorms = "MAY MEET";
                else if (salary >= 6000000)
                    stNorms = "MET";
                else if (salary <= 4000000)
                    stNorms = "NOT MET";

            }
            if (string.Equals(stApplicatiionType, "As Business Entity"))
            {
                if (!string.Equals(ddlEntityConstitution.SelectedItem.Text, "Please select entity"))
                    stEntityConstitution = ddlEntityConstitution.SelectedItem.Text;
            }
            string stPassword = GeneratePassword();
            List<DirectLead> lstContent = new List<DirectLead> {
                    new DirectLead{
                        Product=stProduct,
                       LoanAmtReq = stLoanAmtReq,
                       CustomerName = (!string.IsNullOrEmpty(txtCustomerName.Text.Trim())) ? txtCustomerName.Text.Trim() : string.Empty,
                        Gender=stGender.Trim(),
                        Age = (!string.IsNullOrEmpty(txtAge.Text.Trim())) ? txtAge.Text.Trim() : string.Empty,
                        MobieNo=(!string.IsNullOrEmpty(txtMobile.Text.Trim())) ? txtMobile.Text.Trim() : string.Empty,
                        EmailId=(!string.IsNullOrEmpty(txtEmailId.Text.Trim())) ? txtEmailId.Text.Trim() : string.Empty,
                        City=(!string.IsNullOrEmpty(txtCity.Text.Trim())) ? txtCity.Text.Trim() : string.Empty,
                        District=stDistrict,
                        State=stState,
                        EmploymentType=stOccupation,
                        NetMonthlySalary=stNetMonthlySalary,
                        LastFinYearTurnOver=stTurnOver,
                        ProfessionType=stProfessionType,
                        ApplicatiionType=stApplicatiionType,
                        EntityConstitution=stEntityConstitution,
                        Status = blStatus,
                        Password=stPassword,
                        NormStatus=stNorms,
                       CreatedDate = DateTime.Now,
                       EmployerNature=stEmployerNature,
                       PropertyDetails=stPropertyDetails?? string.Empty,
                       ApproximateValue=stApproxValue?? string.Empty,
                       CarModel=stCarModel?? string.Empty,
                       CarMake=stCarMake?? string.Empty,
                       CarAge=stCarAge?? string.Empty,
                    }
                };
            DirectLead lead = new DirectLead();
            int leadId = 0;
            int InsContent = lead.AddDirectLead(lstContent, ref leadId);
            CreateCookies(leadId, stOccupation);
            if (InsContent == -1)
            {
                DirectLeadReferralToFinzapp();
               // UserRegistrationMail(stPassword);
                Response.Redirect("Thankyou.aspx");

            }
        }
        catch (Exception ex)
        {
            Response.Write(ex.ToString());
        }
    }
    public void CreateCookies(int LeadId, string stOccupation)
    {
        if (Request.Browser.Cookies)
        {
            HttpCookie LoginCookie = Request.Cookies["DirectLead"];
            if (LoginCookie == null)
            {
                LoginCookie = new HttpCookie("DirectLead");
            }
            LoginCookie["LeadId"] = LeadId.ToString();
            LoginCookie["Occupation"] = stOccupation;

            Response.Cookies.Add(LoginCookie);

        }
        Session["LeadId"] = LeadId.ToString();
        Session["Occupation"] = stOccupation;

    }
   

    protected void MBox1_BtnOkClicked(object sender, EventArgs e)
    {
        //MBox1.Visible = false;
        //MBox2.ShowNew(msg, "OSMS", Resources_MBoxNew.MessageBoxIcons.Error, Resources_MBoxNew.MessageBoxButtons.YesNo);
        if (!string.Equals(ddlOccupation.SelectedItem.Text, "Select Occupation"))
        {
            string stOccupation = ddlOccupation.SelectedItem.Text;
            if (string.Equals(stOccupation, "Salaried"))
            {
                dvSalaried.Attributes.Add("style", "display:block");
                dvNatureEmployer.Attributes.Add("style", "display:block");
                dvLoanTurn.Attributes.Add("style", "display:none");

                lblSalariedOrSelfEmployed.Text = "Net monthly salary (Min Rs.35000)";

            }
            else
            {

                dvSalaried.Attributes.Add("style", "display:none");
                dvLoanTurn.Attributes.Add("style", "display:block");
                dvNatureEmployer.Attributes.Add("style", "display:none");
                dvProfessionType.Attributes.Add("style", "display:block");
                dvApplicantType.Attributes.Add("style", "display:block");
                string appl = ddlApplicantType.SelectedItem.Text;
                if (string.Equals(appl, "Entity"))
                {
                    dvEntity.Attributes.Add("style", "display:block");
                }
            }
        }
    }
    public void BindDistrict(string state)
    {
        ddlDistrict.Items.Clear();
        if (string.Equals(state, "Tamil Nadu"))
        {
            ddlDistrict.Items.Add(new ListItem("Chennai", "Chennai"));
        }
        else if (string.Equals(state, "Kerala"))
        {
            ddlDistrict.Items.Add(new ListItem("Alappuzha", "Alappuzha"));
            ddlDistrict.Items.Add(new ListItem("Ernakulam", "Ernakulam"));
            ddlDistrict.Items.Add(new ListItem("Idukki", "Idukki"));
            ddlDistrict.Items.Add(new ListItem("Kannur", "Kannur"));
            ddlDistrict.Items.Add(new ListItem("Kasaragod", "Kasaragod"));
            ddlDistrict.Items.Add(new ListItem("Kollam", "Kollam"));
            ddlDistrict.Items.Add(new ListItem("Kottayam", "Kottayam"));
            ddlDistrict.Items.Add(new ListItem("Kozhikode", "Kozhikode"));
            ddlDistrict.Items.Add(new ListItem("Malappuram", "Malappuram"));
            ddlDistrict.Items.Add(new ListItem("Palakkad", "Palakkad"));
            ddlDistrict.Items.Add(new ListItem("Pathanamthitta", "Pathanamthitta"));
            ddlDistrict.Items.Add(new ListItem("Thiruvananthapuram", "Thiruvananthapuram"));
            ddlDistrict.Items.Add(new ListItem("Thrissur", "Thrissur"));
            ddlDistrict.Items.Add(new ListItem("Wayanad", "Wayanad"));



        }
        ddlDistrict.DataBind();
        //UpdatePanel1.Update();
    }
    
    protected void ddlCarMake_SelectedIndexChanged(object sender, EventArgs e)
    {
        string carmake = ddlCarMake.SelectedItem.Text;
        BindCarModel(carmake);
       
    }
    protected void ddlProduct_SelectedIndexChanged(object sender, EventArgs e)
    {
        string product = ddlProduct.SelectedItem.Text;
        BindPropertyDetails(product);
        BindCarDetails(product);
    }
    public void BindCarMake()
    {
        
        ddlCarMake.Items.Add(new ListItem("Select Car Make", "Select Car Make"));
        ddlCarMake.Items.Add(new ListItem("Aston Martin", "Aston Martin"));
        ddlCarMake.Items.Add(new ListItem("Audi", "Audi"));
        ddlCarMake.Items.Add(new ListItem("BMW", "BMW"));
        ddlCarMake.Items.Add(new ListItem("Bajaj", "Bajaj"));
        ddlCarMake.Items.Add(new ListItem("Bentley", "Bentley"));
        ddlCarMake.Items.Add(new ListItem("Bugatti", "Bugatti"));
        ddlCarMake.Items.Add(new ListItem("Citroen", "Citroen"));
        ddlCarMake.Items.Add(new ListItem("DC", "DC"));
        ddlCarMake.Items.Add(new ListItem("Datsun", "Datsun"));
        ddlCarMake.Items.Add(new ListItem("Ford", "Ford"));
        ddlCarMake.Items.Add(new ListItem("Ferrari", "Ferrari"));
        ddlCarMake.Items.Add(new ListItem("Fiat", "Fiat"));
        ddlCarMake.Items.Add(new ListItem("Force", "Force"));
        ddlCarMake.Items.Add(new ListItem("Honda", "Honda"));
        ddlCarMake.Items.Add(new ListItem("Hyundai", "Hyundai"));
        ddlCarMake.Items.Add(new ListItem("ICML", "ICML"));
        ddlCarMake.Items.Add(new ListItem("Isuzu", "Isuzu"));
        ddlCarMake.Items.Add(new ListItem("Jaguar", "Jaguar"));
        ddlCarMake.Items.Add(new ListItem("Jeep", "Jeep"));
        ddlCarMake.Items.Add(new ListItem("Kia", "Kia"));
        ddlCarMake.Items.Add(new ListItem("Lamborghini", "Lamborghini"));
        ddlCarMake.Items.Add(new ListItem("Land Rover", "Land Rover"));
        ddlCarMake.Items.Add(new ListItem("Lexus", "Lexus"));
        ddlCarMake.Items.Add(new ListItem("Maruti", "Maruti"));
        ddlCarMake.Items.Add(new ListItem("MG", "MG"));
        ddlCarMake.Items.Add(new ListItem("Maserati", "Maserati"));
        ddlCarMake.Items.Add(new ListItem("Mercedes-Benz", "Mercedes-Benz"));
        ddlCarMake.Items.Add(new ListItem("Mini", "Mini"));
        ddlCarMake.Items.Add(new ListItem("Mitsubishi", "Mitsubishi"));
        ddlCarMake.Items.Add(new ListItem("MG", "MG"));
        ddlCarMake.Items.Add(new ListItem("Nissan", "Nissan"));
        ddlCarMake.Items.Add(new ListItem("Porsche", "Porsche"));
        ddlCarMake.Items.Add(new ListItem("Premier", "Premier"));
        ddlCarMake.Items.Add(new ListItem("Renault", "Renault"));
        ddlCarMake.Items.Add(new ListItem("Rolls-Royce", "Rolls-Royce"));
        ddlCarMake.Items.Add(new ListItem("Skoda", "Skoda"));
        ddlCarMake.Items.Add(new ListItem("Tata", "Tata"));
        ddlCarMake.Items.Add(new ListItem("Tesla", "Tesla"));
        ddlCarMake.Items.Add(new ListItem("Toyota", "Toyota"));
        ddlCarMake.Items.Add(new ListItem("Volkswagen", "Volkswagen"));
        ddlCarMake.Items.Add(new ListItem("Volvo", "Volvo"));
        ddlCarMake.Items.Add(new ListItem("Mahindra", "Mahindra"));
        ddlCarMake.Items.Add(new ListItem("Others", "Others"));
        ddlCarMake.DataBind();
    }
    public void BindCarModel(string stCarMake)
    {
        ddlCarModel.Items.Add(new ListItem("Select Car Model", "Select Car Model"));
        ddlCarModel.Items.Clear();
        if (string.Equals(stCarMake, "Aston Martin"))
        {
            ddlCarModel.Items.Add(new ListItem("DB11", "DB11"));
            ddlCarModel.Items.Add(new ListItem("Rapide", "Rapide"));
            ddlCarModel.Items.Add(new ListItem("Vanquish", "Vanquish"));
            ddlCarModel.Items.Add(new ListItem("Vantage", "Vantage"));
            ddlCarModel.Items.Add(new ListItem("DBX", "DBX"));
        }
        else if (string.Equals(stCarMake, "MG"))
        {
            ddlCarModel.Items.Add(new ListItem("Hector", "Hector"));

        }
        else if (string.Equals(stCarMake, "Audi"))
        {

            ddlCarModel.Items.Add(new ListItem("A3", "A3"));
            ddlCarModel.Items.Add(new ListItem("A3 cabriolet", "A3 cabriolet"));
            ddlCarModel.Items.Add(new ListItem("A4", "A4"));
            ddlCarModel.Items.Add(new ListItem("A5", "A5"));
            ddlCarModel.Items.Add(new ListItem("A6", "A6"));
            ddlCarModel.Items.Add(new ListItem("A8", "A8"));
            ddlCarModel.Items.Add(new ListItem("Q3", "Q3"));
            ddlCarModel.Items.Add(new ListItem("Q5", "Q5"));
            ddlCarModel.Items.Add(new ListItem("Q7", "Q7"));
            ddlCarModel.Items.Add(new ListItem("R8", "R8"));
            ddlCarModel.Items.Add(new ListItem("RS5", "RS5"));
            ddlCarModel.Items.Add(new ListItem("RS6 Avant", "RS6 Avant"));
            ddlCarModel.Items.Add(new ListItem("RS7", "RS7"));
            ddlCarModel.Items.Add(new ListItem("S5", "S5"));
            ddlCarModel.Items.Add(new ListItem("TT", "TT"));
            ddlCarModel.Items.Add(new ListItem("Q2", "Q2"));
            ddlCarModel.Items.Add(new ListItem("Q8", "Q8"));
            ddlCarModel.Items.Add(new ListItem("e - tron", "e - tron"));
            ddlCarModel.Items.Add(new ListItem("Etron Sport Back", "Etron Sport Back"));
            ddlCarModel.Items.Add(new ListItem("Q7 Fcaelift", "Q7 Fcaelift"));
            ddlCarModel.Items.Add(new ListItem("A8L", "A8L"));

        }
        else if (string.Equals(stCarMake, "BMW"))
        {

            ddlCarModel.Items.Add(new ListItem("3 Series", "3 Series"));
            ddlCarModel.Items.Add(new ListItem("4 Series", "4 Series"));
            ddlCarModel.Items.Add(new ListItem("5 Series", "5 Series"));
            ddlCarModel.Items.Add(new ListItem("6 Series", "6 Series"));
            ddlCarModel.Items.Add(new ListItem("7 Series", "7 Series"));
            ddlCarModel.Items.Add(new ListItem("8 Series", "8 Series"));
            ddlCarModel.Items.Add(new ListItem("M Series", "M Series"));
            ddlCarModel.Items.Add(new ListItem("M2", "M2"));
            ddlCarModel.Items.Add(new ListItem("M5", "M5"));
            ddlCarModel.Items.Add(new ListItem("X1", "X1"));
            ddlCarModel.Items.Add(new ListItem("X2", "X2"));
            ddlCarModel.Items.Add(new ListItem("X3", "X3"));
            ddlCarModel.Items.Add(new ListItem("X4", "X4"));
            ddlCarModel.Items.Add(new ListItem("X5", "X5"));
            ddlCarModel.Items.Add(new ListItem("X6", "X6"));
            ddlCarModel.Items.Add(new ListItem("X7", "X7"));
            ddlCarModel.Items.Add(new ListItem("i3", "i3"));
            ddlCarModel.Items.Add(new ListItem("i8", "i8"));
            ddlCarModel.Items.Add(new ListItem("Z4", "Z4"));
            ddlCarModel.Items.Add(new ListItem("i8  roadster", "i8  roadster"));
            ddlCarModel.Items.Add(new ListItem("8 series", "8 series"));
            ddlCarModel.Items.Add(new ListItem("New X6", "New X6"));

        }
        else if (string.Equals(stCarMake, "Bajaj"))
        {
            ddlCarModel.Items.Add(new ListItem("Qute (RE60)", "Qute (RE60)"));

        }
        else if (string.Equals(stCarMake, "Bentley"))
        {
            ddlCarModel.Items.Add(new ListItem("Bentayga", "Bentayga"));
            ddlCarModel.Items.Add(new ListItem("Continental", "Continental"));
            ddlCarModel.Items.Add(new ListItem("Flying Spur", "Flying Spur"));
            ddlCarModel.Items.Add(new ListItem("Mulsanne", "Mulsanne"));

        }
        else if (string.Equals(stCarMake, "Bugatti"))
        {
            ddlCarModel.Items.Add(new ListItem("Chiron", "Chiron"));
            ddlCarModel.Items.Add(new ListItem("Divo", "Divo"));
            ddlCarModel.Items.Add(new ListItem("Veyron", "Veyron"));

        }
        else if (string.Equals(stCarMake, "Citroen"))
        {
            ddlCarModel.Items.Add(new ListItem("C5 Aircross", "C5 Aircross"));

        }
        else if (string.Equals(stCarMake, "DC"))
        {

            ddlCarModel.Items.Add(new ListItem("Avanti", "Avanti"));
            ddlCarModel.Items.Add(new ListItem("TCA", "TCA"));
        }
        else if (string.Equals(stCarMake, "Datsun"))
        {
            ddlCarModel.Items.Add(new ListItem("GO", "GO"));
            ddlCarModel.Items.Add(new ListItem("GO Plus", "GO Plus"));
            ddlCarModel.Items.Add(new ListItem("redi-GO", "redi-GO"));
        }
        else if (string.Equals(stCarMake, "Ford"))
        {
            ddlCarModel.Items.Add(new ListItem("Aspire", "Aspire"));
            ddlCarModel.Items.Add(new ListItem("EcoSport", "EcoSport"));
            ddlCarModel.Items.Add(new ListItem("Endeavour", "Endeavour"));
            ddlCarModel.Items.Add(new ListItem("Figo", "Figo"));
            ddlCarModel.Items.Add(new ListItem("Freestyle", "Freestyle"));
            ddlCarModel.Items.Add(new ListItem("Mustang", "Mustang"));
        }
        else if (string.Equals(stCarMake, "Ferrari"))
        {
            ddlCarModel.Items.Add(new ListItem("488", "488"));
            ddlCarModel.Items.Add(new ListItem("812 Superfast", "812 Superfast"));
            ddlCarModel.Items.Add(new ListItem("GTC4Lusso", "GTC4Lusso"));
            ddlCarModel.Items.Add(new ListItem("Portofino", "Portofino"));

        }
        else if (string.Equals(stCarMake, "Fiat"))
        {

            ddlCarModel.Items.Add(new ListItem("500", "500"));
            ddlCarModel.Items.Add(new ListItem("Abarth Avventura", "Abarth Avventura"));
            ddlCarModel.Items.Add(new ListItem("Abarth Punto", "Abarth Punto"));
            ddlCarModel.Items.Add(new ListItem("Avventura", "Avventura"));
            ddlCarModel.Items.Add(new ListItem("Avventura Urban Cross", "Avventura Urban Cross"));
            ddlCarModel.Items.Add(new ListItem("Linea", "Linea"));
            ddlCarModel.Items.Add(new ListItem("Linea Classic", "Linea Classic"));
            ddlCarModel.Items.Add(new ListItem("Punto", "Punto"));
            ddlCarModel.Items.Add(new ListItem("Punto EVO", "Punto EVO"));
            ddlCarModel.Items.Add(new ListItem("Argo", "Argo"));
            ddlCarModel.Items.Add(new ListItem("Cronos", "Cronos"));

        }
        else if (string.Equals(stCarMake, "Force"))
        {

            ddlCarModel.Items.Add(new ListItem("Gurkha", "Gurkha"));


        }
        else if (string.Equals(stCarMake, "Honda"))
        {

            ddlCarModel.Items.Add(new ListItem("Accord", "Accord"));
            ddlCarModel.Items.Add(new ListItem("Amaze", "Amaze"));
            ddlCarModel.Items.Add(new ListItem("BRV", "BRV"));
            ddlCarModel.Items.Add(new ListItem("Brio", "Brio"));
            ddlCarModel.Items.Add(new ListItem("CR-V", "CR-V"));
            ddlCarModel.Items.Add(new ListItem("City", "City"));
            ddlCarModel.Items.Add(new ListItem("Jazz", "Jazz"));
            ddlCarModel.Items.Add(new ListItem("WRV", "WRV"));
            ddlCarModel.Items.Add(new ListItem("Civic", "Civic"));
            ddlCarModel.Items.Add(new ListItem("Vezel", "Vezel"));
            ddlCarModel.Items.Add(new ListItem("Honda City", "Honda City"));


        }
        else if (string.Equals(stCarMake, "Hyundai"))
        {

            ddlCarModel.Items.Add(new ListItem("Creta", "Creta"));
            ddlCarModel.Items.Add(new ListItem("EON", "EON"));
            ddlCarModel.Items.Add(new ListItem("Elantra", "Elantra"));
            ddlCarModel.Items.Add(new ListItem("Elite i20", "Elite i20"));
            ddlCarModel.Items.Add(new ListItem("Grand i10", "Grand i10"));
            ddlCarModel.Items.Add(new ListItem("Santro", "Santro"));
            ddlCarModel.Items.Add(new ListItem("Tucson", "Tucson"));
            ddlCarModel.Items.Add(new ListItem("Verna", "Verna"));
            ddlCarModel.Items.Add(new ListItem("Xcent", "Xcent"));
            ddlCarModel.Items.Add(new ListItem("i20 Active", "i20 Active"));
            ddlCarModel.Items.Add(new ListItem("Carlino", "Carlino"));
            ddlCarModel.Items.Add(new ListItem("Grand i10 2019", "Grand i10 2019"));
            ddlCarModel.Items.Add(new ListItem("Ioniq", "Ioniq"));
            ddlCarModel.Items.Add(new ListItem("Kona Electric", "Kona Electric"));
            ddlCarModel.Items.Add(new ListItem("Santa Fe", "Santa Fe"));
            ddlCarModel.Items.Add(new ListItem("Sonata", "Sonata"));
            ddlCarModel.Items.Add(new ListItem("Venue", "Venue"));
            ddlCarModel.Items.Add(new ListItem("Grand i10 Nios", "Grand i10 Nios"));

        }
        else if (string.Equals(stCarMake, "ICML"))
        {

            ddlCarModel.Items.Add(new ListItem("Extreme", "Extreme"));

        }
        else if (string.Equals(stCarMake, "Isuzu"))
        {

            ddlCarModel.Items.Add(new ListItem("ISUZU D-MAX V-Cross", "ISUZU D-MAX V-Cross"));
            ddlCarModel.Items.Add(new ListItem("ISUZU MUX", "ISUZU MUX"));

        }
        else if (string.Equals(stCarMake, "Jaguar"))
        {

            ddlCarModel.Items.Add(new ListItem("F Type", "F Type"));
            ddlCarModel.Items.Add(new ListItem("F-Pace", "F-Pace"));
            ddlCarModel.Items.Add(new ListItem("XE", "XE"));
            ddlCarModel.Items.Add(new ListItem("XE Facelift", "XE Facelift"));
            ddlCarModel.Items.Add(new ListItem("XF", "XF"));
            ddlCarModel.Items.Add(new ListItem("XJ", "XJ"));
            ddlCarModel.Items.Add(new ListItem("E Pace", "E Pace"));
            ddlCarModel.Items.Add(new ListItem("I-Pace", "I-Pace"));
            ddlCarModel.Items.Add(new ListItem("XJ L", "XJ L"));

        }
        else if (string.Equals(stCarMake, "Jeep"))
        {
            ddlCarModel.Items.Add(new ListItem("Compass", "Compass"));
            ddlCarModel.Items.Add(new ListItem("Grand Cherokee", "Grand Cherokee"));
            ddlCarModel.Items.Add(new ListItem("Wrangler Unlimited", "Wrangler Unlimited"));
            ddlCarModel.Items.Add(new ListItem("Cherokee", "Cherokee"));
            ddlCarModel.Items.Add(new ListItem("Renegade", "Renegade"));

        }
        else if (string.Equals(stCarMake, "Kia"))
        {

            ddlCarModel.Items.Add(new ListItem("Ceed", "Ceed"));
            ddlCarModel.Items.Add(new ListItem("Picanto", "Picanto"));
            ddlCarModel.Items.Add(new ListItem("Rio", "Rio"));
            ddlCarModel.Items.Add(new ListItem("SP Concept", "SP Concept"));
            ddlCarModel.Items.Add(new ListItem("Soul", "Soul"));
            ddlCarModel.Items.Add(new ListItem("Sportage", "Sportage"));
            ddlCarModel.Items.Add(new ListItem("Stinger", "Stinger"));
            ddlCarModel.Items.Add(new ListItem("Stonic", "Stonic"));
            ddlCarModel.Items.Add(new ListItem("Seltos", "Seltos"));



        }
        else if (string.Equals(stCarMake, "Lamborghini"))
        {

            ddlCarModel.Items.Add(new ListItem("Aventador", "Aventador"));
            ddlCarModel.Items.Add(new ListItem("Huracan", "Huracan"));
            ddlCarModel.Items.Add(new ListItem("Urus", "Urus"));

        }
        else if (string.Equals(stCarMake, "Land Rover"))
        {
            ddlCarModel.Items.Add(new ListItem("Discovery", "Discovery"));
            ddlCarModel.Items.Add(new ListItem("Velar", "Velar"));
            ddlCarModel.Items.Add(new ListItem("LR RR Sport", "LR RR Sport"));
            ddlCarModel.Items.Add(new ListItem("Discovery Sport", "Discovery Sport"));
            ddlCarModel.Items.Add(new ListItem("Range Rover", "Range Rover"));
            ddlCarModel.Items.Add(new ListItem("Range Rover Sport", "Range Rover Sport"));
            ddlCarModel.Items.Add(new ListItem("Range Rover Evoque", "Range Rover Evoque"));
            ddlCarModel.Items.Add(new ListItem("New Defender", "New Defender"));



        }
        else if (string.Equals(stCarMake, "Lexus"))
        {

            ddlCarModel.Items.Add(new ListItem("ES", "ES"));
            ddlCarModel.Items.Add(new ListItem("LS", "LS"));
            ddlCarModel.Items.Add(new ListItem("LX", "LX"));
            ddlCarModel.Items.Add(new ListItem("NX", "NX"));
            ddlCarModel.Items.Add(new ListItem("RX", "RX"));
            ddlCarModel.Items.Add(new ListItem("UX", "UX"));

        }
        else if (string.Equals(stCarMake, "Maruti"))
        {


            ddlCarModel.Items.Add(new ListItem("Alto 800", "Alto 800"));
            ddlCarModel.Items.Add(new ListItem("Alto K10", "Alto K10"));
            ddlCarModel.Items.Add(new ListItem("Baleno", "Baleno"));
            ddlCarModel.Items.Add(new ListItem("Baleno RS", "Baleno RS"));
            ddlCarModel.Items.Add(new ListItem("Celerio", "Celerio"));
            ddlCarModel.Items.Add(new ListItem("Celerio X", "Celerio X"));
            ddlCarModel.Items.Add(new ListItem("Ciaz", "Ciaz"));
            ddlCarModel.Items.Add(new ListItem("Dzire", "Dzire"));
            ddlCarModel.Items.Add(new ListItem("Eeco", "Eeco"));
            ddlCarModel.Items.Add(new ListItem("Ertiga", "Ertiga"));
            ddlCarModel.Items.Add(new ListItem("Gypsy", "Gypsy"));
            ddlCarModel.Items.Add(new ListItem("Omni", "Omni"));
            ddlCarModel.Items.Add(new ListItem("S - Cross", "S - Cross"));
            ddlCarModel.Items.Add(new ListItem("Swift", "Swift"));
            ddlCarModel.Items.Add(new ListItem("Vitara Brezza", "Vitara Brezza"));
            ddlCarModel.Items.Add(new ListItem("Wagon R", "Wagon R"));
            ddlCarModel.Items.Add(new ListItem("Grand Vitara", "Grand Vitara"));
            ddlCarModel.Items.Add(new ListItem("WagonR Electric", "WagonR Electric"));
            ddlCarModel.Items.Add(new ListItem("Vitara Breeza", "Vitara Breeza"));
            ddlCarModel.Items.Add(new ListItem("Ignis", "Ignis"));
            ddlCarModel.Items.Add(new ListItem("S- Presso", "S- Presso"));
            ddlCarModel.Items.Add(new ListItem("XL-6", "XL-6"));


        }
        else if (string.Equals(stCarMake, "MG"))
        {

            ddlCarModel.Items.Add(new ListItem("Baojun 530", "Baojun 530"));
            ddlCarModel.Items.Add(new ListItem("ERX5", "ERX5"));
            ddlCarModel.Items.Add(new ListItem("GS", "GS"));
            ddlCarModel.Items.Add(new ListItem("RX5", "RX5"));
        }
        else if (string.Equals(stCarMake, "Maserati"))
        {

            ddlCarModel.Items.Add(new ListItem("Ghibli", "Ghibli"));
            ddlCarModel.Items.Add(new ListItem("Gran Cabrio", "Gran Cabrio"));
            ddlCarModel.Items.Add(new ListItem("Gran Turismo", "Gran Turismo"));
            ddlCarModel.Items.Add(new ListItem("Levante", "Levante"));
            ddlCarModel.Items.Add(new ListItem("Quattroporte", "Quattroporte"));

        }
        else if (string.Equals(stCarMake, "Mercedes-Benz"))
        {

            ddlCarModel.Items.Add(new ListItem("A - Class", "A - Class"));
            ddlCarModel.Items.Add(new ListItem("AMG GT", "AMG GT"));
            ddlCarModel.Items.Add(new ListItem("B - Class", "B - Class"));
            ddlCarModel.Items.Add(new ListItem("C - Class", "C - Class"));
            ddlCarModel.Items.Add(new ListItem("CLA", "CLA"));
            ddlCarModel.Items.Add(new ListItem("CLS", "CLS"));
            ddlCarModel.Items.Add(new ListItem("E - Class", "E - Class"));
            ddlCarModel.Items.Add(new ListItem("G - Class", "G - Class"));
            ddlCarModel.Items.Add(new ListItem("GLA 45 AMG", "GLA 45 AMG"));
            ddlCarModel.Items.Add(new ListItem("GLA Class", "GLA Class"));
            ddlCarModel.Items.Add(new ListItem("GLC", "GLC"));
            ddlCarModel.Items.Add(new ListItem("GLC Facelift", "GLC Facelift"));
            ddlCarModel.Items.Add(new ListItem("GLE", "GLE"));
            ddlCarModel.Items.Add(new ListItem("GLS", "GLS"));
            ddlCarModel.Items.Add(new ListItem("S - Class", "S - Class"));
            ddlCarModel.Items.Add(new ListItem("S - Class Cabriolet", "S - Class Cabriolet"));
            ddlCarModel.Items.Add(new ListItem("A - Class Sedan", "A - Class Sedan"));
            ddlCarModel.Items.Add(new ListItem("B - Class 2019", "B - Class 2019"));
            ddlCarModel.Items.Add(new ListItem("EQC", "EQC"));
            ddlCarModel.Items.Add(new ListItem("GLB", "GLB"));
            ddlCarModel.Items.Add(new ListItem("GLA", "GLA"));
            ddlCarModel.Items.Add(new ListItem("GLC", "GLC"));
            ddlCarModel.Items.Add(new ListItem("GLC Coupe", "GLC Coupe"));
            ddlCarModel.Items.Add(new ListItem("C Coupe", "C Coupe"));
            ddlCarModel.Items.Add(new ListItem("V - Class", "V - Class"));
            ddlCarModel.Items.Add(new ListItem("GLE Coupe", "GLE Coupe"));
            ddlCarModel.Items.Add(new ListItem("S Coupe", "S Coupe"));

        }
        else if (string.Equals(stCarMake, "Mini"))
        {


            ddlCarModel.Items.Add(new ListItem("Clubman", "Clubman"));
            ddlCarModel.Items.Add(new ListItem("Cooper 3 DOOR", "Cooper 3 DOOR"));
            ddlCarModel.Items.Add(new ListItem("Cooper 5 DOOR", "Cooper 5 DOOR"));
            ddlCarModel.Items.Add(new ListItem("Cooper Convertible", "Cooper Convertible"));
            ddlCarModel.Items.Add(new ListItem("Countryman", "Countryman"));
            ddlCarModel.Items.Add(new ListItem("Mini cooper", "Mini cooper"));


        }
        else if (string.Equals(stCarMake, "Mitsubishi"))
        {

            ddlCarModel.Items.Add(new ListItem("Outlander", "Outlander"));
            ddlCarModel.Items.Add(new ListItem("Pajero Sport", "Pajero Sport"));
            ddlCarModel.Items.Add(new ListItem("Eclipse Cross", "Eclipse Cross"));
            ddlCarModel.Items.Add(new ListItem("Xpander", "Xpander"));
            ddlCarModel.Items.Add(new ListItem("Montero", "Montero"));


        }
        else if (string.Equals(stCarMake, "Nissan"))
        {

            ddlCarModel.Items.Add(new ListItem("GT - R", "GT - R"));
            ddlCarModel.Items.Add(new ListItem("Micra", "Micra"));
            ddlCarModel.Items.Add(new ListItem("Micra Active", "Micra Active"));
            ddlCarModel.Items.Add(new ListItem("Sunny", "Sunny"));
            ddlCarModel.Items.Add(new ListItem("Terrano", "Terrano"));
            ddlCarModel.Items.Add(new ListItem("Kicks", "Kicks"));
            ddlCarModel.Items.Add(new ListItem("Note e Power", "Note e Power"));
            ddlCarModel.Items.Add(new ListItem("Terra", "Terra"));
            ddlCarModel.Items.Add(new ListItem("X - Trail", "X - Trail"));

        }
        else if (string.Equals(stCarMake, "Porsche"))
        {

            ddlCarModel.Items.Add(new ListItem("718", "718"));
            ddlCarModel.Items.Add(new ListItem("911", "911"));
            ddlCarModel.Items.Add(new ListItem("Cayenne", "Cayenne"));
            ddlCarModel.Items.Add(new ListItem("Macan", "Macan"));
            ddlCarModel.Items.Add(new ListItem("Panamera", "Panamera"));


        }
        else if (string.Equals(stCarMake, "Premier"))
        {

            ddlCarModel.Items.Add(new ListItem("Rio", "Rio"));

        }
        else if (string.Equals(stCarMake, "Renault"))
        {

            ddlCarModel.Items.Add(new ListItem("Captur", "Captur"));
            ddlCarModel.Items.Add(new ListItem("Duster", "Duster"));
            ddlCarModel.Items.Add(new ListItem("KWID", "KWID"));
            ddlCarModel.Items.Add(new ListItem("Lodgy", "Lodgy"));
            ddlCarModel.Items.Add(new ListItem("Arkana", "Arkana"));
            ddlCarModel.Items.Add(new ListItem("Kwid EV", "Kwid EV"));
            ddlCarModel.Items.Add(new ListItem("Kwid MPV", "Kwid MPV"));
            ddlCarModel.Items.Add(new ListItem("Zoe", "Zoe"));
            ddlCarModel.Items.Add(new ListItem("Triber", "Triber"));

        }
        else if (string.Equals(stCarMake, "Rolls-Royce"))
        {

            ddlCarModel.Items.Add(new ListItem("Cullinan", "Cullinan"));
            ddlCarModel.Items.Add(new ListItem("Rolls Royce Dawn", "Rolls Royce Dawn"));
            ddlCarModel.Items.Add(new ListItem("Rolls Royce Ghost", "Rolls Royce Ghost"));
            ddlCarModel.Items.Add(new ListItem("Rolls Royce Phantom", "Rolls Royce Phantom"));
            ddlCarModel.Items.Add(new ListItem("Rolls Royce Wraith", "Rolls Royce Wraith"));


        }
        else if (string.Equals(stCarMake, "Skoda"))
        {

            ddlCarModel.Items.Add(new ListItem("Kodiaq", "Kodiaq"));
            ddlCarModel.Items.Add(new ListItem("Octavia", "Octavia"));
            ddlCarModel.Items.Add(new ListItem("Rapid", "Rapid"));
            ddlCarModel.Items.Add(new ListItem("Superb", "Superb"));
            ddlCarModel.Items.Add(new ListItem("Karoq", "Karoq"));
            ddlCarModel.Items.Add(new ListItem("Vision X", "Vision X"));
            ddlCarModel.Items.Add(new ListItem("Superb Facelift", "Superb Facelift"));
            ddlCarModel.Items.Add(new ListItem("New octavia", "New octavia"));
            ddlCarModel.Items.Add(new ListItem("Kamiq", "Kamiq"));

        }
        else if (string.Equals(stCarMake, "Tata"))
        {

            ddlCarModel.Items.Add(new ListItem("Bolt", "Bolt"));
            ddlCarModel.Items.Add(new ListItem("Hexa", "Hexa"));
            ddlCarModel.Items.Add(new ListItem("Nano", "Nano"));
            ddlCarModel.Items.Add(new ListItem("Nexon", "Nexon"));
            ddlCarModel.Items.Add(new ListItem("Safari Storme", "Safari Storme"));
            ddlCarModel.Items.Add(new ListItem("Sumo", "Sumo"));
            ddlCarModel.Items.Add(new ListItem("Tiago", "Tiago"));
            ddlCarModel.Items.Add(new ListItem("Tiago NRG", "Tiago NRG"));
            ddlCarModel.Items.Add(new ListItem("Tigor", "Tigor"));
            ddlCarModel.Items.Add(new ListItem("Zest", "Zest"));
            ddlCarModel.Items.Add(new ListItem("45X", "45X"));
            ddlCarModel.Items.Add(new ListItem("EVision Electric", "EVision Electric"));
            ddlCarModel.Items.Add(new ListItem("Harrier", "Harrier"));
            ddlCarModel.Items.Add(new ListItem("Tigor EV", "Tigor EV"));
            ddlCarModel.Items.Add(new ListItem("Tiago JTP", "Tiago JTP"));

        }

        else if (string.Equals(stCarMake, "Tesla"))
        {

            ddlCarModel.Items.Add(new ListItem("Model 3", "Model 3"));
            ddlCarModel.Items.Add(new ListItem("Model S", "Model S"));
            ddlCarModel.Items.Add(new ListItem("Model X", "Model X"));
            ddlCarModel.Items.Add(new ListItem("Model Y", "Model Y"));

        }
        else if (string.Equals(stCarMake, "Toyota"))
        {

            ddlCarModel.Items.Add(new ListItem("Camry", "Camry"));
            ddlCarModel.Items.Add(new ListItem("Corolla Altis", "Corolla Altis"));
            ddlCarModel.Items.Add(new ListItem("Etios Cross", "Etios Cross"));
            ddlCarModel.Items.Add(new ListItem("Etios Liva", "Etios Liva"));
            ddlCarModel.Items.Add(new ListItem("Fortuner", "Fortuner"));
            ddlCarModel.Items.Add(new ListItem("Innova Crysta", "Innova Crysta"));
            ddlCarModel.Items.Add(new ListItem("Land Cruiser", "Land Cruiser"));
            ddlCarModel.Items.Add(new ListItem("Land Cruiser Prado", "Land Cruiser Prado"));
            ddlCarModel.Items.Add(new ListItem("Platinum Etios", "Platinum Etios"));
            ddlCarModel.Items.Add(new ListItem("Prius", "Prius"));
            ddlCarModel.Items.Add(new ListItem("Yaris", "Yaris"));
            ddlCarModel.Items.Add(new ListItem("C - HR", "C - HR"));
            ddlCarModel.Items.Add(new ListItem("Camry 2019", "Camry 2019"));
            ddlCarModel.Items.Add(new ListItem("Rush", "Rush"));
            ddlCarModel.Items.Add(new ListItem("Glanza", "Glanza"));
            ddlCarModel.Items.Add(new ListItem("Prado", "Prado"));



        }
        else if (string.Equals(stCarMake, "Volkswagen"))
        {
            ddlCarModel.Items.Add(new ListItem("Ameo", "Ameo"));
            ddlCarModel.Items.Add(new ListItem("GTI", "GTI"));
            ddlCarModel.Items.Add(new ListItem("Passat", "Passat"));
            ddlCarModel.Items.Add(new ListItem("Polo", "Polo"));
            ddlCarModel.Items.Add(new ListItem("Tiguan", "Tiguan"));
            ddlCarModel.Items.Add(new ListItem("Vento", "Vento"));
            ddlCarModel.Items.Add(new ListItem("Jetta", "Jetta"));
            ddlCarModel.Items.Add(new ListItem("T - Cross", "T - Cross"));
            ddlCarModel.Items.Add(new ListItem("T-Roc", "T-Roc"));
            ddlCarModel.Items.Add(new ListItem("Virtus", "Virtus"));



        }
        else if (string.Equals(stCarMake, "Volvo"))
        {


            ddlCarModel.Items.Add(new ListItem("S60", "S60"));
            ddlCarModel.Items.Add(new ListItem("S60 Cross Country", "S60 Cross Country"));
            ddlCarModel.Items.Add(new ListItem("S90", "S90"));
            ddlCarModel.Items.Add(new ListItem("V40", "V40"));
            ddlCarModel.Items.Add(new ListItem("V40 Cross Country", "V40 Cross Country"));
            ddlCarModel.Items.Add(new ListItem("V90 Cross Country", "V90 Cross Country"));
            ddlCarModel.Items.Add(new ListItem("XC40", "XC40"));
            ddlCarModel.Items.Add(new ListItem("XC60", "XC60"));
            ddlCarModel.Items.Add(new ListItem("XC90", "XC90"));
            ddlCarModel.Items.Add(new ListItem("V60 Cross Country", "V60 Cross Country"));
            ddlCarModel.Items.Add(new ListItem("New S60", "New S60"));



        }
        else if (string.Equals(stCarMake, "Mahindra"))
        {


            ddlCarModel.Items.Add(new ListItem("Alturas G4", "Alturas G4"));
            ddlCarModel.Items.Add(new ListItem("Bolero", "Bolero"));
            ddlCarModel.Items.Add(new ListItem("Bolero Power Plus", "Bolero Power Plus"));
            ddlCarModel.Items.Add(new ListItem("Bolero Pik Up", "Bolero Pik Up"));
            ddlCarModel.Items.Add(new ListItem("E Verito", "E Verito"));
            ddlCarModel.Items.Add(new ListItem("KUV100 NXT", "KUV100 NXT"));
            ddlCarModel.Items.Add(new ListItem("Marazzo", "Marazzo"));
            ddlCarModel.Items.Add(new ListItem("NuvoSport", "NuvoSport"));
            ddlCarModel.Items.Add(new ListItem("Scorpio", "Scorpio"));
            ddlCarModel.Items.Add(new ListItem("Supro", "Supro"));
            ddlCarModel.Items.Add(new ListItem("Verito", "Verito"));
            ddlCarModel.Items.Add(new ListItem("Verito Vibe", "Verito Vibe"));
            ddlCarModel.Items.Add(new ListItem("XUV500", "XUV500"));
            ddlCarModel.Items.Add(new ListItem("Xylo", "Xylo"));
            ddlCarModel.Items.Add(new ListItem("e2oPlus", "e2oPlus"));
            ddlCarModel.Items.Add(new ListItem("Thar 2020", "Thar 2020"));
            ddlCarModel.Items.Add(new ListItem("XUV Aero", "XUV Aero"));
            ddlCarModel.Items.Add(new ListItem("XUV300", "XUV300"));
            ddlCarModel.Items.Add(new ListItem("eKUV100", "eKUV100"));
            ddlCarModel.Items.Add(new ListItem("TUV 300", "TUV 300"));
            ddlCarModel.Items.Add(new ListItem("TUV 300 Plus", "TUV 300 Plus"));
            ddlCarModel.Items.Add(new ListItem("Verito Vibe", "Verito Vibe"));

        }
        else if (string.Equals(stCarMake, "Others"))
        {


            ddlCarModel.Items.Add(new ListItem("Others", "Others"));


        }
        ddlCarModel.DataBind();
    }
     public void BindPropertyDetails(string productName)
    {
        ddlPropertyDetails.Items.Clear();
        if (string.Equals(ddlProduct.SelectedItem.Text, "Home Loan"))
        {
            dvproperty1.Attributes.Add("style", "display:block;padding-top:20px");
            dvproperty2.Attributes.Add("style", "display:block");
            ddlPropertyDetails.Items.Add(new ListItem("Individual VIlla", "Individual VIlla"));
            ddlPropertyDetails.Items.Add(new ListItem("Apartment", "Apartment"));
            ddlPropertyDetails.Items.Add(new ListItem("Others", "Others"));
        }
        else if (string.Equals(ddlProduct.SelectedItem.Text, "Loan Against Property"))
        {
            dvproperty1.Attributes.Add("style", "display:block;padding-top:20px");
            dvproperty2.Attributes.Add("style", "display:block");
            ddlPropertyDetails.Items.Add(new ListItem("Residential Building", "Residential Building"));
            ddlPropertyDetails.Items.Add(new ListItem("Commerical Building", "Commerical Building"));
            ddlPropertyDetails.Items.Add(new ListItem("Approved Residential Land", "Approved Residential Land"));
            ddlPropertyDetails.Items.Add(new ListItem("Commercial Land", "Commerical Land"));
            ddlPropertyDetails.Items.Add(new ListItem("Industrial Land", "Industrial Land"));
            ddlPropertyDetails.Items.Add(new ListItem("Industrial Building", "Industrial Building"));
            ddlPropertyDetails.Items.Add(new ListItem("Others", "Others"));


        }
        
        else
        {
            dvproperty1.Attributes.Add("style", "display:none");
            dvproperty2.Attributes.Add("style", "display:none");

        }
        ddlPropertyDetails.DataBind();


    }
    public void BindCarDetails(string productName)
    {
        if (string.Equals(ddlProduct.SelectedItem.Text, "New Car Loan"))
        {
            dvCarMake.Attributes.Add("style", "display:block");
            dvCarModel.Attributes.Add("style", "display:block");
            dvCarAge.Attributes.Add("style", "display:none");
            BindCarMake();

        }        
        else if (string.Equals(ddlProduct.SelectedItem.Text, "Used Car Loan") || string.Equals(ddlProduct.SelectedItem.Text, "Car Refinance"))
        {
            dvCarMake.Attributes.Add("style", "display:block");
            dvCarModel.Attributes.Add("style", "display:block");
            dvCarAge.Attributes.Add("style", "display:block");
            BindCarMake();


        }

        else
        {
            dvCarMake.Attributes.Add("style", "display:none");
            dvCarModel.Attributes.Add("style", "display:none");
            dvCarAge.Attributes.Add("style", "display:none");
            ddlCarMake.Items.Clear();
            ddlCarModel.Items.Clear();
            //ddlCarAge.Items.Clear();
        }
        

    }

    protected void ddlState_SelectedIndexChanged(object sender, EventArgs e)
    {
        string state = Convert.ToString(ddlState.SelectedItem.Text.Trim());
        BindDistrict(state);
        if (!string.Equals(ddlOccupation.SelectedItem.Text, "Select Occupation"))
        {
            string stOccupation = ddlOccupation.SelectedItem.Text;
            if (string.Equals(stOccupation, "Salaried"))
            {
                dvSalaried.Attributes.Add("style", "display:block");
                dvLoanTurn.Attributes.Add("style", "display:none");
                dvNatureEmployer.Attributes.Add("style", "display:block");
                lblSalariedOrSelfEmployed.Text = "Net monthly salary (Min Rs.35000)";

            }
            else
            {

                dvSalaried.Attributes.Add("style", "display:none");
                dvNatureEmployer.Attributes.Add("style", "display:none");
                dvLoanTurn.Attributes.Add("style", "display:block");
                dvProfessionType.Attributes.Add("style", "display:block");
                dvApplicantType.Attributes.Add("style", "display:block");
                string appl = ddlApplicantType.SelectedItem.Text;
                if (string.Equals(appl, "Entity"))
                {
                    dvEntity.Attributes.Add("style", "display:block");
                }
            }
        }
    }
        public void DirectLeadReferralToFinzapp()
    {

        string stProduct = string.Empty;
        string stGender = string.Empty;
        string stState = string.Empty;
        string stOccupation = string.Empty;
        string stApplicatiionType = string.Empty;
        string salarystyle = string.Empty;
        string selfempstyle = string.Empty;
        string stEntityConstitution = string.Empty;
        string stProfessionType = string.Empty;
        string stLoanAmtReq = string.Empty;
        string propdetails = string.Empty;
        string stPropertyDetails = string.Empty;
        string stApproxValue = string.Empty;
        string stCarMake = string.Empty;
        string stCarModel = string.Empty;
        string stCarAge = string.Empty;
        string stMailCarMake = string.Empty;
        string stMailCarAge = string.Empty;
        if (!string.IsNullOrEmpty(txtLoanAmtReq.Text))
        {
            stLoanAmtReq = txtLoanAmtReq.Text;
          
        }
        string stTurnOver = string.Empty;
        if (!string.IsNullOrEmpty(txtSelfEmployed.Text))
        {
            stTurnOver = txtSelfEmployed.Text.Trim();


        }
        if (rbFemale.Checked)
            stGender = "Female";
        else
            stGender = "Male";
        if (!string.Equals(ddlProduct.SelectedItem.Text, "Please select product"))
        {
            stProduct = ddlProduct.SelectedItem.Text;
            if (string.Equals(stProduct, "Home Loan") || string.Equals(stProduct, "Loan Against Property"))
            {
                stPropertyDetails = ddlPropertyDetails.SelectedItem.Text;
                stApproxValue = txtApproximateValue.Text.Trim();
            }
        }
        if (!string.Equals(ddlState.SelectedItem.Text, "Select State"))
            stState = ddlState.SelectedItem.Text;
        if (!string.Equals(ddlOccupation.SelectedItem.Text, "Select Occupation"))
            stOccupation = ddlOccupation.SelectedItem.Text;
        if (string.Equals(stOccupation, "Self Employed or Business"))
        {
            if (!string.Equals(ddlApplicantType.SelectedItem.Text, "Select Applicant Type"))
                stApplicatiionType = ddlApplicantType.SelectedItem.Text;
            if (!string.Equals(ddlProfessionType.SelectedItem.Text, "Select Profession Type"))
                stProfessionType = ddlProfessionType.SelectedItem.Text;
        }
        if (!string.Equals(ddlState.SelectedItem.Text, "Select State"))
            stState = ddlState.SelectedItem.Text;
        string filePath = System.Web.HttpRuntime.AppDomainAppPath + "\\MailTemplates\\direct-lead-to-finzapp.html";
        string body = string.Empty;
        if (string.Equals(stApplicatiionType, "As Business Entity"))
        {
            if (!string.Equals(ddlEntityConstitution.SelectedItem.Text, "Please select entity"))
                stEntityConstitution = ddlEntityConstitution.SelectedItem.Text;
        }
        
        if (string.Equals(stOccupation, "Salaried"))
        {
            salarystyle = "";
            selfempstyle = "display:none;";
        }
        else
        {
            salarystyle = "display:none;";
            selfempstyle = "";
        }
        if (string.Equals(stProduct, "Home Loan") || string.Equals(stProduct, "Loan Against Property"))
        {
            propdetails = "";
            
        }
        else
        {
            propdetails = "display:none;";
        }
        if (string.Equals(stProduct, "New Car Loan"))
        {
            if (!string.Equals(ddlCarMake.SelectedItem.Text, "Select Car Make"))
                stCarMake = ddlCarMake.SelectedItem.Text;
            if (!string.Equals(ddlCarModel.SelectedItem.Text, "Select Car Model"))
                stCarModel = ddlCarModel.SelectedItem.Text;
            stMailCarMake = "";

        }
        else
        {
            stMailCarMake = "display:none;";
        }
        if (string.Equals(stProduct, "Used Car Loan") || string.Equals(stProduct, "Car Refinance"))
        {
            if (!string.Equals(ddlCarMake.SelectedItem.Text, "Select Car Make"))
             stCarMake = ddlCarMake.SelectedItem.Text;
             if (!string.Equals(ddlCarModel.SelectedItem.Text, "Select Car Model"))
             stCarModel = ddlCarModel.SelectedItem.Text;
            if (!string.Equals(ddlCarAge.SelectedItem.Text, "Select"))
            stCarAge = ddlCarAge.SelectedItem.Text;
            stMailCarAge = "";
            stMailCarMake = "";

        }
        else
        {
            stMailCarAge = "display:none;";
            stMailCarMake = "display:none;";
        }
        using (StreamReader reader = new StreamReader(filePath))
        {
            body = reader.ReadToEnd();
        }
        body = body.Replace("{CustomerName}", txtCustomerName.Text.Trim() ?? string.Empty);
        body = body.Replace("{Gender}", stGender);
        body = body.Replace("{Age}", txtAge.Text.Trim() ?? string.Empty);
        body = body.Replace("{Occupation}", stOccupation);
        body = body.Replace("{Mobile}", txtMobile.Text.Trim() ?? string.Empty);
        body = body.Replace("{Email}", txtEmailId.Text.Trim() ?? string.Empty);
        body = body.Replace("{Product}", stProduct);
        body = body.Replace("{LoanAmount}", stLoanAmtReq ?? string.Empty);
        body = body.Replace("{State}", stState);
        body = body.Replace("{District}", ddlDistrict.SelectedItem.Text.Trim() ?? string.Empty);
        body = body.Replace("{City}", txtCity.Text.Trim() ?? string.Empty);
        body = body.Replace("{salarystyle}", salarystyle);
        body = body.Replace("{selfempstyle}", selfempstyle);
        body = body.Replace("{PropertyDetails}", propdetails);
        body = body.Replace("{NetMonthlySalary}", txtSalaried.Text.Trim() ?? string.Empty);
        body = body.Replace("{Property}", stPropertyDetails ?? string.Empty);
        body = body.Replace("{ApproximateValue}", stApproxValue ?? string.Empty);
        body = body.Replace("{EmployerName}", txtNatureEmployer.Text.Trim() ?? string.Empty);
        body = body.Replace("{ProfessionType}", stProfessionType);
        body = body.Replace("{LastFinancial}", stTurnOver ?? string.Empty);
        body = body.Replace("{ApplicantType}", stApplicatiionType);
        body = body.Replace("{Entity}", stEntityConstitution);
        body = body.Replace("{CarMake}", stCarMake);
        body = body.Replace("{CarModel}", stCarModel);
        body = body.Replace("{CarAge}", stCarAge);
        body = body.Replace("{MailCarMake}", stMailCarMake);
        body = body.Replace("{MailCarAge}", stMailCarAge);
        SendMail(body, "New Direct Lead(FinzApp Website)", "leads@finzapp.com");

    }
    public void UserRegistrationMail(string password)
    {

        string stProduct = string.Empty;
        if (!string.Equals(ddlProduct.SelectedItem.Text, "Please select product"))
            stProduct = ddlProduct.SelectedItem.Text;
        string filePath = System.Web.HttpRuntime.AppDomainAppPath + "\\MailTemplates\\User.html";
        string body = string.Empty;

        using (StreamReader reader = new StreamReader(filePath))
        {
            body = reader.ReadToEnd();
        }
        body = body.Replace("{CustomerName}", txtCustomerName.Text.Trim() ?? string.Empty);
        body = body.Replace("{ProductName}", stProduct);
        body = body.Replace("{UserName}", txtEmailId.Text.Trim() ?? string.Empty);
        body = body.Replace("{Password}", password);

        SendUserMail(body, "Login Credentials for FinzApp", txtEmailId.Text.Trim());

    }
    public void SendMail(string content, string subject, string tomail)
    {
        SmtpClient smtpClient = new SmtpClient();
        System.Net.Mail.MailMessage message = new System.Net.Mail.MailMessage();
        message.From = new MailAddress("finzapp<source@finzapp.com>");
        message.Subject = subject;
        message.To.Add(tomail);
        message.Bcc.Add("vishysk@panobiz.in");
        message.Bcc.Add("asmvelan@parampriti.com");
        message.Body = content;
        message.IsBodyHtml = true;
        SmtpClient smtp = new SmtpClient();
        smtp.Host = "relay-hosting.secureserver.net";
       // smtp.Host = "smtp.gmail.com";
       // smtp.Port = 587;
        smtp.EnableSsl = false;
        smtp.UseDefaultCredentials = true;
        smtp.Credentials = new System.Net.NetworkCredential("source@finzapp.com", "Source@135");
       smtp.Port = 25;
        smtp.Send(message);
    }
    public void SendUserMail(string content, string subject, string tomail)
    {
        SmtpClient smtpClient = new SmtpClient();
        System.Net.Mail.MailMessage message = new System.Net.Mail.MailMessage();
        message.From = new MailAddress("finzapp<source@finzapp.com>");
        message.Subject = subject;
        message.To.Add(tomail);
        message.Body = content;
        message.IsBodyHtml = true;
        SmtpClient smtp = new SmtpClient();
        smtp.Host = "relay-hosting.secureserver.net";
        smtp.EnableSsl = false;
        smtp.UseDefaultCredentials = true;
        smtp.Credentials = new System.Net.NetworkCredential("source@finzapp.com", "Source@135");
        smtp.Port = 25;
        smtp.Send(message);
    }


}