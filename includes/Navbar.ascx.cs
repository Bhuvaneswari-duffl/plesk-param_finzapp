using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Includes_Navbar : System.Web.UI.UserControl
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (hdnfunc.Value != "1")
            {
                if (Request.Browser.Cookies)
                {
                    if (Request.Cookies["btnEnroll"] != null)
                    {
                        HttpCookie LoginCookie = new HttpCookie("btnEnroll");
                        LoginCookie.Expires = DateTime.Now.AddDays(-1);
                        Response.Cookies.Add(LoginCookie);
                    }
                }


                if (Request.Browser.Cookies)
                {
                    if (Request.Cookies["btnPartnerRefer"] != null)
                    {
                        HttpCookie LoginCookie = new HttpCookie("btnPartnerRefer");
                        LoginCookie.Expires = DateTime.Now.AddDays(-1);
                        Response.Cookies.Add(LoginCookie);
                    }
                }
            }
        }
    }

    public string HiddenFieldValue
    {
        get { return hdnfunc.Value; }
        set { hdnfunc.Value = value; }
    }
      public string GetActiveClass(string pageName)
    {
        string currentPage = HttpContext.Current.Request.Url.AbsolutePath.ToLower();
        if (currentPage.EndsWith(pageName.ToLower()))
        {
            return "active"; // Add the active class
        }
        return " ";
    }
    protected void Btnenroll_Click(object sender, EventArgs e)
    {

        hdnfunc.Value = "1";

        if (Request.Browser.Cookies)
        {
            if (Request.Cookies["btnPartnerRefer"] != null)
            {
                HttpCookie LoginCookie = new HttpCookie("btnPartnerRefer");
                LoginCookie.Expires = DateTime.Now.AddDays(-1);
                Response.Cookies.Add(LoginCookie);
            }
        }



            string path = Request.Url.AbsolutePath;
        if (path != "/referralpartner.aspx")
        {

            HttpCookie CookieEnroll = Request.Cookies["btnEnroll"];
            if (CookieEnroll == null)
            {
                CookieEnroll = new HttpCookie("btnEnroll");
            }
            CookieEnroll["btnEnroll"] = "EnrollBtn";
            Response.Cookies.Add(CookieEnroll);
            Response.Redirect("referralpartner.aspx");

        }
        else
        {
            HttpCookie CookieEnroll = Request.Cookies["btnEnroll"];
            if (CookieEnroll == null)
            {
                CookieEnroll = new HttpCookie("btnEnroll");
            }
            CookieEnroll["btnEnroll"] = "EnrollBtn";
            Response.Cookies.Add(CookieEnroll);
            Response.Redirect("referralpartner.aspx");
        }



    }

    protected void btnreferallalead_Click(object sender, EventArgs e)
    {

        hdnfunc.Value = "1";
        if (Request.Browser.Cookies)
        {
            if (Request.Cookies["btnEnroll"] != null)
            {
                HttpCookie LoginCookie = new HttpCookie("btnEnroll");
                LoginCookie.Expires = DateTime.Now.AddDays(-1);
                Response.Cookies.Add(LoginCookie);
            }
        }


        string path = Request.Url.AbsolutePath;
        if (path != "referralpartner.aspx")
        {
            
            HttpCookie CookiePartnerRefer = Request.Cookies["btnPartnerRefer"];
            if (CookiePartnerRefer == null)
            {
                CookiePartnerRefer = new HttpCookie("btnPartnerRefer");
            }
            CookiePartnerRefer["btnPartnerRefer"] = "PartnerReferallpartner";
            Response.Cookies.Add(CookiePartnerRefer);
            Response.Redirect("referralpartner.aspx");
        }
        else
        {

            HttpCookie CookiePartnerRefer = Request.Cookies["btnPartnerRefer"];
            if (CookiePartnerRefer == null)
            {
                CookiePartnerRefer = new HttpCookie("btnPartnerRefer");
            }
            CookiePartnerRefer["btnPartnerRefer"] = "PartnerReferallpartner";
            Response.Cookies.Add(CookiePartnerRefer);
            Response.Redirect("referralpartner.aspx");
        }
    }
}