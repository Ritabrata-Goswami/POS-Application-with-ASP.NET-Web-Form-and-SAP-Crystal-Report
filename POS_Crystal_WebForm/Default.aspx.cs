using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Runtime.Remoting.Metadata.W3cXsd2001;
using System.Data;

namespace POS_Crystal_WebForm
{
    public partial class Default : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["mainConn"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["S_1"] != null && Session["S_2"] != null && Session["S_3"] != null && Session["S_4"] != null)
            {
                Response.Redirect("/About.aspx?Id=" + Session["S_3"]);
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
                    SqlTxt = "SELECT A.Id, A.ShopName FROM ShopName A WHERE A.Active='Y'";
                    using (SqlDataAdapter Adp = new SqlDataAdapter(SqlTxt,Conn))
                    {
                        Dt = new DataTable();
                        Adp.Fill(Dt);
                        shoplist.DataSource = Dt;
                        shoplist.DataTextField = "ShopName";
                        shoplist.DataValueField = "Id";
                        shoplist.DataBind();
                        shoplist.Items.Insert(0, new ListItem("-- Select --", "0"));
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
        protected void SubmitLogin(object sender, EventArgs e)
        {
            string UserId = userid.Text.Trim().ToLower();
            string UserPass = userpass.Text.Trim().ToLower();
            string ShopId = shoplist.Text.Trim().ToLower();
            if(string.IsNullOrEmpty(UserId) || string.IsNullOrEmpty(UserPass))
            {
                errmsg.Text = "Either user id or password is not given! Please fill the both.";
                return;
            }
            SqlConnection Conn = null;
            string SqlTxt = "";
            try
            {
                Conn = new SqlConnection(connStr);
                Conn.Open();
                SqlTxt = "SELECT A.*,B.ShopName " +
                        "FROM ShopKprLoginInfo A INNER JOIN ShopName B ON B.Id= A.ShopId AND B.Active='Y' " +
                        "WHERE A.UserId=@UserId AND A.UserPass=@UserPass AND A.ShopId=@ShopId AND A.Active='Y'";
                using (SqlCommand Cmd = new SqlCommand(SqlTxt, Conn))
                {
                    Cmd.Parameters.AddWithValue("@UserId",UserId);
                    Cmd.Parameters.AddWithValue("@UserPass", UserPass);
                    Cmd.Parameters.AddWithValue("@ShopId", ShopId);
                    using (SqlDataReader Reader = Cmd.ExecuteReader())
                    {
                        if (Reader.HasRows)
                        {
                            while (Reader.Read())
                            {
                                string FullName = Reader["F_Name"].ToString().Trim() + " " + Reader["L_Name"].ToString().Trim();
                                string ShopName = Reader["ShopName"].ToString().Trim();
                                Session["S_1"] = FullName;
                                Session["S_2"] = ShopName;
                                Session["S_3"] = Reader["Id"].ToString();
                                Session["S_4"] = Reader["ShopId"].ToString();

                                Response.Redirect("/About.aspx?Id="+ Session["S_3"]);
                            }
                        }
                        else
                        {
                            errmsg.Text = "Either user id or password or shop OR all are wrong! No users found based on that credentials.";
                        }
                    }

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