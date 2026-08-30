using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace POS_Crystal_WebForm
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["S_1"] == null || Session["S_2"] == null || Session["S_3"] == null || Session["S_4"] == null)
            {
                Response.Redirect("/");
            }
            if (!IsPostBack)
            {
                applicationlink.NavigateUrl = "/About.aspx?Id=" + Session["S_3"].ToString();
                abouturl.NavigateUrl = "/About.aspx?Id=" + Session["S_3"].ToString();
                addbill.NavigateUrl = "/AddBill.aspx?Id=" + Session["S_3"].ToString();
                displaybill.NavigateUrl = "/DisplayBill.aspx?Id=" + Session["S_3"].ToString();
            }
        }
        protected void Logout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("/");
        }

    }
}