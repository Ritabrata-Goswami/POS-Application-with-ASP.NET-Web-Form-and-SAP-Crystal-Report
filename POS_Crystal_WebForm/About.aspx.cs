using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace POS_Crystal_WebForm
{
    public partial class About : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if(Session["S_1"] != null && Session["S_2"] != null)
                {
                    shopname.Text = Session["S_2"].ToString();
                    keepername.Text = Session["S_1"].ToString();
                }
            }
        }
    }
}