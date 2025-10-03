using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;
using System.Data.SqlClient;



namespace THECHFIX
{
    public partial class Form1 : Form
    {
        // Define your connection string here (update it with your server, database, and credentials)
        string connectionString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\VSproject\TechFix\TechFix\App_Data\Techfix.mdf;Integrated Security=True;";
        


        public Form1()
        {
            InitializeComponent();
        }

        private void Form1_Load(object sender, EventArgs e)
        {

        }

        private void button1_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text;
            string password = txtPassword.Text;

            if (ValidateLogin(username, password))
            {
                MessageBox.Show("Login successful!");
                // Open the appropriate inventory form based on the user's role
                if (username == "kavindu")
                {
                    SupplierDashboard nextForm = new SupplierDashboard();

                    // Show the new form
                    nextForm.Show();

                    // Optionally hide or close the current form
                    this.Hide();
                }
                else if (username == "lasitha")
                {
                    supliersform nextForm = new supliersform();

                    // Show the new form
                    nextForm.Show();

                    // Optionally hide or close the current form
                    this.Hide();
                }

                this.Hide(); // Hide the current form
          
        }
            else
            {
                MessageBox.Show("Invalid username or password. Please try again.");
            }
        }

        private bool ValidateLogin(string username, string password)
        {
            // SQL query to check if the user exists with the provided username and password
            string query = "SELECT COUNT(1) FROM Users WHERE Username=@Username AND Password=@Password";


            using (SqlConnection conn = new SqlConnection(connectionString)) 
            {
                try
                {
                    conn.Open();
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        // Use parameterized queries to avoid SQL injection
                        cmd.Parameters.AddWithValue("@Username", username);
                        cmd.Parameters.AddWithValue("@Password", password);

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



