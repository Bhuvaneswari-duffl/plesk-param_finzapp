using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text;

public partial class Thankyou : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        string strUsername = string.Empty;
        strUsername = GetLoginUserName();

        if (string.IsNullOrEmpty(strUsername))
        {
            Session["LeadId"] = null;
            Session["Occupation"] = null;
            Session.Abandon();
            if (Request.Cookies["DirectLead"] != null)
            {
                var c = new HttpCookie("DirectLead");
                c.Expires = DateTime.Now.AddDays(-1);
                Response.Cookies.Add(c);

            }
        }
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