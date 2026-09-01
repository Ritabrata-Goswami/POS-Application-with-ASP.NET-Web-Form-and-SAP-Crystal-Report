using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace POS_Crystal_WebForm
{
    public partial class AddBill : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["mainConn"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                custname.Text = "";
                custphone.Text = "";
                buydt.Text = "";
                smplqty.Text = "";
                remarks.Text = "";
                hiddenItemCode.Value = "";
                hiddenItemName.Value = "";
                hiddenUnit.Value = "";
                hiddenTotalPrice.Value = "";
                errmsg.Text = "";
                sucsmsg.Text = "";
            }
        }
        protected void Submit_Bill(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(custname.Text) || string.IsNullOrEmpty(custphone.Text) || string.IsNullOrEmpty(buydt.Text) || string.IsNullOrEmpty(hiddenItemName.Value) || string.IsNullOrEmpty(smplqty.Text) || string.IsNullOrEmpty(hiddenUnit.Value) || string.IsNullOrEmpty(hiddenTotalPrice.Value))
            {
                errmsg.Text = "Please fill all mandatory fields marked with *.";
                return;
            }

            decimal qty, totPrice;
            if (!decimal.TryParse(smplqty.Text, out qty) || !decimal.TryParse(hiddenTotalPrice.Value, out totPrice))
            {
                errmsg.Text = "Quantity and Total Price must be valid numbers.";
                return;
            }

            string itemCode = hiddenItemCode.Value;
            string sqlTxt = "";
            SqlTransaction Transc = null;

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    Transc = conn.BeginTransaction();  //Begin transaction.

                    sqlTxt = @"INSERT INTO CreateBill (ItemCode, CustName, CustPh, BillDate, Qty, Unit, TotPrice, Remarks,ShopKeeperId) 
                                OUTPUT INSERTED.Id 
                                VALUES (@ItemCode, @CustName, @CustPh, @BillDate, @Qty, @Unit, @TotPrice, @Remarks,@ShopKeeperId)";

                    int newId;
                    using (SqlCommand cmd = new SqlCommand(sqlTxt, conn,Transc))
                    {
                        cmd.Parameters.AddWithValue("@ItemCode", itemCode);
                        cmd.Parameters.AddWithValue("@CustName", custname.Text.Trim());
                        cmd.Parameters.AddWithValue("@CustPh", custphone.Text.Trim());
                        cmd.Parameters.AddWithValue("@BillDate", buydt.Text.Trim());
                        cmd.Parameters.AddWithValue("@Qty", qty);
                        cmd.Parameters.AddWithValue("@Unit", hiddenUnit.Value.Trim());
                        cmd.Parameters.AddWithValue("@TotPrice", totPrice);
                        cmd.Parameters.AddWithValue("@Remarks",string.IsNullOrWhiteSpace(remarks.Text) ? (object)DBNull.Value : remarks.Text.Trim());
                        cmd.Parameters.AddWithValue("@ShopKeeperId", Session["S_3"]);

                        newId = (int)cmd.ExecuteScalar();
                        if(newId <= 0)
                        {
                            throw new Exception("Database transaction failed to create bill! Response code:- " + newId);
                        }
                    }

                    string billNo = "BILL-" + newId.ToString("D6");
                    int resCode = 0;
                    sqlTxt = @"UPDATE CreateBill SET BillNo = @BillNo WHERE Id = @Id";
                    using (SqlCommand cmd = new SqlCommand(sqlTxt, conn, Transc))
                    {
                        cmd.Parameters.AddWithValue("@BillNo", billNo);
                        cmd.Parameters.AddWithValue("@Id", newId);
                        resCode = cmd.ExecuteNonQuery();
                        if(resCode > 0)
                        {
                            sqlTxt = @"UPDATE ItemMaster SET OpeningStock= (OpeningStock - @OpeningStock) WHERE ItemCode=@ItemCode";
                            using (SqlCommand cmd1 = new SqlCommand(sqlTxt, conn, Transc))
                            {
                                cmd1.Parameters.AddWithValue("@OpeningStock", qty);
                                cmd1.Parameters.AddWithValue("@ItemCode", itemCode);
                                resCode= cmd1.ExecuteNonQuery();
                                if (resCode <=0)
                                {
                                    throw new Exception("Item inventory stock update failed! Response code:- " + resCode);
                                }
                            }
                        }
                        else
                        {
                            throw new Exception("Bill id failed to update against that posting! Response code:- " + resCode);
                        }
                    }

                    Transc.Commit(); //Save data into DB.

                    errmsg.Text = "";
                    sucsmsg.ForeColor = System.Drawing.Color.Green;
                    sucsmsg.Text = "Bill created successfully! Bill No: " + billNo;
                }
            }
            catch (Exception ex)
            {
                Transc?.Rollback(); //Discard the db transaction.
                sucsmsg.Text = "";
                errmsg.ForeColor = System.Drawing.Color.OrangeRed;
                errmsg.Text = ex.Message;
            }
        }

    }
}