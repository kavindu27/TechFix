using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;



namespace TechFix
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Login_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text;
            string password = txtPassword.Text;

            // Fetch connection string from the configuration file
            string connectionString = ConfigurationManager.ConnectionStrings["TechfixConnectionString"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();

                // Modify query to fetch role as well
                string query = "SELECT COUNT(1) FROM Users WHERE Username=@Username AND Password=@Password";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Username", username);
                cmd.Parameters.AddWithValue("@Password", password);

                var Username = cmd.ExecuteScalar(); // Get the role from the database if user exists

                if (username != null) // Check if user exists
                {
                    // Check user role and redirect accordingly
                    if (username == "kavindu")
                    {
                        Response.Write("<script>alert('supplier one login successful!');</script>");
                        Response.Redirect("SupplierDashboard.aspx");
                    }
                    else if (username == "lasitha")
                    {
                        Response.Write("<script>alert('supplier Two login successful!');</script>");
                        Response.Redirect("SupplierDashboard1.aspx");
                    }
                    else
                    {
                        // Handle unknown roles if necessary
                        Response.Write("<script>alert('Login failed: Invalid user username.');</script>");
                    }
                }
                else
                {
                    // If user credentials are invalid
                    Response.Write("<script>alert('Login failed. Please check your username and password.');</script>");
                }
            }
        }
    }
}