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
    public partial class viewCategory : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCategories();
                LoadProducts();
            }
        }

        // Method to load categories
        private void LoadCategories()
        {
            string connString = System.Configuration.ConfigurationManager.ConnectionStrings["TechFixConnectionString"].ConnectionString;
            string query = "SELECT CategoryID, CategoryName, CategoryImage FROM Categories";

            using (SqlConnection conn = new SqlConnection(connString))
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                // Bind category data to a repeater control
                rptCategories.DataSource = reader;
                rptCategories.DataBind();
            }
        }

        // Method to load products
        private void LoadProducts()
        {
            string connString = System.Configuration.ConfigurationManager.ConnectionStrings["TechFixConnectionString"].ConnectionString;
            string query = "SELECT ProductName, Price, ProductImage FROM Products";

            using (SqlConnection conn = new SqlConnection(connString))
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                // Bind product data to a repeater control
                rptProducts.DataSource = reader;
                rptProducts.DataBind();
            }
        }
    }
}