using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

namespace POS_Crystal_WebForm
{
    public partial class DisplayBill : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["mainConn"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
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
		                                A.BillNo, 
		                                A.ItemCode, 
		                                A.CustName, 
		                                A.CustPh, 
		                                REPLACE(A.BillDate, 'T', ' ') ""BillDate"",
		                                (CAST(A.Qty AS VARCHAR)+ ' ' + C.UomName) ""Qty"", 
		                                A.Unit, 
		                                A.TotPrice, 
		                                A.Remarks,
		                                B.ItemName,
                                        E.ShopName
                                FROM	CreateBill A
		                                INNER JOIN ItemMaster B ON B.ItemCode=A.ItemCode AND B.Active='Y'
		                                INNER JOIN UomMaster C ON C.Id =B.UoM AND C.Active='Y'
                                        INNER JOIN ShopKprLoginInfo D ON D.Id = A.ShopKeeperId AND D.Active='Y'
                                        INNER JOIN ShopName E ON E.Id = D.ShopId AND E.Active='Y'
                                ORDER BY A.Id DESC";
                    using (SqlDataAdapter Adp = new SqlDataAdapter(SqlTxt, Conn))
                    {
                        Dt = new DataTable();
                        Adp.Fill(Dt);
                        displaybill.DataSource = Dt;
                        displaybill.DataBind();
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

    }
}