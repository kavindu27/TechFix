using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;

namespace TechFix
{
    public partial class AdminLogin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void AdminLogin_Click(object sender, EventArgs e)
        {
            string adminUsername = txtAdminUsername.Text;
            string adminPassword = txtAdminPassword.Text;

            string connectionString = ConfigurationManager.ConnectionStrings["TechFixConnectionString"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();
                string query = "SELECT COUNT(1) FROM AdminUsers WHERE AdminUsername=@AdminUsername AND AdminPassword=@AdminPassword";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@AdminUsername", adminUsername);
                cmd.Parameters.AddWithValue("@AdminPassword", adminPassword);

                int count = Convert.ToInt32(cmd.ExecuteScalar());

                if (count == 1)
                {
                    // Login successful, redirect to Admin Dashboard
                    Response.Redirect("AdminDashboard.aspx");
                }
                else
                {
                    // Login failed
                    Response.Write("<script>alert('Login failed. Please check your username and password.');</script>");
                }
            }
        }
    }
}
