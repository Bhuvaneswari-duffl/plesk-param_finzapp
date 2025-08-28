using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class thankyou : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        ClearCookies();
    }
    public void ClearCookies()
    {
        if (Session["ApplyId"] != null)
            Session["ApplyId"] = null;

        if (Request.Cookies["UserAPPLY"] != null)
        {
            var c = new HttpCookie("UserAPPLY");
            c.Expires = DateTime.Now.AddDays(-1);
            Response.Cookies.Add(c);

        }


    }
}