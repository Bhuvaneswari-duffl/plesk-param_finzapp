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

    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        string stOccupation = GetOccu();
        if (string.Equals(stOccupation, "Salaried"))
        {
            Response.Redirect("DirectLeadForm1_Salaried.aspx");
        }
        else
        {
            Response.Redirect("DirectLeadForm1_SelfEmployed.aspx");

        }

    }
    protected void btnCancel_Click(object sender, EventArgs e)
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
        Response.Redirect("index.html", true);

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
    public string GetOccu()
    {
        string strOccupation = string.Empty;
        try
        {


            if (HttpContext.Current.Session["Occupation"] != null)
            {
                strOccupation = Convert.ToString(HttpContext.Current.Session["Occupation"]);

            }
            else
            {
                if (HttpContext.Current.Request.Cookies["DirectLead"] != null)
                {
                    HttpCookie Logincookie = HttpContext.Current.Request.Cookies["DirectLead"];
                    strOccupation = Logincookie["Occupation"];
                }
            }
        }
        catch
        {
        }
        return strOccupation;
    }

}