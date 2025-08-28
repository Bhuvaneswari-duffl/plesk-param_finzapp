using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Security;

public partial class includes_UCHeader : System.Web.UI.UserControl
{
    protected void Page_Load(object sender, EventArgs e)
    {
        
        string strUsername = string.Empty;
        strUsername = GetLoginUserName();

        if (!string.IsNullOrEmpty(strUsername))
        {
          

            lblLoginUserName.Text = "Welcome " + strUsername.Trim();
            liLogin.Visible = false;
            liLogin1.Visible = true;


        }
        else
        {

            lblLoginUserName.Text = "";
            liLogin.Visible = true;
            liLogin1.Visible = false;

        }
    }
    protected void lnkSignOut_Click(object sender, EventArgs e)
    {
        Session["UserName"] = null;
        Session["LeadId"] = null;
        Session["Occupation"] = null;
        Session.Abandon();
        FormsAuthentication.SignOut();
        if (Request.Cookies["DirectLead"] != null)
        {
            var c = new HttpCookie("DirectLead");
            c.Expires = DateTime.Now.AddDays(-1);
            Response.Cookies.Add(c);

        }
        Response.Redirect("DirectLeadForm.aspx");
    }
    public string GetLoginUserName()
    {
        string strUsername = string.Empty;
        try
        {


            if (Session["UserName"] != null)
            {
                strUsername = Convert.ToString(Session["UserName"]);

            }
            else
            {
                if (Request.Cookies["LOGIN"] != null)
                {
                    HttpCookie Logincookie = Request.Cookies["LOGIN"];
                    strUsername = Logincookie["UserName"];
                }
            }
        }
        catch
        {
        }
        return strUsername;
    }
}