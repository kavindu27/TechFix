using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;


namespace TechFix
{
    public partial class manaeproduct : System.Web.UI.Page
    {
        private string connString = System.Configuration.ConfigurationManager.ConnectionStrings["TechFixConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCategories();
                LoadProducts();
            }
        }

        // Method to load categories into DropDownList
        private void LoadCategories()
        {
            string query = "SELECT CategoryID, CategoryName FROM Categories"; // Adjust query for your database

            using (SqlConnection conn = new SqlConnection(connString))
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                ddlCategory.DataSource = reader;
                ddlCategory.DataTextField = "CategoryName";
                ddlCategory.DataValueField = "CategoryID";
                ddlCategory.DataBind();
                ddlDeleteCategory.DataSource = reader;
                ddlDeleteCategory.DataTextField = "CategoryName";
                ddlDeleteCategory.DataValueField = "CategoryID";
                ddlDeleteCategory.DataBind();
            }
        }

        // Method to load products into DropDownList
        private void LoadProducts()
        {
            string query = "SELECT ProductID, ProductName FROM Products"; // Adjust query for your database

            using (SqlConnection conn = new SqlConnection(connString))
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                ddlProduct.DataSource = reader;
                ddlProduct.DataTextField = "ProductName";
                ddlProduct.DataValueField = "ProductID";
                ddlProduct.DataBind();
                ddlDeleteProduct.DataSource = reader;
                ddlDeleteProduct.DataTextField = "ProductName";
                ddlDeleteProduct.DataValueField = "ProductID";
                ddlDeleteProduct.DataBind();
            }
        }

        // Update category method
        protected void btnUpdateCategory_Click(object sender, EventArgs e)
        {
            int categoryId = Convert.ToInt32(ddlCategory.SelectedValue);
            string categoryName = txtCategoryName.Text;

            string query = "UPDATE Categories SET CategoryName = @CategoryName WHERE CategoryID = @CategoryID";

            using (SqlConnection conn = new SqlConnection(connString))
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@CategoryName", categoryName);
                cmd.Parameters.AddWithValue("@CategoryID", categoryId);

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            // Optionally, refresh categories after update
            LoadCategories();
        }

        // Delete category method
        protected void btnDeleteCategory_Click(object sender, EventArgs e)
        {
            int categoryId = Convert.ToInt32(ddlDeleteCategory.SelectedValue);

            string query = "DELETE FROM Categories WHERE CategoryID = @CategoryID";

            using (SqlConnection conn = new SqlConnection(connString))
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@CategoryID", categoryId);

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            // Optionally, refresh categories after deletion
            LoadCategories();
        }

        // Update product method
        protected void btnUpdateProduct_Click(object sender, EventArgs e)
        {
            int productId = Convert.ToInt32(ddlProduct.SelectedValue);
            string productName = txtProductName.Text;
            decimal price = Convert.ToDecimal(txtPrice.Text);
            int categoryId = Convert.ToInt32(ddlCategory.SelectedValue);

            string query = "UPDATE Products SET ProductName = @ProductName, Price = @Price, CategoryID = @CategoryID WHERE ProductID = @ProductID";

            using (SqlConnection conn = new SqlConnection(connString))
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@ProductName", productName);
                cmd.Parameters.AddWithValue("@Price", price);
                cmd.Parameters.AddWithValue("@CategoryID", categoryId);
                cmd.Parameters.AddWithValue("@ProductID", productId);

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            // Optionally, refresh products after update
            LoadProducts();
        }

        // Delete product method
        protected void btnDeleteProduct_Click(object sender, EventArgs e)
        {
            int productId = Convert.ToInt32(ddlDeleteProduct.SelectedValue);

            string query = "DELETE FROM Products WHERE ProductID = @ProductID";

            using (SqlConnection conn = new SqlConnection(connString))
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@ProductID", productId);

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            // Optionally, refresh products after deletion
            LoadProducts();
        }
    }
}