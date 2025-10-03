using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Web.Configuration;

namespace TechFix
{
    public partial class ViewMessages : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadMessages();
            }
        }

        private void LoadMessages()
        {
            string connString = WebConfigurationManager.ConnectionStrings["TechFixConnectionString"].ConnectionString;
            using (SqlConnection connection = new SqlConnection(connString))
            {
                string query = "SELECT Name, Email, Message, CreatedAt FROM ContactMessages ORDER BY CreatedAt DESC";
                SqlDataAdapter da = new SqlDataAdapter(query, connection);
                DataTable dt = new DataTable();

                try
                {
                    connection.Open();
                    da.Fill(dt);

                    if (dt.Rows.Count > 0)
                    {
                        MessagesGrid.DataSource = dt;
                        MessagesGrid.DataBind();
                    }
                    else
                    {
                        lblStatus.Text = "No messages found.";
                    }
                }
                catch (Exception ex)
                {
                    // Show the error message on the page for debugging purposes
                    lblStatus.Text = "Error: " + ex.Message;
                }
            }
        }
    }
}