using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class blog : System.Web.UI.Page
{
    Blog bG = new Blog();
    protected void Page_Load(object sender, EventArgs e)
    {
        BindContent();
    }



    public void BindContent()
    {
        try
        {

            DataSet dsContent = new DataSet();
            dsContent = bG.ViewActiveBlog();
            if (dsContent.Tables.Count > 0 && dsContent.Tables[0].Rows.Count > 0)
            {
                // lblcheck.Text = "";
                Repeater1.Visible = true;
                Repeater1.DataSource = dsContent;
                Repeater1.DataBind();
            }
            else
            {
                //lblcheck.Visible = true;
                Repeater1.Visible = false;   //blog-details
                                             // lblcheck.Text = "No records found";
            }

        }
        catch (Exception ex)
        {
        }
    }







    protected void Repeater1_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (string.Equals(e.CommandName, "Redirect"))
        {
            int Sno = Convert.ToInt32(e.CommandArgument.ToString());
            Response.Redirect("blog-details.aspx?ID="+Sno);
        }
    }
}