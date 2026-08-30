using System;
using System.Data;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Xml.Linq;

using CrystalDecisions.Shared;
using CrystalDecisions.CrystalReports.Engine;
using CrystalDecisions.Web;

public partial class _Default : System.Web.UI.Page 
{
    protected void Page_Load(object sender, EventArgs e)
    {
        string Param1 = Request.QueryString["BillNo"];
        string UID = ConfigurationManager.AppSettings["DBU_ID"].Trim();
        string PASS = ConfigurationManager.AppSettings["DBPASS"].Trim();
        string SERVER = ConfigurationManager.AppSettings["SERVER"].Trim();
        string DBNAME = ConfigurationManager.AppSettings["DBNAME"].Trim();
        if (string.IsNullOrEmpty(Param1) || string.IsNullOrEmpty(UID) || string.IsNullOrEmpty(PASS) ||
            string.IsNullOrEmpty(SERVER) || string.IsNullOrEmpty(DBNAME))
        {
            return;
        }
        Param1 = Param1.Trim();
        ReportDocument rptDoc = null;
        try
        {
            rptDoc = new ReportDocument();
            string rptPath = Server.MapPath("~/CustomerInv.rpt");
            rptDoc.Load(rptPath);
            rptDoc.SetDatabaseLogon(UID, PASS, SERVER, DBNAME);
            rptDoc.SetParameterValue("BillNo", Param1);
            CrystalReportViewer1.ReportSource = rptDoc;
        }
        catch (Exception ex)
        {
            Response.Write("Exception message:- " + ex.ToString());
        }
        finally
        {
            //rptDoc.Close();
        }
    }
}