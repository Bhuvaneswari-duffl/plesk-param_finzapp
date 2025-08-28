using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Web.Security;
public partial class login : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        string FailureText = "";

        if (string.IsNullOrEmpty(txtUsername.Text.Trim()) && string.IsNullOrEmpty(txtPassword.Text.Trim()))
        {
            FailureText = "Please Enter all fields";

        }
        else if (string.IsNullOrEmpty(txtUsername.Text.Trim()))
        {
            FailureText = "Please Enter Username";

        }
        else if (string.IsNullOrEmpty(txtPassword.Text.Trim()))
        {
            FailureText = "Please Enter Password";

        }
        if (string.IsNullOrEmpty(FailureText))
        {
            DirectLead dl = new DirectLead();
            DataSet ds = dl.ViewDirectLeadBasicFormByUser(txtUsername.Text.Trim(), txtPassword.Text.Trim());
            if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            {

                string username = Convert.ToString(ds.Tables[0].Rows[0]["CustomerName"]);
                string emailid = Convert.ToString(ds.Tables[0].Rows[0]["EmailId"]);
                string password = Convert.ToString(ds.Tables[0].Rows[0]["Password"]);
                int LeadId = Convert.ToInt32(ds.Tables[0].Rows[0]["LeadId"]);
                string occupation = Convert.ToString(ds.Tables[0].Rows[0]["EmploymentType"]);
                StringComparer ordCmp = StringComparer.Ordinal;
                if (string.Equals(password, txtPassword.Text.Trim(), StringComparison.Ordinal) && string.Equals(emailid, txtUsername.Text.Trim(), StringComparison.Ordinal))
                {
                    CreateCookies(LeadId, occupation, username);
                    FormsAuthentication.SetAuthCookie(txtUsername.Text.Trim(), true);
                    Response.Redirect("DirectLeadForm.aspx", true);

                }
                else
                {


                    string msg = "Invalid Username and Password";
                    MBox1.Show(msg, "FinzApp", Resources_MBox.MessageBoxIcons.Error, Resources_MBox.MessageBoxButtons.OK);


                }
            }
            else
            {
                string msg = "Invalid Username and Password";
                MBox1.Show(msg, "FinzApp", Resources_MBox.MessageBoxIcons.Error, Resources_MBox.MessageBoxButtons.OK);
            }


        }


    }
    public void CreateCookies(int LeadId, string stOccupation, string strUsername)
    {
        if (Request.Browser.Cookies)
        {
            HttpCookie LoginCookie = Request.Cookies["DirectLead"];
            if (LoginCookie == null)
            {
                LoginCookie = new HttpCookie("DirectLead");
            }
            LoginCookie["LeadId"] = LeadId.ToString();
            LoginCookie["UserName"] = strUsername;
            LoginCookie["Occupation"] = stOccupation;
            Response.Cookies.Add(LoginCookie);

        }
        Session["LeadId"] = LeadId.ToString();
        Session["UserName"] = strUsername;
        Session["Occupation"] = stOccupation;

    }
    protected void MBox1_BtnOkClicked(object sender, EventArgs e)
    {

      }
}