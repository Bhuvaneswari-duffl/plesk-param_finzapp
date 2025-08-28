using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class blog_details : System.Web.UI.Page
{
    Blog bG = new Blog();
    protected void Page_Load(object sender, EventArgs e)
    {
        int value = 0;
        if (int.TryParse(Request.QueryString["ID"], out value))
        {
            BindContentByID(value);
            BindContent(value);
        }
        else
        {
        }
    }


    public void BindContentByID(int ID)
    {
        try
        {

            DataSet dsContent = new DataSet();
            dsContent = bG.ViewBlogById(ID);
            if (dsContent.Tables.Count > 0 && dsContent.Tables[0].Rows.Count > 0)
            {
                // lblcheck.Text = "";
                Repeater1.Visible = true;
                Repeater2.Visible = true;
                Repeater1.DataSource = dsContent;
                Repeater2.DataSource = dsContent;
                Repeater1.DataBind();
                Repeater2.DataBind();




            }
            else
            {
                //lblcheck.Visible = true;
                Repeater1.Visible = false;   //blog-details
                Repeater2.Visible = false;   //blog-details
                                             // lblcheck.Text = "No records found";
            }

        }
        catch (Exception ex)
        {
        }
    }

    public void BindContent(int ID)
    {
        try
        {
            DataSet dsContent = new DataSet();
            dsContent = bG.ViewActiveBlog();
            if (dsContent.Tables.Count > 0 && dsContent.Tables[0].Rows.Count > 0)
            {




                RprBlogList.Visible = true;
                RprBlogList.DataSource = dsContent.Tables[0].AsEnumerable()
                                 .Where(row => row.Field<int>("BlogId") != ID)
                                 .Take(3)
                                 .CopyToDataTable(); ;
                RprBlogList.DataBind();
            }
            else
            {
                RprBlogList.Visible = false;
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
            Response.Redirect("blog-details.aspx?ID=" + Sno);
        }
    }

}