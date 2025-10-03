using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

namespace TechFix
{
    public partial class viewQuotation : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindQuotations();
            }
        }

        private void BindQuotations()
        {
            string connString = System.Configuration.ConfigurationManager.ConnectionStrings["TechFixConnectionString"].ConnectionString;
            string query = "SELECT * FROM Quotations";

            using (SqlConnection conn = new SqlConnection(connString))
            {
                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gridViewQuotations.DataSource = dt;
                gridViewQuotations.DataBind();
            }
        }
    }
}