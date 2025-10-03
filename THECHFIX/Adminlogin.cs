using System;
using System.Data.SqlClient;
using System.Windows.Forms;

namespace THECHFIX
{
    public partial class Adminlogin : Form
    {
        // Define your connection string here (update it with your server, database, and credentials)
        string connectionString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\VSproject\TechFix\TechFix\App_Data\Techfix.mdf;Integrated Security=True;";

        public Adminlogin()
        {
            InitializeComponent();
        }

        private void label1_Click(object sender, EventArgs e)
        {

        }

        private void button1_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text;
            string password = txtPassword.Text;

            if (ValidateLogin(username, password))
            {
                MessageBox.Show("Login successful!");
                // Proceed with the application's flow, e.g., open a new form
                selectsupplier nextForm = new selectsupplier();

                // Show the new form
                nextForm.Show();

                // Optionally hide or close the current form
                this.Hide(); // Hides the current form (Form1)
                             // this.Close(); // Alternatively, you can close Form1 if you want to terminate it
            }
            else
            {
                MessageBox.Show("Invalid username or password. Please try again.");
            }
        }

        private bool ValidateLogin(string username, string password)
        {
            // SQL query to check if the user exists with the provided username and password
            string query = "SELECT COUNT(1) FROM AdminUsers WHERE AdminUsername=@AdminUsername AND AdminPassword=@AdminPassword";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                try
                {
                    conn.Open();
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        // Use parameterized queries to avoid SQL injection
                        cmd.Parameters.AddWithValue("@AdminUsername", username);
                        cmd.Parameters.AddWithValue("@AdminPassword", password);

                        // Execute the query and check the result
                        int result = (int)cmd.ExecuteScalar();

                        return result == 1; // Return true if login is successful
                    }
                }
                catch (Exception ex)
                {
                    MessageBox.Show($"Error: {ex.Message}");
                    return false; // In case of error, return false
                }
            }
        }

        private void button2_Click(object sender, EventArgs e)
        {
            // Proceed with the application's flow, e.g., open a new form
            Formfirst nextForm = new Formfirst();

            // Show the new form
            nextForm.Show();

            // Optionally hide or close the current form
            this.Hide(); // Hides the current form (Form1)
                         // this.Close(); // Alternatively, you can close Form1 if you want to terminate it
        }
    }
    }

