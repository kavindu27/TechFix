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
    public partial class SupplierDashboard : Form
    {
        // Declare the connection string
        private string connectionString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\VSproject\TechFix\TechFix\App_Data\Techfix.mdf;Integrated Security=True;";

        public SupplierDashboard()
        {
            InitializeComponent();
            // Load the inventory when the form is initialized
            LoadInventory();
        }

        private void label1_Click(object sender, EventArgs e)
        {
            // Handle label click event if needed
        }

        private void LoadInventory()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Inventory", conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                dataGridView1.DataSource = dt;
            }
        }

        private void button1_Click(object sender, EventArgs e)
        {
            AdminDashboard nextForm = new AdminDashboard();

            // Show the new form
            nextForm.Show();

            // Optionally hide or close the current form
            this.Hide();
        }

        private void button2_Click(object sender, EventArgs e)
        {
            Formfirst nextForm = new Formfirst();

            // Show the new form
            nextForm.Show();

            // Optionally hide or close the current form
            this.Hide();
        }
    }
}