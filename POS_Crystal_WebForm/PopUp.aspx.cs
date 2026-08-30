using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace POS_Crystal_WebForm
{
    public partial class PopUp : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["mainConn"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["S_1"] == null || Session["S_2"] == null || Session["S_3"] == null || Session["S_4"] == null)
            {
                Response.Redirect("/");
            }

            if (!IsPostBack)
            {
                SqlConnection Conn = null;
                string SqlTxt = "";
                DataTable Dt = null;
                try
                {
                    Conn = new SqlConnection(connStr);
                    Conn.Open();
                    SqlTxt = @"SELECT	A.Id, 
		                                A.ItemCode, 
		                                A.ItemName, 
		                                A.UnitPrice, 
		                                A.TaxPercent,
		                                B.ConversionFactor,
		                                B.ConversionUnit
                                FROM	ItemMaster A
		                                INNER JOIN UomMaster B ON B.Id =A.UoM AND B.Active='Y'
                                WHERE	A.Active= 'Y'
                                ORDER BY A.Id ASC";
                    using (SqlDataAdapter Adp = new SqlDataAdapter(SqlTxt, Conn))
                    {
                        Dt = new DataTable();
                        Adp.Fill(Dt);
                        displayitem.DataSource = Dt;
                        displayitem.DataBind();
                    }
                }
                catch (Exception ex)
                {
                    errmsg.Text = ex.Message;
                }
                finally
                {
                    Conn.Close();
                }
            }
        }

        protected void Displayitem_SelectedIndexChanged(object sender, EventArgs e)
        {
            GridViewRow row = displayitem.SelectedRow;

            string ItemCode = row.Cells[2].Text;
            string ItemName = row.Cells[3].Text;
            string UnitPrice = row.Cells[4].Text;
            string TaxPercent = row.Cells[5].Text;
            string ConversionFactor = row.Cells[6].Text;
            string ConversionUnit = row.Cells[7].Text;
        }


    }
}